---
title: "Remotion 交互编辑技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "remotion-interactivity"]
categories: ["技能收录"]
summary: "让 Remotion 标记在 Studio 里可编辑：Interactive 组件、内联样式与 interpolate 动画、schema 字段与可编辑路径。"
cover:
  image: "images/posts/skill-remotion-interactivity/cover.svg"
  alt: "Remotion 交互编辑技能 封面图"
  caption: "标题图"
---

## 技能总结

Remotion Interactivity（v4.0.549）是 Remotion 的交互编辑技能，目标是让新写的标记默认可在 Studio 里编辑：只有外部数据生成或逐帧计算的部分才保持纯程序化，并告知用户它不可编辑；自己写的文字不是外部数据。Studio 编辑的是生成时间线条目的 JSX 节点，因此代码要围绕“用户应能独立选中、移动、裁剪、改样式的东西”来组织，可编辑的值内联写在每个实例上。

## 技能目的

写一次标记，Studio 里能选、能移、能剪、能改样式，改视频不用回代码里翻。

## 技能作用

- **编辑结构**：写场景或重构图层前，先读 editable timeline structure（编辑单元、轨道、共享时间、纯布局容器与完整示例）；纯素材时间线另读 video-editing；场景或可复用组用 connected compositions。
- **Schema 字段**：schema 每个 key 是 Studio 可在调用处读改的 prop；不在 schema 里的 prop 照常工作，但 Studio 里改不了。字段类型有 `string`、`number`、`boolean`、`color`、`enum`、`array`、`asset`、`font-family`、`font-weight`、`translate`/`scale`/`rotation-css`/`rotation-degrees`/`transform-origin`、`uv-coordinate`、`svg-path`、`remotion-captions`、`hidden`；部分可 keyframe；每字段要 `default`，应有 `description`（Studio 里显示为标签）；`style.translate`、`style.scale`、`style.rotate`、`style.transformOrigin`、`style.opacity` 不用加字段，`Interactive.create()` 自动加。
- **内置 schema 片段**：`Interactive.textSchema`（排版）、`backgroundSchema`（背景色）、`borderRadiusSchema`、`borderSchema`、`captionsSchema`，以及 `childrenSchema`（子内容）；可展开拼进自定义 schema。
- **Interactive 组件**：除 `<Img>`（本身已可交互）外，任何 HTML/SVG 元素都可用 `Interactive.Div` 等；给元素起描述性 `name`（硬编码，不用算出来的名字）；固定文案直接写在元素里，不抽成常量。
- **内联样式**：`style` 传普通对象，不引用常量、不展开、不做数学运算。
- **动画用 interpolate()**：动画写成内联的 `interpolate()` 调用，落在变化的属性上；输出范围、缓动、外推与 `output` 用硬编码值；输入范围可用 `durationInFrames`、`fps`、`width`、`height`。
- **SVG 路径**：`<Interactive.Path>` 代替 `<path>`，让路径可视化编辑；`@remotion/paths` 的 `interpolatePaths()` 做路径变形，Studio 可在当前帧编辑路径、加移动关键帧。
- **CSS 属性**：用 `scale`、`translate`、`rotate`，不用 `transform`，只有前者可交互编辑。
- **合成元数据内联**：`<Composition>` 的 `id` 用字符串字面量，`width`、`height`、`fps`、`durationInFrames`、`defaultProps` 内联写，不做类型断言；只有动态部分用 `calculateMetadata()`。
- **效果内联**：效果数组与参数也内联；自定义组件做成交互式见官方文档。

## 技能使用方法

1. 先读编辑结构指南：定编辑单元、轨道与共享时间边界。
2. 定 schema 字段：每个可编辑 prop 给类型、default 与描述。
3. 用 Interactive 组件：元素起描述性 name，固定文案直接写。
4. 样式全内联：style 传普通对象，不引用常量、不展开。
5. 动画写 interpolate()：内联在属性上，值硬编码。
6. 路径用 Interactive.Path：变形用 interpolatePaths() 内联。
7. 元数据内联：Composition 的 id 与 defaultProps 直接写。

### 使用流程图

![Remotion 交互编辑技能 使用流程图](/blog/images/posts/skill-remotion-interactivity/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **验收方式**：新标记默认可在 Studio 编辑；只有外部数据生成或逐帧计算的部分例外，并明确告知用户它不可编辑；样式、动画、路径、元数据都按内联规则写。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Remotion 交互编辑技能 全流程总结图](/blog/images/posts/skill-remotion-interactivity/summary.svg)
