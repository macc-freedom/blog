---
title: "GSAP React 集成技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "gsap-react"]
categories: ["技能收录"]
summary: "在 React/Next.js 里用 GSAP：优先 useGSAP Hook，scope 限定选择器，卸载自动清理，SSR 只在客户端跑。"
cover:
  image: "images/posts/skill-gsap-react/cover.svg"
  alt: "GSAP React 集成技能 封面图"
  caption: "标题图"
---

## 技能总结

GSAP React（MIT 协议）是 GSAP 的官方 React 技能，面向 React 与 Next.js 等 React 框架。核心是三件事：优先用 `useGSAP()` Hook 而不是 `useEffect`；用 ref 与 scope 限定选择器范围；卸载时自动或手动清理；以及 GSAP 只在浏览器跑，不在服务端渲染时执行。

## 技能目的

在 React 里写 GSAP 不泄漏、不误伤、不报 SSR 错：动画跟着组件生命周期走，卸载即清理。

## 技能作用

- **安装**：`npm install gsap` 装 GSAP 库，`npm install @gsap/react` 装 GSAP React 包。
- **优先用 useGSAP() Hook**：`@gsap/react` 可用时，用 `useGSAP()` 代替 `useEffect()` 写 GSAP；它自动处理清理，并提供 scope 与 `contextSafe`。用前先 `gsap.registerPlugin(useGSAP)`。传 `scope`（ref 或元素），选择器如 `.box` 只在该根节点内查找；卸载时自动 revert 动画与 ScrollTrigger。
- **Refs 做目标**：用 ref 定位渲染后的真实 DOM 节点；多元素时用容器 ref 查子元素，或用 ref 数组。不要依赖可能跨多次渲染匹配到多个或错误元素的选择器字符串，除非定义了 scope。
- **依赖数组、scope 与 revertOnUpdate**：`useGSAP()` 默认传空依赖数组，内部 effect 不每次渲染都跑；第二个参数可传依赖数组或配置对象（`dependencies`、`scope`、`revertOnUpdate`，后者让每次依赖变化重新同步时都先 revert 再跑清理函数）。
- **无 useGSAP 时用 gsap.context() + useEffect**：`@gsap/react` 不可用或需要 effect 的依赖/触发行为时，在 `useEffect` 里用 `gsap.context()`，并在清理函数里一定调 `ctx.revert()`，否则会泄漏并在已卸载节点上更新。
- **contextSafe 回调**：在 `useGSAP` 执行之后才运行的函数（如指针事件处理器）里创建的 GSAP 对象不在 context 内，卸载/重渲染时不会被清理；用 `useGSAP` 返回的 `contextSafe` 包住这些回调，卸载后它们会变成空操作，避免 React 警告；事件监听器也要在清理函数里移除。
- **服务端渲染（Next.js 等）**：GSAP 在浏览器跑，不要在 SSR 期间调用 gsap 或 ScrollTrigger；用 `useGSAP` 或 `useEffect` 保证 GSAP 代码只在客户端执行；顶层 import GSAP 没问题，但不要在服务端渲染时执行 `gsap.*` 或 `ScrollTrigger.*`，有需要可在 `useEffect` 内动态 import。

## 技能使用方法

1. 安装：`npm install gsap` 与 `npm install @gsap/react`。
2. 注册 useGSAP：`gsap.registerPlugin(useGSAP)`，在用之前注册。
3. 用 useGSAP 写动画：传 `scope`（容器 ref），选择器限定在组件内。
4. 事件回调包 contextSafe：`useGSAP` 执行后才创建的动画要包起来，监听器在清理时移除。
5. 不用 useGSAP 时：`useEffect` 里用 `gsap.context()`，清理函数调 `ctx.revert()`。
6. SSR 只在客户端跑：动画代码放 `useGSAP`/`useEffect`，不在服务端执行。

### 使用流程图

![GSAP React 集成技能 使用流程图](/blog/images/posts/skill-gsap-react/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **验收清单**：优先用 `useGSAP()` 而不是 `useEffect()`/`useLayoutEffect()`；用 ref 做目标并传 scope；清理一定做（自动或手动 `ctx.revert()`）；GSAP 只在客户端跑。
- **禁做事项**：不用无 scope 的选择器；不用可能匹配到组件外元素的选择器字符串；不跳过清理；不在 SSR 期间跑 GSAP 或 ScrollTrigger。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![GSAP React 集成技能 全流程总结图](/blog/images/posts/skill-gsap-react/summary.svg)
