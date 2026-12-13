---
title: "iPhone IPA 侧载完整教程：SideStore 与 iLoader X 两条路线"
date: 2026-12-13T22:38:00+08:00
draft: false
tags: ["iPhone", "侧载", "SideStore", "iLoader X", "IPA"]
categories: ["iPhone 玩机"]
summary: "不用越狱给 iPhone 装第三方 IPA 的完整教程：Mac + iloader + SideStore 经典路线，和免电脑的 iLoader X + siboot X 新路线，含免费 Apple ID 的 3 个名额与 7 天证书限制、LiveContainer 破局、续签与常见报错。"
cover:
  image: "images/posts/iphone-ipa-sideload-guide/cover.svg"
  alt: "iPhone IPA 侧载完整教程：SideStore 与 iLoader X 两条路线 封面图"
  caption: "标题图"
---

不用越狱，也能给 iPhone 装 App Store 之外的 IPA。原理都一样：用你自己的 Apple ID 给 IPA 做“个人签名”再装到手机上。本文把两条亲测走通过的路线写全——有 Mac 走路线一，没电脑、iOS 27 以上走路线二。

## 先搞懂三条红线

动手之前，这三点决定了你整个侧载体验，绕不过去：

1. **免费 Apple ID 同时只能装 3 个自签 App，证书只有 7 天有效期。** 到期 App 打不开，要续签（下面讲方法）。SideStore 本身也占 1 个名额。
2. **要开开发者模式**：设置 → 隐私与安全性 → 开发者模式，开启后重启一次。装完 App 首次打开如果提示“未受信任的开发者”，去设置 → 通用 → VPN 与设备管理里信任该开发者证书。
3. **密码和验证码只在你自己的设备上输**，不要发给任何人、不要贴到聊天里。签名登录走的是苹果官方接口。

另外一条原则：**不要去付费倒卖渠道买现成的 IPA**（比如某些标着“已签名 / 企业签 / 注入版”的成品包）。来路不明的包可能被动过手脚；能自己签的，就自己签；要找 IPA 也只找可验证的干净来源，装之前先验包。

## 路线一：Mac + iloader + SideStore（经典路线）

适合：手头有 Mac，想一次装好、以后在手机上直接续签。

### 准备

- Mac 一台，iPhone 一部，数据线一根
- Mac 上下载 **iloader**：官网 iloader.app，Mac 版是 `iloader-darwin-universal.dmg`（v2.4.3，约 18.7 MB）
- iPhone 上从 App Store 装 **LocalDevVPN**（免费，SideStore 刷新证书时要靠它联网）

> 注意：LocalDevVPN 后来已从 App Store 下架。如果手机上还留着，留着别删；如果没有了，用路线二的 WireGuard + Loopback 方案代替。

### 步骤

1. **Mac**：双击 DMG，把 iloader 拖进“应用程序”打开。如果提示“来自身份不明的开发者”，右键点 iloader → 打开。
2. **iPhone**：打开 LocalDevVPN，允许它添加 VPN 配置，看到连上后先断开就行（等下刷新 SideStore 时才需要开着）。
3. **连线**：数据线把 iPhone 连到 Mac，手机解锁，弹窗点“信任此电脑”。
4. **在 iloader 里**：用你的 Apple ID 登录（密码和验证码自己在电脑上输）→ 选中你的 iPhone → Installers 里点 **SideStore (Stable)**。
5. **iPhone 上**：设置 → 通用 → VPN 与设备管理 → 信任那个开发者 App；再去设置 → 隐私与安全性 → 打开**开发者模式**（会重启一次）。
6. **收尾验证**：打开 LocalDevVPN 点 Connect → 打开 SideStore，用同一个 Apple ID 登录 → My Apps 页点 SideStore 旁边的 **7 DAYS** 刷新一次，显示刷新成功就全套完成了。

### 装 IPA

- **用 iloader**：数据线连好，确认左上角选中你的设备、账号已登录 → Installers → Import IPA，选 IPA 文件，等签名安装完成。
- **用 SideStore**：把 IPA 传到 iPhone，直接在 SideStore 里安装（装之前先连上 LocalDevVPN）。

### 版本说明

SideStore 稳定版是 **0.7.0-alpha**（2026-09-15 发布，修复了苹果服务端改动导致的 503 登录错误）。**0.6.4 及更早版本登录已坏，不要用。** iOS 27 的兼容性官方没有明确写死，2026-10-27 的 nightly 已用 SDK 27.2 / Xcode 27 构建，是个积极信号；先试 Stable 版，实在遇到登录或 VPN 报错再考虑 nightly（实验版，仅备选）。

## 路线二：免电脑 iLoader X + siboot X（iOS 27+ 新路线）

适合：没有电脑在手边，或者想全程在手机上搞定。要求 **iOS 27 或更新**，全程不用数据线。

### 这套东西是什么

- **iLoader X**：装在 iPhone 本机的侧载安装器，从官方仓库下载 App，用你自己的 Apple ID 签名后装到桌面。
- **siboot X**：在手机本地跑的一个小服务，负责完成原来要电脑做的配对、签名、安装。
- 装好后它能装：SideStore、LiveContainer + SideStore 二合一、AltStore、自定义 IPA；工具页里还有配对文件导出、证书共享、JIT 开启、已装应用续签这些原来要电脑的功能。

### 准备

- iPhone 连 Wi-Fi，开发者模式已打开（设置 → 隐私与安全性 → 开发者模式；如果这项没出现，开始配对后会自动出现）
- App Store 装两个免费 App：**WireGuard**（必需，提供 Loopback 隧道）和终端三选一：**a-Shell** / a-Shell mini（推荐）、iSH、Node.js Lab

### 步骤

1. **打开 Loopback 隧道**：先把 `Loopback.conf` 保存到手机（夸克网盘链接 `https://pan.quark.cn/s/02598be14eba`，提取码 `Buqi`，存到“文件”App）。打开 WireGuard，点右上角“+”→“从文件或压缩包创建”→ 选中这个 conf 文件 → 打开 Loopback 隧道的开关。
2. **跑一行命令装 siboot X**：确认 Loopback 已开启，打开 a-Shell，粘贴回车：
   ```sh
   curl -fsSL https://raw.githubusercontent.com/iamgasgass/sibootX/main/ashell/install.sh | sh
   ```
   这行命令会安装 siboot X 2.8.0（安装前会校验 SHA256），并自动在 a-Shell 内置浏览器打开它的页面；弹出本地网络请求时点“允许”。
3. **配对**：在 siboot X 页面点 Start pairing，会弹出画中画小窗，让 a-Shell 保持运行并显示配对码。
4. 打开设置 → 隐私与安全性 → 开发者模式，点 Pair with siboot X，填入配对码。
5. 点 Install iLoader X。装好后打开 iLoader X，用同一个 Apple 账号登录。

> 关键提醒：siboot X 工作期间**不要关掉 a-Shell**，保持前台或画中画状态。Loopback 隧道占着 VPN 槽位，和 Loon、Quantumult X 这类代理冲突——安装时先关 Loon，装完把 Loopback 关掉就恢复。

### 备选：iSH 路线

不想用 a-Shell 可以用 iSH：先给 iSH 位置权限设为“始终”（保证切到 Safari 或设置时 siboot X 继续运行），Loopback 开启状态下粘贴：

```sh
wget -qO- https://raw.githubusercontent.com/iamgasgass/sibootX/main/ish/install.sh | sh
```

在检查清单那一行按回车，本地网络点“允许”，点 Tap here to open siboot X，页面在 Safari 打开，后续配对、安装同上。

### 续签：别让 App 7 天后打不开

免费证书只有 7 天，到期前要续签。iLoader X + siboot X 可以用系统“快捷指令”App 做两个自动化（配合 a-Shell 的 Execute Command 动作）：

- **一键全部续签**：执行命令 `sibootx refresh`，把 siboot X 装过的所有 App 一次续期 7 天并保留数据。执行前先连上 Loopback，等 3 秒再跑命令。
- **每日自动续签**：在快捷指令里新建自动化（每天固定时间、立即运行），先判断 Wi-Fi 是否已连接，再运行上面那个“全部续签”指令，避免无网时白跑。

也可以把 siboot X 本身做成桌面快捷方式（执行 `sibootx` 命令 → 添加到主屏幕），以后点一下就能打开。

### 两条路线步骤图

![iPhone IPA 侧载完整教程：SideStore 与 iLoader X 两条路线 步骤图](/blog/images/posts/iphone-ipa-sideload-guide/steps.svg)

## 名额满了怎么办

免费 Apple ID 同时只能有 3 个自签 App，SideStore 自己占 1 个，装两个就满了。按推荐顺序处理：

1. **LiveContainer（免费，最推荐）**：它本身占 1 个名额，但它是个“容器”——装进去的 App 都在它肚子里跑，**不再占 Apple ID 名额**，数量基本无限制。打开 LiveContainer → 点 + 导入 IPA → 点开就跑。适合播放器、工具、游戏这类普通 App；不适合需要小组件、通知、后台常驻的 App；Reloc 这种要调系统外设框架的别往里塞，留在外面单独签。固定组合建议：**SideStore + Reloc + LiveContainer**，以后尝鲜的 App 全进容器。
2. **轮换**：不常用的先删掉腾名额，反正证书只有 7 天，续签时换装也快。
3. **再注册一个 Apple ID**：每个免费 ID 都有自己的 3 个名额，换个 ID 登录能再签 3 个，装上后能和原来那 3 个共存。缺点是续签要分两个账号管；注册小号还可能被苹果风控拦截（见下文常见问题），只作备选。
4. **付费开发者账号（$99/年）**：名额基本不再是问题（100 台设备、证书 1 年有效、不用每周续签）。如果侧载越来越多、嫌 7 天一续烦，这是根治办法——用你自己的账号自己付费开通，不要买倒卖证书。

## 常见问题

- **iloader 签名报错 `cannot grow a code signature that is not at the end of the Mach-O slice`**：卡在签名一步，说明登录、证书、连接手机都过了，问题只在 IPA 本身——这个包是被第三方重新打包过的（旧签名不在文件末尾），iloader 的签名库比较死板会直接拒绝。解决：SideStore 里装（它会先剥掉旧签名再签，很多这种包能过），或在 Mac 终端把旧签名剥掉重新打包，或直接换一份干净的未签名/解密原版。
- **注册 Apple ID 提示“目前无法创建您的账户”**：这是苹果风控拦截，不是资料填错。**千万别原地反复重试**，越试风控分越高。换一套条件只认真试一次：iPhone 上操作、关掉 Loon 等代理、断开 Wi-Fi 只用蜂窝数据（出口是运营商真实国内 IP）、在设置里创建、邮箱选“获取免费 iCloud 电子邮件地址”。还不行就停手等 24–48 小时再试。着急的话直接用主号登录 iloader 装 SideStore，小号不是技术要求。
- **SideStore 登录报 503**：0.6.4 及更早版本已坏，换 0.7.0-alpha。
- **装完 App 打不开、提示未受信任**：设置 → 通用 → VPN 与设备管理里信任开发者证书；再确认开发者模式已开启。
- **续签失败**：先确认 LocalDevVPN（路线一）或 Loopback（路线二）已连上，续签要走这条本地隧道才能连到苹果的签名服务。
- **想装的 App 在 iPhone 上打不开但想在 Apple TV 上用**：那是另一条路。Apple TV 侧载要用 Mac + atvloadly（配对 Apple TV → Apple ID 签名 → 无线安装 IPA，还能自动续签），iPhone 这套工具装不了 tvOS 应用。

## 全流程总结

![iPhone IPA 侧载完整教程：SideStore 与 iLoader X 两条路线 全流程总结图](/blog/images/posts/iphone-ipa-sideload-guide/summary.svg)

## 出处

- 路线一按 SideStore 官方指南与 iloader（oeoe200/iloader）实测整理；SideStore 0.7.0-alpha，iloader v2.4.3。
- 路线二整理自巨魔助手张伞《手把手教你用 iPhone 安装 iLoader X 侧载应用》（2026-12-12），siboot X 2.8.0（iamgasgass/sibootX，MIT 开源），安装脚本已逐行核对过：只从 GitHub 下载 siboot X 并校验 SHA256，无多余行为。
- 文中版本均为写作时（2026-12-13）核对过的版本，工具更新很快，动手前先确认一下有没有更新的稳定版。
