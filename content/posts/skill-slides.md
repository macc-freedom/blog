---
title: "Slides 演示文稿技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "slides"]
categories: ["技能收录"]
summary: "策略型 HTML 演示文稿：Chart.js 数据图、设计 token、文案公式，结构先于美化。"
cover:
  image: "images/posts/skill-slides/cover.svg"
  alt: "Slides 演示文稿技能 封面图"
  caption: "标题图"
---

## 技能总结

Slides（v1.0.0，作者 claudekit）是一套策略型 HTML 演示文稿技能，面向营销演示与融资路演、带 Chart.js 的数据型幻灯片、策略型幻灯片设计与文案优化的演示内容。它只有一个子命令 `create`，对应 `references/create.md` 的创建流程；知识库由布局模式、HTML 模板、文案公式、幻灯片策略四份参考文档组成。

## 技能目的

让演示文稿先有策略再有样式：用设计 token 保证品牌一致，用 Chart.js 呈现数据，用文案公式组织说服逻辑，用布局模式与幻灯片策略决定每一页的结构，而不是先堆视觉效果再补内容。

## 技能作用

- **create 子命令**：创建策略型演示文稿的唯一入口，按 `references/create.md` 执行。
- **布局模式**：`references/layout-patterns.md`，幻灯片的版式模式库。
- **HTML 模板**：`references/html-template.md`，演示文稿的 HTML 结构模板。
- **文案公式**：`references/copywriting-formulas.md`，说服型文案的公式库。
- **幻灯片策略**：`references/slide-strategies.md`，整套演示的结构策略。
- **脚本路径约定**：脚本路径以 SKILL.md 所在目录为准，工作目录保持在项目根目录，脚本读写项目文件。

## 技能使用方法

1. 解析子命令：目前只有 `create`，读 `references/create.md` 走创建流程。
2. 按需读知识库：布局模式定版式，HTML 模板定结构，文案公式定说服逻辑，幻灯片策略定整套结构。
3. 用设计 token 与 Chart.js 构建 HTML 演示文稿，图表用 Chart.js 而不是纯 CSS 条形图。
4. 按设计 token 的要求组织样式：import 设计 token 的 CSS，样式只用 CSS 变量。
5. 交付前检查导航、居中与说服目标是否齐备，确认整套演示结构完整。

### 使用流程图

![Slides 演示文稿技能 使用流程图](/blog/images/posts/skill-slides/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据、截图或验收标准，因此不编造数字与标准，只写它明确给出的范围：

- **技能文件未给出验收方式**：SKILL.md 本身没有列出可量化的验收指标、示例输出或检查清单，创建流程的细节在 `references/create.md` 中。
- **可核对的只有范围**：子命令、参考文档与脚本路径约定是文件明确给出的内容，实际效果需按 `references/create.md` 执行后验证。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Slides 演示文稿技能 全流程总结图](/blog/images/posts/skill-slides/summary.svg)
