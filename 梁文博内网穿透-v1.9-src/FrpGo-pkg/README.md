# 梁文博内网穿透 · 安卓内网穿透客户端（增强版源码 v2.0）

把一个安卓 App 变成内网穿透工具：手机不用公网 IP，也能把本地服务暴露到公网。
两种模式：**Cloudflare 快速隧道**（免费、免注册、只支持 HTTP/HTTPS）和 **frp**（支持 TCP/UDP，连自己的 frps 或服务商节点）。
增强版新增本机/局域网 IP 查看、TCP 延迟检测、常用及自定义端口扫描、扫描结果快捷填入、五种 frp 传输协议、代理加密压缩、异常退出自动重连和脱敏诊断报告。

> 基于 FrpGo v1.9 源码增强并更名；原包由 dsh-go（手机端 DSH 环境）开发。

---

## 一、包内有什么

```
FrpGo-pkg/
├── FrpGo/                   # 完整 Android 工程（含打过补丁的内核）
│   ├── app/src/main/
│   │   ├── kotlin/com/frpgo/app/   # 全部 Kotlin 源码
│   │   ├── jniLibs/arm64-v8a/      # frpc 与 cloudflared（已打补丁）
│   │   ├── assets/cacert.pem       # TLS 根证书
│   │   └── AndroidManifest.xml
│   ├── keystore/frpgo.jks   # 签名密钥（测试用，务必自行替换）
│   └── *.gradle
├── tools/fetch-cores.sh     # 重新下载内核并自动打补丁（可选）
└── promo/                   # 宣传片/封面/配乐的生成脚本
```

## 二、直接用

安装单独交付的 `梁文博内网穿透-v2.0.apk`。首次启动允许通知权限；「保活」面板里逐项开启（电池白名单最关键）。

- 快速隧道：首页填本地地址（如 `http://127.0.0.1:8080`）→「生成公网地址」→ 复制 `https://xxx.trycloudflare.com`
- frp：右上角「设置」填服务器地址/端口/Token → 首页「+ 添加隧道」→「启动 frp 隧道」
- 网络工具：顶部「工具」可查看本机地址、检测或扫描端口，并把开放端口直接用于快速隧道或 frp

## 三、从源码构建

环境：JDK 17+、Android SDK（compileSdk 36）、Gradle 9.9.4。
首次构建前创建 `local.properties`，把 `sdk.dir` 设为你自己的 SDK 路径；也可以使用 `ANDROID_HOME` 环境变量。

```bash
cd FrpGo
gradle :app:assembleRelease  # 产物在 app/build/outputs/apk/release/
```

签名配置在 `app/build.gradle` 的 `signingConfigs.rel`，默认指向 `keystore/frpgo.jks`（密码 `123456`、别名 `frpgo`）。**分享或发布前请换成你自己的密钥**。

## 四、关键实现说明（改代码前必读）

### 1. 内核以 lib*.so 形式打包
Android 10 起禁止执行 App 私有目录下的文件，只有 `nativeLibraryDir` 可执行。所以 `frpc`、`cloudflared` 改名为 `libfrpc.so`、`libcloudflared.so` 放进 `jniLibs`，并在 Manifest 设置 `android:extractNativeLibs="true"`、Gradle 设 `useLegacyPackaging = true`。

### 2. DNS 补丁（最重要）
App 沙箱里没有 `/etc/resolv.conf`，Go 编译的静态内核会退回去问 `127.0.0.1:53`，必然失败（日志里表现为 `lookup xxx on [::1]:53: connection refused`）。

解决办法：把二进制里硬编码的路径替换为**同长度的相对文件名**，运行时把工作目录设为 App 私有目录，并在那里生成文件：

| 原字符串 | 替换为 | 长度 |
|---|---|---|
| `/etc/resolv.conf` | `resolv.conf.zzz1` | 16 |
| `/etc/hosts` | `hosts.zzzz` | 10 |
| `/etc/nsswitch.conf` | `nsswitch.conf.zzz1` | 18 |

`Dns.kt` 每次启动前用 `ConnectivityManager` 取当前网络真实 DNS 写入该文件；TLS 通过 `SSL_CERT_FILE` 指向 `assets/cacert.pem`。

已打包的内核就是打过补丁的版本。若要自己重做，用 `tools/fetch-cores.sh`。

### 3. 连接参数
移动网络下 IPv6/QUIC 容易被掐断，所以 cloudflared 强制 `--protocol http2 --edge-ip-version 4`。实测 60 秒连续 6 次请求 0 断连。

### 4. 保活
前台服务（dataSync）+ CPU/WiFi 唤醒锁 + 开机广播 + 15 分钟 JobScheduler 守护 + 悬浮窗（8 秒自动收起贴边）。悬浮窗本身也让进程保持"可见"，降低被清理概率。

## 五、已知限制

- 仅支持 arm64（绝大多数现代安卓手机）。
- 快速隧道：地址每次重连都会变；Cloudflare 按出口 IP 限流（429），App 会指数退避重试，最多 15 次。
- 免费公共 frps 实测均需注册或已失效，App 不预置任何节点地址。
- 内置 frp 0.72.0，服务端版本最好接近。

## 六、宣传片与封面

`promo/` 里是生成脚本（Python + Pillow 画帧，ffmpeg 编码）：

```bash
python3 promo/film.py stills    # 导出关键帧
python3 promo/music11.py        # 生成配乐 wav
ffmpeg -framerate 30 -i out/%05d.png -i music11.wav \
  -c:v libx264 -pix_fmt yuv420p -crf 19 -c:a aac -shortest out.mp4
```

`music*.py` 是配乐的迭代版本，`music11.py` 是按参考曲风格参数（C 小调 / 120BPM / 频谱重心约 330Hz）调整的最终版。

## 七、第三方组件许可

- frp（frpc）：Apache-2.0 — https://github.com/fatedier/frp
- cloudflared：Apache-2.0 — https://github.com/cloudflare/cloudflared
- CA 证书包：来自 https://curl.se/ca/cacert.pem （MPL-2.0）

分发时请保留上述版权与许可声明。
