# 官方验证、官方卡网(企业)等更多产品：

[www.xiaoman.top](https://www.xiaoman.top)



# 其他：

[ELGG加密介绍](ELGG加密套餐介绍.md)

[绘制函数文档](DrawGG绘制函数.md)

[ImGui函数文档](ImGui函数文档.md)



# \_ENV

> \_ENV 是全局环境变量

[以文本方式查看](https://gitee.com/xiaomanyun/elgg/raw/main/ELGG%E5%87%BD%E6%95%B0%E5%BA%93%E6%96%87%E6%A1%A3.md)

> 保存起来方便搜索

所有参数名为 root 的都表示是否使用 root 权限执行函数，一般是 boolean 类型



## 1.2.6 更新内容

### auto（触摸函数）

> 基于无障碍模式自动点击

x：屏幕 x 坐标

y：屏幕 y 坐标

[示例脚本](demo/auto/auto测试.lua)

#### auto.start

> 使用 auto 类库之前，需要先启动一下服务(一些初始化工作，和判断当前用户是否开启无障碍)

| 返回值类型       |
| ---------------- |
| boolean, [error] |

~~~lua
assert(auto.start())
local x = device.getWidth
local y = device.getHeight
gg.setVisible(false)
gg.sleep(500)
auto.swipe(0, y, x, y, 500) -- 由左向右滑动屏幕
~~~

#### auto.click

> 短暂点击屏幕坐标，固定耗时100毫秒

| 参数名 | 必须 | 类型   |
| :----- | ---- | ------ |
| x      | 是   | number |
| y      | 是   | number |

#### auto.longClick

> 长按屏幕坐标，固定耗时1000毫秒

| 参数名 | 必须 | 类型   |
| :----- | ---- | ------ |
| x      | 是   | number |
| y      | 是   | number |

#### auto.tap

> 点击屏幕

| 参数名 | 必须 | 类型   | 说明         |
| :----- | ---- | ------ | ------------ |
| x      | 是   | number |              |
| y      | 是   | number |              |
| milli  | 是   | number | 耗时（毫秒） |

#### auto.swipe

> 滑动屏幕

| 参数名 | 必须 | 类型   | 说明         |
| :----- | ---- | ------ | ------------ |
| startX | 是   | number | 开始X坐标    |
| startY | 是   | number | 开始Y坐标    |
| endX   | 是   | number | 结束X坐标    |
| endY   | 是   | number | 结束Y坐标    |
| milli  | 是   | number | 耗时（毫秒） |

#### auto.press

> 模拟按住坐标

| 参数名 | 必须 | 类型   | 说明         |
| :----- | ---- | ------ | ------------ |
| x      | 是   | number |              |
| y      | 是   | number |              |
| milli  | 是   | number | 耗时（毫秒） |

#### auto.gesture

> 模拟手势操作

| 参数名 | 必须 | 类型   | 说明         |
| :----- | ---- | ------ | ------------ |
| milli  | 是   | number | 耗时（毫秒） |
| xy1    | 是   | table  | 坐标信息     |
| xy2    | 否   | table  | 坐标信息     |
| xyn... |      |        |              |

> 坐标信息可以有多个

#### auto.gestures

> 同时模拟多个手势

| 参数名 | 必须 | 类型  | 说明               |
| :----- | ---- | ----- | ------------------ |
| xy1    | 是   | table | auto.gesture的参数 |
| xy2    | 否   | table | auto.gesture的参数 |
| xyn... |      |       |                    |

> 坐标信息可以有多个



### material3

> 使用 material3 库

```lua
local material3 = elgg.import("material3") -- 导入 m3 库
context = material3:getContext() -- 获取 m3 库的 context (不要用 local，不然 loadlayout 加载不了)
```

[示例脚本](demo/material3/material3测试.lua)

[res资源id表](material3/material3资源id表.xml)



## 开发者模式 (搜索模式) (1.2.5及以上版本)

> 开启后即可回到原版GG的UI，可使用搜索按钮等
脚本执行 devMode() 即可进入开发者模式
再执行一遍即可退出

```lua
devMode() -- 进入开发者模式 (搜索模式)

-- 添加 isDevMode 函数，用于判断当前是否处于开发者模式：
if isDevMode() then
    print("是开发者模式")
else
    print("不是开发者模式")
end
```



## 免Root模式 (共享UID) (1.2.5及以上版本)

> 使用共享UID实现免Root跨进程

[视频教程](https://b23.tv/7o2Jvv9)

> 判断当前是否处于免Root(共享UID)模式

```lua
isSharedUid() -- 返回 true / false
```



## devTool (开发者工具) (1.2.5及以上版本)

[示例脚本](demo/devTool/devTool测试.lua)

#### 导入 devTool 模块

```lua
-- 需要：ELGG版本 >= 1.2.5
-- 下载：https://www.xiaoman.top/elgg

elgg.import("devTool") -- 导入 devTool 模块

if devTool == nil then
    gg.alert("devTool 模块导入失败！")
end
```

#### devTool.parseLuaCode

> 源代码语法解析

```lua
local AST = devTool.parseLuaCode("print(111)")
print(AST)
```

#### devTool.disassemble

> 反汇编 (拆卸) (自动识别垃圾，无视刷内存，支持伪代码)
>
> 默认会对非 ASCII 编码字符进行转义
>
> 第 2 个参数：汇编码中是否使用原始字符串 (不转义)
>
> 第 3 个参数：伪代码中是否使用原始字符串 (不转义)

```lua
local lasm_code = devTool.disassemble(bytecode, false, false) -- 第 2, 3 个参数可不填，默认都是 false
print(lasm_code)
```

#### devTool.assemble

> 汇编，将反汇编 (拆卸) 后的内容组装回去

```lua
local bytecode = devTool.assemble(lasm_code)
print(bytecode)
```

#### devTool.compileLuaCode

> 编译 Lua 源代码

```lua
local bytecode = devTool.compileLuaCode("print(111)")
print(bytecode)
```

#### devTool.freeEncrypt

> 免费加密 (源代码和字节码均可加密)

```lua
local encrypt = devTool.freeEncrypt("print(111)")
print(encrypt)
```




## 全局函数

#### is64 (1.2.5及以上版本)

> 判断ELGG自身是否是64位运行

```lua
is64() -- 返回 true / false
```

#### loopFindGG (1.2.4及以上版本)

> 循环查找其他GG 修改器

```lua
-- 加到脚本第一行即可，脚本运行期间检查到其他GG会提示信息并结束当前脚本
loopFindGG()
```

#### runCmdSu (1.2.4及以上版本)

> 执行命令 (对比su -c，兼容性更高，但权限略低于su -c)
```lua
print(runCmdSu({"echo", "123"}))
```

#### killGG

> 杀死其它 GG 修改器

```lua
-- 加到脚本第一行即可，函数运行杀死一次其它GG
killGG()
```

#### loopKillGG

> 循环杀死其它 GG 修改器

```lua
-- 加到脚本第一行即可，脚本运行期间就可以杀死其它GG
loopKillGG()
```

#### switch

> switch 函数

| 参数名 | 类型   | 描述 |
| :----- | ------ | ---- |
| item   | object | 对象 |

```lua
-- ELGG 1.0.1
-- 写法1
getType = {
    ['F'] = 16,
    ['E'] = 64,
    ['D'] = 4,
    ['Q'] = 32,
    ['default'] = "无匹配数据类型",
}

--判断键值 打印对应内容16
print(switch(getType)('F'))
--打印无匹配数据类型
print(switch(getType)('W'))

--写法2
getValue = switch ({
    ['1'] = function()
        gg.alert("匹配到数字1")
    end,
    ['2'] = function()
        gg.alert("匹配到数字2")
    end,
    ['3'] = function()
        gg.alert("匹配到数字3")
    end,
    ['4'] = function()
        gg.alert("匹配到数字4")
    end,
    -- 如果不注释 调用不存在的就会返回 default 对应的值
    -- 如果注释没有找到对应的key 就会返回 false
    --[[
	['default'] =  function()
		gg.alert("无匹配项")
	end,
	]]
})
v1 = getValue('1')
if v1 then
    v1()
end
v5 = getValue('5')
if v5 then
    v5()
end
```

#### newShell

> 创建shell进程

| 参数名 | 类型    | 必填 | 说明                                    |
| :----- | ------- | ---- | --------------------------------------- |
| root   | boolean | 否   | 如果root == true 则使用 su, 否则使用 sh |

| 返回值名称      | 类型  |
| --------------- | ----- |
| [shell](#shell) | table |



#### shell

> 由 newShell 创建



##### read

> 读取结果

| 返回值类型 |
| ---------- |
| string     |



##### write

> 异步写入cmd, 意味着不会立刻获得执行结果

| 参数名 | 类型   | 必填 | 说明      |
| :----- | ------ | ---- | --------- |
| cmd    | string | 是   | shell命令 |



##### cmd

> 同步写入cmd,会等待执行结果,并返回

| 参数名 | 类型   | 必填 | 说明      |
| :----- | ------ | ---- | --------- |
| cmd    | string | 是   | shell命令 |

| 返回值类型 |
| ---------- |
| string     |



##### exec

> 执行cmd

| 参数名 | 类型   | 必填 | 说明     |
| :----- | ------ | ---- | -------- |
| name   | string | 是   | 命令名称 |
| args   | ...    | 否   | 参数     |

| 返回值类型 |
| ---------- |
| string     |



##### execFile

> 使用cmd执行二进制文件

| 参数名 | 类型   | 必填 | 说明               |
| :----- | ------ | ---- | ------------------ |
| path   | string | 是   | 二进制文件绝对路径 |

| 返回值类型 |
| ---------- |
| string     |



##### destroy

> 销毁shell进程



> 示例

~~~lua
local shell = newShell(true)
print('cmd', shell.cmd('echo "hello"'))
print('exec', shell.exec('echo', 'hello'))
print('write', shell.write('sleep 1\necho "我睡了1秒钟"')) -- 睡眠1秒,这里并不会堵塞,因为write是异步写入cmd命令
gg.sleep(1100)
print('read', shell.read()) -- 我睡了1秒钟
~~~


#### isFrameworkDisabler

> 检查是否是框架环境运行

| 参数名 | 类型    | 描述                    |
| :----- | ------- | ----------------------- |
| bool   | boolean | 可选 不传会禁止框架运行 |

```lua
-- 检查当前是否框架运行
-- 什么也不传
-- 如果是框架就会停止运行脚本
-- 如果传false
-- 就会返回真机或者框架
-- 不传会禁止框架运行
print(isFrameworkDisabler())
--- print(isFrameworkDisabler(false)) -- 真机 | 框架
```

#### drawText (1.2.5及以上版本)

> 屏幕显示水印

| 参数名   | 类型     |
| :------- | -------- |
| str      | LuaValue |
| color    | LuaValue |
| x        | LuaValue |
| y        | LuaValue |
| fontsize | LuaValue |

| 返回值名称 | 类型    |
| ---------- | ------- |
| hide         | function |
| show       | function  |
| update       | function  |
| remove       | function  |

```lua
local draw = drawText("水印1", "#ffffff", 100, 500)
draw.hide() -- 隐藏
draw.show() -- 显示
draw.update("水印2", "#ffffff", 100, 100) -- 更新
draw.remove() -- 删除

gg.sleep(5000)
```

#### drawText (全版本兼容)

> 屏幕显示水印

| 参数名   | 类型     |
| :------- | -------- |
| str      | LuaValue |
| color    | LuaValue |
| x        | LuaValue |
| y        | LuaValue |
| fontsize | LuaValue |

```lua

--[[
arg1 string 显示字符串
arg2 string 十六进制颜色
arg3 int x坐标
arg4 int y坐标
arg5 int 字体大小
]]
drawText("我是字符串22222","#ff0000",0,0)
drawText("我是字符串2555","#ff0000",100,180)
drawText("我是字符串2","#ff0000",200,230,40)

gg.sleep(5000)
```

#### isNil

> 判断数据类型是否为 nil

| 参数名 | 类型     |
| :----- | -------- |
| data   | LuaValue |

| 返回值名称 | 类型    |
| ---------- | ------- |
| ok         | boolean |
| type       | string  |

#### isBoolean

> 判断数据类型是否为 boolean

| 参数名 | 类型     |
| :----- | -------- |
| data   | LuaValue |

| 返回值名称 | 类型    |
| ---------- | ------- |
| ok         | boolean |
| type       | string  |

#### isNumber

> 判断数据类型是否为 number

| 参数名 | 类型     |
| :----- | -------- |
| data   | LuaValue |

| 返回值名称 | 类型    |
| ---------- | ------- |
| ok         | boolean |
| type       | string  |

#### isString

> 判断数据类型是否为 string

| 参数名 | 类型     |
| :----- | -------- |
| data   | LuaValue |

| 返回值名称 | 类型    |
| ---------- | ------- |
| ok         | boolean |
| type       | string  |

#### isTable

> 判断数据类型是否为 table

| 参数名 | 类型     |
| :----- | -------- |
| data   | LuaValue |

| 返回值名称 | 类型    |
| ---------- | ------- |
| ok         | boolean |
| type       | string  |

#### isFunction

> 判断数据类型是否为 function

| 参数名 | 类型     |
| :----- | -------- |
| data   | LuaValue |

| 返回值名称 | 类型    |
| ---------- | ------- |
| ok         | boolean |
| type       | string  |

#### isUserdata

> 判断数据类型是否为 userdata

| 参数名 | 类型     |
| :----- | -------- |
| data   | LuaValue |

| 返回值名称 | 类型    |
| ---------- | ------- |
| ok         | boolean |
| type       | string  |

#### isThread

> 判断数据类型是否为 thread

| 参数名 | 类型     |
| :----- | -------- |
| data   | LuaValue |

| 返回值名称 | 类型    |
| ---------- | ------- |
| ok         | boolean |
| type       | string  |

#### import

> 导入 java 类

| 参数名    | 类型   | 说明                        |
| :-------- | ------ | --------------------------- |
| className | string | 支持泛型，例如 java.lang.\* |

| 返回值名称 | 类型            |
| ---------- | --------------- |
| Class      | java.lang.Class |

> 示例

```lua
local File = import('java.io.File')
local sdcard = File('/sdcard/') -- java.io.File
print(sdcard:isFile()) -- false

```

#### getLoadingBox

> 获取加载框

| 参数名 | 类型   | 必填 | 说明       |
| :----- | ------ | ---- | ---------- |
| text   | string | 是   | 显示的文字 |

| 返回值名称 | 类型  |
| ---------- | ----- |
| LoadingBox | table |

> LoadingBox

| 字段名 | 类型     | 说明       |
| ------ | -------- | ---------- |
| 显示   | function | 显示加载框 |
| 关闭   | function | 关闭加载框 |

> 示例

```lua
print(getLoadingBox)
弹框 = getLoadingBox("显示Loading...")
print(弹框)
弹框["显示"]()
gg.sleep(5000)
弹框["关闭"]()
```

#### printf

> 打印格式化内容

| 参数名 | 类型   | 必填 | 说明     |
| :----- | ------ | ---- | -------- |
| format | string | 是   | 占位格式 |
| vararg | ...    | 是   |          |

> 示例

```lua
printf('你好,我叫%s', 'elgg')
```

#### checkPkg

> 验证包名/进程,如果包名已经启动,则自动选择,否则弹出选择启动框

| 参数名  | 类型  | 必填 | 说明     |
| :------ | ----- | ---- | -------- |
| pkgList | table | 是   | 包名列表 |

| 返回值类型 | 说明             |
| ---------- | ---------------- |
| string     | 返回选择后的包名 |

```lua
checkPkg({'游戏包名'})
```

#### checkSign

> 校验修改器签名 MD5

| 参数名   | 类型  | 必填 | 说明     |
| :------- | ----- | ---- | -------- |
| signList | table | 是   | MD5 列表 |

| 返回值类型 | 说明                                                                    |
| ---------- | ----------------------------------------------------------------------- |
| boolean    | 只要修改器签名 MD5 符合参数 MD5 列表中的任意一个,都为 true,否则为 false |

#### checkMD5

> 校验修改器 MD5

| 参数名  | 类型  | 必填 | 说明     |
| :------ | ----- | ---- | -------- |
| md5List | table | 是   | MD5 列表 |

| 返回值类型 | 说明                                                                |
| ---------- | ------------------------------------------------------------------- |
| boolean    | 只要修改器 MD5 符合参数 MD5 列表中的任意一个,都为 true,否则为 false |

#### checkXposed

> 如果运行环境安装了 xposed 则会报错异常

| 参数名 | 类型   | 必填 | 说明         |
| :----- | ------ | ---- | ------------ |
| error  | string | 否   | 报错时的提示 |

#### callAsyncTask

> 执行异步任务

| 参数名 | 类型     | 必填 | 说明             |
| :----- | -------- | ---- | ---------------- |
| func   | function | 是   | 后台线程执行任务 |

#### getAbsTime

> 获取绝对时间戳(从网络获取,非本地)

| 返回值类型 | 说明                              |
| :--------- | --------------------------------- |
| number     | 网络时间戳，和 os.time() 格式一样 |

#### image

> 显示图片

| 参数名     | 类型   | 必填 | 说明                        |
| :--------- | ------ | ---- | --------------------------- |
| src[^src]: | string | 是   |                             |
| \_         | \_     | 否   | 该参数弃用，直接写 nil 即可 |
| msg        | string | 否   | 提示信息                    |

#### hashCode

> 获取数据的 hashCode

| 参数名 | 类型     |
| ------ | -------- |
| data   | LuaValue |

| 返回值类型 |
| :--------- |
| number     |

#### setScreenshots

> 禁止录屏

| 参数名 | 类型    |
| ------ | ------- |
| bool   | boolean |

```lua
setScreenshots(true)
```

#### setOnAudioListener

> 监听声音变化

| 参数名   | 类型     |
| -------- | -------- |
| 回调函数 | function |

```lua
print(setOnAudioListener(function(str)
    -- 增加 减少
    if str == "增加" then
        -- 操作
    elseif str == "减少" then
        -- 操作
    elseif str == "无变化" then -- 有可能按了音量键，但是音量没有变化
        -- 操作
    end
    print(str)
end))
```

#### setOnExitListener

> 设置脚本结束事件
>
> 旧名 setExitEvent

| 参数名   | 类型     | 必填 | 说明           |
| :------- | -------- | ---- | -------------- |
| callback | function | 是   | 脚本结束后执行 |
| name     | string   | 否   | 事件名称       |

| 返回值 | 类型     | 说明             |
| ------ | -------- | ---------------- |
| remove | function | 调用后移除该事件 |

```lua
res = setOnExitListener(function()
	gg.alert("脚本结束了")
    -- 执行 关闭/销毁对象 的代码，防止内存泄露
end)
-- res["remove"]()
res.remove()
```
---

## luajava

#### luajava.getMethod2

> 获取指定类的方法
> 当变量名和方法名冲突的时候可以调用这个方法
> 

| 参数名    | 类型   | 必填 | 说明 |
| :-------- | ------ | ---- | ---- |
| class | userdata | 是   | 类变量 |
| funName | string | 是   | 方法名 |

| 返回值类型            | 类名            |
| --------------------- | --------------- |
| function | java.lang.Class |

~~~lua
--[[
a 字段
a方法 两个参数
a方法 一个参数
]]

-- 查找并加载 Java 类
qtClass = luajava.bindClass("android.ext.qt2")
shell = "666"
-- print(qtClass.a)
-- b方法 接受第一个参数 并返回
print(qtClass.b)
print(qtClass.b(shell))

-- print(qtClass.a(shell))

print(luajava.getMethod2(qtClass,"a"))
local s = "a方法"
print(luajava.getMethod2(qtClass,"a")(s))

~~~


#### luajava.bindClass

> 获取Class
>
> java.lang.Class#forName(java.lang.String)

| 参数名    | 类型   | 必填 | 说明 |
| :-------- | ------ | ---- | ---- |
| className | string | 是   | 类名 |

| 返回值类型            | 类名            |
| --------------------- | --------------- |
| userdata\|false,error | java.lang.Class |

~~~lua
local Object = luajava.bindClass('java.lang.Object')
local o = Object()
print(o:getClass() == Object) -- true
~~~




#### luajava.newInstance

> 创建对象并且实例化

| 参数名    | 类型   | 必填 | 说明     |
| :-------- | ------ | ---- | -------- |
| className | string | 是   | 类名     |
| vararg    | ...    | 否   | 构造参数 |

| 返回值类型 | 类名             |
| ---------- | ---------------- |
| userdata   | java.lang.Object |

~~~lua
local o = luajava.newInstance('java.lang.Object')
print(o:hashCode())
~~~


#### luajava.new

> 创建对象

| 参数名 | 类型     | 必填 | 说明     |
| :----- | -------- | ---- | -------- |
| class  | userdata | 是   | 类名     |
| vararg | ...      | 否   | 构造参数 |

| 返回值类型 | 类名             |
| ---------- | ---------------- |
| userdata   | java.lang.Object |

~~~lua
local Object = luajava.bindClass('java.lang.Object')
local o = luajava.new(Object)
print(o:getClass() == Object) -- true
~~~




#### luajava.createProxy

> 创建代理

| 参数名         | 类型   | 必填 | 说明     |
| :------------- | ------ | ---- | -------- |
| interfaceName  | string | 是   | 接口类名 |
| proxyMethodMap | table  | 是   | 代理方法 |

| 返回值类型 |
| ---------- |
| userdata   |



#### luajava.astable

> 数组转table

| 参数名 | 类型     | 必填 | 说明                                     |
| :----- | -------- | ---- | ---------------------------------------- |
| list   | userdata | 是   | 需要满足 java.lang.Class#isArray == true |

| 返回值类型 |
| ---------- |
| table      |



#### luajava.getMethods

> 获取对象方法数组

| 参数名    | 类型   | 必填 | 说明 |
| :-------- | ------ | ---- | ---- |
| className | string | 是   | 类名 |

| 返回值类型 |
| ---------- |
| table      |





#### luajava.runOnUiThread

> 异步运行UI线程，其实和 luajava.postMain 一样都是UI线程，luajava.postMain 是同步，支持参数并且捕获异常
>
> 它的 Looper 来此 android.os.Looper.getMainLooper()

| 参数名 | 类型     | 必填 | 说明     |
| :----- | -------- | ---- | -------- |
| run    | function | 是   | 回调方法 |



#### luajava.instanceOf

> 判断数据是否为某种类

| 参数名 | 类型     | 必填 | 说明   |
| :----- | -------- | ---- | ------ |
| data   | userdata | 是   |        |
| Class  | userdata | 是   | 目标类 |

| 返回值类型 |
| ---------- |
| boolean    |

> 示例

~~~lua
local f = luajava.newInstance('java.io.File', gg.getFile())
print(luajava.instanceOf(f, luajava.bindClass('java.io.File')))
-- true

local o = luajava.newInstance('java.lang.Object')
print(luajava.instanceOf(o, luajava.bindClass('java.io.File')))
-- false
~~~


#### 布局相关

##### loadlayout

> 加载布局

| 参数名 | 类型     | 必填 | 说明     |
| :----- | -------- | ---- | -------- |
| info   | table    | 是   | 布局信息 |

>布局信息

| 字段名称    | 类型     | 必选 | 说明                                                 |
| ----------- | -------- | ---- | ---------------------------------------------------- |
| 1           | userdata | 是   | 布局的类                                             |
| 2           | table    | 否   | 可被ipairs遍历的索引,除了1,其它都是 子控件的布局信息 |
| 其它key字段 | LuaValue | 否   | 和xml控件作用一样                                    |



| 返回值类型 | 类名                    | 说明               |
| ---------- | ----------------------- | ------------------ |
| userdata   | 根据参数 info[1] 来决定 | 不可以setmetatable |

> 示例

~~~lua
local view = loadlayout({
	LinearLayout,
	...
})
~~~



##### luajava.newId

> 获取一个从 0x8f000000 开始的id

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| ID名称 | string | 是   |

| 返回值类型 |
| ---------- |
| number     |





##### luajava.getIdView

> 获取id对应的组件

| 参数名 | 类型   | 必填 | 说明                                         |
| :----- | ------ | ---- | -------------------------------------------- |
| ID名称 | string | 是   | 必须是 [luajava.newId][#luajavanewId] 创建的 |

| 返回值类型 | 类名              |
| ---------- | ----------------- |
| userdata   | android.view.View |




---

## gg

[**原生函数**传送门](http://gg.tpa-wy.top/help/classgg.html "原生函数")

#### gg.checkPause

> 循环检测游戏是否被暂停，检测到被暂停则退出脚本

| 参数名      | 类型    | 必填 | 说明                                        |
| :---------- | ------- | ---- | ------------------------------------------- |
| packageName | string  | 是   | 要检测的游戏的包名                          |
| intervals   | number  | 否   | 循环检测间隔(毫秒)(默认2000)                |
| run         | boolean | 否   | 是否开启检测(默认true，填false即可停止检测) |

> 示例

```lua
gg.checkPause("bin.mt.plus") -- 开启循环检测，检测间隔为默认2000毫秒(2秒)
gg.checkPause("bin.mt.plus", 1000) -- 开启循环检测，检测间隔为1000毫秒(1秒)
gg.checkPause("bin.mt.plus", 1000, true) -- 同上
gg.checkPause("bin.mt.plus", 1000, false) -- 关闭循环检测
```

#### gg.hide

> 隐藏或显示 gg 悬浮窗
> | 参数名 | 类型 | 必填 | 说明 |
> | ------ | ------- | ------- |
> | bool | boolean |是 | 命令 |

| 参数名 | 类型    | 必填 | 说明                     |
| :----- | ------- | ---- | ------------------------ |
| bool   | boolean | 是   | true 隐藏 false 取消隐藏 |

> 示例

```lua
--隐藏GG悬浮窗
gg.hide(true)

--取消隐藏
gg.hide(false)
```

#### gg.setIcon

> 设置 GG 悬浮窗图标

| 参数名 | 类型                  | 必填 | 说明                     |
| :----- | --------------------- | ---- | ------------------------ |
| src    | string\|number\|resid | 是   | 本地文件或 url 或 资源id |

[查看示例脚本](demo/gg/gg.setIcon.lua)

#### gg.playMusic

> 播放音乐

| 参数名 | 类型   | 必填 | 说明                                                           |
| :----- | ------ | ---- | -------------------------------------------------------------- |
| path   | string | 是   | 本地资源为绝对路径,在线资源为 URL 链接,如果 path=stop 则是停止，(path=pauseoff 则是停止，path=pauseon 则是继续播放[1.1.7版本生效]) |
| second   | number | 是   | 指定播放秒数[1.1.7版本生效]|

#### gg.playVideo

> 播放视频

| 参数名 | 类型   | 必填 | 说明                                                           |
| :----- | ------ | ---- | -------------------------------------------------------------- |
| path   | string | 是   | 本地资源为绝对路径,在线资源为 URL 链接,如果 path=stop 则是暂停 |

#### gg.command

> 执行命令

[Linux 命令大全]("https://m.runoob.com/linux/linux-command-manual.html")

| 参数名 | 类型   | 必填 | 说明 |
| :----- | ------ | ---- | ---- |
| cmd    | string | 是   | 命令 |

| 返回值类型 |
| ---------- |
| string     |

> 示例

```lua
print(gg.command('ls'))
```

#### gg.isVPN

> 当前设备是否使用 VPN(网络代理)

| 返回值类型 |
| ---------- |
| boolean    |

> 示例

```lua
if gg.isVPN() then
	gg.alert('请关闭网络代理!')
	os.exit()
    return
end
```

#### gg.getProcess

> 获取正在运行中的进程

| 返回值类型 | 说明                                               |
| ---------- | :------------------------------------------------- |
| table      | 从 0 开始,每个元素包含 2 个字段 cmdLine 和 process |

#### gg.setProcess

> 设置当前选择进程

| 参数名  | 类型           | 必填 | 说明             |
| :------ | -------------- | ---- | ---------------- |
| cmdline | number, string | 是   | 索引或者进程名称 |

#### gg.getConfig

> 获取修改器的配置

| 参数名 | 类型           | 必填 | 说明            |
| :----- | -------------- | ---- | --------------- |
| id     | number, string | 否   | id 或者配置名称 |

| 返回值类型    | 说明                                                            |
| ------------- | --------------------------------------------------------------- |
| table, string | 如果不存在 id, 则返回 table 类型全部配置,否则返回 id 对应的配置 |
```lua
--传入id
print(gg.getConfig(2131427457))
--打印与id对应的信息
--[状态]：选择内存范围
--[值]：3



--不传入参数
print(gg.getConfig())
--打印全部内容
--如下
--id为设置栏id，text为当前设置的内容(或称状态)，value为与具体设置对应的值
--[[{ -- table(3952596)
	[ 1] = { -- table(ff8e517)
		['id'] = 2131427457,
		['text'] = '选择内存范围',
		['value'] = 3,
	},
	[ 2] = { -- table(990bd04)
		['id'] = 2131427458,
		['text'] = '变速: 拦截',
		['value'] = -2097144,
	},
	[ 3] = { -- table(14fe2ed)
		['id'] = 2131427460,
		['text'] = '显示时间跳跃面板: 否',
		['value'] = 0,
	},
	[ 4] = { -- table(6760522)
		['id'] = 2131427461,
		['text'] = '反随机数生成器: 拦截',
		['value'] = -520193,
	},
	[ 5] = { -- table(1cbbb3)
		['id'] = 2131427463,
		['text'] = '对游戏隐藏GameGuardian：',
		['value'] = 0,
	},
	[ 6] = { -- table(cdea570)
		['id'] = 2131427464,
		['text'] = '用于ptrace保护的旁路模式：: 关闭',
		['value'] = 3,
	},
	[ 7] = { -- table(5d4c0e9)
		['id'] = 2131427465,
		['text'] = '跳过内存区域：: 空; Zygote',
		['value'] = 2,
	},
	[ 8] = { -- table(b93516e)
		['id'] = 2131427466,
		['text'] = '快速冻结：: 否',
		['value'] = 0,
	},
	[ 9] = { -- table(99d600f)
		['id'] = 2131427467,
		['text'] = '冻结间隔： 33,000 μs',
		['value'] = 33000,
	},
	[10] = { -- table(5e0a89c)
		['id'] = 2131427468,
		['text'] = '自动暂停游戏：: 否',
		['value'] = 0,
	},
	[11] = { -- table(8af82a5)
		['id'] = 2131427469,
		['text'] = '搜索助手：: 当返回结果过多时自动切换回游戏，并在下次启动时重置搜索模式',
		['value'] = 2,
	},
	[12] = { -- table(d27167a)
		['id'] = 2131427470,
		['text'] = '保存列表更新间隔： 1,000 毫秒',
		['value'] = 1000,
	},
	[13] = { -- table(ed9ee2b)
		['id'] = 2131427472,
		['text'] = '变速: 速度: 排序并删除重复项',
		['value'] = 2,
	},
	[14] = { -- table(99db288)
		['id'] = 2131427473,
		['text'] = '变速, 反随机数生成器: 退出时重置：: 是',
		['value'] = 1,
	},
	[15] = { -- table(1baa421)
		['id'] = 2131427474,
		['text'] = '检测游戏库架构：: 是',
		['value'] = 1,
	},
	[16] = { -- table(d002046)
		['id'] = 2131427475,
		['text'] = '使用内存缓冲：: 是',
		['value'] = 2147483647,
	},
	[17] = { -- table(f074207)
		['id'] = 2131427476,
		['text'] = '内存访问：: 正常',
		['value'] = 0,
	},
	[18] = { -- table(49f6f34)
		['id'] = 2131427477,
		['text'] = '深度读取：: 否',
		['value'] = 0,
	},
	[19] = { -- table(1fc615d)
		['id'] = 2131427478,
		['text'] = '系统调用模式：: 正常',
		['value'] = 0,
	},
	[20] = { -- table(90dfad2)
		['id'] = 2131427479,
		['text'] = 'waitpid 模式：: 正常',
		['value'] = 0,
	},
	[21] = { -- table(dcbf7a3)
		['id'] = 2131427482,
		['text'] = '在虚拟空间中使用Root：: 否',
		['value'] = 0,
	},
	[22] = { -- table(5e4aa0)
		['id'] = 2131427483,
		['text'] = '运行守护：: 否',
		['value'] = 0,
	},
	[23] = { -- table(aa2b659)
		['id'] = 2131427484,
		['text'] = '使用通知：: 否',
		['value'] = 0,
	},
	[24] = { -- table(cacf21e)
		['id'] = 2131427485,
		['text'] = '热键：: 否',
		['value'] = 0,
	},
	[25] = { -- table(89c6aff)
		['id'] = 2131427486,
		['text'] = '历史记录条数限制： 500 ',
		['value'] = 500,
	},
	[26] = { -- table(36d70cc)
		['id'] = 2131427487,
		['text'] = '键盘：: 内置',
		['value'] = 1,
	},
	[27] = { -- table(7bf5f15)
		['id'] = 2131427488,
		['text'] = '允许输入法提示：: 否',
		['value'] = 0,
	},
	[28] = { -- table(5d6b81b)
		['id'] = 2131427489,
		['text'] = '忽略未知字符：: 是',
		['value'] = 1,
	},
	[29] = { -- table(866cdb8)
		['id'] = 2131427490,
		['text'] = '状态栏缩进：: 否',
		['value'] = 0,
	},
	[30] = { -- table(ac3d791)
		['id'] = 2131427491,
		['text'] = '在内存编辑器中使用可见数据类型: 是',
		['value'] = 1,
	},
	[31] = { -- table(c3726f6)
		['id'] = 2131427492,
		['text'] = '小列表项目',
		['value'] = 0,
	},
	[32] = { -- table(99ebaf7)
		['id'] = 2131427493,
		['text'] = '黑色背景',
		['value'] = 0,
	},
	[33] = { -- table(7970d64)
		['id'] = 2131427494,
		['text'] = '工具栏',
		['value'] = -1,
	},
	[34] = { -- table(bd5bcd)
		['id'] = 2131427496,
		['text'] = '填充工具栏：: 从右边',
		['value'] = 2,
	},
	[35] = { -- table(26bc82)
		['id'] = 2131427497,
		['text'] = '悬浮窗大小：',
		['value'] = 0,
	},
	[36] = { -- table(c7a0f93)
		['id'] = 2131427502,
		['text'] = '界面加速：: 软件',
		['value'] = 0,
	},
	[37] = { -- table(f699bd0)
		['id'] = 2131427503,
		['text'] = '启用音效：: 否',
		['value'] = 0,
	},
	[38] = { -- table(50e7c9)
		['id'] = 2131427505,
		['text'] = '格式化数字的区域设置: 默认：
[-1,234.0 | -4.56e-78]',
		['value'] = 0,
	},
}]]

```
#### gg.setConfig

> 设置修改器的配置

| 参数名 | 类型           | 必填 | 说明            |
| :----- | -------------- | ---- | --------------- |
| id     | number, string | 是   | id 或者配置名称 |
| value  | LuaValue       | 是   |                 |

> 示例

```lua
gg.setConfig("隐藏辅助", 14)
gg.setConfig("运行守护", 3)
gg.setConfig("冻结间隔", 33000)
gg.setConfig("旁路模式", 0)

---------------------------
--   [id] = "状态"
--   参数说明
--   gg.setConfig(id, value)
    
	[2131427457] = '选择内存范围',
	--A  32,
	--As 524288,
	--B  131072,
	--Xa 16384,
	--Xs 32768,
	--Ca 4,
	--Cb 16,
	--Cd 8,
	--Ch 1,
	--J  65536,
	--Jh 2,
	--O  -2080896,
	--PS 262144,
	--S  64,
	--V  1048576,
	
	--选中多个，用加法或者 |
	--如 A、V内存  32 + 1048576 = 1048608 或32|1048576 = 1048608
	--gg.setConfig(2131427457, 1048608) 或 gg.setConfig(2131427457, 32 + 1048576) 或 gg.setConfig(2131427457, 32|1048576)
	
	[2131427458] = '变速: 拦截',
	--1  -2097151
	--2  -2097150
	--3  -2097148
	--4  -2097144
	--5  -2097136
	--6  -2097120
	--7  -2097088
	--8  -2097024
	--9  -2096896
	--10  -2096640
	--11  -2096128
	--12  -2095104
	--13  -2093056
	--14  -2088960
	--15  -2080768
	--16  -2064384
	--17  -2031616
	--18  -1966080
	--19  -1835008
	--20  -1572864
	--21  -1048576
	
	--一般为全选，全选的值为-1
	--设置多个项时使用 | 计算
	--如设置1,2
	-- -2097150|-2097151 = -2097149
	--gg.setConfig(2131427458, -2097150|-2097151) 或 gg.setConfig(2131427458, -2097149)
	--需要重新启动目标应用以应用更改
	[2131427460] = '显示时间跳跃面板: 否',
	--0  否
	--1  是
	--gg.setConfig(2131427460, 0)
	[2131427461] = '反随机数生成器: 拦截',
	--1  -524287
	--2  -524286
	--3  -524284
	--4  -524280
	--5  -524272
	--6  -524256
	--7  -524224
	--8  -524160
	--9  -524032
	--10  -523776
	--11  -523264
	--12  -522240
	--13  -520192
	--14  -516096
	--15  -507904
	--16  -491520
	--17  -458752
	--18  -393216
	--19  -262144
	
	--一般从1~12均选中，值为-520193
	--设置多个项时使用 | 计算
	--如设置1,2,3,4
	--  -524287|-524286|-524284|-524280 = -524273
	--gg.setConfig(2131427461, -524273) 或 gg.setConfig(2131427461, -524287|-524286|-524284|-524280)
	[2131427463] = '对游戏隐藏GameGuardian：',
	--1  1(慢)
	--2  2(慢)
	--4  3(慢)
	--8  4(慢)
	--设置多个时，使用加或 | 
	--如对游戏隐藏234    2 + 4 + 8 = 14 或 2|4|8 = 14
	--gg.setConfig(2131427463, 14) 或 gg.setConfig(2131427463, 2+4+8) 或 gg.setConfig(2131427463, 2|4|8)
	[2131427464] = '用于ptrace保护的旁路模式：: 关闭',
	--0  恢复
	--1  没有
	--2  冻结
	--3  关闭(默认)
	--gg.setConfig(2131427464, 3)
	[2131427465] = '跳过内存区域：: 空; Zygote',
	--0  否(慢)
	--1  空
	--2  空; Zygote(默认)
	--gg.setConfig(2131427465, 2)
	[2131427466] = '快速冻结：: 否',
	--0  否
	--1  是
	--gg.setConfig(2131427466, 0)
	[2131427467] = '冻结间隔： 33,000 μs',
	--0~600000000
	--gg.setConfig(2131427467, 33000)
	[2131427468] = '自动暂停游戏：: 否',
	--0  否
	--1  是
	--gg.setConfig(2131427468, 0)
	[2131427469] = '搜索助手：: 当返回结果过多时自动切换回游戏，并在下次启动时重置搜索模式',
	--0  关闭
	--1  当返回结果过多时自动切换回游戏
	--2  当返回结果过多时自动切换回游戏，并在下次启动时重置搜索模式
	--gg.setConfig(2131427469, 2)
	[2131427470] = '保存列表更新间隔： 1,000 毫秒',
	--100~600000
	--gg.setConfig(2131427470, 1000)
	[2131427472] = '变速: 速度: 排序并删除重复项',
	--0  空无一物
	--1  排序
	--2  排序并删除重复项(默认)
	--gg.setConfig(2131427472, 2)
	[2131427473] = '变速, 反随机数生成器: 退出时重置：: 是',
	--0  否
	--1  是
	--gg.setConfig(2131427473, 1)
	[2131427474] = '检测游戏库架构：: 是',
	--0  否
	--1  是
	--gg.setConfig(2131427474, 1)
	[2131427475] = '使用内存缓冲：: 是',
	--0             否
	--2147483647  是
	--512          分配3MB
	--1024         分配5MB
	--2048         分配10MB
	--4096         分配20MB
	--8192         分配40MB
	--16384        分配80MB
	--32768        分配160MB
	--65536        分配320MB
	--131072       分配640MB
	--262144       分配1280MB
	--524288       分配2560MB
	--1048576      分配5120MB
	--gg.setConfig(2131427475, 2147483647)
	[2131427476] = '内存访问：: 正常',
	--0  正常
	--1  替代
	--gg.setConfig(2131427476, 0)
	[2131427477] = '深度读取：: 否',
	--0  否
	--1  是
	--gg.setConfig(2131427477, 0)
	[2131427478] = '系统调用模式：: 正常',
	--0  正常
	--1  替代
	--gg.setConfig(2131427478, 0)
	[2131427479] = 'waitpid 模式：: 正常',
	--0  正常
	--1  替代
	--gg.setConfig(2131427479, 0)
	[2131427482] = '在虚拟空间中使用Root：: 否',
	--0  否
	--1  是
	--gg.setConfig(2131427482, 0)
	[2131427483] = '运行守护：: 否',
	--0  否
	--1  级别1
	--2  级别2
	--3  级别3
	--gg.setConfig(2131427483, 0)
	[2131427484] = '使用通知：: 否',
	--0  否
	--1  是
	--gg.setConfig(2131427484, 0)
	[2131427485] = '热键：: 否',
	--0  否
	--1  是
	--gg.setConfig(2131427485, 0)
	--仅在root环境中可用
	[2131427486] = '历史记录条数限制： 500 ',
	--0~100000
	--gg.setConfig(2131427486, 500)
	[2131427487] = '键盘：: 外置',
	--0  外置
	--1  内置
	--gg.setConfig(2131427487, 0)
	[2131427488] = '允许输入法提示：: 否',
	--0  否
	--1  是
	--gg.setConfig(2131427488, 0)
	[2131427489] = '忽略未知字符：: 是',
    --0  否
	--1  是
	--gg.setConfig(2131427489, 1)
	[2131427490] = '状态栏缩进：: 否',
	--0  否
	--1  是
	--gg.setConfig(2131427490, 0)
	[2131427491] = '在内存编辑器中使用可见数据类型: 是',
	--0  否
	--1  是
	--gg.setConfig(2131427491, 1)
	[2131427492] = '小列表项目',
	--0  什么也不设置
	--1  搜索,竖屏
	--2  搜索,横屏
	--4  已保存列表,竖屏
	--8  已保存列表,横屏
	--16  内存编辑器,竖屏
	--32  内存编辑器,横屏
	--用加法或者 | 
	--gg.setConfig(2131427492, 12)
	[2131427493] = '黑色背景',
	--0  什么也不设置
	--1  搜索
	--2  保存列表
	--4  内存编辑器
	--用加法或者 | 
	--gg.setConfig(2131427493, 0)
	[2131427494] = '工具栏',
	--  -63  搜索,竖屏
	--  -62  搜索,横屏
	--  -60  已保存列表,竖屏
	--  -56  已保存列表,横屏
	--  -48  内存编辑器,竖屏
	--  -32  内存编辑器,横屏
    --  -1   以上内容全选
    --gg.setConfig(2131427494, -1)
    --该函数设置效果为UI界面工具栏的重排
	[2131427496] = '填充工具栏：: 从右边',
	--0  从左边
	--1  从中间
	--2  从右边(默认)
	--gg.setConfig(2131427497, 2)
	--设置效果为执行按钮、搜索按钮等的重新排列
	[2131427497] = '悬浮窗大小：',
	--0   最小值
	--12  最大值
	--gg.setConfig(2131427497, 8)
	--设置完毕后，UI界面会重新加载
	--设置效果为UI界面图标大小变化
	[2131427502] = '界面加速：: 软件',
	--0  软件(默认)
	--1  硬件(慢)
	--gg.setConfig(2131427502, 0)
	[2131427503] = '启用音效：: 是',
	--1  是(默认)
	--0  否
	--gg.setConfig(2131427503, 1)
	[2131427505] = '格式化数字的区域设置: 默认：[-1,234.0 | -4.56e-78]',
	--0  默认
	--1  en_US
	--2  in_ID
	--3  ru_RU
	--gg.setConfig(2131427505, 0)
	--更改设置后GG会重启
```

#### gg.setProcessX

> 弹出选择进程框

#### gg.exit

> 退出/重启

| 参数名 | 类型   | 必填 | 说明                             |
| :----- | ------ | ---- | -------------------------------- |
| mode   | string | 否   | 如果 mode=re 则为重启,否则为退出 |

#### gg.arsc

> 读取 resources.arsc 资源值

| 参数名 | 类型   | 必填 | 说明    |
| :----- | ------ | ---- | ------- |
| id     | number | 是   | 资源 id |

| 返回值类型 |
| ---------- |
| string     |

#### gg.checkVpn

> 验证当前设备是否为网络代理,如果是则报错

#### gg.loopCheckVpn

> 循环执行 checkVpn

| 参数名    | 类型   | 必填 | 默认 | 说明                          |
| :-------- | ------ | ---- | ---- | ----------------------------- |
| Intervals | number | 否   | 2000 | 间隔多少毫秒执行一次 checkVpn |

#### gg.getClipboard

> 获取剪贴板的内容

| 返回值类型 |
| ---------- |
| string     |

#### gg.getWindowOrientation

> 获取窗口方向

| 返回值类型 | 说明                 |
| ---------- | -------------------- |
| number     | 0 = 竖屏, 其它为横屏 |

#### gg.getScriptDir

> 获取运行工作目录

| 返回值类型 |
| ---------- |
| string     |

#### gg.getSignatures

> 获取 GG 的签名哈希值

| 返回值类型 |
| ---------- |
| number     |

#### gg.toast2

> 美化的toast提示

| 参数名   | 类型   | 必填 | 默认 |
| :------- | ------ | ---- | ---- |
| 信息     | string | 是   |      |

| 返回值类型 | 说明                        |
| ---------- | --------------------------- |
| number     | 返回值和 [gg.toast](#) 一样 |

#### gg.alert2
> 自定义标题的 alert

| 参数名   | 类型   | 必填 | 默认 |
| :------- | ------ | ---- | ---- |
| 标题     | string | 否   |      |
| 信息     | string | 是   |      |
| 积极按钮 | string | 否   | 确定 |
| 消极按钮 | string | 否   |      |
| 中立按钮 | string | 否   |      |

| 返回值类型 | 说明                        |
| ---------- | --------------------------- |
| number     | 返回值和 [gg.alert](#) 一样 |

#### gg.diyToast

> 自定义颜色的 toast

| 参数名          | 类型   | 必填 | 说明           |
| :-------------- | ------ | ---- | -------------- |
| text            | string | 是   | 显示的文本     |
| textColor       | number | 否   | 文本的颜色数值 |
| backgroundColor | number | 否   | 背景的颜色数值 |

#### gg.colorToast

> 自定义颜色的 toast

| 参数名 | 类型   | 必填 | 默认 | 说明                      |
| :----- | ------ | ---- | ---- | ------------------------- |
| html   | string | 是   |      | 显示的文本                |
| length | number | 否   | 0    | 显示时间的长短 0=短，1=长 |

#### gg.searchChoice

> 搜索提示框

| 参数名 | 类型   | 必填 | 说明 |
| :----- | ------ | ---- | ---- |
| items  | table  | 是   |      |
| title  | string | 否   |      |

| 返回值类型 | 说明                         |
| ---------- | ---------------------------- |
| table\|nil | 返回值和 gg.multiChoice 一样 |

```lua
gg.searchChoice({'11','22','33'},'标题')
```

---

> 以下方法目的只是为了兼容第三方 GG 函数
>
> 建议直接使用真实的方法，而不是兼容的

#### gg.intent

请参考[app.intent](#appintent)

#### gg.downloadFile

请参考[file.download](#filedownload)

#### gg.jumpAPP

请参考[app.start](#appstart)

#### gg.appPath

请参考[app.getPath](#appgetPath)

#### gg.isHTTPdump

请参考[gg.isVPN](#ggisVPN)

#### gg.goURL

请参考[app.openUrl](#appopenUrl)

#### gg.colorAlert

请参考[gg.htmlAlert](#gghtmlalert)

---

## json

### json.decode

> 解析 json 字符串

| 参数名 | 类型   | 必填 | 说明        |
| :----- | ------ | ---- | ----------- |
| data   | string | 是   | json 字符串 |

| 返回值类型 |
| ---------- |
| table      |

解析数组在 table 里的起始索引为 0，遍历的时候需要从 0 开始

```lua
data = '["a","b","c"]'
t = json.decode(data)
print(t)

for i = 0, #t do
	local v = t[i]
	print(v)
end

```

### json.encode

> 对 json 进行编码

| 参数名 | 类型  | 必填 | 说明          |
| :----- | ----- | ---- | ------------- |
| json   | table | 是   | 解析后的 json |

| 返回值类型 |
| ---------- |
| string     |

table 转 json 的时候，数组初始索引必须为 0

---

---

## base64

### base64.decode

> 解析 base64 字符串

| 参数名 | 类型   | 必填 | 说明          |
| :----- | ------ | ---- | ------------- |
| data   | string | 是   | base64 字符串 |

| 返回值类型 |
| ---------- |
| string     |

### base64.encode

> 对字符串进行 base64 编码

| 参数名 | 类型   | 必填 | 说明 |
| :----- | ------ | ---- | ---- |
| data   | string | 是   |      |

| 返回值类型 |
| ---------- |
| string     |

---

---

## timers

### timers.setInterval

> 循环定时器

| 参数名    | 类型     | 必填 | 说明                         |
| :-------- | -------- | ---- | ---------------------------- |
| callback  | function | 是   | 任务函数                     |
| Intervals | number   | 是   | 执行任务函数的间隔时间(毫秒) |

| 返回值名称 | 类型   | 说明                                                                    |
| ---------- | ------ | ----------------------------------------------------------------------- |
| id         | number | 可以使用 [timers.clearInterval](###timers.clearInterval) 来关闭该定时器 |

### timers.clearInterval

> 清除循环定时器

| 参数名 | 类型   | 必填 | 说明                                                  |
| :----- | ------ | ---- | ----------------------------------------------------- |
| id     | number | 是   | 由 [timers.setInterval](#timerssetInterval) 创建的 id |

### timers.setTimeout

> 单次定时器,触发后销毁

| 参数名    | 类型     | 必填 | 说明                         |
| :-------- | -------- | ---- | ---------------------------- |
| callback  | function | 是   | 任务函数                     |
| Intervals | number   | 是   | 执行任务函数的间隔时间(毫秒) |

| 返回值名称 | 类型   | 说明                                                               |
| ---------- | ------ | ------------------------------------------------------------------ |
| id         | number | 可以使用 [timers.clearTimeout](#timersclearTimeout) 来关闭该定时器 |

### timers.clearTimeout

> 清除单次定时器

| 参数名 | 类型   | 必填 | 说明                                                |
| :----- | ------ | ---- | --------------------------------------------------- |
| id     | number | 是   | 由 [timers.setTimeout](#timerssetTimeout) 创建的 id |

---

## assets

### assets.read

> 读取数据

| 参数名   | 类型   | 必填 | 说明          |
| :------- | ------ | ---- | ------------- |
| filename | string | 是   | assets 文件名 |

| 返回值类型 | 说明                         |
| ---------- | ---------------------------- |
| string     | 如果不存在 filename 则会报错 |

> 示例

```lua
-- 比如在 apk/assets/ 下有个文件叫 elgg.lua
-- apk/assets/elgg.lua
-- 那么读取这个文件的方式为
local data = assets.read('elgg.lua')


-- 比如在 apk/assets/二级目录/ 下有个文件叫 elgg.lua
-- apk/assets/二级目录/elgg.lua
-- 那么读取这个文件的方式为
local data = assets.read('/二级目录/elgg.lua')
```

### assets.write

> 读取数据后写出本地

| 参数名   | 类型   | 必填 | 说明                                                      |
| :------- | ------ | ---- | --------------------------------------------------------- |
| filename | string | 是   | assets 文件名                                             |
| path     | string | 是   | 写出文件的绝对路径或目录,目录的话绝对路径为 目录/filename |

| 返回值类型 | 说明               |
| ---------- | ------------------ |
| string     | 写出文件的绝对路径 |

```lua
-- 把 apk/assets/shell/test.sh 写出到 /sdcard/test.sh
assets.write('/shell/test.sh','/sdcard/')

-- 写出到 /sdcard/1.sh
assets.write('/shell/test.sh','/sdcard/1.sh')
```

### assets.toPath

> 读取数据后写出本地

| 参数名   | 类型   | 必填 | 说明                      |
| :------- | ------ | ---- | ------------------------- |
| filename | string | 是   | assets 文件名或者文件夹名 |

| 返回值类型 | 说明               |
| ---------- | ------------------ |
| string     | 写出文件的绝对路径 |

### assets.exec

> 执行二进制文件

| 参数名   | 类型   | 必填 | 说明          |
| :------- | ------ | ---- | ------------- |
| filename | string | 是   | assets 文件名 |

| 返回值类型 | 说明                                               |
| ---------- | -------------------------------------------------- |
| string     | shell.execFile shell 类库来此[newShell](#newshell) |

> 使用 root 权限执行可执行文件

```lua
assets.exec('/shell/test.sh')
```

### assets.lua

> 执行 lua 文件

| 参数名   | 类型   | 必填 | 说明          |
| :------- | ------ | ---- | ------------- |
| filename | string | 是   | assets 文件名 |
| vararg   | ...    | 否   | 传入参数      |

| 返回值类型 | 说明     |
| ---------- | -------- |
| LuaValue   | 执行结果 |

> 可以把离线的脚本内置到 apk/assets/ 然后使用 assets.lua 执行

```lua
assets.lua('内置lua脚本')
```

---

## string

> string 类库继承了 java.lang.String

[Lua 字符串 | 菜鸟教程](https://www.runoob.com/lua/lua-strings.html)

#### string.AES

> AES 加密/解密

| 参数名 | 类型   | 必填 | 说明                |
| :----- | ------ | ---- | ------------------- |
| data   | string | 是   | 要加密/解密的字符串 |
| mode   | string | 是   | en(加密)或de(解密)  |
| key    | string | 是   | 密钥(必须16位)      |

| 返回值类型 | 大小写 |
| ---------- | ------ |
| string     | 大     |

> 示例

```lua
str = "hello你好"
key = "shdhsgejdhshshsh"
a = string.AES(str, key, "en")
print(a) -- DBE6EB210C08C779DB3A9268CBEA3B62
a = string.AES(a, key, "de")
print(a) -- hello你好
```

#### string.md

> 信息摘要

| 参数名    | 类型   | 必填 | 说明       |
| :-------- | ------ | ---- | ---------- |
| data      | string | 是   | 签名的数据 |
| algorithm | string | 是   | 算法       |

| 返回值类型 | 大小写 | 说明     |
| ---------- | ------ | -------- |
| string     | 大     | 数字签名 |

#### string.md5

> md5 签名

| 参数名 | 类型   | 必填 | 说明       |
| :----- | ------ | ---- | ---------- |
| data   | string | 是   | 签名的数据 |

| 返回值类型 | 大小写 | 长度 | 原理                   |
| ---------- | ------ | ---- | ---------------------- |
| string     | 大     | 32   | string.md(data, 'md5') |

> 示例

```lua
string.md5('elgg') --> E95E84AA6CFC78268301FB36CF389446
```

#### string.md5l

> md5 签名-小写

| 参数名 | 类型   | 必填 | 说明       |
| :----- | ------ | ---- | ---------- |
| data   | string | 是   | 签名的数据 |

| 返回值类型 | 大小写 | 长度 | 原理                     |
| ---------- | ------ | ---- | ------------------------ |
| string     | 小     | 32   | string.md5(data):lower() |

> 示例

```lua
string.md5l('elgg') --> e95e84aa6cfc78268301fb36cf389446
```

#### string.sha1

> sha1 签名

| 参数名 | 类型   | 必填 | 说明       |
| :----- | ------ | ---- | ---------- |
| data   | string | 是   | 签名的数据 |

| 返回值类型 | 大小写 | 长度 | 原理                    |
| ---------- | ------ | ---- | ----------------------- |
| string     | 大     | 40   | string.md(data, 'sha1') |

> 示例

```lua
string.sha1('elgg') --> 24F3202052781064A25E5F8BCC00C748BBE4B1B2
```

#### string.sha256

> sha256 签名

| 参数名 | 类型   | 必填 | 说明       |
| :----- | ------ | ---- | ---------- |
| data   | string | 是   | 签名的数据 |

| 返回值类型 | 大小写 | 长度 | 原理                      |
| ---------- | ------ | ---- | ------------------------- |
| string     | 大     | 64   | string.md(data, 'sha256') |

> 示例

```lua
string.sha1('elgg') --> 23D4561B95B6D58D1ACC1919F5CFCB780FBED3E8ED0973D7A0BDE22DEE4BCEC0
```

### 编码/解码

#### string.zip

> 字符串压缩

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| data   | string | 是   |

| 返回值类型 |
| ---------- |
| string     |

#### string.unzip

> 字符串解压

| 参数名 | 类型   | 必填 | 说明                                             |
| :----- | ------ | ---- | ------------------------------------------------ |
| data   | string | 是   | 解压由 [string.zip](####string.zip) 压缩的字符串 |

| 返回值类型 |
| ---------- |
| string     |

#### string.bin2hex

> 字符串转十六进制

| 参数名 | 类型   | 必填 | 说明 |
| :----- | ------ | ---- | ---- |
| data   | string | 是   |      |

| 返回值类型 | 大小写 |
| ---------- | ------ |
| string     | 大     |

> 示例

```lua
string.bin2hex('elgg') --> 726C6767
```

#### string.hex2bin

> 十六进制转明文

| 参数名 | 类型   | 必填 | 说明 |
| :----- | ------ | ---- | ---- |
| data   | string | 是   |      |

| 返回值类型 |
| ---------- |
| string     |

#### string.xor

> 异或加密

| 参数名 | 类型   | 必填 | 说明                                           |
| :----- | ------ | ---- | ---------------------------------------------- |
| data   | string | 是   | 如果 data 是 xor 加密过的,那么再次加密就是解密 |
| key    | string | 是   | 密钥                                           |

| 返回值类型 |
| ---------- |
| string     |

#### string.rc4

> rc4 加密

| 参数名 | 类型   | 必填 | 说明                                           |
| :----- | ------ | ---- | ---------------------------------------------- |
| data   | string | 是   | 加密字符串或者要加密的字符串 |
| key    | string | 是   | 密钥                                           |
| string    | string | 是   | en(加密)或者de(解密)                                           |

| 返回值类型 |
| ---------- |
| string     |

#### string.base64

> base64 编码

| 参数名 | 类型   | 必填 | 默认 |
| :----- | ------ | ---- | ---- |
| mode   | string | 否   | en   |

| 返回值类型 |                                                                                                   |
| ---------- | ------------------------------------------------------------------------------------------------- |
| string     | 如果 mode == 'de' 则 调用 [base64.decode](#base64decode) 否则 调用 [base64.encode](#base64encode) |

#### string.enUrl

> 编码 URL

| 参数名     | 类型   | 必填 |
| :--------- | ------ | ---- |
| [url][URL] | string | 是   |

| 返回值类型 |
| ---------- |
| string     |

#### string.deUrl

> 解码 URL

| 参数名     | 类型   | 必填 | 说明         |
| :--------- | ------ | ---- | ------------ |
| [url][URL] | string | 是   | 编码后的 URL |

| 返回值类型 |
| ---------- |
| string     |

#### string.url

> URL 编码或解码

| 参数名     | 类型   | 必填 | 默认 | 说明                                |
| :--------- | ------ | ---- | ---- | ----------------------------------- |
| [url][URL] | string | 是   |      | 编码后的 URL                        |
| mode       | string | 否   | en   | 如果 mode == 'de' 则 解码 否则 编码 |

| 返回值类型 |
| ---------- |
| string     |

#### string.urlCode

> 和 url 一样,目的兼容其它 GG

| 返回值类型 |
| ---------- |
| string     |

#### string.chars

> table 转字符串

| 参数名 | 类型  | 必填 | 说明                                |
| :----- | ----- | ---- | ----------------------------------- |
| bytes  | table | 是   | 请参考 [string.bytes](#stringbytes) |

| 返回值类型 | 原理                             |
| ---------- | -------------------------------- |
| string     | string.char(table.unpack(bytes)) |

#### string.bytes

> 字符串转 table

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| data   | string | 是   |

| 返回值类型 | 原理                       |
| ---------- | -------------------------- |
| table      | {string.byte(data, 1, -1)} |

#### string.toHex

> 转十六进制 \\x..

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| data   | string | 是   |

| 返回值类型 |
| ---------- |
| string     |

> 示例

```lua
string.toHex('elgg') --> \x72\x6C\x67\x67
```

---

### string.startsWith

> 匹配文本头

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| data   | string | 是   |
| prefix | string | 是   |

| 返回值类型 |
| ---------- |
| boolean    |

> 示例

```lua
local url = 'http://127.0.0.1'
if not string.startsWith(url, 'http') then
	return false, 'url不合法'
end

```

### string.endsWith

> 匹配文本尾

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| data   | string | 是   |
| prefix | string | 是   |

| 返回值类型 |
| ---------- |
| boolean    |

> 示例

```lua
local path = '/sdcard/elgg.lua'
if not string.endsWith(path, 'lua') then
	return false, '你输入的不是lua文件'
end

```

### string.split

> 分割字符串

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| data   | string | 是   |
| regex  | string | 是   |
| limit  | number | 否   |

| 返回值类型 |
| ---------- |
| table      |

> 示例

```lua
string.split('a,b,c,d,e,f,g', ',')
--[[ result
{
	[1] = 'a',
	[2] = 'b',
	[3] = 'c',
	[4] = 'd',
	[5] = 'e',
	[6] = 'f',
	[7] = 'g',
}
]]
```

### string.replace

> 替换字符串

| 参数名      | 类型   | 必填 |
| :---------- | ------ | ---- |
| data        | string | 是   |
| target      | string | 是   |
| replacement | string | 是   |

| 返回值类型 |
| ---------- |
| string     |

> 示例

```lua
string.replace('我是xxxx','xxxx','elgg') --> 我是elgg
```

### string.replaceAll

> Java 正则替换字符串

| 参数名      | 类型   | 必填 |
| :---------- | ------ | ---- |
| data        | string | 是   |
| target      | string | 是   |
| replacement | string | 是   |

| 返回值类型 |
| ---------- |
| string     |

> 示例

```lua
string.replaceAll('我是xxxx','x+','elgg') --> 我是elgg
```

### string.trim

> 删除首尾空格

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| data   | string | 是   |

| 返回值类型 |
| ---------- |
| string     |

### string.ltrim

> 删除左边空格

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| data   | string | 是   |

| 返回值类型 |
| ---------- |
| string     |

### string.rtrim

> 删除右边空格

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| data   | string | 是   |

| 返回值类型 |
| ---------- |
| string     |

### string.append

> 字符串附加

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| data   | string | 是   |
| args   | ...    | 是   |

| 返回值类型 |
| ---------- |
| string     |

### string.random

> 随机字符串

| 参数名 | 类型   | 必填 | 默认 | 说明           |
| :----- | ------ | ---- | ---- | -------------- |
| len    | number | 否   | 1    | 字符串长度     |
| min    | number | 否   | 0    | 最小 char 范围 |
| max    | number | 否   | 255  | 最的 char 范围 |

| 返回值类型 |
| ---------- |
| string     |

### string.randomUUID

> 随机 UUID

| 参数名 | 类型    | 必填 | 说明                        |
| :----- | ------- | ---- | --------------------------- |
| mode   | boolean | 否   | 如果 mode==true 则替换-为空 |

| 返回值类型 |
| ---------- |
| string     |

### string.UID

> 随机 UUID

| 返回值类型 | 原理                    |
| ---------- | ----------------------- |
| string     | string.randomUUID(false) |

### string.tonumber

> 字符串转数值

| 参数名  | 类型   | 必填 | 说明                      |
| :------ | ------ | ---- | ------------------------- |
| data    | string | 是   |                           |
| default |        | 否   | 如果转换失败,返回 default |

| 返回值类型        |
| ----------------- |
| number \| default |

### string.randomMD5

> 随机 MD5

| 返回值类型 |
| ---------- |
| string     |

### string.equal

> 可以缩写 eq, 判断两个字符串是否相等,无视大小写

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| self   | string | 是   |
| target | string | 是   |

| 返回值类型 |
| ---------- |
| boolean    |

### string.toMusic

> 字符串转语音

| 参数名 | 类型    | 必填 | 说明                     |
| :----- | ------- | ---- | ------------------------ |
| text   | string  | 是   | 语音文本                 |
| sync   | boolean | 否   | 是否同步播放（默认异步） |

```lua
string.toMusic("欢迎使用ELGG", true)
```

### string.subsum

> 计算子串有多少个

| 参数名 | 类型   | 必填 | 说明 |
| :----- | ------ | ---- | ---- |
| data   | string | 是   | 主串 |
| sub    | string | 是   | 子串 |

| 返回值类型 |
| ---------- |
| number     |

### string.hashCode

> 获取字符串 hashCode

| 参数名 | 类型   |
| :----- | ------ |
| data   | string |

| 返回值类型 |
| ---------- |
| number     |

### string.crc32

> 获取字符串 crc32

| 参数名 | 类型   |
| :----- | ------ |
| data   | string |

| 返回值类型 |
| ---------- |
| number     |

---

## http

> 什么是 HTTP ？
> 超文本传输协议（HTTP）的设计目的是保证客户端与服务器之间的通信。
>
> HTTP 的工作方式是客户端与服务器之间的请求-应答协议。
>
> web 浏览器可能是客户端，而计算机上的网络应用程序也可能作为服务器端。
>
> 举例：客户端（浏览器）向服务器提交 HTTP 请求；服务器向客户端返回响应。响应包含关于请求的状态信息以及可能被请求的内容。

> callback

| 变量名   | 类型     | 说明                                                                              |
| -------- | -------- | --------------------------------------------------------------------------------- |
| callback | function | 如果 存在该数据 则 使用线程异步请求,请求完成后把结果作为第一个参数传递到 callback |

### http.GET

> 提交 get 请求

| 参数名     | 类型     | 必填 | 说明     |
| :--------- | -------- | ---- | -------- |
| [url][URL] | string   | 是   |          |
| headers    | table    | 否   | 请求头   |
| callback   | function | 否   | 异步回调 |

| 返回值类型              | 说明                                         |
| ----------------------- | -------------------------------------------- |
| table\|java.lang.Thread | 如果存在 callback 参数, 则返回异步请求的线程 |

> 示例

```lua
http.GET('https://www.baidu.com/')
```

### http.POST

> 提交 post 请求

| 参数名     | 类型          | 必填 | 说明       |
| :--------- | ------------- | ---- | ---------- |
| [url][URL] | string        | 是   |            |
| headers    | table         | 否   | 请求头     |
| data       | string\|table | 否   | 提交的数据 |

### http.READ

> 提交 Head 请求

| 参数名     | 类型          | 必填 | 说明       |
| :--------- | ------------- | ---- | ---------- |
| [url][URL] | string        | 是   |            |
| headers    | table         | 否   | 请求头     |
| data       | string\|table | 否   | 提交的数据 |

### gg.put

> 上传指定的 URI 表示

| 参数名     | 类型   | 必填 | 说明       |
| :--------- | ------ | ---- | ---------- |
| [url][URL] | string | 是   |            |
| headers    | table  | 否   | 请求头     |
| data       | string | 否   | 提交的数据 |

---

## file

> file 类库支持所有 java.io.File 的方法


### file.new

> 创建文件对象

| 返回值类型 | 类名         |
| ---------- | ------------ |
| userdata   | java.io.File |



### file.getCacheName

> 获取缓存文件路径，文件夹为 android.content.ContextWrapper#getCacheDir 的结果

| 参数名 | 类型   | 必填 | 说明                       |
| :----- | ------ | ---- | -------------------------- |
| name   | string | 是   | 根据name的哈希值生成文件名 |

| 返回值类型 | 说明     |
| ---------- | -------- |
| string     | 绝对路劲 |



### file.checkFile

> 验证文件是否可读写，如果不存在则尝试创建
>
> 通常 download 函数都会先调用该函数进行校验保存文件

| 参数名   | 类型   | 必填 | 说明         |
| :------- | ------ | ---- | ------------ |
| filename | string | 是   | 文件绝对路径 |

| 返回值类型      | 说明 |
| --------------- | ---- |
| boolean,[error] |      |



### file.checkDir

> 验证目录是否可读写，如果不存在则尝试创建

| 参数名 | 类型   | 必填 | 说明         |
| :----- | ------ | ---- | ------------ |
| dir    | string | 是   | 目录绝对路径 |

| 返回值类型      | 说明 |
| --------------- | ---- |
| boolean,[error] |      |



### file.checkUrl

> 下载URL资源到本地缓存

| 参数名 | 类型   | 必填 | 说明                                                    |
| :----- | ------ | ---- | ------------------------------------------------------- |
| url    | string | 是   | 如果url存在缓存,则返回缓存文件,否则下载到缓存文件再返回 |

| 返回值类型           | 说明             |
| -------------------- | ---------------- |
| string \| false, err | 缓存后的绝对路劲 |



### file.download

> 下载文件

| 参数名         | 类型   | 说明                   |
| :------------- | ------ | ---------------------- |
| url            | string | 外链                   |
| path           | string | 路径                   |
| connectTimeout | number | 连接超时时间（可不填） |
| readTimeout    | number | 读取超时时间（可不填） |
| User-Agent     | string | 自定义UA（可不填）     |

| 返回值类型                     |
| ------------------------------ |
| string（超时返回字符串：超时） |



### file.getdir

> 获取目录

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| path   | string | 是   |

| 返回值类型 |
| ---------- |
| string     |



### file.getdirs

> 获取目录,如果不存在则创建

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| url    | string | 是   |
| path   | string | 是   |

| 返回值类型 | 说明  |
| ---------- | ----- |
| string     | /结尾 |



### file.type

> 路径指向的类型

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| path   | string | 是   |

| 返回值 | 类型   | 说明         |
| ------ | ------ | ------------ |
| 目录   | string | 为目录时返回 |
| 文件   | string | 为文件时返回 |
| nil    | nil    | 不存在时返回 |



### file.isDir

> 路劲指向的类型是否为目录

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| path   | string | 是   |

| 返回值类型 | 原理             |
| ---------- | ---------------- |
| boolean    | file.isDirectory |



### file.list

> 获取子文件数组

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| path   | string | 是   |

| 返回值类型 | 类名          | 原理           |
| ---------- | ------------- | -------------- |
| userdata   | [java.io.File | file.listFiles |



### file.rmdir

> 删除目录

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| path   | string | 是   |

| 返回值类型 |
| ---------- |
| boolean    |



### file.delete

> 删除文件

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| path   | string | 是   |

| 返回值类型 |
| ---------- |
| boolean    |



### file.remove

> 删除文件或目录

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| path   | string | 是   |

| 返回值类型 |
| ---------- |
| boolean    |



### file.read

> 读取文件

| 参数名 | 类型           | 默认 | 必填 |
| :----- | -------------- | ---- | ---- |
| path   | string         |      | 是   |
| mode   | string, number | "*a" | 否   |

| 返回值类型 |
| ---------- |
| string     |



### file.write

> 写出文件

| 参数名 | 类型     | 必填 |
| :----- | -------- | ---- |
| path   | string   | 是   |
| data   | LuaValue | 是   |

| 返回值类型 |
| ---------- |
| boolean    |



### file.writeTmp

> 写出临时文件

| 参数名 | 类型     | 必填 |
| :----- | -------- | ---- |
| data   | LuaValue | 是   |

| 返回值 | 类型   | 说明             |
| ------ | ------ | ---------------- |
| path   | string | 随机的缓存文件名 |



### file.lastTime

> 获取文件最后修改时间戳

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| path   | string | 是   |

| 返回值类型 | 说明   |
| ---------- | ------ |
| number     | 十位数 |



### file.lastModifiedDate

> 获取文件最后修改时间

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| path   | string | 是   |

| 返回值类型 | 说明           |
| ---------- | -------------- |
| string     | %Y-%m-%d %H:%M |



### file.length

> 获取文件或目录大小

| 参数名 | 类型    | 必填 |
| :----- | ------- | ---- |
| path   | string  | 是   |
| mode   | boolean | 否   |

| 返回值                     | 类型   | 说明             |
| -------------------------- | ------ | ---------------- |
| 大小                       | number | 默认             |
| 大小带单位(B,KB,MB,GB,...) | string | 当mode等于true时 |



### file.prefix

> 获取文件前缀

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| path   | string | 是   |

| 返回值类型 |
| ---------- |
| string     |



### file.suffix

> 获取文件后缀

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| path   | string | 是   |

| 返回值类型 |
| ---------- |
| string     |



### file.info

> 获取文件信息

| 参数名 | 类型   | 必填 | 说明                                 |
| :----- | ------ | ---- | ------------------------------------ |
| path   | string | 是   |                                      |
| name   | string | 否   | 如果没有给定name则返回全部信息的集合 |

| name     | 类型   | 说明                  |
| -------- | ------ | --------------------- |
| 绝对路径 | string | file.getAbsolutePath  |
| 目录名称 | string | file.getParent        |
| 文件名称 | string | file.getName          |
| 前缀名称 | string | file.prefix           |
| 后缀名称 | string | file.suffix           |
| 修改时间 | string | file.lastModifiedDate |
| 文件类型 | string | file.type             |
| 文件大小 | string | file.length           |



### file.exec

> 使用su进程(root)执行二进制文件

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| path   | string | 是   |

| 返回值类型 |
| ---------- |
| string     |



### file.sh

> 执行shell文件

| 参数名 | 类型    | 必填 |
| :----- | ------- | ---- |
| path   | string  | 是   |
| root   | boolean | 否   |

| 返回值类型 |
| ---------- |
| string     |



### file.mv

> 移动文件

| 参数名   | 类型   | 必填 |
| :------- | ------ | ---- |
| 源文件   | string | 是   |
| 目标文件 | string | 是   |
| root     |        |      |

| 返回值类型 |
| ---------- |
| string     |



### file.chmod

> 修改文件权限

| 参数名     | 类型    | 必填 |
| :--------- | ------- | ---- |
| path       | string  | 是   |
| permission | string  | 是   |
| root       | boolean | 否   |

| 返回值类型 |
| ---------- |
| string     |



### file.rm

> 强制删除文件

| 参数名 | 类型    | 必填 |
| :----- | ------- | ---- |
| path   | string  | 是   |
| root   | boolean | 否   |

| 返回值类型 | 命令        |
| ---------- | ----------- |
| string     | rm -rf path |



### file.changeName

> 返回更改文件名

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| path   | string | 是   |
| name   | string | 是   |

| 返回值类型 |
| ---------- |
| string     |



### file.changeExtension

> 返回更改文件扩展名

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| path   | string | 是   |
| name   | string | 是   |

| 返回值类型 |
| ---------- |
| string     |



### file.md5

> 获取文件MD5

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| path   | string | 是   |

| 返回值类型 |
| ---------- |
| string     |


### file.getAppPath

> 获取软件自身路径

| 返回值类型 |
| ---------- |
| string     |



### file.ipairs

> 遍历子文件

| 参数名     | 类型                 | 必填 |
| :--------- | -------------------- | ---- |
| path\|file | string\|java.io.File | 是   |

> 示例

~~~lua
for i, mfile in file.ipairs("/sdcard/") do
	--
end
~~~

| 变量名 | 类型     | 类名         |
| ------ | -------- | ------------ |
| i      | number   |              |
| mfile  | userdata | java.io.File |





## device

> android.os.Build 的一些成员变量
>
> 详细可 print(device)看看

### device.getWidth

> 获取设备分辨率的宽

| 返回值类型 |
| ---------- |
| number     |

### device.getHeight

> 获取设备分辨率的高

| 返回值类型 |
| ---------- |
| number     |

### device.getimei

> 获取设备的 imei

| 返回值类型 |
| ---------- |
| string     |

## app

> app 类库继承于 android.content.Context

### app 的属性

> 以下是 ELGG 自身的属性

| 字段名称    | 类型                              | 说明          |
| ----------- | --------------------------------- | ------------- |
| context     | android.content.Context           | 应用上下文    |
| pm          | android.content.pm.PackageManager | 包管理器      |
| info        | android.content.pm.PackageInfo    | 包信息        |
| name        | string                            | 应用名称      |
| path        | string                            | apk 路径      |
| install        | string                         | 安装 apk      |
| uninstall        | string                       | 卸载 apk      |
| md5         | string                            | apk 的 MD5    |
| sign        | string                            | 签名          |
| sign_md5    | string                            | 签名的 MD5    |
| sign_sha1   | string                            | 签名的 SHA1   |
| sign_sha256 | string                            | 签名的 SHA256 |

### app.getName

> 获取 app 名称

| 参数名      | 类型   | 必填 |
| :---------- | ------ | ---- |
| packageName | string | 是   |

| 返回值类型 |
| ---------- |
| string     |

### app.install

> 安装应用

| 参数名  | 类型    | 必填 | 说明                   |
| :------ | ------- | ---- | ---------------------- |
| apkPath | string  | 是   |                        |
| root    | boolean | 否   | 是否使用su命令进行安装 |

| 返回值类型 |
| ---------- |
| string     |



### app.uninstall

> 卸载应用

| 参数名      | 类型    | 必填 | 说明                   |
| :---------- | ------- | ---- | ---------------------- |
| packageName | string  | 是   |                        |
| root        | boolean | 否   | 是否使用su命令进行卸载 |


### app.start

> 启动应用

| 参数名      | 类型   | 必填 |
| :---------- | ------ | ---- |
| packageName | string | 是   |

### app.openUrl

> 打开 URL 链接

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| url    | string | 是   |

### app.getInstalledPackages

> 获取已安装的包列表

| 参数名 | 类型   | 必填 | 默认 |
| :----- | ------ | ---- | ---- |
| flags  | number | 否   | 0    |

| flags | 说明               |
| ----- | ------------------ |
| 0     | 获取普通应用       |
| 1     | 获取系统应用       |
| 2     | 获取普通和系统应用 |

| 返回值类型 |
| ---------- |
| table      |

### app.isSystem

> 判断 app 是否为系统应用

| 参数名      | 类型   | 必填 |
| :---------- | ------ | ---- |
| packageName | string | 是   |

| 返回值类型 |
| ---------- |
| boolean    |

### app.isRoot

> 判断当前运行环境是否为 ROOT

| 返回值类型 |
| ---------- |
| boolean    |

### app.getPID

> 获取给定 包名 的 PID

| 参数名      | 类型   | 必填 |
| :---------- | ------ | ---- |
| packageName | string | 是   |

| 返回值类型 |
| ---------- |
| number     |

### app.kill

> 杀死进程

| 参数名           | 类型           | 必填 |
| :--------------- | -------------- | ---- |
| packageName\|PID | string\|number | 是   |

| 返回值类型 |
| ---------- |
| string     |

### app.reboot

> 重启手机

### app.exit

> 退出应用

### app.getPath

> 获取包名的 apk 路径

| 参数名      | 类型   | 必填 |
| :---------- | ------ | ---- |
| packageName | string | 是   |

| 返回值类型 |
| ---------- |
| string     |

### app.bootTime

> 获取系统开机时间

| 返回值类型 | 说明               |
| ---------- | ------------------ |
| number     | 长度为 10 的时间戳 |

### app.md5

> 获取应用的 md5

| 返回值类型 | 说明             |
| ---------- | ---------------- |
| string     | 长度为 32 的 md5 |

### app.sign_md5

> 获取应用的签名 md5

| 返回值类型 | 说明             |
| ---------- | ---------------- |
| string     | 长度为 32 的 md5 |

### app.sign_sha1

> 获取应用的签名 sha1

| 返回值类型 | 说明 |
| ---------- | ---- |
| string     | sha1 |

### app.sign_256

> 获取应用的签名 256

| 返回值类型 | 说明 |
| ---------- | ---- |
| string     | 256  |

### app.is64

> 判断进程是否为 64 位（必须是已经运行的进程）

| 参数名      | 类型   | 必填 |
| :---------- | ------ | ---- |
| packageName | string | 是   |

| 返回值类型 |
| ---------- |
| boolean    |

```lua
is64 = app.is64('包名')
is32 = not app.is64('包名')
```

---

## qq

### qq.join

> 跳转到给定的 QQ 用户界面

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| qq     | string | 是   |

### qq.joinGroup

> 跳转到给定的 Q 群 界面

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| qq 群  | string | 是   |

### qq.exist

> 检查当前环境是否存在给定的 qq
>
> 注意,和 ELGG 同一个运行环境才有效

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| qq     | string | 是   |

| 返回值类型 |
| ---------- |
| boolean    |

### qq.existGroup

> 检查当前环境是否存在给定的 q 群

| 参数名 | 类型   | 必填 |
| :----- | ------ | ---- |
| qq 群  | string | 是   |

| 返回值类型 |
| ---------- |
| boolean    |

> 示例

```lua
local qun = '694700750'
if not qq.existGroup(qun) then
	if gg.alert(string.format('请先加入QQ群%s', qun), '跳转', '退出') == 1 then
		qq.joinGroup(qun)
	end
	os.exit()
    return
end

```

---

## table

> table 类库使用的参数名 self，指的是表

### table.json

> 和 [json.decode][] 一样

### table.getn

> 获取表的长度

### table.MaxN

> 获取表的最大值 和 最大值的位置

### table.removeRepetition

> 删除表的重复值

---

## math

> 这是一个和数字相关的类库

### math.byte2bins

> 十进制转二进制

| 参数名 | 类型   |
| :----- | ------ |
| byte   | number |

| 返回值类型 | 说明       |
| ---------- | ---------- |
| table      | 二进制列表 |

### math.byte2bin

> 十进制转二进制

| 参数名 | 类型   |
| :----- | ------ |
| byte   | number |

| 返回值类型 | 说明     |
| ---------- | -------- |
| string     | 二进制串 |

> 示例

```lua
math.byte2bin(0) -- 00000000
math.byte2bin(100) -- 01100100
```

### math.bin2byte

> 二进制转十进制

| 参数名   | 类型   |
| :------- | ------ |
| 二进制串 | string |

| 返回值类型 |
| ---------- |
| number     |

### math.int

> 数值转整数

| 参数名   | 类型   |
| :------- | ------ |
| LuaValue | number |

| 返回值类型 |
| ---------- |
| number     |

> 示例

```lua
math.int(100.023) -- 100
```

### math.float

> 数值转浮点型

| 参数名   | 类型   |
| :------- | ------ |
| LuaValue | number |

| 返回值类型 |
| ---------- |
| number     |

> 示例

```lua
math.int(100) -- 100.0
```

---



## dex

> 加载外部 dex 交互

### dex.loadDex

> 载入 dex 文件（注意: 载入成果返回结果为 dex 的 id）

```lua
dex.loadDex(文件)
```

### dex.execMethod

> 调用 dex(注意：第五个参数是多参数，方法多少个参数就填多少个在后面)

```lua
print(dex.execMethod(dex.loadDex("/storage/emulated/0/ELGG/dex/classes.dex"),"Http"))
```

### dex.removeDex

> 移除载入 dex 文件

```lua
dex.removeDex(dex.loadDex("/storage/emulated/0/ELGG/dex/classes.dex"),"Http")
```

---



## H5 WebView UI

1. Html 代码

   ```html
   <style>
     div {
       margin: 20px 10px;

       border: 1px solid red;
     }
   </style>

   <!-- 
   
   如果你不具备Html的基础知识，请转战菜鸟教程
   
   link: https://www.runoob.com/html/html-tutorial.html
   
   如果你掌握了Html的基础支持，还可以去了解一下Vue/React框架
   
   link: https://www.runoob.com/vue2/vue-tutorial.html
   
   link: https://www.runoob.com/react/react-tutorial.html
   
   
   
   请注意区分大小写，以及接受参数只支持
   
   -->

   <div onclick="A.invoke()">功能A</div>

   <!-- A为你的方法名称 invoke 表示没有参数接受 -->

   <div onclick="B.Double(123.0)">功能B</div>

   <!-- B为你的方法名称 Double 表示传递一个小数回调 -->

   <div onclick="C.Long(123)">功能C</div>

   <!-- C为你的方法名称 Long 表示传递一个整数回调 -->

   <div onclick="D.Bool(true)">功能D</div>

   <!-- D为你的方法名称 Bool 表示传递一个布尔回调 -->

   <div onclick="E.string('hello WSG')">功能E</div>

   <!-- E为你的方法名称 string 表示传递一个字符串回调 -->

   <div onclick="F.string(JSON.stringify(['123',456,'七八九',true]))">
     功能F
   </div>

   <!-- F为你的方法名称 string 表示传递一个json字符串回调-->

   <div onclick="Exit.invoke()">退出</div>
   ```

2. Lua 代码

```lua
web = WebView("/sdcard/Download/MobileQQ/h5gg.html")
-- web = WebView("http://www.baidu.com")
-- 默认不设置图标
-- web = WebView(path)
-- 设置资源id图标
-- web = WebView(path,0x7f0200a0)
-- 设置本地文件图标
-- web = WebView(path,"/storage/emulated/0/Tencent/QQ_Images/logo.png")
-- 设置网络链接图标
-- web = WebView(path,"http://www.wigwy.xyz/admin_static/assets/logo.png")
--[[
WebView
第一个参数 Url 支持本地链接或者云端链接 必填
第二个参数 Width 宽度 可选
第三个参数 Height 高度 可选
]]
funs = {}

-- 无参数
funs["A"] = function() gg.alert("功能A开启成功无参数") end
-- 浮点数
funs["B"] = function(num) gg.alert("开启成功" .. num) end
-- 整数
funs["C"] = function(num) gg.alert("开启成功" .. num) end
-- 布尔
funs["D"] = function(bool)
    if bool then
        -- 代码省略
        gg.alert("开启成功")
    else
        -- 代码省略
        gg.alert("关闭成功")
    end
end
-- 字符串
funs["E"] = function(str) gg.alert("开启成功" .. str) end
-- json字符串
funs["F"] = function(jsonStr)
    local tab = table.json(jsonStr)
    print(tab)
    --[[
    { -- table(e135c04)
      [1] = 456,
      [2] = '七八九',
      [3] = 'true',
      [0] = '123',
    }
    ]]
    gg.alert("开启成功")
end
-- 退出
funs["Exit"] = function()
    gg.alert("脚本退出成功")
    web:close()
end

-- 监听 js 中的 方法
web:addJSI(funs)

-- 显示 WebView
web:show()

while (true) do
    gg.sleep(300)
    -- 判断 WebView 是否显示
    if not web.isShow() then break end
end

```

### 函数说明

| 函数名  | 参数                                                                                                                                      |
| ------- | ----------------------------------------------------------------------------------------------------------------------------------------- |
| WebView | 第一个参数 Url 支持本地链接或者云端链接 必填 icon 支持本地，资源 id，网络链接 可选 第三个参数 Width 宽度 可选 第死个参数 Height 高度 可选 |
| addJSI  | 第一个参数 funs 多个方法传递                                                                                                              |
| show    | 无                                                                                                                                        |
| isShow  | 判断 WebView 显示状态                                                                                                                     |

### 方法说明

| 方法名 | 参数                        |
| ------ | --------------------------- |
| invoke | 无                          |
| Double | 小数                        |
| Long   | 整数                        |
| Bool   | 布尔                        |
| string | 字符串                      |
| string | json 字符串(详情看上方例子) |