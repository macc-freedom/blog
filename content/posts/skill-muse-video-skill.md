---
title: "Muse Video 视频前期策划技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "muse-video-skill"]
categories: ["技能收录"]
summary: "AI 视频前期策划引擎：只产出策划包（剧本＋分镜＋美术＋提示词），不做实际渲染与生成。"
cover:
  image: "images/posts/skill-muse-video-skill/cover.svg"
  alt: "Muse Video 视频前期策划技能 封面图"
  caption: "标题图"
---

## 技能总结

Muse Video（v0.37.0，MIT）是 AI 视频前期策划引擎。定位是产出 Creative Package（剧本＋分镜＋美术＋提示词），由用户导入下游工具制作；不做实际视频渲染、AI 生图 / 生视频。如有 HyperFrames / ComfyUI 等下游工具可对接；如无，产出策划案供手动制作。宪法是 `CONSTITUTION.md`：5 条设计原则＋数据流＋禁止模式。

## 技能目的

在动手生成之前，先把视频想清楚：需求、故事、视觉、脚本、声音、分镜，一次策划到位，再交给下游工具执行。

## 技能作用

- **路由决策树**：用户说“我做了一个视频，帮我修改 / 加特效 / 加字幕”或“帮我生成一个视频 / 图片”都不是本技能；只有“帮我策划 / 设计 / 构思一个视频”才激活。
- **Default 管线（8 阶段＋1 预留）**：需求沟通 → 内容梳理 → 视觉开发 → 风格定样（条件性：先生图 moodboard 与角色概念图，用户看图确认再锁定风格方向）→ 脚本 → 声音方向 → 分镜（6 / 9 宫格分镜）→ 组装＋调优（`prompt_assembler.py` 产 Creative Pack，HTML storyboard 确认门禁是唯一最终确认关卡）→ 模型编译（通用语义 IR → 模型方言 → 交付载体，已适配 Seedance 2.0 / 2.5、MAGI-2、Kling、阿里 Wan、MiniMax、Google Flow / Veo、WorkBuddy 通用 Agent）→ 下游工具引导（预留，只给工具选择与费用预估，不执行）。
- **Fast-Track 管线**：1–2 场景、无角色、用户催快时用，合并阶段 2+3+4 一稿过，跳过 Director 多轮审核。
- **场景检测**：studio-ad（广告 / 棚拍 / TVC / 品牌片）、logo-animation、product-demo、sci-fi、custom；新增场景类型按 `_TEMPLATE.md`。
- **阶段纪律**：每阶段角色产出 → Director 审核，通过进下一阶段，修改≤2 轮，拒绝重启该阶段；角色文件按需加载，不一次全载入。
- **导出**：`export_html.py`（文学剧本 / 分镜展示 / 编译交付控制台）、`export_handoff.py`（一键复制交接包）、`export_xlsx.py`（分镜技术表 Excel）；用户说“导出剧本 / 分镜表”自动触发对应脚本。

## 技能使用方法

1. 确认请求类型：只有策划 / 设计 / 构思类请求才激活；生成或修改类请求按路由决策树处理。
2. 参考视频先拆解：有参考视频先逐镜头拉片表 → 用户校准 → 聚合技法摘要写入 Project State。
3. 检测场景与复杂度：匹配场景模板；简单需求走 fast-track，复杂需求走 default。
4. 按管线推进：每阶段角色产出 → Director 审核，通过进下一阶段，修改≤2 轮。
5. 风格定样（条件性）：先生图 moodboard 与角色概念图，用户看图确认再锁定风格。
6. 组装与确认：prompt_assembler.py 产 Creative Pack，HTML storyboard 确认门禁通过即锁定；再按需做模型编译与导出。

### 使用流程图

![Muse Video 视频前期策划技能 使用流程图](/blog/images/posts/skill-muse-video-skill/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **阶段验收**：每阶段 Director 审核通过；修改≤2 轮，拒绝重启该阶段。
- **最终确认关卡**：HTML storyboard 确认门禁是唯一最终确认关卡，确认即锁定。
- **产出验证**：按 `references/meta/verification-checklist.md` 检查。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Muse Video 视频前期策划技能 全流程总结图](/blog/images/posts/skill-muse-video-skill/summary.svg)
