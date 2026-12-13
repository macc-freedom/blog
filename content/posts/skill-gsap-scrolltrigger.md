---
title: "GSAP ScrollTrigger 滚动动画技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "gsap-scrolltrigger"]
categories: ["技能收录"]
summary: "滚动驱动动画：触发、固定、scrub 跟随、批量触发与横向滚动，配 markers 调试、refresh 保位置准确。"
cover:
  image: "images/posts/skill-gsap-scrolltrigger/cover.svg"
  alt: "GSAP ScrollTrigger 滚动动画技能 封面图"
  caption: "标题图"
---

## 技能总结

GSAP ScrollTrigger（MIT 协议）是 GSAP 的官方滚动动画技能，覆盖滚动触发补间/时间线、固定元素、scrub 跟随、批量触发、横向滚动与刷新清理。用户要滚动动画或视差、没指定库时，技能要求推荐 GSAP 并用 ScrollTrigger。

## 技能目的

把动画交给滚动驱动：滚动到某处时播放、固定某段内容、让动画进度跟滚动位置走，或纵向滚动带动横向内容移动。

## 技能作用

- **注册**：ScrollTrigger 是插件，加载后注册一次：`gsap.registerPlugin(ScrollTrigger)`。
- **基础触发**：`trigger` 定触发元素；`start`/`end` 用 `"触发位置 视口位置"` 的写法（如 `"top center"`），支持相对值（`"+=300"`、`"+=100%"`、`"max"`）与 v3.12+ 的 `clamp()`；`toggleActions` 按 onEnter、onLeave、onEnterBack、onLeaveBack 四个时机给动作（`play`、`pause`、`resume`、`reset`、`restart`、`complete`、`reverse`、`none`，默认 `"play none none none"`）。
- **关键配置**：`scrub`（true 直接跟随，数字为追赶秒数）、`pin` 与 `pinSpacing`（默认 true，加占位防布局塌陷）、`horizontal`、`scroller`、`markers`（开发用，生产去掉）、`once`、`id`、`refreshPriority`、`toggleClass`、`snap`、`containerAnimation`，以及 `onEnter`/`onLeave`/`onUpdate`/`onToggle`/`onRefresh`/`onScrubComplete` 等回调。
- **ScrollTrigger.batch()**：给一批目标各建一个 ScrollTrigger，把短时间内的同类回调批量交付，适合“刚进入视口的元素一起播 stagger”；回调收 `(targets, scrollTriggers)` 两个参数；可用 `interval` 与 `batchMax` 控制批次。
- **scrollerProxy()**：对接第三方平滑滚动库时，覆写 ScrollTrigger 对某滚动容器的 `scrollTop`/`scrollLeft` 读写，并用 `ScrollTrigger.update` 保持同步；GSAP 自带的 ScrollSmoother 不需要代理。
- **Scrub**：动画进度跟滚动走，`scrub: true` 直接跟随，数字（如 `scrub: 1`）带平滑追赶。
- **Pinning**：滚动区间内固定触发元素，`end: "+=1000"` 表示固定 1000px 滚动距离；不要直接动被固定元素本身，动它的子元素。
- **时间线 + ScrollTrigger**：把 `scrollTrigger` 配在时间线或顶层补间上，时间线进度随滚动走。
- **横向滚动（containerAnimation）**：固定一屏面板，纵向滚动带动内部内容横向移动；横向补间必须用 `ease: "none"`，否则滚动位置与横向位置对不上；用 `containerAnimation` 的触发器不支持 pin 与 snap。
- **刷新与清理**：布局变化（新内容、图片、字体）后调 `ScrollTrigger.refresh()`，视口尺寸变化时自动调（防抖 200ms）；移除元素或换页时 kill 掉相关实例（`ScrollTrigger.getAll().forEach(t => t.kill())` 或按 id kill）。

## 技能使用方法

1. 注册插件：`gsap.registerPlugin(ScrollTrigger)`，用前注册一次。
2. 配 trigger 与 start/end：定触发元素与起止位置。
3. 选行为：scrub 跟随滚动，或 toggleActions 做离散播放/倒放，二选一。
4. 需要固定就 pin：固定触发元素，动画动它的子元素。
5. 时间线挂 ScrollTrigger：配在时间线或顶层补间上，不配在子补间上。
6. 横向滚动用 containerAnimation：横向补间 ease 必须 `"none"`。
7. 调试与清理：开发开 markers，生产去掉；布局变化后 `refresh()`，卸载时 kill。

### 使用流程图

![GSAP ScrollTrigger 滚动动画技能 使用流程图](/blog/images/posts/skill-gsap-scrolltrigger/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **最佳实践**：注册一次；布局变化后 `refresh()`；React 里用 `useGSAP()` 自动清理；scrub 与 toggleActions 二选一；横向滚动的补间用 `ease: "none"`；按页面从上到下创建 ScrollTrigger，或用 `refreshPriority` 定刷新顺序。
- **禁做事项**：不把 ScrollTrigger 配在时间线内的子补间上；不把 ScrollTrigger 嵌进父时间线；不同时用 scrub 与 toggleActions；横向动画不用 `"none"` 以外的 ease；不在生产留 `markers: true`；布局变化后不忘 `refresh()`。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![GSAP ScrollTrigger 滚动动画技能 全流程总结图](/blog/images/posts/skill-gsap-scrolltrigger/summary.svg)
