---
title: "Hallmark 网页设计技能"
date: 2026-12-12T23:20:00+08:00
draft: false
tags: ["技能收录", "hallmark"]
categories: ["技能收录"]
summary: "让 AI 生成的网页看起来像设计过的：16 条不可豁免的底线、主题抽牌、sloplint 验收。"
cover:
  image: "images/posts/skill-hallmark/cover.svg"
  alt: "Hallmark 网页设计技能 封面图"
  caption: "标题图"
---

## 技能总结

Hallmark（v2.0.0，由 Together AI 驱动）是一套网页设计技能，目标是让 AI 生成的界面看起来像“设计过的”，而不是“生成的”。它的核心是一条不可豁免的硬底线（The Floor，共 16 条规则）加上一套“抽主题、定决策、建页面、扫验收”的完整流程。底线之上还有可豁免的 Reflex 门禁（模型容易掉进去的默认值，有真实理由可记录豁免）和 Finish 检查（工艺细节，只回答、不阻塞）。

## 技能目的

对抗所有模型都被训练出来的默认值：紫蓝渐变、卡片套卡片、emoji 当图标、编造的数据和证言、千篇一律的版式。让连续两次构建不会收敛成同一个样子，让每一屏只有一个想法。

## 技能作用

- **The Floor（16 条硬规则）**：所有颜色字体必须走 `:root` 声明的 token；禁用 `transition: all`，不动 `width/height/top/left`；`overflow-x: clip`；每个交互元素有 `:focus-visible`；每个动效有 `prefers-reduced-motion` 回退且关脚本也可见内容；绝不编造数字、证言、logo 墙；不用 eyebrow 和全大写追踪标签；不用紫到蓝渐变、卡片套卡片、emoji 图标、手绘浏览器框；首屏在 1280x800 下不用滚动就能看到标题、一句话和主操作；单屏约 80 词；容器定宽居中；CSS 第一行是 Hallmark 印章；有 Node 时交稿前跑 `sloplint --render`。
- **主题抽牌**：按类型（氛围感、现代极简、 playful、编辑风）用 `theme.mjs deal` 抽三个主题，挑一个能承载需求的，只加载该主题文件。
- **Picks 决策块**：一次说清形状、主题、导航、页脚、首屏、记忆点、章节、素材和验收结果，是用户唯一需要改主意的窗口。
- **Sweep 验收**：`sloplint --render` 跑到干净、走一遍 J 与 R/J 门禁、再做一次全新上下文的完工评审，最后列出素材缺口。
- **两个动词**：`redesign <路径>`（保留内容与接线做整体改版）、`audit <路径>`（出评审报告），只在用户点名 Hallmark 时对已有设计使用。

## 技能使用方法

1. 先做预检：读项目里的 `design.md` / `DESIGN.md`、品牌规范、现有字体配色与框架，再看产品本身（URL、开发服务器或可运行的项目）。
2. 只问一次四个问题：材料（能展示什么真实东西：截图、照片、真实数字、带名字的引用）、受众、用途（页面要推动的唯一动作）、语气（选一个极端风格，“干净现代”不算语气）；也可以直接说 go ahead，让它推断并明说推断了什么。
3. 定结构：按材料与任务选形状（21 种宏结构），定记忆点（访客会记住的那一个真实亮点）。
4. 抽主题并加载对应的布局、解剖、图片、工艺、类型与主题文件，写出 Picks 块。
5. 搭建：先写导航和首屏，跑 `sloplint --render --stage hero` 过关后再写下面的章节；CSS 第一行写印章；记录构建日志。
6. Sweep：`sloplint` 修到干净、确认每个 WARN、做完工评审、更新 Picks 块的验收结果。

### 使用流程图

![Hallmark 网页设计技能 使用流程图](/blog/images/posts/skill-hallmark/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收标准，不编造数字：

- **首屏标准**：标题不超过 7 个词（50 个字符）、一句话不超过 12 个词、一到两个操作，全部在 1280x800 下首屏可见。
- **篇幅标准**：整个页面含首屏与页脚共 6 到 9 节，可见文字最多 450 词，靠规模与图片撑满，而不是堆更多文字。
- **验收标准**：`sloplint` 的每个 FAIL 都要修掉，每个 REFLEX 要修掉或记录豁免；完工评审只给一个词（recapture、rebuild、fix、ship），按它的结论行动；伪造的通过本身就是问题。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Hallmark 网页设计技能 全流程总结图](/blog/images/posts/skill-hallmark/summary.svg)

## 开源地址

https://github.com/Nutlope/hallmark
