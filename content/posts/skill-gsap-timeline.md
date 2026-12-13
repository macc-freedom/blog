---
title: "GSAP 时间线编排技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "gsap-timeline"]
categories: ["技能收录"]
summary: "多步动画编排：gsap.timeline()、位置参数、标签、嵌套与播放控制，替代 delay 链。"
cover:
  image: "images/posts/skill-gsap-timeline/cover.svg"
  alt: "GSAP 时间线编排技能 封面图"
  caption: "标题图"
---

## 技能总结

GSAP Timeline（MIT 协议）是 GSAP 的官方时间线技能，覆盖 `gsap.timeline()`、位置参数、嵌套与播放控制。适用于多步动画、多个补间按顺序或并行编排，或用户问起时间线、编排、关键帧式动画的场景。

## 技能目的

把多步动画编成一条可控的时间线：每步在什么时候开始、持续多久、和谁重叠，都精确可定，而不是靠一串 `delay` 硬凑。

## 技能作用

- **创建时间线**：`const tl = gsap.timeline()`，默认把补间一个接一个追加。
- **位置参数**：第三个参数（或 vars 里的 position 属性）定补间落点——绝对时间（如 `1` 表示第 1 秒）、相对偏移（`"+=0.5"` 在上一个结束 0.5 秒后，`"-=0.2"` 在上一个结束前 0.2 秒）、标签（`"labelName"` 或 `"labelName+=0.3"`）、`"<"`（与最近加入的动画同起）、`">"`（最近加入的动画结束时起，默认）、`"<0.2"`（最近加入的动画开始后 0.2 秒）。
- **时间线默认值**：构造函数传 `defaults`（如 `{duration: 0.5, ease: "power2.out"}`），全部子补间继承。
- **构造选项**：`paused: true`（建好先暂停，调 `.play()` 开始）、`repeat`、`yoyo`（作用于整条时间线）、`onComplete`/`onStart`/`onUpdate`（时间线级回调）、`defaults`。
- **标签**：`tl.addLabel("intro", 0)` 加标签；`tl.play("outro")` 从标签处开始播；`tl.tweenFromTo("intro", "outro")` 在两个标签之间播播放头并返回一个补间。
- **嵌套时间线**：时间线可包含时间线，`master.add(child, 0)` 把子时间线拼进主时间线。
- **播放控制**：`tl.play()`/`tl.pause()`、`tl.reverse()`、`tl.restart()`、`tl.time(2)` 跳到 2 秒处、`tl.progress(0.5)` 跳到 50%、`tl.kill()` 销毁时间线及其子项。

## 技能使用方法

1. 建时间线：`gsap.timeline()`，可传 `defaults` 与 `paused` 等选项。
2. 依次追加补间：默认一个接一个，不用 `delay` 链。
3. 用位置参数精确定位：绝对时间、相对偏移、`"<"`/`">"`、标签。
4. 加标签：`addLabel()` 让编排可读、可跳转。
5. 嵌套子时间线：复杂编排拆成子时间线再拼进主时间线。
6. 控制播放：`play`/`pause`/`reverse`/`restart`/`time`/`progress`/`kill`。

### 使用流程图

![GSAP 时间线编排技能 使用流程图](/blog/images/posts/skill-gsap-timeline/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **最佳实践**：多步编排优先用时间线；用位置参数定补间落点；用 `addLabel()` 让编排可读可维护；多个子补间共享时长或缓动时传 `defaults`；ScrollTrigger 配在时间线（或顶层补间）上。
- **禁做事项**：能用时间线编排时，不用 `delay` 链串动画；共享时长/缓动时不忘传 `defaults`；时间线构造函数的 `duration` 不是补间时长，时间线总时长由子项决定；不嵌套带 ScrollTrigger 的动画，ScrollTrigger 只配在顶层补间/时间线上。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![GSAP 时间线编排技能 全流程总结图](/blog/images/posts/skill-gsap-timeline/summary.svg)
