---
title: "FFmpeg 本地音视频编辑技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "ffmpeg-skill"]
categories: ["技能收录"]
summary: "本地 FFmpeg 剪视频剪音频：裁剪、拼接、变速、字幕、调音、HDR 转 SDR、按平台导出，全程不联网。"
cover:
  image: "images/posts/skill-ffmpeg-skill/cover.svg"
  alt: "FFmpeg 本地音视频编辑技能 封面图"
  caption: "标题图"
---

## 技能总结

ffmpeg-skill 是一套用本地 FFmpeg 编辑视频与音频的技能：剪切、拼接、重构画幅、变速、字幕、叠加、去静音、同步、响度、HDR 转 SDR、按平台导出与检查。需要 FFmpeg 6.1+ 与 Python 3.10+，只用 Python 标准库，不走云端。技能由 41 个脚本组成，每次调用一个脚本做一件事；核心信条是“一次普通编辑就是一次调用”，以及“同样的输入加同样的明确参数，得到同样可验证的输出”。

## 技能目的

把视频剪辑从“凭感觉调参数”变成“可复核的工程操作”：先测真实数值再动手，每一步都可验证，成片按平台标准检查，绝不覆盖源文件。

## 技能作用

- **41 个脚本**：按名字就知道用途，如 `cut`、`silence`、`scenes`、`fit`、`color`、`caption`、`overlay`、`graphics`、`sync`、`audio`、`loudness`、`export`、`render`、`batch`、`join`、`broll`、`check`、`verify`、`look`、`probe`。
- **请求到脚本的路由表**：用户的每种说法都直接对应一条命令，如“剪掉停顿”走 `silence.py`，“改成竖屏”走 `fit.py --aspect 9:16`，“发 Reels”走 `render.py --template reels`。
- **八步工作流**：环境只在失败时查、probe 测真实数值、优先无损、干跑后执行、按固定顺序串联、check 平台检查、verify 核对数字、看抽帧确认画面。
- **报告格式**：固定写 `Done` / `Check` / `Look` 三段，数字来自 `--json` 或 probe，不写没跑过的修复。
- **不替人做决定**：哪个 cut 好、成片能不能过审、什么是“好看”，都属于人或调用方，技能只负责测量与报告。

## 技能使用方法

1. 先看请求路由表，直接找到对应的脚本；路由表里有的命令，不用先 probe、不规划干跑、不重读 `--help`。
2. 只在失败时才跑 `doctor` 查环境；不要一上来就查环境。
3. 普通编辑一次调用，带 `--json-brief` 看结果（写了什么、验证是否通过）。
4. 交付类任务（多平台、多步、覆盖原片、改动画面）才走完整流程：probe → `--dry-run --json` 规划 → 执行 → check → verify → look。
5. 串联顺序固定：调色 → 剪切 → 拼接 → 去静音 → 适配 → 字幕/叠加 → 同步 → 音频 → 响度 → 导出；三步以上用 `render.py` 工程。
6. 绝不覆盖源文件；`--overwrite` 只用于本次任务的文件或用户明确要求替换的文件。
7. 按报告格式回：`Done` 一行写清时长、尺寸、帧率、编码与响度；`Check` 写平台检查结果；`Look` 写看过的抽帧图；失败以 `Failed:` 开头并引用错误原文。

### 使用流程图

![FFmpeg 本地音视频编辑技能 使用流程图](/blog/images/posts/skill-ffmpeg-skill/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此不编造数字，只写它明确规定的验收方式：

- **Verify 门禁**：以 writer 的 `--json` probe 或 `probe.py` 为准，退出码为 0 且数字符合要求才算成功，否则就是失败。
- **Check 平台检查**：`check.py OUTPUT --platform X` 按平台标准逐项检查，格式问题要修，WARN 要提。
- **Look 看抽帧**：任何改动画面的编辑之后，用 `look.py` 出抽帧图并肉眼确认，命名写进报告；没有视觉能力时要明说像素没检查过。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![FFmpeg 本地音视频编辑技能 全流程总结图](/blog/images/posts/skill-ffmpeg-skill/summary.svg)
