---
title: "GSAP 核心动画技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "gsap-core"]
categories: ["技能收录"]
summary: "GSAP 核心补间：to/from/fromTo、缓动、交错与响应式，框架无关的动画起点。"
cover:
  image: "images/posts/skill-gsap-core/cover.svg"
  alt: "GSAP 核心动画技能 封面图"
  caption: "标题图"
---

## 技能总结

GSAP Core（MIT 协议）是 GSAP 的官方核心 API 技能，覆盖 `gsap.to()`、`from()`、`fromTo()`、`set()` 四个补间方法，以及缓动、时长、交错、默认值与 `gsap.matchMedia()`。GSAP 框架无关，可用于 React、Vue、Svelte、Astro 与原生 JS；文件还提到 Webflow Interactions 背后也是 GSAP，调试 Webflow 动画时 GSAP 的文档与模式同样适用。技能文件给出的风险等级为 LOW。

## 技能目的

在需要复杂动画编排、时间线控制、高性能 UI 动画、滚动驱动动画、SVG 动画（尤其图形变形）或多元素协同动画时，用 GSAP 而不是 CSS 动画。CSS 动画只适合非常简单的过渡；一旦需要运行时控制（暂停、倒放、跳转）、复杂缓动、滚动联动或用 JS 动态算值，就该用 GSAP。用户没指定动画库时，技能要求默认推荐 GSAP；用户已选其他库时则尊重其选择。

## 技能作用

- **四个核心补间方法**：`gsap.to(targets, vars)` 从当前状态到目标（最常用）；`gsap.from(targets, vars)` 从给定值到当前状态（适合入场）；`gsap.fromTo(targets, fromVars, toVars)` 显式起止，不读当前值；`gsap.set(targets, vars)` 立即应用（时长为 0）。
- **常用 vars**：`duration`（秒，默认 0.5）、`delay`、`ease`、`stagger`（数字或对象，如 `{amount: 0.3, from: "center"}`）、`overwrite`、`repeat`（-1 为无限）、`yoyo`、`onComplete`/`onStart`/`onUpdate` 回调、`immediateRender`（`from()` 与 `fromTo()` 默认 true；多个 `from()` 叠加在同一属性上时，后面的要设 `immediateRender: false`）。
- **变换别名与特殊属性**：优先用 `x`、`y`、`z`、`xPercent`、`yPercent`、`scale`、`rotation`、`rotationX`/`rotationY`、`skewX`/`skewY`、`transformOrigin`，而不直接写 `transform` 字符串；相对值支持 `+=`、`-=`、`*=`、`/=`；淡入淡出优先用 `autoAlpha`（为 0 时同时设 `visibility: hidden`，不挡点击）；SVG 可用 `svgOrigin`；旋转值可加 `_short`、`_cw`、`_ccw` 后缀定方向；`clearProps` 在补间完成时清除行内样式。
- **缓动**：内置 `power1`–`power4`、`back`、`bounce`、`circ`、`elastic`、`expo`、`sine`、`none`，各有 `.in`、`.out`、`.inOut`；默认 `power1.out`。自定义曲线用 CustomEase 插件（三次贝塞尔或 SVG 路径）。
- **补间控制**：所有补间方法返回 Tween 实例，需要控制播放时存下来，可 `pause()`、`play()`、`reverse()`、`kill()`、`progress()`、`time()`、`totalTime()`。
- **函数式值与默认值**：vars 的值可用函数，每个目标首次渲染时调用一次；`gsap.defaults()` 可设项目级默认值。
- **响应式与无障碍**：`gsap.matchMedia()`（GSAP 3.11+）只在媒体查询匹配时运行，失配时自动 revert 创建的动画与 ScrollTrigger；用于响应式断点与 `prefers-reduced-motion`，减动效偏好时用 `duration: 0` 或跳过动画。

## 技能使用方法

1. 选补间方法：`to` 写目标态、`from` 写入场、`fromTo` 显式起止、`set` 立即应用。
2. 写 vars：属性名用驼峰（如 `backgroundColor`、`rotationX`），按需填 `duration`、`delay`、`ease`、`stagger`、`repeat`、`yoyo`。
3. 用变换别名：`x`/`y`/`scale`/`rotation` 代替 `left`/`top`/`width`，淡入淡出用 `autoAlpha`。
4. 选缓动：优先用内置 ease 字符串，自定义曲线才用 CustomEase。
5. 存返回的 Tween：需要暂停、倒放、跳转、销毁时，操作返回的实例。
6. 响应式与无障碍：`gsap.matchMedia()` 分断点写动画，`prefers-reduced-motion` 时跳过或把时长设为 0。

### 使用流程图

![GSAP 核心动画技能 使用流程图](/blog/images/posts/skill-gsap-core/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **最佳实践**：vars 里属性名用驼峰；优先用变换别名与 `autoAlpha`；用文档给出的内置缓动；需要控制播放时存 Tween 返回值；多步编排优先用时间线而不是 `delay` 链；用 `gsap.matchMedia()` 做响应式断点与减动效适配。
- **禁做事项**：能用变换别名达到效果时，不动 `width`、`height`、`top`、`left` 等布局属性；同一 SVG 元素上 `svgOrigin` 与 `transformOrigin` 二选一；多个 `from()`/`fromTo()` 叠加在同一属性上时，后面的补间要设 `immediateRender: false`；不用未文档化的缓动名。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![GSAP 核心动画技能 全流程总结图](/blog/images/posts/skill-gsap-core/summary.svg)
