---
title: "BibiGPT 视频总结技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "bibi"]
categories: ["技能收录"]
summary: "总结 YouTube、B站、TikTok 等视频与播客，抽字幕、按章节拆解，还能把要点混剪成竖屏音乐视频。"
cover:
  image: "images/posts/skill-bibi/cover.svg"
  alt: "BibiGPT 视频总结技能 封面图"
  caption: "标题图"
---

## 技能总结

BibiGPT（bibi）是一套视频总结技能，支持 YouTube、Bilibili、TikTok、Twitter/X、小红书（视频与图文笔记）、播客以及任意在线或本地视频/音频。它能抽带时间戳的字幕与转录、按章节总结、把内容改写成文章或公众号图文，还能把要点混剪成 TikTok 风格的竖屏音乐视频。

技能有三种工作方式：bibi CLI（macOS / Windows / Linux 桌面端）、托管 MCP 服务器、OpenAPI（Linux 或无 CLI 环境）。配额方面，agent-skill 渠道 Plus 每天 100 次、Pro 每天 300 次，超出部分走 API 余额。需要注意：这个 SKILL.md 文件自称是“发现桩”（discovery stub），不是使用手册，实时文档以 CLI 自带的帮助、OpenAPI 规范和 MCP 工具的自描述为准。

## 技能目的

不用看完整个视频，就抓住它的要点：拿到字幕、按章节拆解、转成可读的笔记或可发的文章，省下反复拖进度条的时间。

## 技能作用

- **多平台覆盖**：YouTube、B站、TikTok、X、小红书、播客，以及本地 mp4 / mp3 / m4a 等文件。
- **意图路由**：快速总结、逐章深挖、抽字幕、改写文章、转 TikTok MV、查 MV 工程、批量处理、多视频研究、导出到 Notion / Obsidian、查账号余量，各有对应的 workflow 文件。
- **一句话命令**：`bibi summarize "<链接或本地文件>"`，加 `--chapter` 要章节版，加 `--subtitle` 只要字幕，`bibi me` 查账号、套餐与剩余分钟数。
- **付款回退**：无认证且用户有支付宝账号时，遇到 HTTP 402 不算失败，走专门的 Alipay AI 钱包付款流程。
- **分工明确**：已保存的视频归 `bibi-library`，频道订阅归 `bibi-feed`，画面与思维导图归 `bibi-vision`，三者共用同一个 CLI 与账号。

## 技能使用方法

1. 检测当前模式：先看装没装 bibi CLI，再看有没有设置 `BIBI_API_TOKEN`，最后看 MCP 客户端是否可用。
2. 三种方式都没有，就装桌面端（macOS 用 brew、Windows 用 winget、Linux 用安装脚本）或去官网取 API token。
3. 每次会话先跑 `bibi check-update`，过期就 `bibi upgrade`；再用 `bibi --help` 看完整命令，每条命令的 `--help` 都带示例。
4. 按意图选 workflow：快速总结、逐章深挖、抽字幕、改写文章、转 TikTok MV、批量处理、多视频研究、导出笔记。
5. 单条请求直接用一句话命令：`bibi summarize "<链接或本地文件>"`，链接里带 `?` 或 `&` 要加引号；API 模式不支持本地文件上传，先传到公开链接。
6. 遇到 HTTP 402 付款提示不算失败，按 `references/billing-aipay.md` 的付款回退流程处理。

### 使用流程图

![BibiGPT 视频总结技能 使用流程图](/blog/images/posts/skill-bibi/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此不编造数字，只写它明确规定的验收方式：

- **查账号验收**：`bibi me` 能看到账号、套餐与剩余分钟数，是用量是否正常的直接依据。
- **命令自带示例**：CLI 的每条 `--help` 都带示例，照着跑就能验证命令是否可用。
- **意图不清先问**：意图同时匹配多个 workflow 时，先问一个澄清问题再动手，不猜；只有链接没有上下文时，默认走快速总结。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![BibiGPT 视频总结技能 全流程总结图](/blog/images/posts/skill-bibi/summary.svg)

## 开源地址

https://github.com/JimmyLv/bibigpt-skill
