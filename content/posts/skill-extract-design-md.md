---
title: "Extract Design MD 设计系统提取技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "extract-design-md"]
categories: ["技能收录"]
summary: "从前端源码或线上页面反向抽出 DESIGN.md：颜色、字体、组件、布局意图一次说清。"
cover:
  image: "images/posts/skill-extract-design-md/cover.svg"
  alt: "Extract Design MD 设计系统提取技能 封面图"
  caption: "标题图"
---

## 技能总结

Extract Design MD（技能名 `stitch::extract-design-md`）是一套从前端源码反向提取设计系统的技能，产出是一份 Stitch 可用的 DESIGN.md。它读源码本身——样式表、组件文件、主题配置、Tailwind 设置——不需要构建或渲染应用；用户只有线上 URL、没有源码时，也能用本地 headless Chrome 渲染页面后提取。目标不是倾倒每个 CSS 属性，而是理解样式选择背后的意图，用设计师能复用的语言描述出来。

## 技能目的

在应用跑不起来之前就看懂它的设计系统：依赖缺失、构建损坏，或者只是想快速审计时，直接读源码更快、到处都行。提取出的 DESIGN.md 既可作设计文档，也可交给 Stitch 生成同风格的新界面；线上模式则让没有源码的客户站、参考站也能被提取。

## 技能作用

- **Phase 1 项目发现**：读 package.json 定框架（React、Vue、Svelte、Angular、Tailwind、CSS-in-JS、纯 CSS），画源码树定位组件、样式、主题与 token 文件；线上 URL 时跳过 1–3 步走渲染提取。
- **框架专属参考**：React/Tailwind、Vue、Svelte、Angular、纯 CSS 各有一份提取模式参考，按匹配的读。
- **线上提取脚本**：`scripts/extract-live-url.mjs`，本地渲染页面输出计算样式 JSON 与截图；缺 puppeteer 时装到临时目录，绝不装进用户项目；只接受 http/https URL，颜色统一归一化为 `#rrggbb`。
- **Phase 2 六维提取**：视觉主题与氛围、配色与角色、排版规则、组件样式、布局原则、Stitch 生成提示；颜色按功能分组、给描述性名字、合并近似重复色。
- **Phase 3 写 DESIGN.md**：写到项目 `.stitch/DESIGN.md`，顶部 YAML frontmatter 必须带 name 与 colors，否则算使用失败。
- **质量清单**：每色有名、有 hex、有角色；排版含字体、性格与完整层级；组件描述形状、颜色、状态与过渡；布局含最大宽度、网格、断点与间距策略；线上模式未观察到的维度标 unknown、不编造。

## 技能使用方法

1. 定输入：有源码走源码路径；只有 URL 时跳过 Phase 1 的 1–3 步，直接走线上提取。
2. 源码路径：先读 package.json 定框架与 CSS 工具链，再画源码树定位组件、样式、主题与 token 文件。
3. 读匹配的框架参考（React/Tailwind、Vue、Svelte、Angular 或纯 CSS），再进入提取。
4. 线上路径：`node scripts/extract-live-url.mjs --url "<URL>" --screenshot '.stitch/live-url-screenshot.png'`；缺 puppeteer 时在临时目录安装并复制脚本过去跑，绝不装进用户项目。
5. Phase 2 按六维系统提取：氛围、配色与角色、排版、组件、布局、Stitch 提示；颜色按功能分组、给描述性名字、合并近似重复色。
6. Phase 3 按模板写 `.stitch/DESIGN.md`，YAML frontmatter 必须带 name 与 colors；对照质量清单自查；线上模式未观察到的维度标 unknown，交付时说明文档来自线上页面而非源码。

### 使用流程图

![Extract Design MD 设计系统提取技能 使用流程图](/blog/images/posts/skill-extract-design-md/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **质量清单**：每色有名、有 hex、有角色；排版含字体、性格与完整层级；组件描述形状、颜色、状态与过渡；布局含最大宽度、网格、断点与间距策略；Stitch 提示用自然语言而非 CSS 语法。
- **YAML frontmatter 是硬性要求**：文件明确写明，缺少带核心颜色 token 的 YAML 块就是使用失败。
- **线上模式的诚实标注**：渲染页只覆盖单页单状态，没有悬停、焦点、断点与功能色；未观察到的标 unknown，交付时说明来源是线上页面。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Extract Design MD 设计系统提取技能 全流程总结图](/blog/images/posts/skill-extract-design-md/summary.svg)
