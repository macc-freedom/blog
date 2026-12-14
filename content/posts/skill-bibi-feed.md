---
title: "BibiGPT 订阅动态技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "bibi-feed"]
categories: ["技能收录"]
summary: "订阅 YouTube、B站与播客频道，拉取最新动态、做每日摘要，用完标记已看。"
cover:
  image: "images/posts/skill-bibi-feed/cover.svg"
  alt: "BibiGPT 订阅动态技能 封面图"
  caption: "标题图"
---

## 技能总结

BibiGPT Feed（bibi-feed）是 BibiGPT 的订阅一半：订阅 YouTube / Bilibili / 播客频道，拉取最新动态，标记已看。它与 `bibi`、`bibi-library`、`bibi-vision` 共用同一个 bibi CLI 与同一个 BibiGPT 账号，只是不总结新链接——新链接的总结归 `bibi` 技能管。

## 技能目的

把分散在各平台的频道更新收拢到一处：订阅了什么、有什么新内容、看完了没有，一眼就能对上，不用逐个平台去刷。

## 技能作用

- **频道管理**：列出、订阅、退订频道，查看某个频道的视频，检查频道健康度。
- **最新动态**：拉取全部订阅的最新视频，做每日摘要。
- **标记已看**：读完的动态标记已看，保持收件箱干净。
- **频道分组**：把频道放进文件夹，可建、可移、可设、可删。
- **频道备注与特别关注**：给频道写备注，设特别关注，订阅前可先预览频道视频再决定。
- **MCP 工具**：`list_channels`、`subscribe_channel`、`unsubscribe_channel`、`get_channel_videos`、`get_latest_feed`、`get_channel_health`、`mark_feed_seen`，以及文件夹与备注相关的一组工具。

## 技能使用方法

1. 检测模式：优先用 CLI（`command -v bibi`），其次看有没有设置 `BIBI_API_TOKEN`，最后接 MCP。
2. 列出已有订阅：`bibi channels list --json`。
3. 订阅新频道：`bibi channels subscribe --channelUrl "频道地址" --json`；拿不准可以先预览该频道的视频再决定。
4. 拉最新动态：`bibi feed --json`，看订阅的更新或每日摘要。
5. 看完标记已看：`bibi feed-mark-seen --json`。
6. 用文件夹给频道分组，给重要频道加备注或特别关注，保持订阅有序。

### 使用流程图

![BibiGPT 订阅动态技能 使用流程图](/blog/images/posts/skill-bibi-feed/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此不编造数字，只写它明确规定的验收方式：

- **订阅清单可查**：`bibi channels list` 能列出全部订阅，是订阅状态是否正确的直接依据。
- **动态可拉取**：`bibi feed` 能返回最新视频与每日摘要，标记已看后不再重复出现。
- **分工明确**：新链接总结、已保存视频搜索、画面分析各有归属，不归本技能管。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![BibiGPT 订阅动态技能 全流程总结图](/blog/images/posts/skill-bibi-feed/summary.svg)
