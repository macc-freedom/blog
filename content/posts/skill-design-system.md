---
title: "Design System 设计系统技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "design-system"]
categories: ["技能收录"]
summary: "三层 token 架构加组件规格：原始值、语义层、组件层，幻灯片也吃同一套 token。"
cover:
  image: "images/posts/skill-design-system/cover.svg"
  alt: "Design System 设计系统技能 封面图"
  caption: "标题图"
---

## 技能总结

Design System（v1.0.0，作者 claudekit）是一套设计系统技能，核心是 token 架构、组件规格与幻灯片生成。Token 分三层：原始值（Primitive，如 `--color-blue-600`）、语义层（Semantic，如 `--color-primary` 指向原始值）、组件层（Component，如 `--button-bg` 指向语义值）。同一套 token 既驱动组件，也驱动品牌合规的策略型幻灯片；依赖 brand 与 ui-styling 两个技能。

## 技能目的

让设计决策从散落的硬编码值变成可维护的体系：语义层让明暗主题切换成为可能，组件层让单个组件可定制，CSS 变量让 token 从代码到幻灯片处处是同一个事实来源。幻灯片也不例外——必须 import 设计 token 的 CSS、只用 `var()`，不写裸色值。

## 技能作用

- **三层 token 架构**：原始值 → 语义 → 组件，附 starter JSON 模板与架构参考文档；另有原始、语义、组件三份 token 参考与状态变体、Tailwind 集成参考。
- **两个 token 脚本**：`generate-tokens.cjs` 从 JSON 配置生成 CSS，`validate-tokens.cjs` 检查代码里的硬编码值。
- **组件规格模式**：默认、悬停、激活、禁用四态的背景、文字、边框、阴影对照表。
- **幻灯片系统**：BM25 搜索（`search-slides.py`，支持按文案、图表等域与按位置、情绪的上下文搜索）、token 合规校验（`slide-token-validator.py`）、背景图拉取（`fetch-background.py`）。
- **决策系统数据**：15 套演示结构与情绪弧线、25 种布局、布局逻辑、排版 scale、色彩逻辑、背景分类、25 条文案公式、25 种 Chart.js 图表配置。
- **幻灯片六条硬性要求**：import 设计 token CSS、只用 CSS 变量、图表用 Chart.js、带键盘/点击/进度条导航、内容居中、聚焦说服与转化。

## 技能使用方法

1. 读 `references/token-architecture.md`，按原始值 → 语义 → 组件三层定义 token，starter 模板见 `design-tokens-starter.json`。
2. 用 `node scripts/generate-tokens.cjs --config tokens.json -o tokens.css` 从 JSON 配置生成 CSS。
3. 用 `node scripts/validate-tokens.cjs --dir src/` 检查代码里的硬编码值。
4. 做幻灯片时用 `python scripts/search-slides.py "<主题>"` 查策略与布局；上下文搜索加 `--context --position N --total M`，可带前一情绪。
5. 按上下文决策流生成 HTML：策略定情绪弧线 → 每页查布局、排版、色彩、背景 → 套动画类 → 用设计 token 生成 → 校验 token 合规。
6. 幻灯片交付前对照六条硬性要求与最佳实践：组件里绝不用裸 hex，语义层支撑主题切换，HSL 格式便于调透明度，每个 token 写清用途。

### 使用流程图

![Design System 设计系统技能 使用流程图](/blog/images/posts/skill-design-system/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **Token 合规校验**：幻灯片用 `slide-token-validator.py` 校验，正确做法是用 `var(--slide-bg)`、`var(--color-primary)` 这类变量，硬编码色值与字体名算错误。
- **幻灯片六条硬性要求**：import 设计 token CSS、只用 CSS 变量、Chart.js 做图、带导航、内容居中、聚焦说服转化，逐条核对。
- **参考实现**：文件给出一个具备全部特性的工作示例路径 `assets/designs/slides/claudekit-pitch-251223.html`，可对照检查。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Design System 设计系统技能 全流程总结图](/blog/images/posts/skill-design-system/summary.svg)
