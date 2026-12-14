---
title: "Muse Video Prompt Skill Muse 视频提示词实战技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "muse-video-prompt-skill"]
categories: ["技能收录"]
summary: "Muse 内置视频从提示词到成片的完整闭环：六段式提示词、生成、分段拼接长片、抽帧验证。"
cover:
  image: "images/posts/skill-muse-video-prompt-skill/cover.svg"
  alt: "Muse Video Prompt Skill Muse 视频提示词实战技能 封面图"
  caption: "标题图"
---

## 技能总结

Muse Video Prompt Skill 是 Muse 内置视频（Muse Video）从提示词到成片的完整闭环：写提示词、生成、长片分段拼接、抽帧验证。不做锁脸承诺；需要锁脸的线走 Seedance 第三方。

## 技能目的

让 Muse 内置视频从一句话需求走到可交付成片：单条 10 秒是硬上限，要更长就分段拼接；每次生成后必须抽帧看过再交付，没看过的片子不说“没问题”。

## 技能作用

- **六段式提示词模板**：按 `references/prompt-template.md` 写；复杂镜头可先用 cinematic-shot-design 做导演风格匹配与镜头决策，其输出的可执行 prompt 直接作提示词素材，简单需求跳过。
- **生成**：纯文本优先；用参考图先确认文件存在且文件名为 ASCII（中文文件名上传会被上游 400 拒绝）；能力边界见 `references/model-notes.md`。
- **长片（超过 10 秒）**：按节拍拆多段，每段一个独立提示词；后一段用前一段的 `resume_from_snapshot_id` 接续，保证人物场景连贯；最后 ffmpeg 拼接（`references/stitch-workflow.md`）。
- **验证**：每段用 `bin/extract_frames.py` 抽帧自查（脚本只调本地 ffprobe / ffmpeg，不联网、不读凭据；不想跑脚本可照模板手工抽帧）；正式审片用 ai-director-video-review（单条 / 多版本 / 连续镜头三模式，证据链＋四级发布结论＋最小返修）。音频、口型、动态连贯性看不见听不见，必须明说、交用户终验。
- **沉淀**：每个实验写一张案例卡进 `references/cases/`（提示词要点、结果、偏差、教训）。
- **交付**：成片视频文件；长片额外交付拼接版，保留分段文件；抽帧自查结论（哪些吃进了提示词、哪些偏了、偏差原因推测）；明确列出需用户终验的项（音频、口型、动态细节），不含糊。
- **运行规则**：全部回复用简体中文；提示词以用户定稿为准，确认后再跑；不承诺人物锁脸、不保证参考图一定像，动手前先说；参考图只传 ASCII 文件名；每次生成后必须抽帧看过再交付；任何情况下不编造画面 / 声音细节——没验过的就说没验过。

## 技能使用方法

1. 镜头设计（可选）：复杂镜头先用 cinematic-shot-design 做导演风格匹配，简单需求跳过。
2. 写提示词：按六段式模板写；用户定稿后原样传入，不擅自改写扩写；普通话对白是长期默认项，单独标注后附加。
3. 生成：纯文本优先；参考图先确认文件存在且为 ASCII 文件名。
4. 长片分段：超过 10 秒按节拍拆段，后一段用前一段的 resume_from_snapshot_id 接续，最后 ffmpeg 拼接。
5. 抽帧验证：每段用 extract_frames.py 抽帧自查；正式审片用 ai-director-video-review。
6. 沉淀案例卡：每个实验写一张案例卡进 references/cases/。

### 使用流程图

![Muse Video Prompt Skill Muse 视频提示词实战技能 使用流程图](/blog/images/posts/skill-muse-video-prompt-skill/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **抽帧自查**：每段生成后必须抽帧看过再交付，没看过的片子不说“没问题”。
- **终验交接**：音频、口型、动态连贯性看不见听不见，必须明说、交用户终验。
- **不编造**：没验过的画面 / 声音细节就说没验过，不编造。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Muse Video Prompt Skill Muse 视频提示词实战技能 全流程总结图](/blog/images/posts/skill-muse-video-prompt-skill/summary.svg)
