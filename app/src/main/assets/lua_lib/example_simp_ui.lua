local function testFunc()
    gg.alert("TEST OK")
    print("TEST OK")
end
function on()
gg.alert("TEST ON")
end
function off()
gg.alert("TEST OFF")
end

gg.simp_ui(
    {"标题1","标题2","标题3"},--标题栏配置 一维表
    {{"按钮1-1","按钮1-2"},{"按钮2-1","按钮2-2"},{"按钮3-1","按钮3-2","按钮3-3","按钮3-4"}},--按钮配置 二维表
    {
    {{on,off},{testFunc}},--on为开函数 off为关函数会出现开关 如果只传入开函数就只会出现按钮不会出现开关
    {{testFunc,testFunc},{testFunc}},
    {{testFunc},{testFunc,testFunc},{testFunc,testFunc},{testFunc,testFunc}}
    },--函数配置 三维表 注意结构 函数和按钮对应
    {
    "作者名字",
    "脚本功能说明{123[123]}",--{显示文字[复制的文字]} 蓝色文字可复制123
    "脚本说明",
    "© 2025 著作权人"
    }--信息 一维表
)
--语法gg.simp_ui(参数一标题栏文字,参数二按钮文字,参数三luafunction,参数四脚本作者说明)
