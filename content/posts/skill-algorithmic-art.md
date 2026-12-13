---
title: "Algorithmic Art 算法艺术技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "algorithmic-art"]
categories: ["技能收录"]
summary: "先写算法哲学宣言，再用 p5.js 表达：种子随机、参数可调，每次运行独一无二。"
cover:
  image: "images/posts/skill-algorithmic-art/cover.svg"
  alt: "Algorithmic Art 算法艺术技能 封面图"
  caption: "标题图"
---

## 技能总结

Algorithmic Art 是一套用 p5.js 做算法艺术的技能，分两步：先创建算法哲学（.md 文件），再用代码表达它（.html 交互查看器 + 内联 .js 生成算法）。核心理念是“过程重于产品”：美存在于算法的执行过程里，每次运行都是独特的；作品是 90% 算法生成、10% 必要参数。哲学要反复强调工艺——最终算法要看起来像经过无数次打磨、出自计算美学顶级大师之手。

## 技能目的

做出活的生成艺术，而不是带随机性的静态图片：用计算过程、涌现行为与数学之美表达一个算法世界观。

## 技能作用

- **算法哲学创作**：给运动起 1–2 个词的名字（如 Organic Turbulence、Quantum Harmonics、Emergent Stillness），写 4–6 段宣言，讲清它如何通过计算过程、噪声函数、粒子行为、时间演化与参数变化来表达；每种算法侧面只讲一次，留出创造空间给下一步的解释。
- **哲学示例**：Organic Turbulence（多层 Perlin 噪声流场中的粒子轨迹）、Quantum Harmonics（相位干涉产生明暗节点）、Recursive Whispers（黄金比例约束的递归分支）、Field Dynamics（不可见力场的轨迹证据）、Stochastic Crystallization（随机点经松弛算法结晶成 Voronoi 镶嵌）。
- **概念种子**：在实现前，从原始请求里提炼一条 subtle 的概念线索，把它织进算法的参数与行为里——懂的人能会心一笑，不懂的人也觉得美；绝不直白宣告。
- **p5.js 实现**：先读 `templates/viewer.html` 并以它为字面起点（固定部分：布局结构、Anthropic 品牌、种子区、操作区；可变部分：算法、参数对象、参数控件、颜色区）；种子随机（Art Blocks 模式，`randomSeed` 与 `noiseSeed` 都用同一种子，相同种子永远产出相同结果）；画布标准结构 `setup()` / `draw()`，示例为 1200×1200。
- **交互 artifact**：单文件自包含 HTML（p5.js 走 CDN，其余全部内联），含种子导航（显示、上一/下一/随机/跳转、生成 100 个变体）、参数滑杆、颜色选择器（可选）、重新生成/重置/下载 PNG 按钮；在 claude.ai 里直接运行，或存成文件用浏览器打开。
- **配套资源**：`templates/viewer.html`（必读起点）、`templates/generator_template.js`（p5.js 最佳实践参考，不当作模式菜单）。

## 技能使用方法

1. 先写算法哲学：1–2 词命名运动，4–6 段写计算美学宣言。
2. 提炼概念种子：从原请求找 subtle 的概念线索织入参数。
3. 先读 viewer 模板：以 templates/viewer.html 为字面起点。
4. 写 p5.js 算法：种子随机、参数结构，90% 生成、10% 参数。
5. 建交互看板：种子导航、参数滑杆、颜色、重生成与下载。
6. 出哲学与单文件：哲学 .md 与自包含 HTML 一起交付。

### 使用流程图

![Algorithmic Art 算法艺术技能 使用流程图](/blog/images/posts/skill-algorithmic-art/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **复现验收**：相同种子永远产出相同输出；种子导航（上一/下一/随机/跳转）与重新生成、重置、下载 PNG 按钮必须可用。
- **结构验收**：HTML 从模板的字面结构出发，固定部分原样保留，只替换算法、参数与参数控件；不从零写 HTML、不自创样式、不换系统字体与深色主题。
- **工艺验收**：算法要看起来经过无数次打磨——复杂而不嘈杂、有序而不僵硬、配色讲究、构图有层次、性能流畅。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Algorithmic Art 算法艺术技能 全流程总结图](/blog/images/posts/skill-algorithmic-art/summary.svg)
