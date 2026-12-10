-- ============================================================================
-- GGLwb Lua 预置函数库（每个脚本启动时自动加载，无需 require）
-- 包含：
--   1. gg.simp_ui(titles, buttons, funcs, info)  简化 UI 构建器
--   2. MusicPlayer                              音乐播放器函数库
-- ============================================================================

-- ---------------------------------------------------------------------------
-- 1. gg.simp_ui —— 兼容 ELGG / GGlua 的简化 UI
--    titles : {"标题1","标题2",...}
--    buttons: {{"按钮1","按钮2"},{"按钮A"}}         与标题一一对应
--    funcs  : {{{on,off},{fn}},{{fn}}}              与按钮一一对应；
--             只给一个函数 = 普通按钮，给两个函数 = 开关（开/关）
--    info   : {"作者","说明","版权",...}
-- ---------------------------------------------------------------------------
if gg and gg.simp_ui == nil then
    local simpState = {}

    function gg.simp_ui(titles, buttons, funcs, info)
        titles = titles or {}
        buttons = buttons or {}
        funcs = funcs or {}
        info = info or {}

        local function infoText()
            local lines = {}
            for i = 1, #info do
                lines[#lines + 1] = tostring(info[i])
            end
            return table.concat(lines, "\n")
        end

        while true do
            local tabs = {}
            for i = 1, #titles do
                tabs[#tabs + 1] = tostring(titles[i])
            end
            tabs[#tabs + 1] = "脚本信息"
            tabs[#tabs + 1] = "退出"

            local ti = gg.choice(tabs, 1, "请选择分类")
            if ti == nil then return end
            if ti == #tabs then return end
            if ti == #tabs - 1 then
                gg.alert(infoText())
            else
                local names = {}
                local keys = {}
                local list = buttons[ti] or {}
                for bi = 1, #list do
                    local st = ""
                    if simpState[ti] and simpState[ti][bi] then st = "  [已开启]" end
                    names[#names + 1] = tostring(list[bi]) .. st
                    keys[#keys + 1] = bi
                end
                names[#names + 1] = "返回"

                local bi = gg.choice(names, 1, tostring(titles[ti] or "功能"))
                if bi ~= nil and bi ~= #names then
                    local real = keys[bi]
                    local f = (funcs[ti] or {})[real]
                    if type(f) == "table" then
                        simpState[ti] = simpState[ti] or {}
                        local nowOn = not simpState[ti][real]
                        simpState[ti][real] = nowOn
                        local fn = nowOn and f[1] or (f[2] or f[1])
                        if type(fn) == "function" then
                            local ok, msg = pcall(fn)
                            if not ok then gg.alert("执行出错: " .. tostring(msg)) end
                        end
                    elseif type(f) == "function" then
                        local ok, msg = pcall(f)
                        if not ok then gg.alert("执行出错: " .. tostring(msg)) end
                    end
                end
            end
        end
    end
end

-- ---------------------------------------------------------------------------
-- 2. MusicPlayer —— 音乐播放器函数库
-- ---------------------------------------------------------------------------
if MusicPlayer == nil then
    MusicPlayer = {}
    MusicPlayer.playlist = {}
    MusicPlayer.currentIndex = 1
    MusicPlayer.isPlaying = false
    MusicPlayer.volume = 50

    function MusicPlayer:addSong(name, url, artist)
        table.insert(self.playlist, {
            name = name,
            url = url,
            artist = artist or "未知歌手"
        })
        return "已添加: " .. name
    end

    function MusicPlayer:removeSong(index)
        if index > 0 and index <= #self.playlist then
            local name = self.playlist[index].name
            table.remove(self.playlist, index)
            return "已移除: " .. name
        end
        return "无效索引"
    end

    function MusicPlayer:play(index)
        if index then self.currentIndex = index end
        if #self.playlist == 0 then return "播放列表为空" end
        local song = self.playlist[self.currentIndex]
        self.isPlaying = true
        if gg and gg.playMusic then
            pcall(gg.playMusic, song.url)
        end
        return "正在播放: " .. song.name .. " - " .. song.artist
    end

    function MusicPlayer:pause()
        if self.isPlaying then
            self.isPlaying = false
            return "已暂停"
        end
        return "没有在播放"
    end

    function MusicPlayer:resume()
        if not self.isPlaying and #self.playlist > 0 then
            self.isPlaying = true
            return "继续播放: " .. self.playlist[self.currentIndex].name
        end
        return "没有可恢复的播放"
    end

    function MusicPlayer:next()
        if #self.playlist == 0 then return "播放列表为空" end
        self.currentIndex = self.currentIndex + 1
        if self.currentIndex > #self.playlist then self.currentIndex = 1 end
        return self:play(self.currentIndex)
    end

    function MusicPlayer:prev()
        if #self.playlist == 0 then return "播放列表为空" end
        self.currentIndex = self.currentIndex - 1
        if self.currentIndex < 1 then self.currentIndex = #self.playlist end
        return self:play(self.currentIndex)
    end

    function MusicPlayer:setVolume(vol)
        vol = math.max(0, math.min(100, vol))
        self.volume = vol
        return "音量已设置为: " .. vol
    end

    function MusicPlayer:showPlaylist()
        if #self.playlist == 0 then return "播放列表为空" end
        local result = "===== 播放列表 =====\n"
        for i, song in ipairs(self.playlist) do
            local mark = (i == self.currentIndex and self.isPlaying) and " > " or "   "
            result = result .. mark .. i .. ". " .. song.name .. " - " .. song.artist .. "\n"
        end
        return result
    end

    function MusicPlayer:clear()
        self.playlist = {}
        self.currentIndex = 1
        self.isPlaying = false
        return "播放列表已清空"
    end

    function MusicPlayer:shuffle()
        if #self.playlist <= 1 then return "列表太短，无法随机" end
        for i = #self.playlist, 2, -1 do
            local j = math.random(i)
            self.playlist[i], self.playlist[j] = self.playlist[j], self.playlist[i]
        end
        self.currentIndex = 1
        return "已随机打乱播放列表"
    end
end
