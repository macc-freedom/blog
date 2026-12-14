---
title: "Agent Reach 多平台只读读取技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "agent-reach"]
categories: ["技能收录"]
summary: "一个命令读所有平台：小红书、B 站、X、Reddit、YouTube、GitHub 等，只读，不代登录。"
cover:
  image: "images/posts/skill-agent-reach/cover.svg"
  alt: "Agent Reach 多平台只读读取技能 封面图"
  caption: "标题图"
---

## 技能总结

Agent Reach（v1.6.1）是一套跨平台只读读取技能：一个命令 `agent-reach` 读所有平台——搜索、读帖、看评论、取字幕、查行情与职位。覆盖小红书、B 站、X、Reddit、YouTube、GitHub、V2EX、雪球、LinkedIn、Boss 直聘、Instagram、Facebook、小宇宙播客与通用网页。只读：发帖、评论、点赞、私信一切写操作都不做；不替用户登录、不索要密码。默认输出一行 JSON，内容在 `items` 里，每条带 title、url、author、published_at、text，原始数据在 `raw`。

## 技能目的

用户贴出某个平台的链接说"帮我看看这个"、或自带网页搜索读取不可用、失败、拿不到正文时，有一条统一的只读通道补缺口。公开内容优先用 Agent 自带工具，Reach 只补缺口；平台名或链接只用来认出来源，不自动触发安装或登录。

## 技能作用

- **选路规则**：先看是否已挂载 Agent Reach MCP，已挂载且覆盖目标平台就直接走 MCP，不再读 references 或跑本地命令；未挂载时走本地 skill，公开内容先用自带工具，不够再用 Reach。
- **命令**：`agent-reach channels` 看各渠道动作与参数；`agent-reach <渠道> <动作>` 执行；`agent-reach read <链接>` 按链接自动选渠道。
- **错误码表**：NEED_SETUP、NEED_LOGIN、UPSTREAM_BROKEN、TIMEOUT、RATE_LIMITED、PLATFORM_BLOCKED、BUSY、NOT_FOUND、BAD_INPUT 各有处理办法；遇到 PLATFORM_BLOCKED、RATE_LIMITED、NEED_LOGIN、BUSY 就停止本次尝试，不换账号、后端或浏览器反复请求。
- **登录与专用浏览器**：所有浏览器渠道共用一个专用浏览器（优先 CloakBrowser，装不上时用本机 Chrome），默认无头不弹窗，闲置 10 分钟自动关闭；同一平台最多同时 2 条，所有平台合计 4 条；首次用某站时可从用户已连 OpenCLI 扩展的 Chrome 复制一次该站登录。
- **14 个渠道**：github、twitter、youtube、reddit、facebook、instagram、bilibili、xiaohongshu、linkedin、boss、v2ex、xueqiu、xiaoyuzhou、web，各有级别（default/optional/experimental）与动作；login 列是认证入口，不是查公开内容的前提。
- **管理命令**：add/remove、login/logout、doctor/check、update、uninstall（先 `--dry-run` 给用户看）、skill link/unlink；有新版本时每次对话只提一次，用户同意才更新。
- **平台注意**：小红书 read 只返回文字描述，不声称看懂图片或视频；Boss 直聘搜索结果 salary_encoded=true 时绝不猜薪资数字。

## 技能使用方法

1. 先看是否已挂载 Agent Reach MCP：已挂载且覆盖目标平台就直接走 MCP，不要声明"用 agent-reach skill"，也不要再读 references 或跑本地命令。
2. 未挂载时走本地 skill：公开内容先用自带搜索与读取工具，正文、评论、字幕分别核对是否拿到；够了就直接回答。
3. 自带工具不够时再用 Reach：`agent-reach channels` 看动作与参数，`agent-reach <渠道> <动作>` 或 `agent-reach read <链接>` 执行；不确定时先跑 channels。
4. 出错看 error.code 按表处理：NEED_LOGIN 时保留已有结果、告诉用户需要登录；RATE_LIMITED、PLATFORM_BLOCKED、BUSY 时停止本次尝试，不换路重试。
5. 管理需求按表执行：加平台 add、去平台 remove、登录 login、退出 logout、看状态 doctor/check、升级 update、卸载先 `--dry-run` 再确认、跨 AI 复用 skill link/unlink。
6. 结果里出现 meta.update 说明有新版本：每次对话只提一次，说版本号、挑 1–3 个要点、问要不要更新，用户同意才跑 update。

### 使用流程图

![Agent Reach 多平台只读读取技能 使用流程图](/blog/images/posts/skill-agent-reach/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **成功判定**：`ok: true` 时内容在 `items`，每条带 title、url、author、published_at、text；摘要、页面壳、评论计数、字幕轨道列表不等于正文、评论或字幕本身，要分别说明。
- **失败判定**：`ok: false` 时看 error.code，按 error.hint 处理；网络失败或某台机器的失败不能说成"平台必须登录"。
- **安装完成**：`agent-reach setup` 后把 `result.installation_report.markdown` 原样展示给用户，不增删、不重排。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Agent Reach 多平台只读读取技能 全流程总结图](/blog/images/posts/skill-agent-reach/summary.svg)

## 开源地址

https://github.com/Panniantong/Agent-Reach
