---
title: "Muse XKit X 工具箱技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "muse-xkit"]
categories: ["技能收录"]
summary: "免费免登录读 X 的工具箱：读帖、评论、时间线、搜索、趋势、中文热榜，八条命令各有回退链。"
cover:
  image: "images/posts/skill-muse-xkit/cover.svg"
  alt: "Muse XKit X 工具箱技能 封面图"
  caption: "标题图"
---

## 技能总结

Muse XKit 是一套免费免登录读 X 的工具箱：不用 X API 密钥、不用账号 cookie。统一入口是 `scripts/xkit.py`，八条命令各有主通道加回退链；每条命令末尾打印 `[xkit] channel=... elapsed=...`，汇报结果时带上实际通道。要求 Python 3.8+ 与 curl，无第三方依赖；安装是克隆仓库到技能目录。技能文件自述 "Muse 实测可用"，并给出 2026-12-11 的通道实测事实。

## 技能目的

用户贴 x.com 链接、问 X 上大家怎么说、要帖子的评论区、某账号的近况、现在什么火、盯某个词热不热时，不登录、不付费就能读到公开内容。只读：永不登录任何 X 账号、不发帖、不导出 cookie；只用公开通道。

## 技能作用

- **八条命令**：`status`（通道健康矩阵）、`read`（读帖）、`comments`（读评论）、`scrape`（扒时间线）、`search`（搜索）、`trends`（X 趋势榜加排名涨跌）、`hot`（中文平台热榜）、`watch`（关键词涨速跟踪）。
- **回退链**：读帖走 FxEmbed v2 → v1 → 可选 syndication 助手 → 活浏览器兜底；搜索走 Nitter 公开实例并行本地 SearXNG → FxEmbed → 可选 Grok x_search → 可选 Weir → 网页搜索 site:x.com 兜底；趋势走 FxEmbed 全球榜 → trends24.in 地区页；热榜走 newsnow 公开接口。
- **路由规则**：贴链接 → read；要评论 → comments；看作者近况 → scrape；问大家怎么说 → search；问现在什么火 → trends；中文热榜 → hot；盯词升温 → watch。
- **通道事实（2026-12-11 实测）**：FxEmbed statuses 必须带 `with_replies=1`；FxEmbed search 上游曾 503，时好时坏；Nitter 上游已归档，社区实例月月翻牌、视为临时通道；SearXNG site:x.com 五语实测中英日韩西全通、7–9 秒/条；X guest-token 搜索已死，不作通道。
- **边界与回滚**：批量扒取守速率，顺序请求、分页间隔、单通道失败一次就落下一路；通道全灭时明确报错并给兜底建议，不编造帖子内容；回滚只需删仓库目录，trends/watch 的状态文件默认在 `~/.xkit_state.json`，删掉即清零。

## 技能使用方法

1. 跑任何 X 任务前先 `status` 看通道健康矩阵。
2. 按输入路由：贴链接 → read；要评论区 → comments；看作者近况 → scrape；问大家怎么说 → search；问热度 → trends/hot；盯词升温 → watch。
3. 搜索走免费优先链（Nitter 并行本地 SearXNG → FxEmbed → 可选 Grok/Weir → 网页搜索兜底），输出标明实际通道与所耗池。
4. 找帖再深挖：search 出帖子链接后用 read/comments 读全文与评论区。
5. 批量扒取守速率：顺序请求、分页间隔、单通道失败一次就落下一路，不循环重试。
6. 通道全灭时明确报错并给兜底建议，不编造帖子内容；回滚只需删仓库目录，状态文件删掉即清零。

### 使用流程图

![Muse XKit X 工具箱技能 使用流程图](/blog/images/posts/skill-muse-xkit/steps.svg)

## 技能成果展示

技能文件没有给出截图或量化对比数据，因此只写它明确给出的实测值与验收方式，不编造数字：

- **文件给出的实测值**：2026-12-11 五语搜索实测中/英/日/韩/西全通，7–9 秒/条；FxEmbed search 上游曾 503，时好时坏；Nitter 社区实例月月翻牌、视为临时通道。
- **验收方式**：每条命令末尾打印 `[xkit] channel=... elapsed=...`，汇报结果时带上实际通道；trends 每次运行快照入状态文件，输出涨跌与掉榜名单。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Muse XKit X 工具箱技能 全流程总结图](/blog/images/posts/skill-muse-xkit/summary.svg)

## 开源地址

https://github.com/Jonnyhlkw/muse-xkit
