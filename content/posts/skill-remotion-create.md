---
title: "Remotion 新视频创建技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "remotion-create"]
categories: ["技能收录"]
summary: "从零建 Remotion 视频：create-video 脚手架、开 Studio 预览、按标记最佳实践写合成，再处理多场景与时间线。"
cover:
  image: "images/posts/skill-remotion-create/cover.svg"
  alt: "Remotion 新视频创建技能 封面图"
  caption: "标题图"
---

## 技能总结

Remotion Create（v4.0.549）是 Remotion 的新视频创建技能，教新建 Remotion 项目与合成。流程是：脚手架搭项目 → 尽早开 Studio 预览 → 按标记最佳实践写合成 → 剪辑类与多场景视频各按专门指南处理。

## 技能目的

从空文件夹到可预览、可编辑的视频项目，脚手架、预览、标记三步走稳。

## 技能作用

- **脚手架**：项目已存在就跳过。需装好 Node.js 与 Git，先检查当前文件夹（含隐藏文件）再决定搭在哪里。空文件夹（或只有 `.DS_Store` 这类一次性系统元数据，先删掉）直接在当前目录跑 `npx create-video@latest --yes --blank --no-tailwind .`；`.env`、`.git` 这类隐藏文件是有意义的内容，不能当一次性文件删。非空文件夹则搭进新子文件夹（如 `my-video`）。`create-video` 也会装依赖，安装报错时在项目里跑 `npm i`。
- **尽早开预览**：项目能跑就立刻开 Remotion Studio（新项目在脚手架与安装依赖后立即开，现有项目在改视频前开），边改边看，让用户随时纠偏。
- **设计视频**：保留脚手架、加 React 标记，遵循标记最佳实践与视频布局规则（视频优先的布局与文字尺寸指南）；写注册 `<Composition>` 或 `<Still>` 的根组件前，先读 compositions 指南。
- **剪辑时间线**：视频是多个视频/音频片段排成的时间线时，先读 video-editing 指南；每个应独立剪辑的片段给自己的 JSX 节点。
- **多场景视频**：多个连续场景的视频，按 multi-scene-video 指南处理。
- **交互与 Tailwind**：新标记默认可在 Studio 编辑，遵循交互最佳实践；需要 TailwindCSS 时见技能内的 `tailwind.md`。

## 技能使用方法

1. 检查文件夹：确认 Node.js 与 Git 已装，看清当前目录内容。
2. 脚手架：空目录直接建，非空目录建子文件夹。
3. 装依赖：安装报错时在项目里跑 `npm i`。
4. 立刻开 Studio：项目能跑就开预览，边改边看。
5. 写合成：按标记最佳实践加 React 标记，注册 Composition。
6. 处理时间线与多场景：剪辑类先读 video-editing，多场景按指南拆分。

### 使用流程图

![Remotion 新视频创建技能 使用流程图](/blog/images/posts/skill-remotion-create/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **验收方式**：脚手架成功、依赖装好；Studio 能打开预览；合成按标记最佳实践写；剪辑类与多场景视频各按专门指南处理。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Remotion 新视频创建技能 全流程总结图](/blog/images/posts/skill-remotion-create/summary.svg)
