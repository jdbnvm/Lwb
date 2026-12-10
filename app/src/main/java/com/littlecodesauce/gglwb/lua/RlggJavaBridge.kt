package com.littlecodesauce.gglwb.lua

import android.annotation.SuppressLint
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.util.Base64
import android.view.MotionEvent
import android.view.View
import android.webkit.JavascriptInterface
import android.webkit.WebView
import android.webkit.WebViewClient
import com.littlecodesauce.gglwb.core.Session
import org.json.JSONArray
import org.json.JSONException
import org.json.JSONObject
import org.json.JSONTokener
import java.lang.reflect.InvocationTargetException
import java.lang.reflect.Proxy
import java.nio.charset.StandardCharsets
import java.util.Collections
import java.util.IdentityHashMap
import java.util.concurrent.ConcurrentHashMap
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicBoolean
import java.util.concurrent.atomic.AtomicLong
import java.util.concurrent.atomic.AtomicReference

internal class RlggJavaBridge(internal val sessionId: Long) {
    private val handleSequence = AtomicLong(1L)
    private val objects = ConcurrentHashMap<Long, Any>()
    private val closed = AtomicBoolean(false)
    private val webViews = Collections.synchronizedSet(
        Collections.newSetFromMap(IdentityHashMap<WebView, Boolean>())
    )
    private val mainHandler = Handler(Looper.getMainLooper())
    private val windows = RlggWindowManager(this)
    private val layouts = RlggLayoutInflater(this)

    fun dispatch(method: String, args: JSONArray): String = try {
        ensureOpen()
        val result = when (method) {
            "java.context" -> requireContext()
            "java.bindClass" -> bindClass(args.optString(0))
            "java.newInstance" -> {
                val type = bindClass(args.optString(0))
                construct(type, decodeArguments(args, 1))
            }
            "java.new" -> {
                val type = decode(args.opt(0)) as? Class<*>
                    ?: throw IllegalArgumentException("luajava.new expects a Java Class")
                construct(type, decodeArguments(args, 1))
            }
            "java.construct" -> {
                val target = objectAt(objectHandle(args.opt(0)))
                val type = target as? Class<*> ?: throw IllegalArgumentException("Java object is not a Class")
                construct(type, decodeArguments(args, 1))
            }
            "java.resolve" -> resolve(objectHandle(args.opt(0)), args.optString(1))
            "java.invoke" -> invoke(objectHandle(args.opt(0)), args.optString(1), decodeArguments(args, 2))
            "java.setField" -> setField(objectHandle(args.opt(0)), args.optString(1), decode(args.opt(2)))
            "java.toString" -> objectAt(objectHandle(args.opt(0))).toString()
            "java.astable" -> astable(decode(args.opt(0)))
            "java.numberToJava" -> numberToJava(args.optInt(0), args.optDouble(1))
            "java.loadlayout" -> layouts.inflate(
                decode(args.opt(0)),
                decode(args.opt(1)),
                decode(args.opt(2)) as? android.view.ViewGroup
            )
            "java.webView" -> createWebView(args.optString(0))
            "java.pollEvent" -> pollEvent(args.optLong(0, 0L))
            "java.postRunnable" -> {
                val runnable = decode(args.opt(0)) as? Runnable
                    ?: throw IllegalArgumentException("wm.post expects a Lua function or Java Runnable")
                mainHandler.post(runnable)
            }
            "rlgg.jsonEncode" -> jsonEncode(decode(args.opt(0)))
            "rlgg.jsonDecode" -> jsonDecode(args.optString(0))
            "rlgg.base64Encode" -> Base64.encodeToString(
                args.optString(0).toByteArray(StandardCharsets.UTF_8), Base64.NO_WRAP
            )
            "rlgg.base64Decode" -> String(
                Base64.decode(args.optString(0), Base64.DEFAULT), StandardCharsets.UTF_8
            )
            "rlgg.fileExists" -> java.io.File(args.optString(0)).exists()
            "rlgg.fileLength" -> java.io.File(args.optString(0)).length()
            "rlgg.fileRead" -> java.io.File(args.optString(0))
                .takeIf { it.isFile && it.canRead() }?.readText()
            "rlgg.fileWrite" -> {
                val file = java.io.File(args.optString(0))
                file.parentFile?.mkdirs()
                file.writeText(args.optString(1))
                true
            }
            "rlgg.fileMkdir" -> java.io.File(args.optString(0)).let {
                it.isDirectory || it.mkdirs()
            }
            "rlgg.httpGet" -> httpGet(args.optString(0))
            "rlgg.httpDownload" -> httpDownload(args.optString(0), args.optString(1))
            "rlgg.unzip" -> unzip(args.optString(0), args.optString(1))
            else -> {
                if (method.startsWith("rlgg.wm")) windows.dispatch(method.removePrefix("rlgg.wm"), args)
                else throw IllegalArgumentException("Unsupported RLGG host method: $method")
            }
        }
        success(toJsonValue(result))
    } catch (t: Throwable) {
        val cause = unwrap(t)
        failure("$method: ${cause.message ?: cause.javaClass.simpleName}")
    }

    fun close() {
        if (!closed.compareAndSet(false, true)) return
        runCatching { windows.close() }
        val snapshot = synchronized(webViews) { webViews.toList() }
        if (snapshot.isNotEmpty()) {
            runCatching {
                onMain {
                    snapshot.forEach { view -> runCatching { view.destroy() } }
                    webViews.clear()
                }
            }
        }
        objects.values.forEach { value -> if (value is MotionEvent) runCatching { value.recycle() } }
        objects.clear()
    }

    internal fun requireContext(): Context = Session.appContextForLua()?.applicationContext
        ?: throw IllegalStateException("Application Context is unavailable")

    internal fun bindClass(name: String): Class<*> =
        RlggReflection.bindClass(name, requireContext().classLoader)

    internal fun decode(raw: Any?): Any? = when (raw) {
        null, JSONObject.NULL -> null
        is JSONArray -> List(raw.length()) { decode(raw.opt(it)) }
        is JSONObject -> {
            if (raw.has("__rlggObject")) {
                objectAt(raw.optLong("__rlggObject"))
            } else if (raw.has("__rlggCallback")) {
                RlggLuaCallback(raw.optString("__rlggCallback"))
            } else if (raw.has("__lua_entries")) {
                val entries = LinkedHashMap<Any, Any?>()
                val array = raw.optJSONArray("__lua_entries") ?: JSONArray()
                for (index in 0 until array.length()) {
                    val entry = array.optJSONArray(index) ?: continue
                    val key: Any = when (entry.optString(0)) {
                        "i" -> entry.optLong(1)
                        "s" -> entry.optString(1)
                        else -> continue
                    }
                    entries[key] = decode(entry.opt(2))
                }
                entries
            } else {
                val values = LinkedHashMap<String, Any?>()
                val keys = raw.keys()
                while (keys.hasNext()) {
                    val key = keys.next()
                    values[key] = decode(raw.opt(key))
                }
                values
            }
        }
        else -> raw
    }

    internal fun toJsonValue(value: Any?): Any? = when (value) {
        null -> JSONObject.NULL
        JSONObject.NULL -> JSONObject.NULL
        is String, is Boolean, is Number, is JSONObject, is JSONArray -> value
        is Char -> value.toString()
        is RlggLuaCallback -> JSONObject().put("__rlggCallback", value.id)
        else -> {
            val stored = if (value is MotionEvent) MotionEvent.obtain(value) else value
            val handle = register(stored)
            val isClass = stored is Class<*>
            val type = if (isClass) stored as Class<*> else stored.javaClass
            JSONObject()
                .put("__rlggObject", handle)
                .put("className", type.name)
                .put("kind", if (isClass) "class" else "object")
        }
    }

    internal fun enqueueCallback(callbackId: String, arguments: Array<out Any?>) {
        if (closed.get() || callbackId.isBlank()) return
        val jsonArgs = JSONArray()
        arguments.forEach { jsonArgs.put(toJsonValue(it)) }
        val payload = JSONObject()
            .put("__rlggJava", true)
            .put("n", arguments.size)
            .put("args", jsonArgs)
        LuaScriptEngine.dispatchUiCallback(sessionId, callbackId, payload)
    }

    internal fun callbackProxy(callback: RlggLuaCallback, interfaceType: Class<*>): Any {
        require(interfaceType.isInterface) { "${interfaceType.name} is not a Java interface" }
        val loader = interfaceType.classLoader ?: javaClass.classLoader
        return Proxy.newProxyInstance(loader, arrayOf(interfaceType)) { proxy, method, args ->
            when {
                method.name == "toString" && method.parameterTypes.isEmpty() ->
                    "RLGG Lua callback ${callback.id}"
                method.name == "hashCode" && method.parameterTypes.isEmpty() ->
                    System.identityHashCode(proxy)
                method.name == "equals" && method.parameterTypes.size == 1 ->
                    proxy === args?.get(0)
                else -> {
                    enqueueCallback(callback.id, args ?: emptyArray())
                    when {
                        method.returnType == Void.TYPE -> null
                        method.name == "onTouch" && method.returnType == java.lang.Boolean.TYPE -> true
                        method.returnType == java.lang.Boolean.TYPE -> false
                        method.returnType == java.lang.Byte.TYPE -> 0.toByte()
                        method.returnType == java.lang.Short.TYPE -> 0.toShort()
                        method.returnType == java.lang.Integer.TYPE -> 0
                        method.returnType == java.lang.Long.TYPE -> 0L
                        method.returnType == java.lang.Float.TYPE -> 0f
                        method.returnType == java.lang.Double.TYPE -> 0.0
                        method.returnType == Character.TYPE -> '\u0000'
                        else -> null
                    }
                }
            }
        }
    }

    internal fun <T> onMain(block: () -> T): T {
        if (Looper.myLooper() == Looper.getMainLooper()) return block()
        val latch = CountDownLatch(1)
        val value = AtomicReference<Any?>()
        val error = AtomicReference<Throwable?>()
        if (!mainHandler.post {
                try {
                    value.set(block())
                } catch (t: Throwable) {
                    error.set(t)
                } finally {
                    latch.countDown()
                }
            }
        ) {
            throw IllegalStateException("Android main Handler rejected the operation")
        }
        val deadline = System.nanoTime() + TimeUnit.SECONDS.toNanos(15)
        while (System.nanoTime() < deadline) {
            try {
                if (latch.await(100, TimeUnit.MILLISECONDS)) {
                    error.get()?.let { throw it }
                    @Suppress("UNCHECKED_CAST")
                    return value.get() as T
                }
            } catch (e: InterruptedException) {
                Thread.currentThread().interrupt()
                throw IllegalStateException("Interrupted while waiting for Android main thread", e)
            }
            if (LuaScriptEngine.isCancelled()) throw IllegalStateException("Script cancelled")
        }
        throw IllegalStateException("Android main thread operation timed out")
    }

    private fun construct(type: Class<*>, args: List<Any?>): Any {
        val operation = {
            val constructor = RlggReflection.constructors(type, args)
            val converted = RlggReflection.arguments(constructor, args, ::callbackProxy)
            try {
                constructor.newInstance(*converted)
            } catch (e: InvocationTargetException) {
                throw e.targetException
            }
        }
        return if (View::class.java.isAssignableFrom(type)) onMain(operation) else operation()
    }

    private fun resolve(handle: Long, name: String): JSONObject {
        val target = objectAt(handle)
        val type = targetType(target)
        try {
            val field = RlggReflection.field(type, name)
            val read = {
                val receiver = if (java.lang.reflect.Modifier.isStatic(field.modifiers)) null else target
                toJsonValue(field.get(receiver))
            }
            val value = if (target is View) onMain(read) else read()
            return JSONObject().put("kind", "field").put("value", value)
        } catch (_: NoSuchFieldException) {
            // A method with the same name is resolved below.
        }
        val static = target is Class<*>
        val hasMethod = RlggReflection.hasMethod(type, name, static) ||
            (!static && RlggReflection.hasMethod(type, name, true)) ||
            (static && RlggReflection.hasMethod(Class::class.java, name, false))
        if (hasMethod) return JSONObject().put("kind", "method")
        throw NoSuchMethodException("Java member ${type.name}.$name not found")
    }

    private fun invoke(handle: Long, name: String, args: List<Any?>): Any? {
        val target = objectAt(handle)
        val type = targetType(target)
        if (target is WebView && name == "loadData" && args.size == 3) {
            val html = args[0] as? String ?: throw IllegalArgumentException("WebView HTML must be a string")
            val mimeType = args[1] as? String ?: "text/html"
            val encoding = args[2] as? String ?: "UTF-8"
            // RLGG pages commonly contain literal '%' and '#', which loadData treats as URL syntax.
            return onMain { target.loadDataWithBaseURL(null, html, mimeType, encoding, null) }
        }
        val static = target is Class<*>
        val operation = {
            val method = try {
                RlggReflection.method(type, name, static, args)
            } catch (e: NoSuchMethodException) {
                when {
                    static -> RlggReflection.method(Class::class.java, name, false, args)
                    else -> RlggReflection.method(type, name, true, args)
                }
            }
            val receiver = if (java.lang.reflect.Modifier.isStatic(method.modifiers)) null else target
            val converted = RlggReflection.arguments(method, args, ::callbackProxy)
            try {
                method.invoke(receiver, *converted)
            } catch (e: InvocationTargetException) {
                throw e.targetException
            }
        }
        return if (needsMain(target, type, args)) onMain(operation) else operation()
    }

    private fun setField(handle: Long, name: String, value: Any?): Any? {
        val target = objectAt(handle)
        val field = RlggReflection.field(targetType(target), name)
        val write = {
            val receiver = if (java.lang.reflect.Modifier.isStatic(field.modifiers)) null else target
            val converted = RlggReflection.argument(value, field.type, ::callbackProxy)
            field.set(receiver, converted)
            null
        }
        return if (target is View) onMain(write) else write()
    }

    private fun astable(value: Any?): JSONArray {
        val array = JSONArray()
        when (value) {
            null -> throw IllegalArgumentException("luajava.astable expects a Java array or Iterable")
            is Iterable<*> -> value.forEach { array.put(toJsonValue(it)) }
            else -> {
                if (!value.javaClass.isArray) {
                    throw IllegalArgumentException("luajava.astable expects a Java array, got ${value.javaClass.name}")
                }
                for (index in 0 until java.lang.reflect.Array.getLength(value)) {
                    array.put(toJsonValue(java.lang.reflect.Array.get(value, index)))
                }
            }
        }
        return array
    }

    private fun openHttp(url: String): java.net.HttpURLConnection {
        require(url.startsWith("http://") || url.startsWith("https://")) {
            "Only http(s) URLs are supported: $url"
        }
        val connection = java.net.URL(url).openConnection() as java.net.HttpURLConnection
        connection.connectTimeout = 15_000
        connection.readTimeout = 30_000
        connection.instanceFollowRedirects = true
        connection.setRequestProperty(
            "User-Agent",
            "Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 ggLwb"
        )
        return connection
    }

    private fun httpGet(url: String): String {
        val connection = openHttp(url)
        try {
            val code = connection.responseCode
            val stream = if (code in 200..299) connection.inputStream else connection.errorStream
            val text = stream?.bufferedReader()?.use { it.readText() }.orEmpty()
            if (code !in 200..299) {
                throw IllegalStateException("HTTP $code ${connection.responseMessage}: ${text.take(160)}")
            }
            return text
        } finally {
            connection.disconnect()
        }
    }

    private fun httpDownload(url: String, path: String): Boolean {
        require(path.isNotBlank()) { "download target path is required" }
        val target = java.io.File(path)
        target.parentFile?.mkdirs()
        val connection = openHttp(url)
        try {
            val code = connection.responseCode
            if (code !in 200..299) throw IllegalStateException("HTTP $code ${connection.responseMessage}")
            connection.inputStream.use { input ->
                target.outputStream().use { output -> input.copyTo(output) }
            }
            return true
        } finally {
            connection.disconnect()
        }
    }

    /** 解压 zip 到目标目录，自动创建目录并防止路径穿越；返回是否至少解出一个文件 */
    private fun unzip(zipPath: String, targetDir: String): Boolean {
        val zipFile = java.io.File(zipPath)
        if (!zipFile.isFile) throw IllegalStateException("zip not found: $zipPath")
        val root = if (targetDir.isBlank()) {
            zipFile.parentFile ?: java.io.File("/sdcard")
        } else {
            java.io.File(targetDir)
        }
        root.mkdirs()
        val rootPath = root.canonicalPath + java.io.File.separator
        var extracted = false
        java.util.zip.ZipInputStream(zipFile.inputStream().buffered()).use { zip ->
            while (true) {
                val entry = zip.nextEntry ?: break
                val outFile = java.io.File(root, entry.name)
                if (!outFile.canonicalPath.startsWith(rootPath)) {
                    throw IllegalStateException("unsafe zip entry: ${entry.name}")
                }
                if (entry.isDirectory) {
                    outFile.mkdirs()
                } else {
                    outFile.parentFile?.mkdirs()
                    outFile.outputStream().buffered().use { output -> zip.copyTo(output) }
                    extracted = true
                }
                zip.closeEntry()
            }
        }
        return extracted
    }

    private fun numberToJava(type: Int, value: Double): Any = when (type) {
        0 -> value.toInt().toByte()
        1 -> value.toInt().toChar()
        2 -> value.toInt().toShort()
        3 -> value.toInt()
        4 -> value.toLong()
        5 -> value.toFloat()
        6 -> value
        else -> throw IllegalArgumentException("numberToJava type must be in 0..6")
    }

    @SuppressLint("SetJavaScriptEnabled")
    private fun createWebView(jsCallbackId: String): WebView = onMain {
        if (jsCallbackId.isBlank()) throw IllegalArgumentException("WebView Lua callback is not registered")
        val view = WebView(requireContext())
        view.settings.javaScriptEnabled = true
        view.settings.allowFileAccess = false
        view.settings.allowContentAccess = false
        val javascript = RlggJavascriptInterface(this, jsCallbackId)
        view.addJavascriptInterface(javascript, "__rlggNative")
        view.webViewClient = object : WebViewClient() {
            override fun onPageFinished(webView: WebView, url: String?) {
                installRlggJavascript(webView)
            }
        }
        webViews.add(view)
        installRlggJavascript(view)
        view
    }

    private fun installRlggJavascript(view: WebView) {
        view.evaluateJavascript(
            """
            (function() {
              if (!window.__rlggNative) return;
              window.rlgg = Object.freeze({
                call: function(name) { window.__rlggNative.call(String(name)); },
                calls: function(name, args) { window.__rlggNative.calls(String(name), JSON.stringify(args || [])); },
                load: function(code) { window.__rlggNative.load(String(code)); },
                log: function(message) { window.__rlggNative.log(String(message)); }
              });
            })();
            """.trimIndent(), null
        )
    }

    private fun pollEvent(timeoutMs: Long): Any? {
        val event = LuaScriptEngine.pollRlggEventSync(sessionId, timeoutMs) ?: return null
        val payload = try {
            JSONTokener(event.payloadJson).nextValue()
        } catch (_: JSONException) {
            event.payloadJson
        }
        return JSONObject().apply {
            put("type", event.type)
            if (event.callbackId != null) put("callbackId", event.callbackId)
            put("payload", payload ?: JSONObject.NULL)
        }
    }

    private fun jsonEncode(value: Any?): String = jsonValue(value).let {
        when (it) {
            is JSONObject, is JSONArray -> it.toString()
            JSONObject.NULL -> "null"
            is Number -> JSONObject.numberToString(it)
            is Boolean -> it.toString()
            else -> JSONObject.quote(it.toString())
        }
    }

    private fun jsonDecode(text: String): Any? = markJsonArrays(JSONTokener(text).nextValue())

    private fun markJsonArrays(value: Any?): Any? = when (value) {
        is JSONArray -> JSONObject().put(
            "__rlggJsonArray",
            JSONArray().also { output ->
                for (index in 0 until value.length()) output.put(markJsonArrays(value.opt(index)))
            }
        )
        is JSONObject -> JSONObject().also { output ->
            val keys = value.keys()
            while (keys.hasNext()) {
                val key = keys.next()
                output.put(key, markJsonArrays(value.opt(key)))
            }
        }
        else -> value ?: JSONObject.NULL
    }

    private fun jsonValue(value: Any?): Any? = when (value) {
        null -> JSONObject.NULL
        is String, is Boolean, is Number -> value
        is Char -> value.toString()
        is List<*> -> JSONArray().also { array -> value.forEach { array.put(jsonValue(it)) } }
        is Map<*, *> -> {
            if (value.keys.all { it is Number }) {
                JSONArray().also { array ->
                    value.entries.sortedBy { (it.key as Number).toDouble() }
                        .forEach { array.put(jsonValue(it.value)) }
                }
            } else {
                JSONObject().also { obj ->
                    value.forEach { (key, item) ->
                        if (key !is String) throw IllegalArgumentException("JSON object keys must be strings")
                        obj.put(key, jsonValue(item))
                    }
                }
            }
        }
        else -> throw IllegalArgumentException("Only Lua nil/boolean/number/string/table can be encoded as JSON")
    }

    private fun decodeArguments(args: JSONArray, start: Int): List<Any?> =
        List((args.length() - start).coerceAtLeast(0)) { decode(args.opt(it + start)) }

    private fun objectHandle(raw: Any?): Long = when (raw) {
        is JSONObject -> raw.optLong("__rlggObject")
        is Number -> raw.toLong()
        else -> 0L
    }

    private fun objectAt(handle: Long): Any = objects[handle]
        ?: throw IllegalArgumentException("Java object handle $handle is invalid or has been released")

    private fun targetType(target: Any): Class<*> = (target as? Class<*>) ?: target.javaClass

    private fun register(value: Any): Long {
        ensureOpen()
        objects.entries.firstOrNull { it.value === value }?.let { return it.key }
        val handle = handleSequence.getAndIncrement()
        objects[handle] = value
        return handle
    }

    private fun needsMain(target: Any, type: Class<*>, args: List<Any?>): Boolean =
        target is View || View::class.java.isAssignableFrom(type) ||
            type.name.startsWith("android.view.") || type.name.startsWith("android.widget.") ||
            type.name.startsWith("android.webkit.") || type.name.startsWith("android.animation.") ||
            args.any { it is View }

    private fun ensureOpen() {
        if (closed.get()) throw IllegalStateException("RLGG session resources have been closed")
    }

    private fun unwrap(t: Throwable): Throwable = if (t is InvocationTargetException) t.targetException else t

    private fun success(value: Any?): String = JSONObject()
        .put("ok", true).put("value", value ?: JSONObject.NULL).toString()

    private fun failure(message: String): String = JSONObject()
        .put("ok", false).put("raise", true).put("error", message).toString()
}

private class RlggJavascriptInterface(
    private val bridge: RlggJavaBridge,
    private val callbackId: String
) {
    @JavascriptInterface
    fun call(name: String) = enqueue("call", name, null, null)

    @JavascriptInterface
    fun calls(name: String, argsJson: String) = enqueue("calls", name, argsJson, null)

    @JavascriptInterface
    fun load(code: String) = enqueue("load", null, null, code)

    @JavascriptInterface
    fun log(message: String) = enqueue("log", null, null, message)

    private fun enqueue(action: String, name: String?, argsJson: String?, text: String?) {
        val event = JSONObject().put("action", action)
        if (name != null) event.put("name", name)
        if (argsJson != null) {
            val parsed = JSONTokener(argsJson).nextValue()
            val values = parsed as? JSONArray ?: JSONArray()
            event.put("args", values)
            event.put("argCount", values.length())
        }
        if (text != null) event.put(if (action == "load") "code" else "message", text)
        bridge.enqueueCallback(callbackId, arrayOf(event))
    }
}
