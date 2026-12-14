---
title: "UI Styling 界面样式技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "ui-styling"]
categories: ["技能收录"]
summary: "shadcn/ui 加 Tailwind 加 Canvas 视觉设计：可访问的组件、工具类样式、美术级画面。"
cover:
  image: "images/posts/skill-ui-styling/cover.svg"
  alt: "UI Styling 界面样式技能 封面图"
  caption: "标题图"
---

## 技能总结

UI Styling（v1.0.0，MIT 协议，作者 claudekit）是一套界面样式技能，把三层叠在一起：组件层用 shadcn/ui（基于 Radix UI 与 Tailwind，复制粘贴式分发、TypeScript 优先），样式层用 Tailwind CSS（工具类优先、构建时处理、移动优先），视觉设计层用 Canvas（美术馆级视觉构图、设计哲学驱动、极简文字、最大视觉冲击）。适用 React 系框架（Next.js、Vite、Remix、Astro）与无障碍组件、响应式布局、暗色模式、设计系统与快速原型。

## 技能目的

让界面同时做到三件事：组件可访问（Radix 的无障碍能力打底）、样式一致且易改（Tailwind 工具类与设计 token）、视觉有品质（Canvas 层的构图与哲学）。从搭架子、加组件、定主题到做视觉设计，一套技能覆盖，不用来回换工具。

## 技能作用

- **组件库指南**：`references/shadcn-components.md`，表单、布局导航、浮层对话框、反馈状态、展示类组件的用法、安装与组合示例。
- **主题与定制**：`references/shadcn-theming.md`，next-themes 暗色模式、CSS 变量体系、配色、组件变体与主题切换。
- **无障碍模式**：`references/shadcn-accessibility.md`，Radix 无障碍特性、键盘导航、焦点管理、读屏播报、表单校验无障碍。
- **Tailwind 三篇**：工具类、响应式（移动优先断点）、定制（@theme、自定义 token、工具与变体、@layer 与 @apply）。
- **Canvas 视觉设计系统**：`references/canvas-design-system.md`，以视觉沟通代替文字、系统化构图、色彩形态空间设计、多页设计系统。
- **两个工具脚本**：`shadcn_add.py`（带依赖处理地加组件）与 `tailwind_config_gen.py`（生成 tailwind 配置；已有配置时拒绝覆盖，`--force` 需确认意图）。

## 技能使用方法

1. 初始化：`npx shadcn@latest init`，按提示选框架、TypeScript、路径与主题偏好，同时配好 shadcn/ui 与 Tailwind。
2. 按需加组件：`npx shadcn@latest add button card dialog form`，在代码里用工具类组合使用。
3. 或走纯 Tailwind 路线：Vite 项目装 `tailwindcss` 与 `@tailwindcss/vite`，在 `src/index.css` 引入。
4. 按需查参考文档：组件用法查 shadcn-components，主题与暗色查 shadcn-theming，无障碍查 shadcn-accessibility，工具类与响应式、定制各有专篇。
5. 用脚本自动化：`python scripts/shadcn_add.py button card dialog` 加组件，`python scripts/tailwind_config_gen.py --colors brand:blue --fonts display:Inter` 生成配置。
6. 按 10 条最佳实践收尾：组件组合、工具类优先、移动优先响应式、无障碍优先、设计 token、暗色一致、性能、TypeScript、视觉层级、把 UI 当手艺。

### 使用流程图

![UI Styling 界面样式技能 使用流程图](/blog/images/posts/skill-ui-styling/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **文件未给出量化验收指标**：SKILL.md 给出的是组件用法、主题、无障碍与响应式的参考文档，以及 10 条最佳实践，没有可量化的测试数据或通过标准。
- **可核对的只有规范**：配置生成脚本在已有同名配置时拒绝创建或替换，需先检查已报告的配置、确认意图后才加 `--force`；其余验收以最佳实践清单为准。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![UI Styling 界面样式技能 全流程总结图](/blog/images/posts/skill-ui-styling/summary.svg)
