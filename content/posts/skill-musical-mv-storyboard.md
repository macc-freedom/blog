---
title: "音乐剧 / MV 导演分镜技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "musical-mv-storyboard"]
categories: ["技能收录"]
summary: "Music-first 的 MV 制作流水线：从歌曲出发做爆点分析、导演总谱、分镜、关键帧、生视频，再合成剪辑。"
cover:
  image: "images/posts/skill-musical-mv-storyboard/cover.svg"
  alt: "音乐剧 / MV 导演分镜技能 封面图"
  caption: "标题图"
---

## 技能总结

musical-mv-storyboard（v2.11）是一套 music-first 的音乐视频制作流水线：从歌曲或歌词出发，经过 Whisper / 能量 / 爆点分析、短对口型布点、导演分镜、关键帧、生视频、EDL 与预览页、ffmpeg 后期合成，产出真人音乐剧、唱跳 MV、剧情 MV 或 AI 生成歌曲配视频。核心不是“把画面做大”，而是让画面、口型、剪辑点服务音乐。

技能定义了五种镜头类型：`lip_sync_closeup`（对口型特写）、`performance_medium`（表演中景）、`dance_or_group`（群舞）、`mv_broll`（象征性 B-roll）、`transition`（过渡）。并立了一批硬规则：先分析音乐爆点再设计镜头，先写导演总谱再写单 shot，先判断视觉时长再写视频 prompt，声音分段决定视频分段，对口型单个目标 3–4 秒、通常不超过 5 秒。

## 技能目的

让 MV 的每一个镜头都有音乐理由：爆点踩在能量窗口上，对口型踩在完整人声乐句上，服装换装只发生在音乐结构切换处，整片连起来有情绪曲线、反差与递进，而不是一堆各自好看的镜头拼在一起。

## 技能作用

- **音频与爆点分析**：Whisper 歌词时间戳、beat / 能量分析，2 秒与 4 秒音乐爆点窗口，决定短对口型与闪白、硬切、hero pose 的落点。
- **口型乐句地图与硬门禁**：`lip_sync_phrase_map.json` 绑定完整人声乐句，`lip_sync_gate.py` 在规划前与最终合成前各跑一次硬门禁，缺乐句、clean WAV、offset 或 proof 就不能声称口型完成。
- **导演总谱**：`director_score.json` 先定音乐结构、情绪曲线、视觉章节、每个 shot 的职责与承接反差，再进入生图。
- **视觉时长规划**：`visual_duration_plan.json` 按音乐窗口与戏剧动作容量拆 Seedance 生成单位，一个任务最多承载 1–2 个主要动作。
- **服装连续性**：真人 MV 生图前必须写 `wardrobe_plan.json`，每个可见人物 shot 都有 `costume_state_id`，没写换装事件就不能换衣服。
- **资产确认与关键帧**：浅背景 `asset_review` 先确认人物、服装、道具长什么样，再生正式光影的 `cinematic_keyframe`；资产确认图绝不能直接喂给 Seedance 当首图。
- **后期与门禁**：EDL 记录剪辑时间线，`preview.html` 持续维护，剪辑候选多维评分、最终合成前硬门禁、口型 proof 导出、节奏审计，全部落盘。

## 技能使用方法

1. 先锁定音乐：用用户提供的音频，或用 ElevenLabs 生成人声歌曲，产出 `song.mp3`；主歌曲时间轴一旦定下就是母版，后期只能把画面贴上去，不能移动音乐。
2. 跑音频分析与爆点分析，得到歌词时间戳与 2 秒 / 4 秒爆点窗口；爆点评分结合能量与 onset 起跳，不是凭感觉。
3. 口型镜头先建口型乐句地图，跑 preflight 门禁；完整人声乐句先于视频镜头，每个口型镜头只绑定一个干净的完整乐句。
4. 写导演总谱 `director_score.json`，再写视觉时长规划；不写总谱不进生图，shot 只写“好看 / 大场面”没有职责与承接关系也不进生图。
5. 资产先确认再成片：浅背景 `asset_review` 确认人物、服装、道具，再生 `cinematic_keyframe`，按生成单位串行提交 Seedance 视频；付费任务一个完成确认可用后再提交下一个。
6. 后期合成：片段统一规格、无音频轨，单独混入 `song.mp3`，生成 EDL 与抽帧总览；封面默认替换前 N 秒，不插入。
7. 最终合成前跑 final edit 门禁、口型 proof 导出与节奏审计，任何剪辑变动后先跑节奏审计再交付，并维护 `preview.html`。

### 使用流程图

![音乐剧 / MV 导演分镜技能 使用流程图](/blog/images/posts/skill-musical-mv-storyboard/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此不编造数字，只写它明确规定的验收方式：

- **门禁即验收**：口型 preflight / final 门禁、视觉时长规划校验、最终合成前硬门禁、节奏审计，缺一项就不能声称完成。
- **Proof 复查**：最终导出后必须从最终成片本身导出每个已确认口型窗口的 proof clip，不能只相信中间小样。
- **预览页第一屏**：`preview.html` 第一屏必须回答现在看哪个版本、哪个片段有问题、下一步确认什么。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![音乐剧 / MV 导演分镜技能 全流程总结图](/blog/images/posts/skill-musical-mv-storyboard/summary.svg)
