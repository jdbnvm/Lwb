-- ============================================================================
-- GGLwb ELGG / 第三方 GG 脚本兼容层
--
-- 目标：让大量依赖 ELGG 扩展的“原生 Lua 脚本”无需修改即可运行。
-- 说明：
--   * 宿主能力（文件、加密、HTTP、应用、Shell、触摸）全部通过
--     __ggHostCall / __rlggHostCall 调用 Kotlin 侧的 compat.* 真实实现；
--   * 纯 Lua 能完成的（字符串、表格、定时器、开关路由等）在本地实现；
--   * 兼容 Lua 5.2 / 5.3 / 5.5 语法，可被任意脚本 VM 安全加载；
--   * 已存在同名函数时不覆盖（除主动修正的 os.exit 等退出路径）。
-- ============================================================================

local _host = rawget(_G, '__ggHostCall')
if type(_host) ~= 'function' then
    _host = rawget(_G, '__rlggHostCall')
end
if type(_host) ~= 'function' then
    return
end

-- 用 do 块隔离局部变量，避免与脚本自身的 200 个 local 上限冲突
do

local _type, _pairs, _ipairs = type, pairs, ipairs
local _tostring, _tonumber = tostring, tonumber
local _pcall, _select, _error = pcall, select, error
local _unpack = table.unpack or unpack
local _loadstring = loadstring or load

local function host(method, ...)
    return _host('compat.' .. method, ...)
end

local function hostOk(method, ...)
    local ok, value = _pcall(host, method, ...)
    if ok then return value end
    return nil
end

local function iscallable(value)
    return _type(value) == 'function'
end

-- ============================================================================
-- 微型 JSON 编码器（仅用于兼容旧 VM 中缺失 json 库的场景）
-- ============================================================================
local function jsonQuote(text)
    local escaped = _tostring(text):gsub('[%z\1-\31\\"]', function(ch)
        if ch == '"' then return '\\"'
        elseif ch == '\\' then return '\\\\'
        elseif ch == '\n' then return '\\n'
        elseif ch == '\r' then return '\\r'
        elseif ch == '\t' then return '\\t'
        else return string.format('\\u%04x', string.byte(ch))
        end
    end)
    return '"' .. escaped .. '"'
end

local function encodeJson(value)
    local t = _type(value)
    if t == 'nil' then return 'null' end
    if t == 'boolean' or t == 'number' then return _tostring(value) end
    if t == 'string' then return jsonQuote(value) end
    if t == 'table' then
        local isArray, maxIndex = true, 0
        for k in _pairs(value) do
            if _type(k) ~= 'number' then isArray = false break end
            if k > maxIndex then maxIndex = k end
        end
        if isArray and maxIndex == #value then
            local parts = {}
            for i = 1, maxIndex do parts[#parts + 1] = encodeJson(value[i]) end
            return '[' .. table.concat(parts, ',') .. ']'
        end
        local parts = {}
        for k, v in _pairs(value) do
            parts[#parts + 1] = jsonQuote(_tostring(k)) .. ':' .. encodeJson(v)
        end
        return '{' .. table.concat(parts, ',') .. '}'
    end
    return jsonQuote(_tostring(value))
end

-- ============================================================================
-- 时间 / 定时器 / 轮询调度
-- ============================================================================
local _clock = 0
local _timerSeq = 0
local _timers = {}
local _firing = false
local _pollHooks = {}

local function fireTimers()
    if _firing then return end
    _firing = true
    local now = _clock
    local due = {}
    for id, timer in _pairs(_timers) do
        if timer.next <= now then due[#due + 1] = id end
    end
    table.sort(due)
    for i = 1, #due do
        local timer = _timers[due[i]]
        if timer then
            if timer.interval and timer.interval > 0 then
                timer.next = timer.next + timer.interval
                if timer.next <= now then timer.next = now + timer.interval end
            else
                _timers[due[i]] = nil
            end
            local ok, err = _pcall(timer.fn)
            if not ok then print('[timer] ' .. _tostring(err)) end
        end
    end
    _firing = false
end

local function nextTimerDelta()
    local best = nil
    for _, timer in _pairs(_timers) do
        local delta = timer.next - _clock
        if delta < 0 then delta = 0 end
        if best == nil or delta < best then best = delta end
    end
    return best
end

local function pollCompat()
    for i = 1, #_pollHooks do
        _pollHooks[i]()
    end
end

local _rawSleep = nil

local function sleepCompat(ms)
    ms = _tonumber(ms) or 0
    if ms <= 0 then
        pollCompat()
        fireTimers()
        return
    end
    local target = _clock + ms
    while _clock < target do
        pollCompat()
        fireTimers()
        local remain = target - _clock
        local delta = nextTimerDelta()
        local step = remain
        if delta ~= nil and delta < step then step = delta end
        if step < 1 then step = 1 end
        if step > remain then step = remain end
        if iscallable(_rawSleep) then _rawSleep(step) end
        _clock = _clock + step
    end
    pollCompat()
    fireTimers()
end

if _type(gg) == 'table' and iscallable(gg.sleep) then
    _rawSleep = gg.sleep
    gg.sleep = sleepCompat
end

timers = timers or {}
function timers.setInterval(callback, intervalMs)
    if not iscallable(callback) then return 0 end
    _timerSeq = _timerSeq + 1
    local interval = _tonumber(intervalMs)
    if interval == nil or interval < 1 then interval = 1 end
    _timers[_timerSeq] = { fn = callback, interval = interval, next = _clock + interval }
    return _timerSeq
end
function timers.clearInterval(id) _timers[_tonumber(id) or -1] = nil end
function timers.setTimeout(callback, delayMs)
    if not iscallable(callback) then return 0 end
    _timerSeq = _timerSeq + 1
    local delay = _tonumber(delayMs)
    if delay == nil or delay < 0 then delay = 0 end
    _timers[_timerSeq] = { fn = callback, interval = nil, next = _clock + delay }
    return _timerSeq
end
function timers.clearTimeout(id) _timers[_tonumber(id) or -1] = nil end
timers.pump = function() pollCompat(); fireTimers() end

-- 兼容旧 VM：ui 模块不存在时也能使用 ui.pollEvent 风格的调度
if _type(ui) == 'table' then
    if iscallable(ui._pollEvent) then
        local rawPoll = ui._pollEvent
        ui._pollEvent = function(timeout)
            local event = rawPoll(_tonumber(timeout) or 0)
            _clock = _clock + (_tonumber(timeout) or 0)
            pollCompat()
            fireTimers()
            return event
        end
    end
    if iscallable(ui.pollEvent) then
        local rawPoll = ui.pollEvent
        ui.pollEvent = function(timeout)
            local event = rawPoll(_tonumber(timeout) or 0)
            _clock = _clock + (_tonumber(timeout) or 0)
            pollCompat()
            fireTimers()
            return event
        end
    end
end

-- ============================================================================
-- 退出监听 / 脚本退出
-- ============================================================================
local _exitListeners = {}

local function runExitListeners()
    local snapshot = _exitListeners
    _exitListeners = {}
    for i = 1, #snapshot do _pcall(snapshot[i]) end
end

local function exitScript(code, restart)
    runExitListeners()
    if restart then hostOk('relaunch') end
    _error('__GGLWB_LUA_EXIT__:' .. _tostring(_tonumber(code) or 0), 0)
end

os.exit = function(code) exitScript(code, false) end
-- 部分 GGLua 脚本直接调用全局 exitScript
exitScript = exitScript or function(code, restart) return exitScript(code, restart) end

function setOnExitListener(callback, name)
    if not iscallable(callback) then return nil end
    _exitListeners[#_exitListeners + 1] = callback
    local removed = false
    local handle = {}
    handle.remove = function()
        if removed then return end
        removed = true
        for i = #_exitListeners, 1, -1 do
            if _exitListeners[i] == callback then table.remove(_exitListeners, i) end
        end
    end
    handle.name = name
    return handle
end
setExitEvent = setExitEvent or setOnExitListener

-- ============================================================================
-- 常见的全局函数
-- ============================================================================
if not iscallable(is64) then
    function is64()
        local value = hostOk('is64')
        if value == nil then value = hostOk('appIs64') end
        return value == true
    end
end

if not iscallable(killGG) then
    function killGG() return false end
end
if not iscallable(loopKillGG) then
    function loopKillGG(interval) return false, '当前环境只有一个修改器' end
end
if not iscallable(loopFindGG) then
    function loopFindGG() return false end
end

if not iscallable(switch) then
    function switch(item)
        item = item or {}
        return function(key)
            local value = item[key]
            if value ~= nil then return value end
            return item['default']
        end
    end
end

if not iscallable(isFrameworkDisabler) then
    function isFrameworkDisabler() return false end
end

if not iscallable(printf) then
    function printf(fmt, ...)
        print(string.format(_tostring(fmt), ...))
    end
end

if not iscallable(getAbsTime) then
    function getAbsTime()
        local ms = hostOk('getAbsTime')
        if _type(ms) == 'number' then return math.floor(ms / 1000) end
        return os.time()
    end
end

if not iscallable(hashCode) then
    function hashCode(data)
        local value = hostOk('hashCode', _tostring(data))
        if _type(value) == 'number' then return value end
        local text = _tostring(data)
        local result = 0
        for i = 1, #text do
            result = (result * 31 + string.byte(text, i)) % 4294967296
        end
        if result >= 2147483648 then result = result - 4294967296 end
        return result
    end
end

if not iscallable(checkPkg) then
    function checkPkg(pkgList)
        if _type(pkgList) == 'string' then pkgList = { pkgList } end
        local chosen = hostOk('checkPkg', pkgList or {})
        if _type(chosen) == 'string' and chosen ~= '' then return chosen end
        return nil
    end
end

local function toUpperList(value, other)
    local list = {}
    if _type(other) == 'table' then list = other
    elseif _type(value) == 'table' then list = value
    elseif _type(value) == 'string' then list = { value } end
    return list
end

if not iscallable(checkSign) then
    function checkSign(signList)
        local own = _tostring(hostOk('selfSign') or '')
        if own == '' then return false end
        own = own:upper()
        for _, expected in _pairs(toUpperList(signList)) do
            if own == _tostring(expected):upper() then return true end
        end
        return false
    end
end

if not iscallable(checkMD5) then
    function checkMD5(md5List)
        local own = _tostring(hostOk('selfMd5') or '')
        if own == '' then return false end
        own = own:upper()
        for _, expected in _pairs(toUpperList(md5List)) do
            if own == _tostring(expected):upper() then return true end
        end
        return false
    end
end

if not iscallable(checkXposed) then
    function checkXposed(message)
        if hostOk('isXposed') == true then
            _error(_tostring(message or '检测到 Xposed 环境，脚本已停止'), 0)
        end
        return true
    end
end

if not iscallable(callAsyncTask) then
    function callAsyncTask(fn)
        if not iscallable(fn) then return false end
        timers.setTimeout(fn, 0)
        return true
    end
end

if not iscallable(setScreenshots) then
    function setScreenshots(flag)
        return hostOk('setSecure', flag == true) == true
    end
end

-- 音量键监听：在 gg.sleep / ui 事件循环中轮询音量实现
local _audioListeners = {}
local _audioLast = nil
local _audioNext = 0

if not iscallable(setOnAudioListener) then
    function setOnAudioListener(callback)
        if not iscallable(callback) then return false end
        _audioListeners[#_audioListeners + 1] = callback
        _audioLast = hostOk('volumeLevel')
        return true
    end
end

_pollHooks[#_pollHooks + 1] = function()
    if #_audioListeners == 0 then return end
    if _clock < _audioNext then return end
    _audioNext = _clock + 200
    local level = hostOk('volumeLevel')
    if _type(level) ~= 'number' then return end
    if _audioLast == nil then _audioLast = level return end
    local tag = nil
    if level > _audioLast then tag = '增加'
    elseif level < _audioLast then tag = '减少' end
    if tag == nil then return end
    _audioLast = level
    for i = 1, #_audioListeners do
        local ok, err = _pcall(_audioListeners[i], tag)
        if not ok then print('[audio] ' .. _tostring(err)) end
    end
end

if not iscallable(getLoadingBox) then
    function getLoadingBox(text)
        local message = _tostring(text or '正在加载中...')
        return {
            ['显示'] = function() hostOk('toast', message); return true end,
            ['关闭'] = function() return true end,
            show = function() hostOk('toast', message); return true end,
            close = function() return true end,
        }
    end
end

-- 水印
if not iscallable(drawText) then
    function drawText(text, color, x, y, size)
        local id = hostOk('drawText', _tostring(text or ''), _tostring(color or '#ffffff'),
            _tonumber(x) or 0, _tonumber(y) or 0, _tonumber(size) or 14)
        if _type(id) ~= 'number' then return nil end
        local handle = {}
        handle.id = id
        handle.hide = function() return hostOk('drawTextVisible', id, false) end
        handle.show = function() return hostOk('drawTextVisible', id, true) end
        handle.update = function(newText, newColor, newX, newY, newSize)
            return hostOk('drawTextUpdate', id, _tostring(newText or ''), _tostring(newColor or ''),
                _tonumber(newX) or -2147483648, _tonumber(newY) or -2147483648, _tonumber(newSize) or 0)
        end
        handle.remove = function() return hostOk('drawTextRemove', id) end
        return handle
    end
end

-- 图片显示
if not iscallable(image) then
    function image(src, _, msg)
        local id = hostOk('imageShow', _tostring(src or ''))
        if msg ~= nil then hostOk('toast', _tostring(msg)) end
        if _type(id) ~= 'number' then return nil end
        local handle = {}
        handle.id = id
        handle.hide = function() return hostOk('imageVisible', id, false) end
        handle.show = function() return hostOk('imageVisible', id, true) end
        handle.remove = function() return hostOk('imageRemove', id) end
        return handle
    end
end

-- ============================================================================
-- Shell（newShell / shell / runCmdSu）
-- ============================================================================
local function quoteArg(value)
    return "'" .. _tostring(value):gsub("'", "'\\''") .. "'"
end

if not iscallable(newShell) then
    function newShell(root)
        local forceRoot = root == true
        local pending = {}
        local sh = {}
        function sh.cmd(command)
            local output = hostOk('shellExec', _tostring(command), forceRoot)
            if output == nil then return '' end
            return _tostring(output)
        end
        function sh.exec(name, ...)
            local args = { ... }
            local parts = { quoteArg(name) }
            for i = 1, _select('#', ...) do
                parts[#parts + 1] = quoteArg(args[i])
            end
            return sh.cmd(table.concat(parts, ' '))
        end
        function sh.execFile(path)
            return sh.cmd(quoteArg(path))
        end
        function sh.write(command)
            pending[#pending + 1] = _tostring(command)
            return true
        end
        function sh.read()
            if #pending == 0 then return '' end
            local output = sh.cmd(table.concat(pending, '\n'))
            pending = {}
            return output
        end
        function sh.destroy()
            pending = {}
            return true
        end
        return sh
    end
end

if not iscallable(runCmdSu) then
    function runCmdSu(command)
        if _type(command) == 'table' then
            local output = hostOk('runCmdSu', command)
            return _tostring(output or '')
        end
        local output = hostOk('runCmdSu', _tostring(command))
        return _tostring(output or '')
    end
end

-- ============================================================================
-- gg 扩展
-- ============================================================================
if _type(gg) == 'table' then
    gg.toast2 = gg.toast2 or function(text) return hostOk('toast2', _tostring(text or '')) end
    gg.alert2 = gg.alert2 or function(title, message, positive, negative, neutral)
        return hostOk('alert2', title, message, positive, negative, neutral)
    end
    gg.diyToast = gg.diyToast or function(text, textColor, backgroundColor)
        return hostOk('diyToast', _tostring(text or ''), textColor, backgroundColor)
    end

    local function stripHtml(text)
        return (_tostring(text or ''):gsub('<[^>]->', ''))
    end
    gg.colorToast = gg.colorToast or function(html, length)
        return hostOk('toast', stripHtml(html))
    end
    gg.colorAlert = gg.colorAlert or function(html, message, positive, negative, neutral)
        return hostOk('alert2', stripHtml(html), stripHtml(message), positive, negative, neutral)
    end

    gg.searchChoice = gg.searchChoice or function(items, title)
        return hostOk('searchChoice', items, title)
    end
    gg.intent = gg.intent or function(...)
        return hostOk('intent', ...)
    end
    gg.downloadFile = gg.downloadFile or function(url, path)
        local result = hostOk('downloadTo', _tostring(url), _tostring(path))
        return _tostring(result or '')
    end
    gg.jumpAPP = gg.jumpAPP or function(pkg) return hostOk('appStart', _tostring(pkg)) end
    gg.appPath = gg.appPath or function(pkg) return _tostring(hostOk('appPath', _tostring(pkg)) or '') end
    gg.isHTTPdump = gg.isHTTPdump or function() return hostOk('isHTTPdump') == true end
    gg.goURL = gg.goURL or function(url) return hostOk('goURL', _tostring(url)) end
    gg.put = gg.put or function(url, headers, data)
        local payload = ''
        if _type(data) == 'table' then payload = encodeJson(data)
        elseif data ~= nil then payload = _tostring(data) end
        local headerText = ''
        if _type(headers) == 'table' and next(headers) ~= nil then headerText = encodeJson(headers) end
        return hostOk('put', _tostring(url), headerText, payload)
    end

    gg.getProcess = gg.getProcess or function()
        local list = hostOk('getProcess')
        if _type(list) ~= 'table' then return { n = 0 } end
        local out = { n = #list }
        for i = 1, #list do out[i - 1] = list[i] end
        return out
    end
    gg.setProcess = gg.setProcess or function(target) return hostOk('setProcess', target) end
    if gg.setProcessX == nil then
        gg.setProcessX = function()
            local list = gg.getProcess()
            local names = {}
            for i = 0, (list.n or 0) - 1 do
                local item = list[i]
                names[#names + 1] = _tostring(item and (item.cmdLine or item.packageName or item.process) or i)
            end
            local index = gg.choice(names, nil, '选择进程')
            if index ~= nil then return gg.setProcess(index - 1) end
            return false
        end
    end

    gg.getConfig = gg.getConfig or function(id) return hostOk('getConfig', id) end
    gg.setConfig = gg.setConfig or function(id, value) return hostOk('setConfig', id, value) end
    gg.getScriptDir = gg.getScriptDir or function() return _tostring(hostOk('getScriptDir') or '') end
    gg.getClipboard = gg.getClipboard or function() return _tostring(hostOk('getClipboard') or '') end
    gg.getWindowOrientation = gg.getWindowOrientation or function()
        local value = hostOk('getWindowOrientation')
        if _type(value) == 'number' then return value end
        return 0
    end
    gg.getSignatures = gg.getSignatures or function()
        local value = hostOk('getSignatures')
        if _type(value) == 'number' then return value end
        return 0
    end
    gg.getAbsTime = gg.getAbsTime or getAbsTime
    gg.isVPN = gg.isVPN or function() return hostOk('isVPN') == true end
    gg.isHTTPdump = gg.isHTTPdump or gg.isVPN
    gg.setIcon = gg.setIcon or function(src) return hostOk('setIcon', src) end
    gg.hide = gg.hide or function(hidden) return hostOk('hide', hidden == true) end
    gg.arsc = gg.arsc or function(id) return _tostring(hostOk('arsc', _tonumber(id) or 0) or '') end

    local function vpnStop()
        _error('检测到网络代理(VPN)，脚本已停止', 0)
    end
    gg.checkVpn = gg.checkVpn or function()
        if hostOk('isVPN') == true then vpnStop() end
        return true
    end

    local _vpnCfg = nil
    _pollHooks[#_pollHooks + 1] = function()
        if _vpnCfg == nil or _clock < _vpnCfg.next then return end
        _vpnCfg.next = _clock + _vpnCfg.interval
        if hostOk('isVPN') == true then vpnStop() end
    end
    gg.loopCheckVpn = gg.loopCheckVpn or function(interval)
        local gap = _tonumber(interval) or 2000
        if gap < 200 then gap = 200 end
        _vpnCfg = { interval = gap, next = _clock + gap }
        return true
    end

    -- 游戏暂停检测
    local _pauseCfg = nil
    _pollHooks[#_pollHooks + 1] = function()
        if _pauseCfg == nil or _clock < _pauseCfg.next then return end
        _pauseCfg.next = _clock + _pauseCfg.interval
        local ok, err = _pcall(host, 'checkPause', _pauseCfg.pkg)
        if not ok then _error(_tostring(err), 0) end
    end
    gg.checkPause = gg.checkPause or function(pkg, interval, run)
        if run == false then _pauseCfg = nil; return true end
        local gap = _tonumber(interval) or 2000
        if gap < 200 then gap = 200 end
        _pauseCfg = { pkg = _tostring(pkg or ''), interval = gap, next = _clock + gap }
        return true
    end

    gg.exit = function(mode) exitScript(0, mode == 're') end
end

-- ============================================================================
-- file 模块
-- ============================================================================
file = file or {}
local FileMethods = {}

local function newFileObject(path)
    local object = { __path = _tostring(path or '') }
    return setmetatable(object, {
        __index = function(_, key)
            local method = FileMethods[key]
            if method then
                return function(self, ...) return method(self, ...) end
            end
            return nil
        end,
        __tostring = function(self) return self.__path end,
    })
end

local function fileKind(path)
    local kind = hostOk('fileType', _tostring(path))
    return _type(kind) == 'string' and kind or 'none'
end

FileMethods.getAbsolutePath = function(self) return self.__path end
FileMethods.getPath = function(self) return self.__path end
FileMethods.toString = function(self) return self.__path end
FileMethods.getName = function(self) return self.__path:match('([^/]+)/*$') or self.__path end
FileMethods.getParent = function(self) return self.__path:match('^(.*)/[^/]+/*$') or '' end
FileMethods.getParentFile = function(self) return newFileObject(self:getParent()) end
FileMethods.exists = function(self) return hostOk('fileExists', self.__path) == true end
FileMethods.isFile = function(self) return fileKind(self.__path) == 'file' end
FileMethods.isDirectory = function(self) return fileKind(self.__path) == 'dir' end
FileMethods.isDir = FileMethods.isDirectory
FileMethods.canRead = function(self) return hostOk('fileExists', self.__path) == true end
FileMethods.canWrite = FileMethods.canRead
FileMethods.length = function(self) return _tonumber(hostOk('fileLength', self.__path)) or 0 end
FileMethods.lastModified = function(self) return _tonumber(hostOk('fileLastTime', self.__path)) or 0 end
FileMethods.delete = function(self) return hostOk('fileDelete', self.__path) == true end
FileMethods.mkdir = function(self) return hostOk('fileMkdir', self.__path) == true end
FileMethods.mkdirs = FileMethods.mkdir
FileMethods.list = function(self)
    local names = hostOk('fileList', self.__path)
    if _type(names) ~= 'table' then return {} end
    return names
end
FileMethods.listFiles = function(self)
    local names = hostOk('fileList', self.__path)
    if _type(names) ~= 'table' then return {} end
    local out = {}
    local base = self.__path:gsub('/+$', '')
    for i = 1, #names do out[i] = newFileObject(base .. '/' .. _tostring(names[i])) end
    return out
end
FileMethods.renameTo = function(self, target) return hostOk('fileRename', self.__path, _tostring(target)) == true end
FileMethods.isAbsolute = function(self) return self.__path:sub(1, 1) == '/' end
FileMethods.getCanonicalPath = function(self) return self.__path end
FileMethods.getAbsoluteFile = function(self) return newFileObject(self.__path) end
FileMethods.getCanonicalFile = function(self) return newFileObject(self.__path) end
FileMethods.createNewFile = function(self) return hostOk('fileWrite', self.__path, '') == true end
FileMethods.read = function(self) return hostOk('fileRead', self.__path) end
FileMethods.write = function(self, data) return hostOk('fileWrite', self.__path, _tostring(data == nil and '' or data)) == true end
FileMethods.append = function(self, data) return hostOk('fileAppend', self.__path, _tostring(data == nil and '' or data)) == true end
FileMethods.setLastModified = function(self, ms) return hostOk('fileSetLastTime', self.__path, _tonumber(ms) or 0) == true end

file.new = file.new or function(path) return newFileObject(path) end

file.getCacheName = file.getCacheName or function(name)
    return _tostring(hostOk('cacheName', _tostring(name or '')) or '')
end

if file.checkFile == nil then
    function file.checkFile(path)
        if hostOk('fileExists', path) == true then return true end
        local parent = _tostring(path):match('^(.*)/[^/]+/*$')
        if parent and parent ~= '' then hostOk('fileMkdir', parent) end
        if hostOk('fileWrite', path, '') == true then return true end
        return false, '无法创建文件: ' .. _tostring(path)
    end
end

file.checkDir = file.checkDir or function(dir)
    if fileKind(dir) == 'dir' then return true end
    if hostOk('fileMkdir', dir) == true then return true end
    return false, '无法创建目录: ' .. _tostring(dir)
end

file.checkUrl = file.checkUrl or function(url)
    local target = _tostring(hostOk('cacheName', _tostring(url)) or '')
    if target ~= '' and hostOk('fileExists', target) == true then return target end
    if target == '' then return false, '缓存路径不可用' end
    local result = _tostring(hostOk('downloadTo', _tostring(url), target) or '')
    if result:sub(1, 1) == '/' then return result end
    return false, result
end

file.download = function(url, path, connectTimeout, readTimeout, userAgent)
    local target = _tostring(path or '')
    if target == '' then return '路径不能为空' end
    local result = hostOk('downloadTo', _tostring(url), target)
    return _tostring(result or '')
end

file.getdir = file.getdir or function(path)
    local dir = _tostring(path):match('^(.*)/[^/]+/*$') or ''
    if dir ~= '' then return dir .. '/' end
    return ''
end

file.getdirs = file.getdirs or function(path)
    local dir = _tostring(path)
    hostOk('fileMkdir', dir)
    if dir:sub(-1) ~= '/' then dir = dir .. '/' end
    return dir
end

file.type = file.type or function(path)
    local kind = fileKind(path)
    if kind == 'dir' then return '目录' end
    if kind == 'file' then return '文件' end
    return nil
end

file.isDir = file.isDir or function(path) return fileKind(path) == 'dir' end

file.list = file.list or function(path)
    local names = hostOk('fileList', path)
    if _type(names) ~= 'table' then return {} end
    local out = {}
    local base = _tostring(path):gsub('/+$', '')
    for i = 1, #names do out[i] = newFileObject(base .. '/' .. _tostring(names[i])) end
    return out
end

file.listNames = file.listNames or function(path)
    local names = hostOk('fileList', path)
    if _type(names) ~= 'table' then return {} end
    return names
end

file.rmdir = file.rmdir or function(path) return hostOk('fileDelete', path) == true end
file.delete = file.delete or function(path) return hostOk('fileDelete', path) == true end
file.remove = file.remove or file.delete

file.read = file.read or function(path, mode)
    local content = hostOk('fileRead', path)
    if content == nil then return nil end
    return content
end

file.write = function(path, data)
    return hostOk('fileWrite', path, _tostring(data == nil and '' or data)) == true
end

file.writeTmp = file.writeTmp or function(data)
    local target = _tostring(hostOk('tempPath') or '')
    if target == '' then return nil end
    if hostOk('fileWrite', target, _tostring(data == nil and '' or data)) == true then return target end
    return nil
end

file.lastTime = file.lastTime or function(path)
    local ms = hostOk('fileLastTime', path)
    if _type(ms) ~= 'number' then return 0 end
    return math.floor(ms / 1000)
end

file.lastModifiedDate = file.lastModifiedDate or function(path)
    local ms = hostOk('fileLastTime', path)
    if _type(ms) ~= 'number' or ms <= 0 then return '' end
    return os.date('%Y-%m-%d %H:%M', math.floor(ms / 1000))
end

local function humanSize(bytes)
    local units = { 'B', 'KB', 'MB', 'GB', 'TB' }
    local value = _tonumber(bytes) or 0
    local index = 1
    while value >= 1024 and index < #units do
        value = value / 1024
        index = index + 1
    end
    if index == 1 then return string.format('%d %s', value, units[index]) end
    return string.format('%.2f %s', value, units[index])
end

file.length = file.length or function(path, human)
    local size = _tonumber(hostOk('fileLength', path)) or 0
    if human then return humanSize(size) end
    return size
end

file.prefix = file.prefix or function(path)
    local name = _tostring(path):match('([^/]+)/*$') or ''
    return (name:match('^(.*)%.[^%.]*$') or name)
end

file.suffix = file.suffix or function(path)
    local name = _tostring(path):match('([^/]+)/*$') or ''
    return (name:match('%.([^%.]*)$') or '')
end

file.info = file.info or function(path, name)
    local info = {
        ['绝对路径'] = _tostring(path),
        ['目录名称'] = _tostring(path):match('^(.*)/[^/]+/*$') or '',
        ['文件名称'] = _tostring(path):match('([^/]+)/*$') or '',
        ['前缀名称'] = file.prefix(path),
        ['后缀名称'] = file.suffix(path),
        ['修改时间'] = file.lastModifiedDate(path),
        ['文件类型'] = file.type(path),
        ['文件大小'] = file.length(path, true),
    }
    if name ~= nil then return info[name] end
    return info
end

file.exec = file.exec or function(path)
    return _tostring(hostOk('fileExec', path) or '')
end

file.sh = file.sh or function(path, root)
    local command = 'sh ' .. quoteArg(path)
    return _tostring(hostOk('shellExec', command, root == true) or '')
end

file.mv = file.mv or function(source, target, root)
    local command = 'mv -f ' .. quoteArg(source) .. ' ' .. quoteArg(target)
    return _tostring(hostOk('shellExec', command, root == true) or '')
end

file.chmod = file.chmod or function(path, permission, root)
    local command = 'chmod ' .. _tostring(permission or '755') .. ' ' .. quoteArg(path)
    return _tostring(hostOk('shellExec', command, root == true) or '')
end

file.rm = file.rm or function(path, root)
    local command = 'rm -rf ' .. quoteArg(path)
    return _tostring(hostOk('shellExec', command, root == true) or '')
end

file.changeName = file.changeName or function(path, name)
    local dir = _tostring(path):match('^(.*)/[^/]*$')
    if dir and dir ~= '' then return dir .. '/' .. _tostring(name) end
    return _tostring(name)
end

file.changeExtension = file.changeExtension or function(path, extension)
    local base = _tostring(path):gsub('%.[^%./]*$', '')
    local ext = _tostring(extension or '')
    if ext:sub(1, 1) == '.' then ext = ext:sub(2) end
    if ext == '' then return base end
    return base .. '.' .. ext
end

file.md5 = file.md5 or function(path)
    return _tostring(hostOk('fileMd5', path) or '')
end

file.getAppPath = file.getAppPath or function()
    return _tostring(hostOk('fileGetAppPath') or '')
end

file.copy = file.copy or function(source, target)
    return hostOk('fileCopy', source, target) == true
end

file.ipairs = file.ipairs or function(path)
    local list = file.list(path)
    local index = 0
    return function()
        index = index + 1
        local item = list[index]
        if item ~= nil then return index, item end
        return nil
    end
end

-- ============================================================================
-- assets 模块
-- ============================================================================
assets = assets or {}
assets.read = assets.read or function(filename)
    local content = hostOk('assetRead', _tostring(filename))
    if _type(content) ~= 'string' then _error('assets.read: 无法读取 ' .. _tostring(filename)) end
    return content
end
assets.toPath = assets.toPath or function(filename)
    return _tostring(hostOk('assetExtract', _tostring(filename)) or '')
end
assets.write = assets.write or function(filename, target)
    local extracted = _tostring(hostOk('assetExtract', _tostring(filename)) or '')
    if extracted == '' then return nil end
    local name = extracted:match('([^/]+)$') or 'asset'
    target = _tostring(target or '')
    if target == '' then return nil end
    if target:sub(-1) == '/' or fileKind(target) == 'dir' then
        target = target .. name
    end
    if hostOk('fileCopy', extracted, target) == true then return target end
    return nil
end
assets.exec = assets.exec or function(filename)
    local extracted = _tostring(hostOk('assetExtract', _tostring(filename)) or '')
    if extracted == '' then return '' end
    hostOk('shellExec', 'chmod 755 ' .. quoteArg(extracted), true)
    return _tostring(hostOk('shellExec', quoteArg(extracted), true) or '')
end
assets.lua = assets.lua or function(filename, ...)
    local source = hostOk('assetRead', _tostring(filename))
    if _type(source) ~= 'string' then _error('assets.lua: 无法读取 ' .. _tostring(filename)) end
    local chunk, err = _loadstring(source, '@assets/' .. _tostring(filename))
    if chunk == nil then _error(err) end
    return chunk(...)
end

-- ============================================================================
-- http 模块
-- ============================================================================
http = http or {}

local function httpCall(method, url, headers, data)
    local headerText = ''
    if _type(headers) == 'table' and next(headers) ~= nil then headerText = encodeJson(headers) end
    local payload = ''
    if _type(data) == 'table' then payload = encodeJson(data)
    elseif data ~= nil then payload = _tostring(data) end
    local result = hostOk(method, _tostring(url), headerText, payload)
    if result == nil then return '' end
    return result
end

http.GET = function(url, headers, callback)
    local result = httpCall('httpGet', url, headers, nil)
    if iscallable(callback) then callback(result) end
    return result
end
http.get = http.GET
http.POST = function(url, headers, data, callback)
    local result = httpCall('httpPost', url, headers, data)
    if iscallable(callback) then callback(result) end
    return result
end
http.post = http.POST
http.READ = function(url, headers)
    return httpCall('httpHead', url, headers, nil)
end
http.HEAD = http.READ
http.head = http.READ
http.download = function(url, path) return file.download(url, path) end
http.request = http.GET

-- ============================================================================
-- json / base64 兜底
-- ============================================================================
json = json or {}
json.encode = json.encode or function(value) return encodeJson(value) end
json.decode = json.decode or function(text) return hostOk('jsonDecode', _tostring(text)) end

local b64chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
local function base64Encode(data)
    data = _tostring(data or '')
    local out = {}
    local i = 1
    while i <= #data do
        local a = data:byte(i) or 0
        local b = data:byte(i + 1)
        local c = data:byte(i + 2)
        local n = a * 65536 + ((b or 0) * 256) + (c or 0)
        local c1 = math.floor(n / 262144) % 64 + 1
        local c2 = math.floor(n / 4096) % 64 + 1
        local c3 = math.floor(n / 64) % 64 + 1
        local c4 = n % 64 + 1
        out[#out + 1] = b64chars:sub(c1, c1)
        out[#out + 1] = b64chars:sub(c2, c2)
        out[#out + 1] = b and b64chars:sub(c3, c3) or '='
        out[#out + 1] = c and b64chars:sub(c4, c4) or '='
        i = i + 3
    end
    return table.concat(out)
end

local function base64Decode(data)
    data = _tostring(data or ''):gsub('[^%w%+/=]', '')
    local out = {}
    local i = 1
    while i <= #data do
        local s1 = b64chars:find(data:sub(i, i), 1, true) or 1
        local s2 = b64chars:find(data:sub(i + 1, i + 1), 1, true) or 1
        local ch3 = data:sub(i + 2, i + 2)
        local ch4 = data:sub(i + 3, i + 3)
        local s3 = ch3 ~= '=' and (b64chars:find(ch3, 1, true) or 1) or 0
        local s4 = ch4 ~= '=' and (b64chars:find(ch4, 1, true) or 1) or 0
        local n = (s1 - 1) * 262144 + (s2 - 1) * 4096 + ((s3 > 0) and (s3 - 1) or 0) * 64 + ((s4 > 0) and (s4 - 1) or 0)
        out[#out + 1] = string.char(math.floor(n / 65536) % 256)
        if ch3 ~= '=' then out[#out + 1] = string.char(math.floor(n / 256) % 256) end
        if ch4 ~= '=' then out[#out + 1] = string.char(n % 256) end
        i = i + 4
    end
    return table.concat(out)
end

base64 = base64 or {}
base64.encode = base64.encode or base64Encode
base64.decode = base64.decode or base64Decode

-- ============================================================================
-- device 模块
-- ============================================================================
device = device or {}
local _deviceInfo = hostOk('deviceInfo')
if _type(_deviceInfo) == 'table' then
    for key, value in _pairs(_deviceInfo) do
        if device[key] == nil then device[key] = value end
    end
end
device.getWidth = device.getWidth or function() return _tonumber(device.width) or 0 end
device.getHeight = device.getHeight or function() return _tonumber(device.height) or 0 end
device.getimei = device.getimei or function()
    return _tostring(device.androidId or '')
end

-- ============================================================================
-- app 模块
-- ============================================================================
app = app or {}

local function truthyResult(value)
    if value == true then return '成功' end
    return _tostring(value or '失败')
end

app.getName = app.getName or function(pkg) return _tostring(hostOk('appName', _tostring(pkg or '')) or '') end
app.getInstalledPackages = app.getInstalledPackages or function(flags)
    local list = hostOk('installedPackages', _tonumber(flags) or 0)
    if _type(list) == 'table' then return list end
    return {}
end
app.isSystem = app.isSystem or function(pkg) return hostOk('appIsSystem', _tostring(pkg or '')) == true end
app.isRoot = app.isRoot or function() return hostOk('appIsRoot') == true end
app.getPID = app.getPID or function(pkg) return _tonumber(hostOk('appPid', _tostring(pkg or ''))) or 0 end
app.kill = app.kill or function(target) return _tostring(hostOk('appKill', target) or '') end
app.reboot = app.reboot or function() return hostOk('appReboot') end
app.getPath = app.getPath or function(pkg) return _tostring(hostOk('appPath', _tostring(pkg or '')) or '') end
app.bootTime = app.bootTime or function()
    local ms = hostOk('appBootTime')
    if _type(ms) == 'number' then return math.floor(ms / 1000) end
    return 0
end
app.is64 = app.is64 or function(pkg)
    if pkg == nil then return hostOk('is64') == true end
    local pid = app.getPID(pkg)
    if pid <= 0 then return false end
    return hostOk('is64') == true
end
app.install = function(apkPath, root)
    return truthyResult(hostOk('appInstall', _tostring(apkPath or ''), root == true))
end
app.uninstall = function(pkg, root)
    return truthyResult(hostOk('appUninstall', _tostring(pkg or ''), root == true))
end
app.start = app.start or function(pkg) return hostOk('appStart', _tostring(pkg or '')) end
app.openUrl = app.openUrl or function(url) return hostOk('appOpenUrl', _tostring(url or '')) end
app.intent = app.intent or function(...) return hostOk('intent', ...) end
app.md5 = app.md5 or function(pkg) return _tostring(hostOk('appMd5', _tostring(pkg or '')) or '') end
app.sign_md5 = app.sign_md5 or function(pkg) return _tostring(hostOk('appSign', _tostring(pkg or '')) or '') end
app.sign_sha1 = app.sign_sha1 or function(pkg) return _tostring(hostOk('appSignSha1', _tostring(pkg or '')) or '') end
app.sign_sha256 = app.sign_sha256 or function(pkg) return _tostring(hostOk('appSignSha256', _tostring(pkg or '')) or '') end
app.sign_256 = app.sign_256 or app.sign_sha256
app.exit = function() exitScript(0, false) end

app.name = app.name or _tostring(hostOk('appName', '') or 'GGLwb')
app.path = app.path or _tostring(hostOk('appPath', '') or '')
app.md5Value = app.md5Value or _tostring(hostOk('appMd5', '') or '')
app.sign_md5Value = app.sign_md5Value or _tostring(hostOk('appSign', '') or '')
app.sign_sha1Value = app.sign_sha1Value or _tostring(hostOk('appSignSha1', '') or '')
app.sign_sha256Value = app.sign_sha256Value or _tostring(hostOk('appSignSha256', '') or '')

-- ============================================================================
-- qq 模块
-- ============================================================================
qq = qq or {}
qq.join = qq.join or function(uin)
    local url = 'mqqwpa://im/chat?chat_type=wpa&uin=' .. _tostring(uin) .. '&version=1&src_type=web'
    return app.openUrl(url)
end
qq.joinGroup = qq.joinGroup or function(group)
    local url = 'mqqapi://card/show_pslcard?src_type=internal&version=1&uin=' .. _tostring(group) ..
        '&card_type=group&source=qrcode'
    return app.openUrl(url)
end
qq.exist = qq.exist or function(uin)
    return hostOk('isInstalled', 'com.tencent.mobileqq') == true
end
qq.existGroup = qq.existGroup or function(group)
    return hostOk('isInstalled', 'com.tencent.mobileqq') == true
end

-- ============================================================================
-- dex 模块（真实 DexClassLoader，可加载外部 classes.dex 并反射调用静态方法）
-- ============================================================================
dex = dex or {}
dex.loadDex = function(path)
    local id = hostOk('dexLoad', _tostring(path or ''))
    if _type(id) == 'string' and id ~= '' then return id end
    return nil
end
dex.execMethod = function(id, target, ...)
    if id == nil or target == nil then return nil end
    return hostOk('dexExec', _tostring(id), _tostring(target), ...)
end
dex.removeDex = function(id)
    return hostOk('dexRemove', _tostring(id or '')) == true
end

-- ============================================================================
-- table / math 扩展
-- ============================================================================
-- Lua 5.2+ 移除了 table.getn，旧脚本仍会使用
table.getn = table.getn or function(self) return #self end
table.json = table.json or function(text) return json.decode(text) end
table.MaxN = table.MaxN or function(self)
    local maxValue, maxKey = nil, nil
    for k, v in _pairs(self or {}) do
        if _type(v) == 'number' and (maxValue == nil or v > maxValue) then
            maxValue, maxKey = v, k
        end
    end
    return maxValue, maxKey
end
table.removeRepetition = table.removeRepetition or table.removeRepeat
table.removeRepeats = table.removeRepeats or table.removeRepetition

math.byte2bins = math.byte2bins or function(byte)
    local value = math.floor(_tonumber(byte) or 0) % 256
    local bits = {}
    for i = 7, 0, -1 do
        bits[#bits + 1] = math.floor(value / (2 ^ i)) % 2
    end
    return bits
end
math.byte2bin = math.byte2bin or function(byte)
    return table.concat(math.byte2bins(byte))
end
math.bin2byte = math.bin2byte or function(text)
    text = _tostring(text or '')
    local value = 0
    for i = 1, #text do
        value = value * 2
        if text:sub(i, i) == '1' then value = value + 1 end
    end
    return value
end
math.int = math.int or function(value)
    local number = _tonumber(value) or 0
    if number >= 0 then return math.floor(number) end
    return math.ceil(number)
end
math.float = math.float or function(value)
    return (_tonumber(value) or 0) + 0.0
end

-- ============================================================================
-- string 扩展（摘要 / 编解码 / Java 风格工具）
-- ============================================================================
local stringLib = string

local function simpleBxor(a, b)
    local result, bit = 0, 1
    for _ = 1, 8 do
        local abit, bbit = a % 2, b % 2
        if abit ~= bbit then result = result + bit end
        a = (a - abit) / 2
        b = (b - bbit) / 2
        bit = bit * 2
    end
    return result
end

local function xorText(data, key)
    data = _tostring(data or '')
    key = _tostring(key or '')
    if key == '' then return data end
    local out = {}
    for i = 1, #data do
        local k = key:byte((i - 1) % #key + 1)
        out[i] = string.char(simpleBxor(data:byte(i), k))
    end
    return table.concat(out)
end

local function rc4Text(data, key)
    data = _tostring(data or '')
    key = _tostring(key or '')
    if key == '' then return data end
    local s = {}
    for i = 0, 255 do s[i] = i end
    local j = 0
    for i = 0, 255 do
        j = (j + s[i] + key:byte((i % #key) + 1)) % 256
        s[i], s[j] = s[j], s[i]
    end
    local out = {}
    local x, y = 0, 0
    for n = 1, #data do
        x = (x + 1) % 256
        y = (y + s[x]) % 256
        s[x], s[y] = s[y], s[x]
        local k = s[(s[x] + s[y]) % 256]
        out[n] = string.char(simpleBxor(data:byte(n), k))
    end
    return table.concat(out)
end

local function urlEncode(data)
    return (_tostring(data or ''):gsub('([^%w%-%._~])', function(ch)
        return string.format('%%%02X', string.byte(ch))
    end))
end

local function urlDecode(data)
    local text = _tostring(data or ''):gsub('+', ' ')
    return (text:gsub('%%(%x%x)', function(hex)
        return string.char(tonumber(hex, 16))
    end))
end

local function replaceLiteral(data, target, replacement)
    data = _tostring(data or '')
    target = _tostring(target or '')
    replacement = _tostring(replacement == nil and '' or replacement)
    if target == '' then return data end
    local out = {}
    local start = 1
    while true do
        local s, e = data:find(target, start, true)
        if s == nil then
            out[#out + 1] = data:sub(start)
            break
        end
        out[#out + 1] = data:sub(start, s - 1)
        out[#out + 1] = replacement
        start = e + 1
    end
    return table.concat(out)
end

stringLib.AES = stringLib.AES or function(data, arg2, arg3)
    local mode, key = 'en', _tostring(arg2 or '')
    if arg2 == 'en' or arg2 == 'de' then
        mode, key = arg2, _tostring(arg3 or '')
    end
    return _tostring(hostOk('aes', _tostring(data or ''), key, mode) or '')
end
stringLib.md = stringLib.md or function(data, algorithm)
    return _tostring(hostOk('hash', _tostring(algorithm or 'MD5'), _tostring(data or '')) or '')
end
stringLib.md5 = stringLib.md5 or function(data) return string.md(data, 'MD5') end
stringLib.md5l = stringLib.md5l or function(data) return string.md(data, 'MD5'):lower() end
stringLib.sha1 = stringLib.sha1 or function(data) return string.md(data, 'SHA1') end
stringLib.sha256 = stringLib.sha256 or function(data) return string.md(data, 'SHA256') end
stringLib.zip = stringLib.zip or function(data)
    return _tostring(hostOk('zipString', _tostring(data or '')) or '')
end
stringLib.unzip = stringLib.unzip or function(data)
    return _tostring(hostOk('unzipString', _tostring(data or '')) or '')
end
stringLib.xor = stringLib.xor or xorText
stringLib.rc4 = stringLib.rc4 or function(data, key, mode) return rc4Text(data, key) end
stringLib.base64 = stringLib.base64 or function(data, mode)
    if mode == 'de' then return base64.decode(data) end
    return base64.encode(data)
end
stringLib.enUrl = stringLib.enUrl or urlEncode
stringLib.deUrl = stringLib.deUrl or urlDecode
stringLib.url = stringLib.url or function(data, mode)
    if mode == 'de' then return urlDecode(data) end
    return urlEncode(data)
end
stringLib.urlCode = stringLib.urlCode or stringLib.url
stringLib.chars = stringLib.chars or function(bytes)
    if _type(bytes) ~= 'table' then return '' end
    return string.char(_unpack(bytes, 1, #bytes))
end
stringLib.bytes = stringLib.bytes or function(data)
    data = _tostring(data or '')
    local out = {}
    for i = 1, #data do out[i] = data:byte(i) end
    return out
end
stringLib.toHex = stringLib.toHex or function(data)
    data = _tostring(data or '')
    local out = {}
    for i = 1, #data do out[#out + 1] = string.format('\\x%02x', data:byte(i)) end
    return table.concat(out)
end
if stringLib.bin2hex == nil then
    stringLib.bin2hex = function(data)
        data = _tostring(data or '')
        return (data:gsub('.', function(ch) return string.format('%02X', ch:byte()) end))
    end
end
if stringLib.hex2bin == nil then
    stringLib.hex2bin = function(data)
        data = _tostring(data or ''):gsub('%s+', '')
        return (data:gsub('(%x%x)', function(hex) return string.char(tonumber(hex, 16)) end))
    end
end
if stringLib.repeatString == nil then
    stringLib.repeatString = string.rep
end
stringLib.replace = stringLib.replace or replaceLiteral
stringLib.replaceAll = stringLib.replaceAll or function(data, pattern, replacement)
    local repl = _tostring(replacement == nil and '' or replacement):gsub('%$(%d)', '%%%1')
    local ok, result = _pcall(string.gsub, _tostring(data or ''), pattern, repl)
    if ok then return result end
    return replaceLiteral(data, pattern, replacement)
end
stringLib.append = stringLib.append or function(data, ...)
    local parts = { _tostring(data or '') }
    for i = 1, _select('#', ...) do
        parts[#parts + 1] = _tostring(({ ... })[i])
    end
    return table.concat(parts)
end
stringLib.random = stringLib.random or function(length, minChar, maxChar)
    local count = _tonumber(length) or 1
    local low = _tonumber(minChar) or 0
    local high = _tonumber(maxChar) or 255
    if count < 1 then count = 1 end
    if high < low then low, high = high, low end
    local out = {}
    for i = 1, count do out[i] = string.char(math.random(low, high)) end
    return table.concat(out)
end
stringLib.randomUUID = stringLib.randomUUID or function(compact)
    local template = 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'
    local uuid = template:gsub('[xy]', function(ch)
        local value = math.random(0, 15)
        if ch == 'y' then value = (value % 4) + 8 end
        return string.format('%x', value)
    end)
    if compact == true then uuid = uuid:gsub('%-', '') end
    return uuid
end
stringLib.UID = stringLib.UID or function() return string.randomUUID(false) end
stringLib.tonumber = stringLib.tonumber or function(data, default)
    local value = _tonumber(data)
    if value == nil then return default end
    return value
end
stringLib.randomMD5 = stringLib.randomMD5 or function()
    return string.md5(string.randomUUID(false)):upper()
end
stringLib.equal = stringLib.equal or function(self, other)
    return _tostring(self):lower() == _tostring(other):lower()
end
stringLib.eq = stringLib.eq or stringLib.equal
stringLib.toMusic = stringLib.toMusic or function(text) return _tostring(text) end
stringLib.subsum = stringLib.subsum or function(data, sub)
    data, sub = _tostring(data or ''), _tostring(sub or '')
    if sub == '' then return 0 end
    local count, start = 0, 1
    while true do
        local s, e = data:find(sub, start, true)
        if s == nil then break end
        count = count + 1
        start = e + 1
    end
    return count
end
stringLib.hashCode = stringLib.hashCode or function(data) return hashCode(data) end
stringLib.crc32 = stringLib.crc32 or function(data)
    local value = hostOk('crc32', _tostring(data or ''))
    if _type(value) == 'number' then return value end
    return 0
end

if stringLib.split == nil then
    stringLib.split = function(data, sep, limit)
        data, sep = _tostring(data or ''), _tostring(sep or '')
        local out = {}
        if sep == '' then
            for i = 1, #data do out[#out + 1] = data:sub(i, i) end
            return out
        end
        local limitCount = _tonumber(limit)
        local start = 1
        while true do
            if limitCount ~= nil and #out >= limitCount - 1 then
                out[#out + 1] = data:sub(start)
                break
            end
            local s, e = data:find(sep, start, true)
            if s == nil then
                out[#out + 1] = data:sub(start)
                break
            end
            out[#out + 1] = data:sub(start, s - 1)
            start = e + 1
        end
        return out
    end
end
if stringLib.startsWith == nil then
    stringLib.startsWith = function(data, prefix)
        data, prefix = _tostring(data or ''), _tostring(prefix or '')
        return data:sub(1, #prefix) == prefix
    end
end
if stringLib.endsWith == nil then
    stringLib.endsWith = function(data, suffix)
        data, suffix = _tostring(data or ''), _tostring(suffix or '')
        return suffix == '' or data:sub(-#suffix) == suffix
    end
end
if stringLib.trim == nil then
    stringLib.trim = function(data) return (_tostring(data or ''):gsub('^%s+', ''):gsub('%s+$', '')) end
end
if stringLib.ltrim == nil then
    stringLib.ltrim = function(data) return (_tostring(data or ''):gsub('^%s+', '')) end
end
if stringLib.rtrim == nil then
    stringLib.rtrim = function(data) return (_tostring(data or ''):gsub('%s+$', '')) end
end

-- ============================================================================
-- table 便捷函数（旧 VM 缺失时补齐）
-- ============================================================================
table.keys = table.keys or function(self)
    local out = {}
    for k in _pairs(self or {}) do out[#out + 1] = k end
    return out
end
table.values = table.values or function(self)
    local out = {}
    for _, v in _pairs(self or {}) do out[#out + 1] = v end
    return out
end
table.indexof = table.indexof or function(self, value, beginIndex)
    local start = _tonumber(beginIndex) or 1
    for i = start, #(self or {}) do
        if self[i] == value then return i end
    end
    return -1
end
table.map = table.map or function(self, fn)
    local out = {}
    for i = 1, #(self or {}) do out[i] = fn(self[i]) end
    return out
end
table.filter = table.filter or function(self, fn)
    local out = {}
    for i = 1, #(self or {}) do
        if fn(self[i]) then out[#out + 1] = self[i] end
    end
    return out
end
table.copy = table.copy or function(to, from)
    to = to or {}
    for k, v in _pairs(from or {}) do to[k] = v end
    return to
end
table.merge = table.merge or function(self, ...)
    local out = self or {}
    local sources = { ... }
    for i = 1, #sources do
        table.copy(out, sources[i])
    end
    return out
end
table.length = table.length or function(self)
    local count = 0
    for _ in _pairs(self or {}) do count = count + 1 end
    return count
end

-- 全局兼容别名（旧 VM 缺失时补齐）
if not iscallable(unzip) and _type(file) == 'table' then
    unzip = function(zipPath, target) return hostOk('unzip', _tostring(zipPath), _tostring(target)) == true end
end
if not iscallable(download) and _type(file) == 'table' then
    download = function(url, path) return file.download(url, path) end
end
if _type(gg) == 'table' then
    gg.download = gg.downloadFile
end
if file.mkdir == nil then
    file.mkdir = function(path) return hostOk('fileMkdir', path) == true end
end
if file.exists == nil then
    file.exists = function(path) return hostOk('fileExists', path) == true end
end

-- ============================================================================
-- 常用全局别名
-- ============================================================================
if not iscallable(toast) and _type(gg) == 'table' then
    function toast(text) return gg.toast(_tostring(text)) end
end
if not iscallable(alert) and _type(gg) == 'table' then
    function alert(...) return gg.alert(...) end
end
if not iscallable(choice) and _type(gg) == 'table' then
    function choice(...) return gg.choice(...) end
end
if not iscallable(multiChoice) and _type(gg) == 'table' then
    function multiChoice(...) return gg.multiChoice(...) end
end
if not iscallable(prompt) and _type(gg) == 'table' then
    function prompt(...) return gg.prompt(...) end
end
if not iscallable(sleep) and _type(gg) == 'table' then
    function sleep(ms) return gg.sleep(ms) end
end

-- ============================================================================
-- auto 模块（基于 input 命令的真实触摸注入）
-- ============================================================================
auto = auto or {}
auto.start = auto.start or function()
    local ready = hostOk('autoStart') == true
    if not ready then return false, '需要 Root 权限才能注入触摸事件' end
    return true
end
auto.click = auto.click or function(x, y) return hostOk('touchTap', _tonumber(x) or 0, _tonumber(y) or 0) == true end
auto.tap = auto.tap or function(x, y, milli)
    return hostOk('touchSwipe', _tonumber(x) or 0, _tonumber(y) or 0,
        _tonumber(x) or 0, _tonumber(y) or 0, _tonumber(milli) or 100) == true
end
auto.longClick = auto.longClick or function(x, y)
    return hostOk('touchSwipe', _tonumber(x) or 0, _tonumber(y) or 0,
        _tonumber(x) or 0, _tonumber(y) or 0, 1000) == true
end
auto.swipe = auto.swipe or function(startX, startY, endX, endY, milli)
    return hostOk('touchSwipe', _tonumber(startX) or 0, _tonumber(startY) or 0,
        _tonumber(endX) or 0, _tonumber(endY) or 0, _tonumber(milli) or 300) == true
end
auto.press = auto.press or function(x, y, milli)
    return hostOk('touchSwipe', _tonumber(x) or 0, _tonumber(y) or 0,
        _tonumber(x) or 0, _tonumber(y) or 0, _tonumber(milli) or 500) == true
end
auto.gesture = auto.gesture or function(milli, ...)
    local points = { ... }
    if #points < 2 then return false end
    for i = 1, #points - 1 do
        local first, second = points[i], points[i + 1]
        if _type(first) == 'table' and _type(second) == 'table' then
            auto.swipe(first[1], first[2], second[1], second[2], milli)
        end
    end
    return true
end
auto.gestures = auto.gestures or function(...)
    local groups = { ... }
    for i = 1, #groups do
        if _type(groups[i]) == 'table' then
            auto.gesture(_unpack(groups[i], 1, #groups[i]))
        end
    end
    return true
end

-- ============================================================================
-- elgg 命名空间
-- ============================================================================
elgg = elgg or {}
elgg.import = elgg.import or function(name)
    local key = _tostring(name or '')
    if key == 'material3' and _type(material3) == 'table' then return material3 end
    local value = rawget(_G, key)
    if value ~= nil then return value end
    return import(key)
end

-- 结束：兼容层加载完成
end
