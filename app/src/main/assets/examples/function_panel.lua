local verbose = false

gg.addFunction {
    id = 'verbose_log',
    name = '详细日志',
    category = '脚本',
    description = '开关后立即输出当前状态',
    onChange = function(enabled)
        verbose = enabled
        gg.toast('详细日志：' .. tostring(enabled))
        if verbose then print('[FunctionPanel] verbose logging enabled') end
    end
}

gg.addFunction {
    id = 'target_status',
    name = '目标状态',
    category = '调试',
    description = '开启时读取当前授权调试目标信息',
    onChange = function(enabled)
        if not enabled then
            gg.toast('目标状态提示已关闭')
            return
        end
        local info = gg.getTargetInfo()
        if info then
            print('[Target] ' .. tostring(info.label) .. ' pid=' .. tostring(info.pid))
            gg.toast('目标：' .. tostring(info.label))
        else
            gg.toast('尚未附加目标进程')
        end
    end
}

gg.addFunction {
    id = 'breakpoint_count',
    name = '断点数量',
    category = '调试',
    description = '开启时通过新增 Lua API 查询断点列表',
    onChange = function(enabled)
        if not enabled then
            gg.toast('断点数量提示已关闭')
            return
        end
        local result, err = gg.manageBreakpoints({ action = 'list' })
        if result then
            gg.toast('当前断点：' .. tostring(result.count) .. ' 个')
        else
            gg.toast('查询失败：' .. tostring(err))
        end
    end
}

gg.showFunctionPanel {
    title = 'Lua 功能面板',
    subtitle = '搜索、分类和即时开关',
    ballText = '功能',
    scriptPath = '/sdcard/Download/script.lua'
}
