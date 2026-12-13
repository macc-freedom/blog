---
title: "Remotion React 标记技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "remotion-markup"]
categories: ["技能收录"]
summary: "Remotion 标记最佳实践：useCurrentFrame + interpolate 驱动动画，素材放 public/，效果挂 effects，装包用 npx remotion add。"
cover:
  image: "images/posts/skill-remotion-markup/cover.svg"
  alt: "Remotion React 标记技能 封面图"
  caption: "标题图"
---

## 技能总结

Remotion Markup（v4.0.549）是 Remotion 的 React 标记最佳实践技能，覆盖内容、动画与效果。文件用 MUST/SHOULD/MAY/CAN 分级：MUST 是要求，SHOULD 是推荐，MAY 是可选，CAN 是能力。核心是：动画用 `useCurrentFrame()` 加 `interpolate()` 驱动，素材放 `public/`，效果挂 `effects`，装包用 `npx remotion add`。

## 技能目的

写出可渲染、可编辑、可维护的 Remotion 标记：动画能逐帧算、Studio 能改、效果挂得对地方。

## 技能作用

- **通用规则**：`useCurrentFrame()` 放到最小的需要它的组件，逐帧依赖的音频音量、标题、覆盖层抽成独立组件；`fps` 从 `useVideoConfig()` 取，秒转帧的表达式直接写在 JSX 节点上（如 `trimBefore={4 * fps}`），Studio 能改、换帧率也不错；动画用 `useCurrentFrame()` 与 `interpolate()`，CSS `transition`/`animation` 与 Tailwind 动画类渲染不正确，要重构；缓动用 `Easing.bezier()` 与 `Easing.spring()`；`interpolate()` 内联在 `style` 里；`scale`/`translate`/`rotate` 优先于 `transform`。
- **素材**：放项目根目录 `public/`，用 `staticFile()` 引用。
- **媒体组件**：视频与音频用 `@remotion/media` 的 `<Video>` 与 `<Audio>`；图片用 `<CanvasImage>`；动图（GIF、APNG、WebP、AVIF）用 `<AnimatedImage>`，不用 Chrome 时用 `@remotion/gif`。
- **时序**：延迟与裁剪用 sequencing 与 timing props 选时间边界；多场景、连通合成、嵌入视频/音频、裁剪、视频抠像、转场、运动模糊各有专门指南。
- **效果**：`@remotion/effects` 的内置效果（如 `brightness()`、`blur()`、`vignette()`、`pixelate()` 等）挂到支持 `effects` 的组件上；普通 HTML 元素、`<Interactive.*>` 包装器、`<AbsoluteFill>`、`<Sequence>` 不直接支持 `effects`，包一层 `<HtmlInCanvas>` 再把效果挂在包装器上；无内置效果匹配时用 `createEffect()` 自定义。
- **专门指南**：文本高亮与标注、阿拉伯语/RTL 文本、Google Fonts 与本地字体、Lottie、GIF、时间、参数化视频（Zod schema）、测量 DOM/文本、FFmpeg、静音检测、动态时长尺寸数据、色彩校正、3D 内容、音效、音频可视化，各有专门文件。
- **装包**：`npx remotion add` 装新包，保证版本正确，适用 `@remotion/*`、mediabunny、`@mediabunny/*`、zod、`@huggingface/transformers`。
- **视觉检查**：视觉改动可在 Studio 或渲染帧里检查，包括可见图层、剪切时间与全合成同步内容。

## 技能使用方法

1. 先读编辑结构指南：定编辑单元再定轨道与时间边界。
2. 写动画：`useCurrentFrame()` 加 `interpolate()`，缓动用 bezier/spring。
3. 放素材：`public/` 加 `staticFile()`，媒体组件按类型选。
4. 定时序：sequencing 与 timing props 管延迟、裁剪与时长。
5. 加效果：内置效果挂 effects，无匹配时 `createEffect()` 自定义。
6. 按需读专门指南：多场景、抠像、转场、字体、Lottie 等。
7. 装包与检查：`npx remotion add` 装包，Studio 或渲染帧看效果。

### 使用流程图

![Remotion React 标记技能 使用流程图](/blog/images/posts/skill-remotion-markup/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **验收方式**：动画用 `interpolate` 而不用 CSS transition；`interpolate` 内联写；效果挂在支持 `effects` 的组件上；视觉检查在 Studio 或渲染帧里通过。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Remotion React 标记技能 全流程总结图](/blog/images/posts/skill-remotion-markup/summary.svg)
