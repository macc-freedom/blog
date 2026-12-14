---
title: "Video Prompt Craft 视频提示词写作技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "video-prompt-craft"]
categories: ["技能收录"]
summary: "坏的 AI 视频多半源于坏的提示词：用分镜简报语法把镜头逐拍写清楚，再加否定提示词加固。"
cover:
  image: "images/posts/skill-video-prompt-craft/cover.svg"
  alt: "Video Prompt Craft 视频提示词写作技能 封面图"
  caption: "标题图"
---

## 技能总结

Video Prompt Craft 是一套文生视频与图生视频的提示词写作技能。它的出发点是：大多数坏的 AI 视频源于坏的提示词，而不是坏的模型。最常见的失败是含糊——“一位女士在巴黎行走的美丽电影感镜头”这句话等于让模型自己发明镜头、走路、光线和城市，而它每次发明的都不一样。

技能只教一个习惯：**说清镜头逐拍看到什么，再说清它绝不能做什么**，其余都是注释。它给出的工具是八个槽位的分镜简报语法（`references/prompt-grammar.md`）、JSON 提示词写法、否定提示词与失败模式清单，写完再过一遍目标模型的适配器。

## 技能目的

让提示词在真实生成中站得住：同一份提示词每次生成的结果稳定可控，少返工、少重拍，而不是靠反复抽卡碰运气。

## 技能作用

- **分镜简报语法**：八个槽位，不多不少；空着的槽位等于把决定权交给模型——有意为之，或填上它。
- **图生视频做减法**：图生视频不是文生视频加一张图，写法按 `references/i2v-prompting.md` 做减法。
- **JSON 提示词**：管线、修订或多镜头工作时把简报写成 JSON（`references/json-prompting.md`），信息相同，但可 diff、修订之间不易被悄悄改动。
- **否定提示词与失败模式清单**：限制很便宜，重拍很贵；加固走 `references/negative-prompts.md` 与 `references/failure-modes.md`。
- **与套件内其他技能衔接**：镜头语言走 cinematic-direction，多镜头结构走 story-and-shots，对白音频走 dialogue-and-audio，拼接导出走 assembly-and-delivery，成片检查走 video-qa。

## 技能使用方法

1. 写分镜简报：按 `prompt-grammar.md` 的八槽语法写；图生视频按 `i2v-prompting.md` 做减法。
2. 考虑 JSON：管线、修订或多镜头工作时把简报写成 JSON，可 diff、不易悄悄改动。
3. 加固：加否定提示词，走一遍失败模式清单。
4. 适配模型：把写好的提示词过一遍目标模型的适配器（model-adapters），语法通用、每个模型有 quirks。
5. 检查具体性：动词要具体（“她大步走”胜过“她优美地走”），数量与位置要钉死（“三只海鸥，从左到右”胜过“一些鸟”）。
6. 一次只改一个变量：结果不对时只改一个槽位再重新生成；动作按秒排好时间预算，拆不成时间块的提示词还没就绪。

### 使用流程图

![Video Prompt Craft 视频提示词写作技能 使用流程图](/blog/images/posts/skill-video-prompt-craft/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **提示词就绪的标准**：动作能按秒拆成时间块；角色描述在多镜头间逐字复用，不改写。
- **改错的标准**：一次只改一个槽位再重新生成，同时改三处等于什么都没学到。
- **衔接的标准**：镜头语言、故事结构、对白音频、拼接导出、成片检查各有对应的技能，不由提示词一节包办。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Video Prompt Craft 视频提示词写作技能 全流程总结图](/blog/images/posts/skill-video-prompt-craft/summary.svg)
