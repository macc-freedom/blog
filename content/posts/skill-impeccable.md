---
title: "Impeccable 前端设计技能"
date: 2026-12-12T23:20:00+08:00
draft: false
tags: ["技能收录", "impeccable"]
categories: ["技能收录"]
summary: "像获奖设计总监一样做前端：设计、改版、评审、打磨一套流程，产出可交付的生产级代码。"
cover:
  image: "images/posts/skill-impeccable/cover.svg"
  alt: "Impeccable 前端设计技能 封面图"
  caption: "标题图"
---

## 技能总结

Impeccable（v4.13.8，Apache 2.0）是一套前端设计技能，覆盖网站、落地页、仪表盘、应用界面、组件、原生 iOS / Android 界面和设计系统，支持设计、改版、评审、审计、打磨和动效。它的工作方式是对标获奖设计总监：生产级代码、明确的设计主张、理解客户与用户的真实需求、做工讲究。

技能的核心原则有五条：把活干完，不留半成品；按界面的模式调整野心，营销类和体验类可以大胆，操作类和阅读类则以精准克制为主；通过看实际渲染结果来验收；简报优先，客户定好的审美、年代、材质、字体和配色即使与套路警告冲突也要遵守；打磨保留原有身份，改版则整体替换，绝不在废弃的旧设计上做折中式润色。

## 技能目的

让 AI 做出来的前端不再是训练数据里的默认值和套路，而是有主张、可交付、经得起细看的设计。无论是全新页面还是已有界面的小幅打磨，它都要求产出完整、能直接上线的东西，而不是“差不多”的半成品。

## 技能作用

- **20 多个子命令**：`shape`（先规划 UX/UI 再动手）、`init`（生成 PRODUCT.md）、`document`（从代码反推 DESIGN.md）、`extract`（抽取可复用的 token 和组件）、`critique`（启发式打分评审）、`audit`（无障碍、性能、响应式检查）、`polish`（上线前最后一遍）、`bolder` / `quieter`（放大或收敛）、`distill`（去繁就简）、`harden`（生产错误、国际化、边界情况）、`onboard`（新手引导与空状态）、`animate`（加动效）、`colorize`（加色彩）、`typeset`（排版字体）、`layout`（间距节奏层级）、`delight`（加记忆点）、`overdrive`（突破常规）、`clarify`（改文案标签报错）、`adapt`（适配设备尺寸）、`optimize`（性能诊断）、`live`（浏览器里可视化点选）、`generate`（在浏览器里生成多个变体供挑选）。
- **四种界面模式**：Persuade（让人决策行动，如落地页）、Operate（让人完成任务，如应用和仪表盘）、Read（让人理解内容，如文档文章）、Experience（让人沉浸其中，如作品集）。
- **配套 playbook 与脚本**：每个命令对应 `reference/` 下的 playbook，另有 `reference/craft-floor.md`（每次改 UI 前必读的工艺底线）和 `reference/critique-rubric.md`（评审打分表），以及 `scripts/impeccable` 命令行脚手架。

## 技能使用方法

1. 每个会话先在项目目录下跑一次 `<技能目录>/scripts/impeccable context`（Windows 无 `sh` 时用 `impeccable.cmd`），加载项目上下文；可用 `--target <路径>` 指定某个源文件或路由。
2. 按需求加载对应的 playbook：有明确子命令就读它的命令表，没有明确命令的新界面或整体换风格就读 `reference/new-work.md`；内联评审读 `reference/critique-rubric.md`。
3. 动手改 UI 之前先读 `reference/craft-floor.md`（只做规划时可跳过）。
4. 没有传参数时，技能会先展示路由菜单（不自动执行）；缺少 PRODUCT.md 时，新界面会先走 `init` 再进入 `new-work`，小幅打磨则直接在现有代码上做。
5. 可用 `impeccable pin <pin|unpin> <命令>` 把常用命令钉成独立快捷方式。

### 使用流程图

![Impeccable 前端设计技能 使用流程图](/blog/images/posts/skill-impeccable/steps.svg)

## 技能成果展示

技能文件本身没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **验收靠看渲染结果**：技能要求用 `impeccable shot <页面>` 在页面实际发布的尺寸下查看渲染效果，批量检查，先修一轮看到的问题再看下一轮。
- **简报优先**：验收标准不是“好不好看”，而是是否忠实执行了简报定好的审美与约束。
- **打磨与改版分开验收**：打磨要保留原有身份、行为、文案和范围外的一切；改版要保留产品事实、内容、功能和原生体验，只替换视觉世界。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Impeccable 前端设计技能 全流程总结图](/blog/images/posts/skill-impeccable/summary.svg)

## 开源地址

https://github.com/pbakaus/impeccable
