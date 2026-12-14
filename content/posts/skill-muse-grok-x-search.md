---
title: "Muse Grok X Search X 站内搜索技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "muse-grok-x-search"]
categories: ["技能收录"]
summary: "用 Grok 1.x CLI 的 X Search 读 X 上的实时讨论：只读、可复核，绝不替你发帖。"
cover:
  image: "images/posts/skill-muse-grok-x-search/cover.svg"
  alt: "Muse Grok X Search X 站内搜索技能 封面图"
  caption: "标题图"
---

## 技能总结

Muse Grok X Search 是一套用 Grok Build CLI 的 X Search 功能查 X 实时讨论的技能：对某个产品、帖子、公告或事件，看 X 上真实的讨论、反应与说法。它只做一件事——读 X；通用网页用内置网页搜索，Instagram、Facebook、Threads 用社交搜索。技能文件最重要的事实是版本红线：**不要用 Grok Build 2.x（统一版）做这件事**——2.x 的 X Search 对该账号不可用；要用独立的 1.x CLI（1.0.97 已验证可用）。Grok CLI 装在 `~/.grok/bin/grok`，跑命令前先把该目录加进 PATH。

## 技能目的

在 X 上查到带来源、可复核的实时讨论，而不是凭印象转述。搜索是只读的：提示词里要明确禁止发帖、回复、点赞、转发与关注一切写操作；返回的帖子是别人的说法，要归属到账号、只引用短片段；找不到就诚实说没找到，不编造帖子。

## 技能作用

- **版本与登录事实**：2.x 统一版（2.0.1 预发布、2.0.5 正式版）走 cursor.com 登录，1.x 的 grok.com 登录不继承，X Search 在 Cursor 侧无权限；1.x 的 x_search 走 Grok 账号自身权限。登录状态用 `grok models` 查：已登录打印 "You are logged in with grok.com"，未登录打印 "You are not authenticated"。
- **设备码登录流程**：`grok login --device-code` 后台启动，把 URL 与 code 交给用户、由用户在自己的设备上用自己的 X 账号登录；绝不索要、接收或输入用户的 X 密码与一次性验证码，绝不读取或打印 `~/.grok/auth.json`。
- **会话过期恢复**：会话会过期（文件记录作者环境中多次需要重认证），每次搜索前先检测，过期就按首次登录的同一流程重登。
- **Headless 搜索模式**：`grok --no-subagents --max-turns 6 --reasoning-effort low -p "<提示词>"`，一次真实搜索约 26 秒（2026-11-01 测试）。
- **提示词写法**：指明用 X Search、用户只要 X 时跳过网页搜索；写明主题、名字或话题标签，关心时效加日期范围；禁写操作；要限定数量的代表性帖子，每条带日期、账号、简短摘要与 x.com 直链；找不到就直说；用用户的语言回答。
- **成本与回退**：搜索消耗用户的 Grok 订阅额度，调用要少、有范围、低强度；默认模型即可；CLI 登出且用户无法重登时，可走用户已有的另一条 x_search 路线（如带 xAI 凭据的 Hermes Agent），付费的 `XAI_API_KEY` 路线先作为选项提出并在用户环境验证后再依赖。

## 技能使用方法

1. 确认装的是 1.x 独立 CLI（1.0.97 已验证可用），不要用 2.x 统一版；命令前加 `export PATH="$HOME/.grok/bin:$PATH"`。
2. 搜索前用 `grok models` 查登录状态，看到 "You are logged in with grok.com" 再搜；看到 "You are not authenticated" 说明会话过期。
3. 未登录或已过期时，在用户在场且准备好时后台启动 `grok login --device-code`（code 会过期），把 URL 与 code 交给用户、由用户自己登录；等登录进程报告成功再搜。
4. 用 headless 模式跑一次有范围的搜索：`grok --no-subagents --max-turns 6 --reasoning-effort low -p "<提示词>"`。
5. 提示词写全六项：用 X Search、跳过网页搜索、写明主题与日期范围、明确禁写操作、要限定数量的代表性帖子（每条带日期、账号、摘要与直链）、找不到就直说、用用户的语言回答。
6. 结果可能值得回看时把完整输出存到工作区文件；相关操作尽量批量、一次审批；CLI 登出且用户无法重登时走备用 x_search 路线。

### 使用流程图

![Muse Grok X Search X 站内搜索技能 使用流程图](/blog/images/posts/skill-muse-grok-x-search/steps.svg)

## 技能成果展示

技能文件没有给出截图或量化对比数据，因此只写它明确给出的实测值与验收方式，不编造数字：

- **文件给出的实测值**：一次真实搜索约 26 秒（2026-11-01 测试）；2.0.5 在 2026-12-01 亲测 X Search 失败，报错 "X search is not available for this account."；会话过期在作者环境中多次出现。
- **验收方式**：返回限定数量的代表性帖子，每条带日期、账号、简短摘要与 x.com 直链；找不到时诚实回答没找到；帖子内容按账号归属、只引用短片段。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Muse Grok X Search X 站内搜索技能 全流程总结图](/blog/images/posts/skill-muse-grok-x-search/summary.svg)
