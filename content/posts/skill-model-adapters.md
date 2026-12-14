---
title: "Model Adapters 视频模型适配技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "model-adapters"]
categories: ["技能收录"]
summary: "分镜简报是通用的，模型不是：把写好的简报翻译成 Muse、Veo、Sora、Kling 等 8 个模型的专属写法。"
cover:
  image: "images/posts/skill-model-adapters/cover.svg"
  alt: "Model Adapters 视频模型适配技能 封面图"
  caption: "标题图"
---

## 技能总结

Model Adapters 是分镜简报与各个视频模型之间的翻译层：写好的简报进，模型就绪的指令出。分镜简报语法是通用的，模型不是——每个模型都有自己的时长上限、宽高比、提示词 quirks 与失败模式，而且每隔几个月就会变。

每张适配表覆盖四件事：这个模型擅长什么、关键提示词 quirks、硬性限制、否定提示词与参考图在该模型里怎么工作。适配器只翻译，不写作。

## 技能目的

让同一份通用简报在不同模型上都能按预期生成，避免把通用写法直接喂给有 quirks 的模型，再用返工为翻译缺失买单。

## 技能作用

- **8 个适配器**：Muse（Meta，Muse 内 agent 驱动生成）、Gemini / Veo（Google，对白多、JSON 结构化提示词）、Sora（OpenAI，长连贯长镜头、故事板）、Kling（写实运动、镜头控制）、Runway（风格化、创意工具）、Pika（快速社交短片、特效）、Luma Dream Machine（自然运镜）、Hailuo / MiniMax（角色表演、中文内容）。
- **每张表都标注日期**：时长、分辨率、价格变化很快；日期旧了，先向提供方核实再围绕某个数字做计划。
- **新增适配器有模板**：复制 `references/adapter-template.md`，一页以内，事实优先于形容词，每个数字都标日期，分清“提示词建议”（耐用）与“当前规格”（易过期）；核实不了的规格写“verify”，而不是猜。

## 技能使用方法

1. 先写好模型无关的提示词：分镜简报完整写完再打开适配器，适配器只翻译、不写作。
2. 读目标模型的适配表：擅长什么、提示词 quirks、硬性限制、否定提示词与参考图在该模型里的用法。
3. 应用 quirks、保留故事：节拍、镜头、Preserve 槽位不变，变的是格式与强调。
4. 核实易变规格：时长、分辨率、价格变化快，每张表都有日期，日期旧了先向提供方核实。
5. 核实不了就写 verify：不猜数字。

### 使用流程图

![Model Adapters 视频模型适配技能 使用流程图](/blog/images/posts/skill-model-adapters/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **适配表完整性**：覆盖擅长点、提示词 quirks、硬性限制、否定提示词与参考图用法四项。
- **规格新鲜度**：每个数字都标日期；日期旧了先向提供方核实，不围绕过期数字做计划。
- **新增适配器标准**：一页以内，事实优先于形容词，核实不了的写“verify”而不是猜。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Model Adapters 视频模型适配技能 全流程总结图](/blog/images/posts/skill-model-adapters/summary.svg)
