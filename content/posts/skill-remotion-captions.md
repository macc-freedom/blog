---
title: "Remotion 字幕技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "remotion-captions"]
categories: ["技能收录"]
summary: "Remotion 字幕：Caption JSON 类型定义，转录、显示、导入 SRT 三条线，做完回到最佳实践并打开 Studio。"
cover:
  image: "images/posts/skill-remotion-captions/cover.svg"
  alt: "Remotion 字幕技能 封面图"
  caption: "标题图"
---

## 技能总结

Remotion Captions（v4.0.549）是 Remotion 的字幕技能，覆盖字幕的转录、显示与动画。核心规定：所有字幕必须用 JSON 处理，类型为 `@remotion/captions` 的 `Caption`，字段为 `text`、`startMs`、`endMs`、`timestampMs`（可为 null）、`confidence`（可为 null），以及可选的 `pageBreakAfter`。

## 技能目的

把视频与音频转录成字幕，在视频里显示并做动画，格式统一用 Caption JSON。

## 技能作用

- **生成字幕**：转录视频与音频文件生成字幕，详见技能内的 `transcribe-captions.md`。
- **显示字幕**：在视频里展示字幕，详见技能内的 `display-captions.md`。
- **导入字幕**：从 `.srt` 文件导入字幕，详见技能内的 `import-srt-captions.md`。
- **收尾**：做完后加载 Remotion 最佳实践技能（remotion-best-practices）；除非另有指示，打开 Remotion Studio。

## 技能使用方法

1. 确认字幕格式：统一用 Caption JSON 类型。
2. 生成字幕：按 `transcribe-captions.md` 转录音视频。
3. 显示字幕：按 `display-captions.md` 在视频里展示。
4. 需要导入时：按 `import-srt-captions.md` 从 `.srt` 导入。
5. 收尾：加载最佳实践技能，打开 Studio 预览。

### 使用流程图

![Remotion 字幕技能 使用流程图](/blog/images/posts/skill-remotion-captions/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **验收方式**：字幕统一用 Caption JSON 类型；生成、显示、导入三条线各按对应的指南文件走；做完回到最佳实践技能并打开 Studio。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Remotion 字幕技能 全流程总结图](/blog/images/posts/skill-remotion-captions/summary.svg)
