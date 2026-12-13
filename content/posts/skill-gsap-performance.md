---
title: "GSAP 性能优化技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "gsap-performance"]
categories: ["技能收录"]
summary: "冲 60fps 的做法：只动 transform 与 opacity、stagger 批量、quickTo 跟手、及时清理离屏动画。"
cover:
  image: "images/posts/skill-gsap-performance/cover.svg"
  alt: "GSAP 性能优化技能 封面图"
  caption: "标题图"
---

## 技能总结

GSAP Performance（MIT 协议）是 GSAP 的官方性能技能，目标是流畅 60fps、降低布局与绘制成本。核心思路只有一条：让动画尽量走合成器，少做布局与绘制，少同时做工，及时清理不再需要的动画。

## 技能目的

优化 GSAP 动画，减少卡顿与布局抖动，让动画在低端设备上也能顺滑运行。

## 技能作用

- **只动 transform 与 opacity**：`x`、`y`、`scaleX`、`scaleY`、`rotation`、`rotationX`、`rotationY`、`skewX`、`skewY` 与 `opacity` 走合成器，避开布局与大部分绘制；`width`、`height`、`top`、`left`、`margin`、`padding` 会触发布局、容易卡顿，能用变换达到效果时就不用它们。GSAP 的 `x` 与 `y` 默认就是 transform 位移，用它们代替 `left`/`top`。
- **will-change**：在 CSS 里给将要动的元素加 `will-change: transform`，提示浏览器提升图层；只给真正要动的元素加。
- **批量读写**：GSAP 内部会批量更新；混用 GSAP 与直接 DOM 读写或依赖布局的代码时，避免读写交错导致反复布局抖动，先集中读、再集中写，或把写交给 GSAP 一次完成。
- **多元素**：同一动画用 `stagger`，而不用大量带手动 `delay` 的补间；长列表考虑虚拟化或只动可见项，避免同时创建几百个补间；复用时间线，避免每帧新建时间线。
- **高频更新属性**：鼠标跟随这类每帧更新的属性用 `gsap.quickTo()`，它复用单个补间，而不是每次更新都新建补间。
- **ScrollTrigger 与性能**：`pin: true` 会提升被固定元素，只钉必要的；`scrub` 用小数值（如 `scrub: 1`）可减少滚动中的工作量，低端设备上要实测；`ScrollTrigger.refresh()` 只在布局真正变化时调（如内容加载后），不要每次 resize 都调，可防抖。
- **减少同时工作量**：用户切走后，暂停或销毁离屏、不活跃的动画；避免同时在大量元素上动大量属性，必要时简化或分段。

## 技能使用方法

1. 只动 transform 与 opacity：`x`/`y`/`scale`/`rotation` 代替 `left`/`top`/`width`，移动不用布局属性。
2. 给动效元素加 will-change：只加真正要动的，不全站铺开。
3. 同一动画用 stagger：不用大量带手动 delay 的补间。
4. 高频属性用 quickTo：鼠标跟随等每帧更新的属性复用单个补间。
5. 滚动相关节流：pin 只钉必要元素，scrub 用小值，refresh 只在布局变化时调。
6. 及时清理：离屏动画暂停或销毁，低端设备上实测。

### 使用流程图

![GSAP 性能优化技能 使用流程图](/blog/images/posts/skill-gsap-performance/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **最佳实践**：只动 transform 与 opacity；只给实际动的元素加 will-change；同一动画用 stagger；高频更新用 `gsap.quickTo()`；清理或销毁离屏动画；布局变化时才调 `ScrollTrigger.refresh()`，可防抖。
- **禁做事项**：能用 `x`/`y`/`scale` 达到效果时，不用 `width`/`height`/`top`/`left` 做位移；不给每个元素都加 will-change 或 force3D；不创建几百个重叠补间或 ScrollTrigger 而不在低端设备上测试；不忽略清理，游离的补间与 ScrollTrigger 会一直跑，拖慢性能并影响正确性。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![GSAP 性能优化技能 全流程总结图](/blog/images/posts/skill-gsap-performance/summary.svg)
