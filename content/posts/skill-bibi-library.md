---
title: "BibiGPT 资料库技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "bibi-library"]
categories: ["技能收录"]
summary: "管理已总结过的视频：搜笔记、读改备注、组建合集、标高光，还能用自定义提示词重总结。"
cover:
  image: "images/posts/skill-bibi-library/cover.svg"
  alt: "BibiGPT 资料库技能 封面图"
  caption: "标题图"
---

## 技能总结

BibiGPT Library（bibi-library）是 BibiGPT 的资料库一半：浏览、搜索和管理已经总结过的视频、个人笔记与合集。它与 `bibi`、`bibi-feed`、`bibi-vision` 共用同一个 bibi CLI 与同一个 BibiGPT 账号，只是不总结新链接——新链接的总结归 `bibi` 技能管。

## 技能目的

总结过的东西别丢了：以前看过什么、笔记写在哪、哪些视频值得归到一起，随时能找回来继续用，而不是每次重新总结一遍。

## 技能作用

- **浏览已保存视频**：列出已经总结过的视频，取某一条的详情。
- **搜索**：按关键词搜已保存的视频与笔记。
- **笔记管理**：读或改某条视频上的个人笔记。
- **合集管理**：列出、创建合集，把视频加进去，移动、重命名、整理文件夹，查看合集聊天记录。
- **高光片段**：管理某条视频的高光与最佳时刻，可加备注、可删。
- **自定义重总结**：对已保存的内容用自定义提示词重新生成总结。
- **删除要确认**：删合集、删已保存视频、删高光之前先确认。

## 技能使用方法

1. 检测模式：优先用 CLI（`command -v bibi`），其次看有没有设置 `BIBI_API_TOKEN`，最后接 MCP。
2. 列出已保存的视频：`bibi library list --json`。
3. 按关键词搜库：`bibi library search --keyword "关键词" --json`。
4. 取某条详情：`bibi library get --id <contentId> --json`。
5. 读改个人笔记：`bibi notes list --limit 20 --json`。
6. 管理合集：`bibi collections list --scope all --json`，可建合集、加视频、移动、重命名；在合集之间整理文件夹。
7. 高光与重总结：给已保存视频标高光片段，或用自定义提示词对已保存内容重新生成总结。

### 使用流程图

![BibiGPT 资料库技能 使用流程图](/blog/images/posts/skill-bibi-library/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此不编造数字，只写它明确规定的验收方式：

- **库里找得到**：`bibi library list` 与 `search` 能列出并命中已保存的视频与笔记，是资料库是否完整的直接依据。
- **合集可整理**：合集的创建、加视频、移动与重命名都有对应命令，整理结果可查。
- **删除先确认**：删合集、删视频、删高光之前必须先确认，不静默删除。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![BibiGPT 资料库技能 全流程总结图](/blog/images/posts/skill-bibi-library/summary.svg)
