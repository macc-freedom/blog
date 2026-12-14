---
title: "Reanimate 动画复刻技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "reanimate"]
categories: ["技能收录"]
summary: "把参考网站、录屏或动图逐帧复刻进自己的代码库，再逐帧比对验证，直到时间、缓动、顺序与布局都对上。"
cover:
  image: "images/posts/skill-reanimate/cover.svg"
  alt: "Reanimate 动画复刻技能 封面图"
  caption: "标题图"
---

## 技能总结

Reanimate 是动画复刻技能：把用户指的东西按参考的样子重建、让它按参考的样子动，用逐帧对比证明，再一直迭代直到对比通过。交付物是用户项目里的代码加证据（数字与并排对照表），不是“看起来差不多”。覆盖 canvas、WebGL、WebGPU 与 three.js / 3D 场景（着色器、粒子、地球、glTF 模型），也覆盖 CSS 与 JS 动效。参考可以是线上网站 URL、录屏、mp4 / mov / webm、gif、Lottie 文件或原型导出。

## 技能目的

让“照着这个做”变成可验证的工程：先定保真级别，再逐帧复刻、逐帧比对，直到证据通过。

## 技能作用

- **三档保真度**：motion-faithful（默认：触发、顺序、错峰、每步时间 ±80ms、缓动族、运动方向与相对距离、布局比例一致；文案、颜色、字体、图片、品牌可不同）、pixel-faithful（以上全部加字体、尺寸、颜色、间距、圆角、阴影、素材，平均帧差异 ≤2%）、mixed（克隆部分按上述某档，新增部分只验证不破坏克隆动效）。
- **抓取参考**：网站用 `capture.ts`（video.webm、frames/、inspect.json、track.json）；视频或动图用 `frames.ts`；Canvas / WebGL / WebGPU 加 `--clock virtual --gl --assets` 拿着色器源码、uniform、场景图与 gl-track.json；Lottie / Rive / 原型导出文件本身就是规格，直接读。
- **写动效规格**：`spec.md` 每元素每属性一行（触发、开始时间、时长、延迟或错峰、从→到、缓动、备注）；数字优先取 inspect.json 的动画与关键帧，其次 easing.ts 算 track.json，再次读帧。
- **验证修复循环**：同一命令抓克隆（只换 --url 与 --out），`compare.ts` 比帧、`sheet.ts` 出对照表、`easing.ts` 比缓动；canvas 再加 `gl.ts compare`；每轮改证据指向的最小改动，重新抓取、重新比较；预期 2–5 轮；5 轮后仍失败就停下并报告数字与原因，不悄悄降阈值、不删行。
- **报告**：最终消息自成一体——保真级别与克隆内容、代码位置与触发方式、最后一轮对照表、最终对照表路径、每项残差偏差的数字与原因。
- **工作区**：全部在用户项目内的 `.reanimate/<name>/`（除非用户要求提交证据，否则加入 .gitignore）；每轮产物都保留。

## 技能使用方法

1. 定范围：在 spec.md 顶部写清目标、目的地与保真度三行。
2. 装环境：bash scripts/setup.sh 装 Playwright 与 ffmpeg，脚本一律用 Bun 运行。
3. 抓参考：按来源类型抓取，建好标注对照表并逐张看。
4. 写动效规格：每元素每属性一行，数字优先取 inspect.json。
5. 按规格实现：用项目已有技术栈与动画库，不引入新库；给克隆留出可同法抓取的入口。
6. 验证修复循环：同命令抓克隆、比帧、比缓动，直到每行通过；5 轮不过就停下报告。

### 使用流程图

![Reanimate 动画复刻技能 使用流程图](/blog/images/posts/skill-reanimate/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **motion-faithful**：每步时间误差 ±80ms，触发、顺序、错峰、缓动族、运动方向与相对距离、布局比例一致。
- **pixel-faithful**：以上全部加字体、尺寸、颜色、间距、圆角、阴影、素材，平均帧差异 ≤2%。
- **验证循环**：预期 2–5 轮；5 轮后仍失败停下报告数字与原因，不降阈值、不删行。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Reanimate 动画复刻技能 全流程总结图](/blog/images/posts/skill-reanimate/summary.svg)
