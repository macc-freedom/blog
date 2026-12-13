---
title: "GSAP 工具函数技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "gsap-utils"]
categories: ["技能收录"]
summary: "gsap.utils 纯函数工具：clamp、mapRange、normalize、interpolate、random、snap、toArray、wrap、pipe，无需注册。"
cover:
  image: "images/posts/skill-gsap-utils/cover.svg"
  alt: "GSAP 工具函数技能 封面图"
  caption: "标题图"
---

## 技能总结

gsap.utils（MIT 协议）是 GSAP 的官方工具函数技能，提供一组纯辅助函数，无需注册，可在补间 vars、ScrollTrigger 或 Observer 回调、或任何驱动 GSAP 的 JS 里用。覆盖数学换算、数组/集合处理、单位解析与数值映射。

## 技能目的

在动画代码里做数值换算、随机、吸附、集合处理时，直接用现成的纯函数，而不是自己手写换算逻辑。

## 技能作用

- **省略值即返回函数**：多数工具省略最后一个要变换的值参数，就返回一个可复用的函数，之后反复调用；例外是 `random()`，传 `true` 作最后一个参数才返回函数。
- **取值范围**：`clamp(min, max, value?)` 限幅；`mapRange(inMin, inMax, outMin, outMax, value?)` 把值从一个区间映射到另一个区间（如滚动位置或 0–1 进度转动画范围）；`normalize(min, max, value?)` 把值归一化到 0–1；`interpolate(start, end, progress?)` 按进度插值，支持数字、颜色与同键对象。
- **随机与吸附**：`random(min, max[, snapIncrement, returnFunction])` 取范围随机数或从数组随机取一，可按步进吸附；补间 vars 里可用 `"random(-100, 100, 5)"` 这类字符串形式；`snap(snapTo, value?)` 吸附到最近倍数或数组里的最近值；`shuffle(array)` 打乱数组；`distribute(config)` 返回按位置给每个目标分配值的函数（stagger 内部在用，支持 `base`、`amount`、`each`、`from`、`grid`、`axis`、`ease`）。
- **单位与解析**：`getUnit(value)` 取值的单位（如 `"px"`、`"%"`）；`unitize(value, unit)` 给数字补单位；`splitColor(color, returnHSL?)` 把颜色字符串转成 `[r, g, b]` 或 HSL 数组。
- **数组与集合**：`selector(scope)` 返回只在给定元素内查找的选择器函数；`toArray(value, scope?)` 把选择器字符串、NodeList、单个元素或数组转成真数组；`pipe(...functions)` 把多个函数串成一个；`wrap(min, max, value?)` 把值循环包进区间（无限滚动）；`wrapYoyo(min, max, value?)` 在区间内往返包值。

## 技能使用方法

1. 直接调用：`gsap.utils.clamp(0, 100, 150)` 得 100。
2. 省略值拿函数：同一配置多次用时，先取函数再反复调用。
3. 区间换算：滚动位置或进度用 `mapRange`/`normalize` 转动画范围。
4. 随机与吸附：`random` 取随机值，`snap` 做网格或步进对齐。
5. 集合处理：`toArray` 转真数组，`selector` 限定组件作用域，`pipe` 串联变换。
6. 循环值用 `wrap`/`wrapYoyo`：无限滚动或区间内往返。

### 使用流程图

![GSAP 工具函数技能 使用流程图](/blog/images/posts/skill-gsap-utils/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **最佳实践**：同一范围/配置多次用时，省略值参数取复用函数；网格对齐或步进值用 `snap`；需要真数组时用 `toArray`；组件里用 `gsap.utils.selector(scope)` 限定选择器作用域。
- **禁做事项**：不要以为 `mapRange`/`normalize` 能处理单位，它们只处理数字，单位用 `getUnit`/`unitize`；不依赖未文档化的行为，只用文档给出的 API。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![GSAP 工具函数技能 全流程总结图](/blog/images/posts/skill-gsap-utils/summary.svg)
