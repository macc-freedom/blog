---
title: "Muse Animated Short Film 动画短片制作技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "Muse-animated-short-film"]
categories: ["技能收录"]
summary: "在 Muse AI 上从零做 2D 动画短片：先锁时长、语言与画幅，再走角色表、剧本、关键帧、Mega Prompt、生成、配音、剪辑七个阶段。"
cover:
  image: "images/posts/skill-Muse-animated-short-film/cover.svg"
  alt: "Muse Animated Short Film 动画短片制作技能 封面图"
  caption: "标题图"
---

## 技能总结

Muse Animated Short Film 是在 Muse AI 上从头到尾做 2D 动画短片的技能：从一个粗糙想法到完整 MP4 文件——角色、剧本、图像、视频、旁白与剪辑。管线按已验证的参考项目走（“The Last Lantern”，8 场、角色 on-model、match-cut 无缝衔接），全程 7 个阶段，一个都不能跳过；开始之前还有强制的阶段 0。

## 技能目的

让动画短片从一个想法走到成片 MP4：角色不走样、接合处看不见剪切点、时长与画幅与用户要求一致。

## 技能作用

- **阶段 0（强制先问）**：动手之前先问用户三个问题，没有答案不进入阶段 1——期望时长（每段生成视频约 10 秒，场数＝向上取整（期望时长÷10）；60 秒→6 场，80 秒→8 场，45 秒→5 场）、主要语言（决定 VO 语言、VO_SCRIPT.md 语言与讨论剧本的语言）、画幅 16:9 还是 9:16（STRICT ASPECT RATIO LOCK：锁定的画幅约束全部参考输入，画幅不匹配的参考图必须重画或裁切，绝不在同一项目混用画幅）。
- **七个阶段**：角色表（每位角色多角度＋表情，按锁定画幅，这是“角色锁”，之后所有素材都要加载它）；讨论并锁定剧本（logline、角色、世界，写 Story Bible `STORY.md`：角色锁逐字抄录、风格锁、连续性规则、每场节拍与首末帧）；关键帧 K1..K(N+1)（场 N 的末帧＝场 N+1 的首帧，match-cut 规则）；每场一个 Mega Prompt（全局锁＋参考图加载顺序＋FIRST FRAME / MOTION / CAMERA / LAST FRAME / SOUND / MUSIC / VO）；生成视频（media-generation，每场加载角色表＋首末帧，ffprobe 验证角色、连续性与画幅）；做 VO（故事讲述式 VO，按选定语言，不连续讲述，约占 60% 时长）；剪辑（ffmpeg 归一化到锁定画幅的标准分辨率 16:9→1280×720、9:16→720×1280，24fps，拼接，VO 按 timecode 混音，ffprobe 验证终版）。
- **交付物**：`STORY.md`、character_sheets/、keyframes/、MEGA_PROMPTS.md、videos/、audio/、VO_SCRIPT.md 与完整 MP4（与锁定画幅一致、24fps、有音频、ffprobe 验证通过、总时长接近用户要求）。
- **运行规则**：阶段 0 强制；画幅锁（参考图画幅不对就重画，不凑合用）；角色锁（每个生成提示词先加载角色表，再加载其他参考，输出偏离角色就重做）；连续性规则（场 N 末帧＝场 N+1 首帧，拼接时边界帧共享，剪切点看不见）；真实感规则（每个小物理动作必须符合真实机制，不写反逻辑的动作）；混音前验证（ffprobe 检查原片段音频流，不假设片段是静音的）；拼接前归一化；VO 讲述不连读（每场 1–2 句放场首，留白给画面与音乐）。

## 技能使用方法

1. 先问三个问题：期望时长、主要语言、画幅 16:9 还是 9:16。
2. 算场数：向上取整（时长÷10），与用户锁定场数。
3. 画角色表：每位角色多角度＋表情，按锁定画幅。
4. 讨论并锁定剧本：写 Story Bible，角色锁逐字抄录。
5. 画关键帧 K1..K(N+1)：场 N 末帧等于场 N+1 首帧。
6. 写每场 Mega Prompt 并生成视频：全局锁加参考图顺序，ffprobe 验证。
7. 做 VO 与剪辑：故事式 VO 约占 60% 时长；ffmpeg 归一化 24fps 拼接、按 timecode 混音、ffprobe 验证终版。

### 使用流程图

![Muse Animated Short Film 动画短片制作技能 使用流程图](/blog/images/posts/skill-Muse-animated-short-film/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **参考项目验收**：管线按“The Last Lantern”验证——8 场、角色 on-model、match-cut 无缝衔接。
- **终版验收**：MP4 与锁定画幅一致、24fps、有音频、ffprobe 验证通过、总时长接近用户在阶段 0 要求的时长。
- **过程验收**：每阶段都用 ffprobe 验证画幅与时长；画幅不对的参考图重画，不凑合用。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Muse Animated Short Film 动画短片制作技能 全流程总结图](/blog/images/posts/skill-Muse-animated-short-film/summary.svg)
