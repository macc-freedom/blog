---
title: "GSAP 插件技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "gsap-plugins"]
categories: ["技能收录"]
summary: "GSAP 全套插件：注册一次即可用，ScrollTo、Flip、Draggable、SplitText、DrawSVG、MorphSVG、物理与缓动插件全覆盖。"
cover:
  image: "images/posts/skill-gsap-plugins/cover.svg"
  alt: "GSAP 插件技能 封面图"
  caption: "标题图"
---

## 技能总结

GSAP Plugins（MIT 协议）是 GSAP 的官方插件技能，覆盖注册、ScrollToPlugin、ScrollSmoother、Flip、Draggable、Inertia、Observer、SplitText、ScrambleText、SVG 与物理插件、CustomEase、EasePack、CustomWiggle、CustomBounce、GSDevTools。关键背景：自 Webflow 收购 GSAP 后，全部插件免费（含商用），原 Club 专属的 SplitText、MorphSVG 等也不再需要会员、授权 key 或 token；全部随公开 `gsap` npm 包安装，按 `gsap/SplitText` 这类路径导入。文件明确要求：不要生成带 GreenSock 授权 token 的 `.npmrc`，不要建议私有 `npm.greensock.com` 注册表，不要让人为插件去注册 Club GSAP——这些做法都已过时。

## 技能目的

按场景取用 GSAP 插件能力：滚动、布局过渡、拖拽、文本切分、SVG 绘制与变形、物理与自定义缓动、开发调试，各取所需。

## 技能作用

- **注册**：每个插件用前用 `gsap.registerPlugin()` 注册一次；React 里在顶层或应用首次使用前注册，不在每次渲染的组件里注册；`useGSAP` 本身也是插件，用前要注册。
- **滚动**：ScrollToPlugin 让窗口或可滚动元素平滑滚动到指定位置或元素；ScrollSmoother 做动量式平滑滚动，需要 ScrollTrigger 与特定的 DOM 结构（smooth-wrapper 包 smooth-content）。
- **DOM/UI**：Flip 做 FLIP 布局过渡——`Flip.getState()` 抓状态、改 DOM、再 `Flip.from()` 从旧状态播到新状态；Draggable 让元素可拖拽、旋转或甩动（`type`、`bounds`、`inertia` 等配置）；InertiaPlugin 给 Draggable 加释放后的惯性滑行，也可追踪任意属性的速度；Observer 统一指针与滚轮输入，做滑动、滚动方向或自定义手势逻辑。
- **文本**：SplitText 把文本按字符、词、行切分（各在独立元素里），可逐单元 stagger；v3.13.0+ 支持 `onSplit()` 与 `autoSplit`（字体加载完或宽度变化时重新切分）；ScrambleText 做乱码/故障揭示效果。
- **SVG**：DrawSVG 按 `drawSVG: "0% 100%"` 这类可见线段描述描边绘制；MorphSVG 把一个 SVG 图形变形为另一个（`shape` 必填，另有 `type`、`map`、`shapeIndex`、`smooth`、`curveMode` 等配置，圆形等图元先用 `convertToPath` 转路径）；MotionPath 让元素沿 SVG 路径运动，MotionPathHelper 在开发时可视化调对齐。
- **缓动**：CustomEase 自定义缓动曲线；EasePack 增加更多命名缓动；CustomWiggle 做抖动缓动；CustomBounce 做可调强度的弹跳缓动。
- **物理**：Physics2DPlugin 做二维物理（速度、角度、重力）；PhysicsPropsPlugin 给属性值加物理。
- **开发与集成**：GSDevTools 提供 scrub 时间线、开关动画的调试界面，仅开发用，不发生产；PixiPlugin 把 GSAP 与 PixiJS 集成。

## 技能使用方法

1. 安装：`npm install gsap`，全部插件都在公开包里。
2. 注册：`gsap.registerPlugin(用到的插件)`，用前注册一次。
3. 按场景选插件：滚动用 ScrollTo/ScrollSmoother，布局过渡用 Flip，拖拽用 Draggable。
4. 文本与 SVG：SplitText 切分后做 stagger，DrawSVG 画描边，MorphSVG 变图形。
5. 需要时加物理与缓动：Physics2D/PhysicsProps、CustomEase 等按需引入。
6. 开发调试用 GSDevTools，生产前去掉，不发生产。

### 使用流程图

![GSAP 插件技能 使用流程图](/blog/images/posts/skill-gsap-plugins/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **验收清单**：每个插件用前都注册了；Flip 按 `getState → 改 DOM → from` 的顺序走；SplitText 实例在组件卸载或元素移除时 revert；GSDevTools 与开发专用插件没有发到生产。
- **禁做事项**：不用 `gsap.registerPlugin()` 注册就直接在补间或 API 里用插件；不把 GSDevTools 或开发专用插件发到生产。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![GSAP 插件技能 全流程总结图](/blog/images/posts/skill-gsap-plugins/summary.svg)
