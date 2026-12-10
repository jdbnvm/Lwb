local count = 0

local controlPage = ui.column {
    ui.text { id = 'status', text = '就绪' },
    ui.button {
        label = '更新文本',
        filled = true,
        onClick = function()
            count = count + 1
            ui.update('status', { text = '按钮已点击 ' .. count .. ' 次' })
        end
    },
    ui.radioGroup {
        id = 'mode',
        label = '运行模式',
        items = { '模式 A', '模式 B' },
        selectedIndex = 1,
        onSelect = function(index)
            ui.update('mode', { selectedIndex = index })
            ui.update('status', { text = '已选择模式 ' .. index })
        end
    }
}

local settingsPage = ui.column {
    ui.switch {
        id = 'enabled',
        label = '启用功能',
        checked = false,
        onChange = function(value)
            ui.update('enabled', { checked = value })
            ui.update('switchText', { text = '当前状态：' .. tostring(value) })
        end
    },
    ui.text { id = 'switchText', text = '当前状态：false' }
}

local tree = ui.column {
    ui.tabs({
        id = 'mainTabs',
        items = { '控制', '设置' },
        selectedIndex = 1,
        onSelect = function(index)
            ui.update('mainTabs', { selectedIndex = index })
        end
    }, {
        controlPage,
        settingsPage
    })
}

-- 保持默认 modal 事件循环；点球收起/展开不会结束脚本。
ui.show(tree, {
    mode = 'floating',
    title = 'Lua 悬浮面板',
    ballText = 'Lua'
})
