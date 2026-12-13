---
title: "GSAP Vue/Svelte 框架集成技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "gsap-frameworks"]
categories: ["技能收录"]
summary: "在 Vue、Nuxt、Svelte 里用 GSAP：挂载后创建、作用域选择器、卸载时 revert 清理。"
cover:
  image: "images/posts/skill-gsap-frameworks/cover.svg"
  alt: "GSAP Vue/Svelte 框架集成技能 封面图"
  caption: "标题图"
---

## 技能总结

GSAP Frameworks（MIT 协议）是 GSAP 的官方框架集成技能，面向 Vue（Nuxt）、Svelte（SvelteKit）等带生命周期的组件框架；React 另有 gsap-react 技能。三条通用原则：组件 DOM 就绪后再创建补间与 ScrollTrigger；卸载时 kill 或 revert，不让动画跑在已卸载的节点上；选择器限定在组件根节点内，不匹配页面其他部分。

## 技能目的

让 GSAP 在组件框架里干净地工作：挂载时创建、卸载时清理、选择器不越界，避免内存泄漏与动画误伤页面其他元素。

## 技能作用

- **Vue 3（Composition API）**：`onMounted` 里建 `gsap.context(回调, container)`，`onUnmounted` 里调 `ctx.revert()`；`gsap.context` 的第二个参数是容器 ref，选择器只在该根节点内查找，`ctx.revert()` 会杀掉其中的补间与 ScrollTrigger 并还原行内样式。`<script setup>` 写法相同，模板里用 `ref="container"`。
- **Nuxt 4**：用可复用的 `useGSAP()` composable 注册插件，并可按需懒加载不常用的插件（如 SplitText、MorphSVG），以减小初始包体积；组件内同样用 `gsap.context(scope)` 与 `onUnmounted → ctx.revert()`。
- **Svelte**：`onMount` 里创建，把根节点用 `bind:this={container}` 传给 `gsap.context`，返回的清理函数里调 `ctx.revert()`；Svelte 5 换了生命周期写法，但“挂载创建、销毁清理”的原则相同。
- **作用域选择器**：不加作用域的 `gsap.to(".box", ...)` 可能影响其他组件实例或页面其余部分；始终把容器作为第二个参数传给 `gsap.context()`。
- **ScrollTrigger 清理**：ScrollTrigger 实例包含在 `gsap.context()` 内，随 `ctx.revert()` 一并清理；布局变化（如数据加载）后调 `ScrollTrigger.refresh()`，Vue 里常在 `nextTick` 后、Svelte 里在 `tick` 后或异步内容加载后调用。
- **生命周期对照**：挂载时在 `gsap.context(scope)` 内创建补间与 ScrollTrigger；卸载/销毁时调 `ctx.revert()`，杀掉动画并还原行内样式。

## 技能使用方法

1. 注册插件：`gsap.registerPlugin(ScrollTrigger)`，应用级只注册一次，不在每次渲染的组件体内注册。
2. 拿根节点引用：Vue 用 `ref`，Svelte 用 `bind:this` 拿到容器。
3. 挂载后创建：`onMounted`/`onMount` 里建 `gsap.context(回调, 容器)`，不在挂载前创建。
4. 限定选择器作用域：选择器只在组件子树内查找，不用全局选择器。
5. 卸载时清理：`onUnmounted` 或 `onMount` 返回的函数里调 `ctx.revert()`。
6. 布局变化后刷新：数据加载导致布局变化后调 `ScrollTrigger.refresh()`。

### 使用流程图

![GSAP Vue/Svelte 框架集成技能 使用流程图](/blog/images/posts/skill-gsap-frameworks/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **验收清单**：补间与 ScrollTrigger 只在挂载后创建；选择器都带了组件作用域；卸载时一定调了 `ctx.revert()`；插件只在应用级注册一次；布局变化后调了 `ScrollTrigger.refresh()`。
- **禁做事项**：不在 setup 或挂载前的同步顶层脚本里创建动画；不用无作用域的选择器字符串；不跳过清理；不在每次渲染的组件体内注册插件。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![GSAP Vue/Svelte 框架集成技能 全流程总结图](/blog/images/posts/skill-gsap-frameworks/summary.svg)
