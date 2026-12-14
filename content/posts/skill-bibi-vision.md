---
title: "BibiGPT 画面分析技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "bibi-vision"]
categories: ["技能收录"]
summary: "看视频画面：抽幻灯片、OCR 屏上文字，还能从已保存的总结生成 XMind 思维导图。"
cover:
  image: "images/posts/skill-bibi-vision/cover.svg"
  alt: "BibiGPT 画面分析技能 封面图"
  caption: "标题图"
---

## 技能总结

BibiGPT Vision（bibi-vision）是 BibiGPT 的视觉一半：提取视频里的画面内容（幻灯片、OCR、屏上文字），并从已保存的总结生成 XMind 思维导图。它与 `bibi`、`bibi-library`、`bibi-feed` 共用同一个 bibi CLI 与同一个 BibiGPT 账号，但它不替代字幕——要章节或字幕，先调 `bibi` 技能拿到再回来。

## 技能目的

声音之外的信息别漏掉：PPT 上写了什么、画面里出现了什么图、整支视频的结构能不能一张导图说清，都由画面分析来补。

## 技能作用

- **画面提取**：抽帧、看幻灯片与 PPT、OCR 识别屏上文字，做视觉分析。
- **思维导图**：从已保存的总结生成 XMind 思维导图。
- **Pro 专属与限流**：`bibi video visuals` 是 Pro 专属且有限流，API 返回 403 时去官网商店升级。
- **明确不做**：不提供数字人、口型同步、着色器生成功能，文件里明确写了不要承诺这些。

## 技能使用方法

1. 检测模式：优先用 CLI（`command -v bibi`），其次看有没有设置 `BIBI_API_TOKEN`，最后接 MCP。
2. 需要章节或字幕时，先调 `bibi` 技能拿到，再回来做画面分析。
3. 抽画面内容：`bibi video visuals --videoUrl "链接" --json`，看幻灯片、OCR 与屏上文字。
4. 生成思维导图：`bibi video mindmap --contentId <id> --summary "..." --json`。
5. 遇到 403 说明画面提取需要 Pro 套餐，去官网商店升级后再试。

### 使用流程图

![BibiGPT 画面分析技能 使用流程图](/blog/images/posts/skill-bibi-vision/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此不编造数字，只写它明确规定的验收方式：

- **画面内容可提取**：`bibi video visuals` 能返回帧、幻灯片与 OCR 结果，是画面分析是否生效的直接依据。
- **导图可生成**：`bibi video mindmap` 能从已保存的总结产出 XMind 思维导图。
- **权限有明确信号**：Pro 专属功能被限流时返回 403，按文件指引去商店升级，不当成普通失败处理。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![BibiGPT 画面分析技能 全流程总结图](/blog/images/posts/skill-bibi-vision/summary.svg)
