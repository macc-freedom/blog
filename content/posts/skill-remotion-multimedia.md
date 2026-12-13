---
title: "Remotion 多媒体处理技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "remotion-multimedia"]
categories: ["技能收录"]
summary: "浏览器内多媒体处理：Mediabunny 取音频时长、视频尺寸与视频时长，更多能力见官方 llms.txt。"
cover:
  image: "images/posts/skill-remotion-multimedia/cover.svg"
  alt: "Remotion 多媒体处理技能 封面图"
  caption: "标题图"
---

## 技能总结

Remotion Multimedia（v4.0.549）是 Remotion 的多媒体处理技能，对接 Mediabunny——一个在浏览器里处理音频与视频的多媒体库。技能本身很薄：三项取数任务各指一个指南文件，更多能力见 Mediabunny 官方的能力总览。

## 技能目的

在浏览器里完成取音频时长、视频尺寸、视频时长等多媒体任务。

## 技能作用

- **取音频时长**：按 `get-audio-duration.md`，用 Mediabunny 取音频文件的秒数。
- **取视频尺寸**：按 `get-video-dimensions.md`，取视频的宽与高。
- **取视频时长**：按 `get-video-duration.md`，取视频文件的秒数。
- **更多能力**：Mediabunny 能力总览见官方 `llms.txt`（mediabunny.dev/llms.txt）。

## 技能使用方法

1. 确认任务：取音频时长、视频尺寸或视频时长。
2. 读对应指南：三个取数指南各管一项。
3. 用 Mediabunny 取数据：按指南在浏览器里取。
4. 更多能力查总览：官方 `llms.txt` 看完整能力。
5. 回到最佳实践：做完按最佳实践技能收尾。

### 使用流程图

![Remotion 多媒体处理技能 使用流程图](/blog/images/posts/skill-remotion-multimedia/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **验收方式**：按对应指南取到时长或尺寸；更多能力以官方总览为准。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Remotion 多媒体处理技能 全流程总结图](/blog/images/posts/skill-remotion-multimedia/summary.svg)
