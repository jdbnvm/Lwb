package com.littlecodesauce.gglwb.lua

import android.content.Context
import android.os.Build
import android.os.Environment
import com.littlecodesauce.gglwb.core.Session
import com.littlecodesauce.gglwb.data.AppLog
import com.littlecodesauce.gglwb.engine.NativeMemBridge
import com.littlecodesauce.gglwb.service.FloatingIconService
import com.littlecodesauce.gglwb.service.OverlayManager
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import org.json.JSONObject
import java.io.BufferedInputStream
import java.io.ByteArrayOutputStream
import java.io.File
import java.io.IOException
import java.io.InputStream
import java.io.InterruptedIOException
import java.net.HttpURLConnection
import java.net.URL
import java.util.concurrent.CountDownLatch
import java.util.concurrent.LinkedBlockingQueue
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicBoolean
import java.util.concurrent.atomic.AtomicLong

enum class LuaScriptSessionStatus {
    RUNNING,
    SUCCEEDED,
    FAILED,
    CANCELLED
}

data class LuaScriptSessionSnapshot(
    val sessionId: Long,
    val scriptPath: String,
    val scriptName: String,
    val status: LuaScriptSessionStatus,
    val startedAtMs: Long,
    val endedAtMs: Long?,
    val logs: List<String>,
    val error: String
)

internal object LuaScriptSessionRetention {
    fun <T> trimCompleted(
        sessions: LinkedHashMap<Long, T>,
        maxRetained: Int,
        isRunning: (T) -> Boolean,
        completedAt: (T) -> Long?
    ) {
        while (sessions.size > maxRetained) {
            val oldestCompleted = sessions.entries
                .filter { !isRunning(it.value) }
                .minByOrNull { completedAt(it.value) ?: Long.MAX_VALUE }
                ?: break
            sessions.remove(oldestCompleted.key)
        }
    }
}

internal object LuaNetworkScriptLoader {
    const val MAX_SCRIPT_BYTES = 4 * 1024 * 1024

    fun isHttpUrl(value: String): Boolean =
        value.startsWith("http://", ignoreCase = true) || value.startsWith("https://", ignoreCase = true)

    fun parse(value: String): URL {
        val url = try {
            URL(value)
        } catch (e: Exception) {
            throw IOException("网络脚本地址无效：${e.message ?: value}")
        }
        if (url.protocol.lowercase() !in setOf("http", "https") || url.host.isBlank()) {
            throw IOException("网络脚本仅支持有效的 http:// 和 https:// 地址")
        }
        return url
    }

    fun displayName(url: URL): String =
        url.path.substringAfterLast('/').ifBlank { "网络脚本.lua" }

    fun download(
        url: URL,
        rawUrl: String,
        requestConsent: (String, String) -> Boolean,
        isCancelled: () -> Boolean
    ): String {
        if (!requestConsent(url.host, rawUrl)) {
            if (isCancelled()) throw InterruptedIOException("网络脚本下载已取消")
            throw IOException("用户已拒绝网络访问")
        }
        if (isCancelled()) throw InterruptedIOException("网络脚本下载已取消")

        var connection: HttpURLConnection? = null
        try {
            connection = (url.openConnection() as HttpURLConnection).apply {
                connectTimeout = 15_000
                readTimeout = 15_000
                instanceFollowRedirects = true
                requestMethod = "GET"
                setRequestProperty("User-Agent", "GGLwb-Lua/5.5.1")
            }
            val code = connection.responseCode
            if (code !in 200..299) {
                val message = connection.responseMessage?.takeIf { it.isNotBlank() }?.let { " $it" }.orEmpty()
                throw IOException("网络脚本下载失败：HTTP $code$message")
            }
            if (connection.contentLengthLong > MAX_SCRIPT_BYTES) {
                throw IOException("网络脚本超过 4 MiB 限制")
            }
            val body = readBody(connection.inputStream, isCancelled = isCancelled)
            return String(body, Charsets.UTF_8)
        } finally {
            connection?.disconnect()
        }
    }

    internal fun readBody(
        input: InputStream,
        maxBytes: Int = MAX_SCRIPT_BYTES,
        isCancelled: () -> Boolean
    ): ByteArray {
        val output = ByteArrayOutputStream()
        BufferedInputStream(input).use { buffered ->
            val buffer = ByteArray(8192)
            var total = 0
            while (true) {
                if (isCancelled()) throw InterruptedIOException("网络脚本下载已取消")
                val count = buffered.read(buffer)
                if (count < 0) break
                if (count == 0) continue
                if (total + count > maxBytes) throw IOException("网络脚本超过 4 MiB 限制")
                output.write(buffer, 0, count)
                total += count
            }
        }
        if (output.size() == 0) throw IOException("网络脚本响应为空")
        return output.toByteArray()
    }
}

/**
 * 多会话 Lua 脚本执行协调器。
 *
 * 每次执行拥有独立的 Lua VM、工作线程、取消标志、日志、API handler、弹窗锁和 UI 事件队列。
 * 内存目标与搜索结果仍由现有全局 MemoryEngine 管理；停止某个脚本不会在多会话期间全局取消扫描。
 */
object LuaScriptEngine {

    private const val TAG = "LuaScriptEngine"
    private const val MAX_LOG_LINES = 500
    private const val MAX_RETAINED_SESSIONS = 12
    const val MAX_RUNNING_SESSIONS = 4

    private val _state = MutableStateFlow(LuaScriptState())
    val state: StateFlow<LuaScriptState> = _state.asStateFlow()

    private val requestIdGen = AtomicLong(1L)
    private val sessionIdGen = AtomicLong(1L)
    private val registryLock = Any()
    private val runtimes = LinkedHashMap<Long, SessionRuntime>()
    private val threadRuntime = ThreadLocal<SessionRuntime?>()

    @Volatile
    private var activeSessionId: Long = 0L

    internal class SessionRuntime(val sessionId: Long) {
        val cancelled = AtomicBoolean(false)
        val skipRestoreState = AtomicBoolean(false)
        val uiButtonClicked = AtomicBoolean(false)
        val nativeSessionLock = Any()
        val dialogLock = Any()
        val uiEventQueue = LinkedBlockingQueue<LuaUiEvent>()
        val uiPanelFlow = MutableStateFlow<LuaUiPanelState?>(null)
        val apiHandler = GgLuaApiHandler(sessionId)
        val dialogDrafts = mutableMapOf<Long, Any?>()

        @Volatile var activeLuaHandle: Long = 0L
        @Volatile var workerThread: Thread? = null
        @Volatile var networkConsentDecision: Boolean? = null
        @Volatile var state: LuaScriptState = LuaScriptState(sessionId = sessionId)
        var startedAtMs: Long = 0L
        var endedAtMs: Long? = null
        var completedStatus: LuaScriptSessionStatus? = null

        var pendingDialogLatch: CountDownLatch? = null
        var pendingDialogResult: Any? = null
        var pendingDialogId: Long = 0L
        var pendingDialogRequest: LuaDialogRequest? = null
        var initialRegions: Set<String> = emptySet()
        var initialPaused: Boolean = false
    }

    private fun sessionInfosLocked(): List<LuaScriptSessionInfo> = runtimes.values
        .filter { it.state.running }
        .map {
            LuaScriptSessionInfo(
                sessionId = it.sessionId,
                scriptName = it.state.scriptName,
                dialogPending = it.state.pendingDialogAvailable
            )
        }

    /** 必须在 registryLock 内调用。 */
    private fun publishLocked() {
        val active = runtimes[activeSessionId]
        val base = active?.state ?: LuaScriptState()
        _state.value = base.copy(activeSessions = sessionInfosLocked())
    }

    private fun updateRuntime(runtime: SessionRuntime, transform: (LuaScriptState) -> LuaScriptState) {
        synchronized(registryLock) {
            runtime.state = transform(runtime.state)
            publishLocked()
        }
    }

    private fun activateSession(sessionId: Long) {
        synchronized(registryLock) {
            if (runtimes.containsKey(sessionId)) {
                activeSessionId = sessionId
                publishLocked()
            }
        }
    }

    private fun currentRuntime(): SessionRuntime? {
        threadRuntime.get()?.let { return it }
        return synchronized(registryLock) {
            runtimes[activeSessionId] ?: runtimes.values.lastOrNull { it.state.running }
        }
    }

    private fun runtimeForSession(sessionId: Long): SessionRuntime? = synchronized(registryLock) {
        LuaUiSessionRouter.find(sessionId, runtimes)
    }

    private fun snapshotLocked(runtime: SessionRuntime): LuaScriptSessionSnapshot = LuaScriptSessionSnapshot(
        sessionId = runtime.sessionId,
        scriptPath = runtime.state.scriptPath,
        scriptName = runtime.state.scriptName,
        status = if (runtime.state.running) {
            LuaScriptSessionStatus.RUNNING
        } else {
            runtime.completedStatus ?: LuaScriptSessionStatus.FAILED
        },
        startedAtMs = runtime.startedAtMs,
        endedAtMs = runtime.endedAtMs,
        logs = runtime.state.logs.toList(),
        error = runtime.state.lastError
    )

    fun listScriptSessions(): List<LuaScriptSessionSnapshot> = synchronized(registryLock) {
        runtimes.values.map { snapshotLocked(it) }
    }

    fun getScriptSession(sessionId: Long): LuaScriptSessionSnapshot? = synchronized(registryLock) {
        runtimes[sessionId]?.let { snapshotLocked(it) }
    }

    private fun trimRuntimesLocked() {
        LuaScriptSessionRetention.trimCompleted(
            sessions = runtimes,
            maxRetained = MAX_RETAINED_SESSIONS,
            isRunning = { it.state.running },
            completedAt = { it.endedAtMs }
        )
        if (!runtimes.containsKey(activeSessionId)) {
            activeSessionId = runtimes.values.lastOrNull { it.state.running }?.sessionId
                ?: runtimes.keys.lastOrNull()
                ?: 0L
        }
    }

    private fun runtimeForRequest(requestId: Long): SessionRuntime? {
        val snapshot = synchronized(registryLock) { runtimes.values.toList() }
        return snapshot.firstOrNull { runtime ->
            synchronized(runtime.dialogLock) {
                runtime.pendingDialogId == requestId && runtime.pendingDialogRequest != null
            }
        }
    }

    fun isRunning(): Boolean = synchronized(registryLock) { runtimes.values.any { it.state.running } }

    fun isCancelled(): Boolean = currentRuntime()?.cancelled?.get() ?: false

    fun switchSession(sessionId: Long) = activateSession(sessionId)

    fun isActiveSession(sessionId: Long): Boolean = synchronized(registryLock) {
        activeSessionId == sessionId
    }

    fun runningSessionCount(): Int = synchronized(registryLock) {
        runtimes.values.count { it.state.running }
    }

    fun switchToNextSession() {
        synchronized(registryLock) {
            val running = runtimes.values.filter { it.state.running }
            if (running.isEmpty()) return
            val index = running.indexOfFirst { it.sessionId == activeSessionId }
            activeSessionId = running[(index + 1 + running.size) % running.size].sessionId
            publishLocked()
        }
    }

    fun clearLogs() {
        val runtime = currentRuntime()
        if (runtime != null) {
            updateRuntime(runtime) { it.copy(logs = emptyList(), lastError = "") }
        } else {
            _state.value = _state.value.copy(logs = emptyList(), lastError = "")
        }
    }

    fun appendLog(line: String) {
        currentRuntime()?.let { appendLog(it, line) }
    }

    private fun appendLog(runtime: SessionRuntime, line: String) {
        AppLog.i(TAG, "[${runtime.sessionId}] $line")
        updateRuntime(runtime) { cur ->
            val next = if (cur.logs.size >= MAX_LOG_LINES) {
                cur.logs.drop(cur.logs.size - MAX_LOG_LINES + 1) + line
            } else {
                cur.logs + line
            }
            cur.copy(logs = next)
        }
    }

    fun markSkipRestoreState() {
        currentRuntime()?.skipRestoreState?.set(true)
    }

    fun setUiButtonVisible(visible: Boolean) {
        val runtime = currentRuntime() ?: return
        if (!visible) runtime.uiButtonClicked.set(false)
        updateRuntime(runtime) { it.copy(uiButtonVisible = visible) }
    }

    fun onUiButtonClicked() {
        currentRuntime()?.uiButtonClicked?.set(true)
    }

    fun isUiButtonVisible(): Boolean = currentRuntime()?.state?.uiButtonVisible ?: false

    fun consumeUiButtonClicked(): Boolean = currentRuntime()?.uiButtonClicked?.getAndSet(false) ?: false

    /** 启动一个独立脚本会话；不再因其他脚本正在运行而拒绝执行。 */
    fun runScriptFile(scriptPath: String): Boolean = startScriptFile(scriptPath) > 0L

    @Volatile
    private var luaPreludeCache: String? = null

    /** 预置 Lua 函数库（gg.simp_ui / MusicPlayer + ELGG 兼容层），随每个脚本自动注入。 */
    private fun luaPrelude(ctx: android.content.Context?): String {
        luaPreludeCache?.let { return it }
        val prelude = runCatching {
            ctx?.assets?.open("lua_lib/prelude.lua")
                ?.bufferedReader(Charsets.UTF_8)?.use { it.readText() }
        }.getOrNull().orEmpty()
        val compat = runCatching {
            ctx?.assets?.open("lua_lib/elgg_compat.lua")
                ?.bufferedReader(Charsets.UTF_8)?.use { it.readText() }
        }.getOrNull().orEmpty()
        val text = when {
            prelude.isEmpty() -> compat
            compat.isEmpty() -> prelude
            else -> prelude + "\n" + compat
        }
        luaPreludeCache = text
        return text
    }

    /**
     * 预置库会把源码推到 8KB 之后，导致原生 VM 的 `-- lua52/-- lua53` 标记检测失败。
     * 这里提前扫描原始脚本，并在合并源码最前面补一行相同的标记。
     */
    private fun legacyMarkerPrefix(source: ByteArray): String {
        val limit = minOf(source.size, 8192)
        val text = String(source, 0, limit, Charsets.ISO_8859_1)
        return when {
            text.contains("-- GGLwb: lua52") || text.contains("-- lua52") -> "-- lua52\n"
            text.contains("-- GGLwb: lua53") || text.contains("-- lua53") ||
                text.contains("仅能在 Lua 5.3 环境运行") -> "-- lua53\n"
            else -> ""
        }
    }

    private fun legacyMarkerPrefix(source: String): String =
        legacyMarkerPrefix(source.toByteArray(Charsets.UTF_8))

    // Lua precompiled bytecode magic: 0x1b 'L' 'u' 'a' <version char>
    // A=5.1  R=5.2  S=5.3  T=5.4
    private val LUA_BYTECODE_MAGICS = arrayOf(
        byteArrayOf(0x1b, 0x4c, 0x75, 0x61, 0x41),
        byteArrayOf(0x1b, 0x4c, 0x75, 0x61, 0x52),
        byteArrayOf(0x1b, 0x4c, 0x75, 0x61, 0x53),
        byteArrayOf(0x1b, 0x4c, 0x75, 0x61, 0x54)
    )
    private val LUA_BYTECODE_VERSIONS = mapOf(
        0x41.toByte() to "5.1",
        0x52.toByte() to "5.2",
        0x53.toByte() to "5.3",
        0x54.toByte() to "5.4"
    )

    private fun ByteArray.isLuaBytecode(): Boolean {
        if (size < 5) return false
        return LUA_BYTECODE_MAGICS.any { magic ->
            magic.indices.all { i -> this[i] == magic[i] }
        }
    }

    private fun ByteArray.bytecodeVersionLabel(): String? {
        if (!isLuaBytecode()) return null
        return LUA_BYTECODE_VERSIONS[this[4]]
    }

    fun startScriptFile(scriptPath: String): Long {
        val cleanPath = scriptPath.trim()
        if (cleanPath.isEmpty()) {
            Session.toast("请先选择或输入脚本路径")
            return 0L
        }
        if (LuaNetworkScriptLoader.isHttpUrl(cleanPath)) {
            return startNetworkScript(cleanPath)
        }

        val file = File(cleanPath)
        if (!file.exists() || !file.isFile) {
            Session.toast("脚本文件不存在：${file.name}")
            return 0L
        }
        val ctx = Session.appContextForLua()
        if (!NativeMemBridge.ensureLoaded(ctx)) {
            val err = "脚本引擎未加载：${NativeMemBridge.loadError.ifBlank { "核心组件不可用" }}"
            Session.toast(err)
            return 0L
        }

        val fileName = file.name
        return launchWorker(scriptPath = file.absolutePath, displayName = fileName) { luaHandle ->
            val source = try {
                file.readBytes()
            } catch (e: Exception) {
                val detail = e.message?.takeIf { it.isNotBlank() } ?: e.javaClass.simpleName
                return@launchWorker JSONObject().apply {
                    put("ok", false)
                    put("error", "无法读取脚本文件：${file.name}。请检查文件路径、.lua 后缀和所有文件访问权限。\n$detail")
                }.toString()
            }
            val prelude = luaPrelude(ctx)
            if (source.isLuaBytecode()) {
                val ver = source.bytecodeVersionLabel()
                appendLog("↑ 检测到 Lua ${ver ?: "bytecode"} 字节码脚本，跳过 prelude 注入直接执行")
                NativeMemBridge.nativeLuaRunBytes(luaHandle, source, file.absolutePath)
            } else {
                val marker = legacyMarkerPrefix(source)
                val merged = if (prelude.isEmpty()) marker.toByteArray(Charsets.UTF_8) + source
                else marker.toByteArray(Charsets.UTF_8) + prelude.toByteArray(Charsets.UTF_8) +
                    "\n".toByteArray(Charsets.UTF_8) + source
                NativeMemBridge.nativeLuaRunBytes(luaHandle, merged, file.absolutePath)
            }
        }
    }

    private fun startNetworkScript(rawUrl: String): Long {
        val url = try {
            LuaNetworkScriptLoader.parse(rawUrl)
        } catch (e: Exception) {
            Session.toast(e.message ?: "网络脚本地址无效")
            return 0L
        }
        val ctx = Session.appContextForLua()
        if (!NativeMemBridge.ensureLoaded(ctx)) {
            val err = "脚本引擎未加载：${NativeMemBridge.loadError.ifBlank { "核心组件不可用" }}"
            Session.toast(err)
            return 0L
        }

        val displayName = LuaNetworkScriptLoader.displayName(url)
        return launchWorker(scriptPath = rawUrl, displayName = displayName) { luaHandle ->
            appendLog("↓ 正在下载网络脚本: $rawUrl")
            val source = try {
                LuaNetworkScriptLoader.download(
                    url = url,
                    rawUrl = rawUrl,
                    requestConsent = ::requestNetworkConsentSync,
                    isCancelled = ::isCancelled
                )
            } catch (e: Exception) {
                if (isCancelled()) throw e
                val detail = e.message?.takeIf { it.isNotBlank() } ?: e.javaClass.simpleName
                val message = if (detail.startsWith("网络脚本") || detail.startsWith("用户已")) {
                    detail
                } else {
                    "网络脚本下载失败：$detail"
                }
                return@launchWorker JSONObject().apply {
                    put("ok", false)
                    put("error", message)
                }.toString()
            }
            NativeMemBridge.nativeLuaRunString(
                luaHandle, legacyMarkerPrefix(source) + luaPrelude(ctx) + "\n" + source, rawUrl
            )
        }
    }

    /** 执行内存中的明文 Lua 源码，同样创建独立会话。 */
    fun runScriptSource(source: String, chunkName: String = "inline.lua"): Boolean =
        startScriptSource(source, chunkName) > 0L

    fun startScriptSource(source: String, chunkName: String = "inline.lua"): Long {
        if (source.isBlank()) return 0L
        val ctx = Session.appContextForLua()
        if (!NativeMemBridge.ensureLoaded(ctx)) {
            Session.toast("脚本引擎未加载")
            return 0L
        }
        return launchWorker(scriptPath = chunkName, displayName = chunkName) { luaHandle ->
            NativeMemBridge.nativeLuaRunString(
                luaHandle, legacyMarkerPrefix(source) + luaPrelude(ctx) + "\n" + source, chunkName
            )
        }
    }

    private fun launchWorker(
        scriptPath: String,
        displayName: String,
        runner: (Long) -> String
    ): Long {
        val runtime = SessionRuntime(sessionIdGen.getAndIncrement())
        runtime.initialRegions = Session.ui.value.selectedRegions
        runtime.initialPaused = Session.ui.value.processPaused
        runtime.startedAtMs = System.currentTimeMillis()
        runtime.state = LuaScriptState(
            sessionId = runtime.sessionId,
            running = true,
            scriptPath = scriptPath,
            scriptName = displayName
        )

        synchronized(registryLock) {
            if (runtimes.values.count { it.state.running } >= MAX_RUNNING_SESSIONS) {
                Session.toast("最多同时运行 $MAX_RUNNING_SESSIONS 个脚本，请先停止一个会话")
                return 0L
            }
            activeSessionId = runtime.sessionId
            runtimes[runtime.sessionId] = runtime
            trimRuntimesLocked()
            publishLocked()
        }
        appendLog(runtime, "▶ 开始运行脚本: $displayName")

        val thread = Thread({
            threadRuntime.set(runtime)
            var luaHandle = 0L
            var outcome = LuaScriptSessionStatus.FAILED
            try {
                val ctx = Session.appContextForLua()
                val engineHandle = NativeMemBridge.currentHandle()
                val propsJson = buildRuntimePropsJson(ctx)
                val callback = JniBridgeCallback(runtime)
                luaHandle = NativeMemBridge.nativeLuaCreate(engineHandle, callback, propsJson)
                if (luaHandle == 0L) {
                    val err = "初始化脚本引擎失败"
                    appendLog(runtime, "[Error] $err")
                    updateRuntime(runtime) { it.copy(lastError = err) }
                    Session.toast(err)
                    return@Thread
                }
                synchronized(runtime.nativeSessionLock) {
                    runtime.activeLuaHandle = luaHandle
                    if (runtime.cancelled.get()) {
                        runCatching { NativeMemBridge.nativeLuaCancel(luaHandle) }
                    }
                }

                val resultJson = runner(luaHandle)
                outcome = handleRunResult(runtime, displayName, resultJson)
            } catch (t: Throwable) {
                if (runtime.cancelled.get()) {
                    outcome = LuaScriptSessionStatus.CANCELLED
                    appendLog(runtime, "■ 脚本已中止: $displayName")
                    Session.toast("脚本已停止：$displayName")
                } else {
                    outcome = LuaScriptSessionStatus.FAILED
                    val msg = t.message ?: t.javaClass.simpleName
                    appendLog(runtime, "[Exception] $msg")
                    updateRuntime(runtime) { it.copy(lastError = msg) }
                    Session.toast("脚本异常：$msg")
                }
            } finally {
                runCatching { runtime.apiHandler.close() }
                val handle = luaHandle
                synchronized(runtime.nativeSessionLock) {
                    runtime.activeLuaHandle = 0L
                    if (handle != 0L) runCatching { NativeMemBridge.nativeLuaDestroy(handle) }
                }
                cancelPendingDialogInternal(runtime)
                runtime.uiEventQueue.clear()
                setActiveUiPanel(runtime, null)
                FloatingIconService.removeLuaPanel(runtime.sessionId)

                val shouldRestore = synchronized(registryLock) {
                    runtimes.values.none { it !== runtime && it.state.running }
                }
                if (!runtime.skipRestoreState.get() && shouldRestore) {
                    runCatching {
                        Session.setSelectedRegionsFromMcp(runtime.initialRegions)
                        val nowPaused = Session.ui.value.processPaused
                        if (nowPaused != runtime.initialPaused && Session.engineForMcp().attachedOk) {
                            Session.controlProcessFromMcp(if (runtime.initialPaused) "pause" else "resume")
                        }
                    }
                }

                synchronized(registryLock) {
                    runtime.completedStatus = outcome
                    runtime.endedAtMs = System.currentTimeMillis()
                    runtime.state = runtime.state.copy(
                        running = false,
                        uiButtonVisible = false,
                        activeDialog = null,
                        pendingDialogAvailable = false,
                        activeUiPanel = null
                    )
                    if (activeSessionId == runtime.sessionId) {
                        runtimes.values.lastOrNull { it !== runtime && it.state.running }?.let {
                            activeSessionId = it.sessionId
                        }
                    }
                    trimRuntimesLocked()
                    publishLocked()
                }
                runtime.workerThread = null
                threadRuntime.remove()
            }
        }, "GGLwb-LuaWorker-${runtime.sessionId}")
        thread.isDaemon = true
        runtime.workerThread = thread
        thread.start()
        return runtime.sessionId
    }

    private fun handleRunResult(
        runtime: SessionRuntime,
        displayName: String,
        resultJson: String
    ): LuaScriptSessionStatus {
        val obj = runCatching { JSONObject(resultJson) }.getOrNull()
        val ok = obj?.optBoolean("ok", false) ?: false
        val wasCancelled = obj?.optBoolean("cancelled", false) ?: runtime.cancelled.get()
        val exited = obj?.optBoolean("exited", false) ?: false
        val err = obj?.optString("error", "").orEmpty()

        return when {
            wasCancelled -> {
                appendLog(runtime, "■ 脚本已中止: $displayName")
                Session.toast("脚本已停止：$displayName")
                LuaScriptSessionStatus.CANCELLED
            }
            ok && exited -> {
                appendLog(runtime, "✓ 脚本正常退出: $displayName")
                LuaScriptSessionStatus.SUCCEEDED
            }
            ok -> {
                appendLog(runtime, "✓ 脚本执行完成: $displayName")
                LuaScriptSessionStatus.SUCCEEDED
            }
            err.contains("__GG_EXIT__") -> {
                // gg.exit()/app.exit() 主动退出：不算脚本错误
                appendLog(runtime, "✓ 脚本已退出: $displayName")
                LuaScriptSessionStatus.SUCCEEDED
            }
            else -> {
                val cleanErr = err.ifBlank { "未知脚本错误" }
                appendLog(runtime, "✗ 脚本错误: $cleanErr")
                updateRuntime(runtime) { it.copy(lastError = cleanErr) }
                Session.toast("脚本错误：$cleanErr")
                LuaScriptSessionStatus.FAILED
            }
        }
    }

    /** 停止当前选中的脚本，不影响其他会话。 */
    fun stopScript() {
        currentRuntime()?.let { stopRuntime(it) }
    }

    fun stopScript(sessionId: Long) {
        synchronized(registryLock) { runtimes[sessionId] }?.let { stopRuntime(it) }
    }

    fun stopAllScripts() {
        val snapshot = synchronized(registryLock) { runtimes.values.filter { it.state.running } }
        snapshot.forEach { stopRuntime(it) }
    }

    private fun stopRuntime(runtime: SessionRuntime) {
        if (!runtime.state.running) return
        runtime.cancelled.set(true)
        synchronized(runtime.nativeSessionLock) {
            val handle = runtime.activeLuaHandle
            if (handle != 0L && NativeMemBridge.isLoaded) {
                runCatching { NativeMemBridge.nativeLuaCancel(handle) }
            }
        }
        val onlyRunning = synchronized(registryLock) {
            runtimes.values.count { it.state.running } == 1
        }
        if (onlyRunning) runCatching { Session.engineForMcp().cancelScan() }
        runCatching { runtime.apiHandler.close() }
        cancelPendingDialogInternal(runtime)
        runtime.uiPanelFlow.value = null
        FloatingIconService.removeLuaPanel(runtime.sessionId)
        runtime.uiEventQueue.offer(LuaUiEvent(type = "closed"))
        updateRuntime(runtime) {
            it.copy(activeDialog = null, pendingDialogAvailable = false, activeUiPanel = null, uiButtonVisible = false)
        }
        runtime.workerThread?.interrupt()
    }

    // ========================================================================
    // 弹窗同步桥接：隐藏不等于取消，原工作线程和请求保持不变
    // ========================================================================

    internal fun requestDialogSync(build: (Long) -> LuaDialogRequest): Any? {
        val runtime = currentRuntime() ?: return null
        if (runtime.cancelled.get()) return null
        val id = requestIdGen.getAndIncrement()
        val request = build(id)
        val latch = CountDownLatch(1)
        synchronized(runtime.dialogLock) {
            runtime.pendingDialogId = id
            runtime.pendingDialogResult = null
            runtime.pendingDialogRequest = request
            runtime.pendingDialogLatch = latch
        }
        activateSession(runtime.sessionId)
        if (!Session.ui.value.panelVisible) Session.setPanelVisible(true)
        updateRuntime(runtime) {
            it.copy(activeDialog = request, pendingDialogAvailable = false)
        }

        while (!runtime.cancelled.get()) {
            try {
                if (latch.await(100, TimeUnit.MILLISECONDS)) break
            } catch (_: InterruptedException) {
                if (runtime.cancelled.get()) break
            }
        }
        val result = synchronized(runtime.dialogLock) {
            val value = if (runtime.pendingDialogId == id) runtime.pendingDialogResult else null
            if (runtime.pendingDialogId == id) {
                runtime.pendingDialogLatch = null
                runtime.pendingDialogResult = null
                runtime.pendingDialogRequest = null
                runtime.dialogDrafts.remove(id)
            }
            value
        }
        updateRuntime(runtime) { cur ->
            if (cur.activeDialog?.requestId == id) {
                cur.copy(activeDialog = null, pendingDialogAvailable = false)
            } else {
                cur.copy(pendingDialogAvailable = false)
            }
        }
        return if (runtime.cancelled.get()) null else result
    }

    fun submitDialogResult(requestId: Long, result: Any?) {
        val runtime = runtimeForRequest(requestId) ?: return
        synchronized(runtime.dialogLock) {
            if (runtime.pendingDialogId == requestId) {
                runtime.pendingDialogResult = result
                runtime.pendingDialogRequest = null
                runtime.dialogDrafts.remove(requestId)
                runtime.pendingDialogLatch?.countDown()
            }
        }
        updateRuntime(runtime) { cur ->
            if (cur.activeDialog?.requestId == requestId) {
                cur.copy(activeDialog = null, pendingDialogAvailable = false)
            } else cur
        }
    }

    /** 点击空白、返回键或取消按钮只隐藏菜单，脚本仍在原请求处等待。 */
    fun hideDialog(requestId: Long) {
        val runtime = runtimeForRequest(requestId) ?: return
        updateRuntime(runtime) { cur ->
            if (cur.activeDialog?.requestId == requestId) {
                cur.copy(activeDialog = null, pendingDialogAvailable = true)
            } else cur
        }
    }

    fun reopenPendingDialog() {
        val runtime = currentRuntime() ?: return
        val request = synchronized(runtime.dialogLock) {
            runtime.pendingDialogRequest.takeIf { runtime.pendingDialogLatch != null }
        } ?: return
        if (!runtime.state.running) return
        if (!Session.ui.value.panelVisible) Session.setPanelVisible(true)
        updateRuntime(runtime) { it.copy(activeDialog = request, pendingDialogAvailable = false) }
    }

    fun dialogDraft(requestId: Long): Any? {
        val runtime = runtimeForRequest(requestId) ?: return null
        return synchronized(runtime.dialogLock) { runtime.dialogDrafts[requestId] }
    }

    fun saveDialogDraft(requestId: Long, draft: Any?) {
        val runtime = runtimeForRequest(requestId) ?: return
        synchronized(runtime.dialogLock) {
            if (runtime.pendingDialogId == requestId) runtime.dialogDrafts[requestId] = draft
        }
    }

    private fun cancelPendingDialogInternal(runtime: SessionRuntime) {
        synchronized(runtime.dialogLock) {
            runtime.pendingDialogResult = null
            runtime.pendingDialogRequest = null
            runtime.dialogDrafts.clear()
            runtime.pendingDialogLatch?.countDown()
            runtime.pendingDialogLatch = null
        }
    }

    internal fun requestNetworkConsentSync(host: String, url: String): Boolean {
        val runtime = currentRuntime() ?: return false
        runtime.networkConsentDecision?.let { return it }
        val result = requestDialogSync { id ->
            LuaDialogRequest.NetworkConsent(requestId = id, host = host, url = url)
        }
        val allowed = (result as? Boolean) == true
        runtime.networkConsentDecision = allowed
        return allowed
    }

    // ========================================================================
    // 声明式 UI 状态与事件队列
    // ========================================================================

    private fun setActiveUiPanel(runtime: SessionRuntime, panel: LuaUiPanelState?) {
        runtime.uiPanelFlow.value = panel
        updateRuntime(runtime) { it.copy(activeUiPanel = panel) }
    }

    internal fun uiPanelState(sessionId: Long): StateFlow<LuaUiPanelState?>? =
        runtimeForSession(sessionId)?.uiPanelFlow

    internal fun floatingPanel(sessionId: Long): LuaUiPanelState? =
        runtimeForSession(sessionId)?.state?.activeUiPanel?.takeIf { it.mode == "floating" }

    internal fun floatingSessionIds(): List<Long> = synchronized(registryLock) {
        runtimes.values.mapNotNull { runtime ->
            runtime.sessionId.takeIf { runtime.state.activeUiPanel?.mode == "floating" }
        }
    }

    internal fun showUiPanel(sessionId: Long, panel: LuaUiPanelState): Boolean {
        val runtime = runtimeForSession(sessionId) ?: return false
        if (runtime.cancelled.get()) return false

        if (panel.mode == "floating") {
            val ctx = Session.appContextForLua() ?: return false
            if (!OverlayManager.canDraw(ctx)) {
                val message = "脚本悬浮窗需要悬浮窗权限"
                AppLog.add("overlay", "[$sessionId] $message")
                Session.toast(message)
                return false
            }
            runtime.uiEventQueue.clear()
            setActiveUiPanel(runtime, panel)
            if (!FloatingIconService.showLuaPanel(ctx, sessionId)) {
                setActiveUiPanel(runtime, null)
                return false
            }
            return true
        }

        runtime.uiEventQueue.clear()
        activateSession(sessionId)
        if (!Session.ui.value.panelVisible) Session.setPanelVisible(true)
        setActiveUiPanel(runtime, panel)
        return true
    }

    internal fun updateUiPanelReplace(sessionId: Long, root: LuaUiNode): Boolean {
        val runtime = runtimeForSession(sessionId) ?: return false
        val current = runtime.state.activeUiPanel ?: return false
        setActiveUiPanel(runtime, current.copy(root = root))
        return true
    }

    internal fun updateUiPanelPatch(sessionId: Long, targetId: String, patch: JSONObject): Boolean {
        val runtime = runtimeForSession(sessionId) ?: return false
        val current = runtime.state.activeUiPanel ?: return false
        val patchedRoot = LuaUiProtocol.patchNode(current.root, targetId, patch)
        setActiveUiPanel(runtime, current.copy(root = patchedRoot))
        return true
    }

    fun updateFunctionChecked(sessionId: Long, functionId: String, checked: Boolean) {
        val runtime = runtimeForSession(sessionId) ?: return
        val current = runtime.state.activeUiPanel ?: return
        if (current.kind != "functionpanel") return
        var found = false
        val functions = current.functions.map { item ->
            if (item.id == functionId) {
                found = true
                item.copy(checked = checked)
            } else {
                item
            }
        }
        if (found) setActiveUiPanel(runtime, current.copy(functions = functions))
    }

    fun closeUiPanel(sessionId: Long, fromUser: Boolean = true) {
        val runtime = runtimeForSession(sessionId) ?: return
        val current = runtime.state.activeUiPanel
        setActiveUiPanel(runtime, null)
        if (current?.mode == "floating") FloatingIconService.removeLuaPanel(sessionId)
        if (fromUser && current != null) runtime.uiEventQueue.offer(LuaUiEvent(type = "closed"))
    }

    fun dispatchUiCallback(sessionId: Long, callbackId: String, payload: Any? = null) {
        if (callbackId.isBlank()) return
        val runtime = runtimeForSession(sessionId) ?: return
        runtime.uiEventQueue.offer(
            LuaUiEvent(
                type = "event",
                callbackId = callbackId,
                payloadJson = LuaUiProtocol.encodePayload(payload)
            )
        )
    }

    internal fun pollUiEventSync(sessionId: Long, timeoutMs: Long): LuaUiEvent? {
        val runtime = runtimeForSession(sessionId) ?: return LuaUiEvent(type = "closed")
        if (runtime.cancelled.get()) return LuaUiEvent(type = "closed")
        if (runtime.state.activeUiPanel == null && runtime.uiEventQueue.isEmpty()) {
            return LuaUiEvent(type = "closed")
        }
        return try {
            if (timeoutMs <= 0L) runtime.uiEventQueue.poll()
            else runtime.uiEventQueue.poll(timeoutMs.coerceIn(1L, 250L), TimeUnit.MILLISECONDS)
        } catch (_: InterruptedException) {
            if (runtime.cancelled.get()) LuaUiEvent(type = "closed") else null
        }
    }

    /** RLGG/Java overlays do not use activeUiPanel, but share the same per-session callback queue. */
    internal fun pollRlggEventSync(sessionId: Long, timeoutMs: Long): LuaUiEvent? {
        val runtime = runtimeForSession(sessionId) ?: return LuaUiEvent(type = "closed")
        if (runtime.cancelled.get()) return LuaUiEvent(type = "closed")
        return try {
            if (timeoutMs <= 0L) runtime.uiEventQueue.poll()
            else runtime.uiEventQueue.poll(timeoutMs.coerceIn(1L, 250L), TimeUnit.MILLISECONDS)
        } catch (_: InterruptedException) {
            if (runtime.cancelled.get()) LuaUiEvent(type = "closed") else null
        }
    }

    private fun buildRuntimePropsJson(ctx: Context?): String {
        val filesDir = ctx?.filesDir?.absolutePath ?: "/data/local/tmp"
        val cacheDir = ctx?.cacheDir?.absolutePath ?: "/data/local/tmp"
        val extFilesDir = ctx?.getExternalFilesDir(null)?.absolutePath ?: "/sdcard/GGLwb"
        val extCacheDir = ctx?.externalCacheDir?.absolutePath ?: "/sdcard/GGLwb/cache"
        val extStorage = runCatching { Environment.getExternalStorageDirectory().absolutePath }.getOrDefault("/sdcard")
        val pluginDir = ctx?.let { LuaPluginBridge.luaPluginDir(it).absolutePath }.orEmpty()

        return JSONObject().apply {
            put("androidSdkInt", Build.VERSION.SDK_INT.toString())
            put("packageName", ctx?.packageName ?: "com.littlecodesauce.gglwb")
            put("version", GgLuaApiHandler.COMPAT_GG_VERSION)
            put("versionInt", GgLuaApiHandler.COMPAT_GG_VERSION_INT)
            put("build", GgLuaApiHandler.COMPAT_GG_BUILD)
            put("filesDir", filesDir)
            put("cacheDir", cacheDir)
            put("extFilesDir", extFilesDir)
            put("extCacheDir", extCacheDir)
            put("extStorage", extStorage)
            put("pluginDir", pluginDir)
        }.toString()
    }

    internal class JniBridgeCallback(private val runtime: SessionRuntime) {
        @Suppress("unused")
        fun onHostCall(method: String, argsJson: String): String {
            val previous = threadRuntime.get()
            threadRuntime.set(runtime)
            try {
                if (runtime.cancelled.get()) {
                    return "{\"ok\":false,\"cancelled\":true,\"error\":\"cancelled\"}"
                }
                return try {
                    runtime.apiHandler.dispatch(method, argsJson)
                } catch (t: Throwable) {
                    AppLog.e(TAG, "Host call '$method' failed", t)
                    JSONObject().apply {
                        put("ok", false)
                        put("error", t.message ?: t.javaClass.simpleName)
                        put("raise", false)
                    }.toString()
                }
            } finally {
                if (previous == null) threadRuntime.remove() else threadRuntime.set(previous)
            }
        }

        @Suppress("unused")
        fun onPrint(line: String) {
            appendLog(runtime, line)
        }
    }
}
