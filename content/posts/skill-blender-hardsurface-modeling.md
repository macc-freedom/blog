---
title: "Blender 硬表面建模技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-hardsurface-modeling"]
categories: ["技能收录"]
summary: "硬表面与道具建模：方块到细节的三段流程与非破坏修改器栈。"
cover:
  image: "images/posts/skill-blender-hardsurface-modeling/cover.svg"
  alt: "Blender 硬表面建模技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 硬表面建模技能（v1.2.0，MIT）是 Blender 5.3 的硬表面与道具建模技能，执行模型在 blender-core，每次建模后跑 blender-asset-qa。它覆盖方块到细节流程、非破坏修改器栈（镜像、布尔 Exact/Manifold、倒角、加权法线、按角度平滑）、中模 vs 细分 vs 高转低流程、着色/自定义法线、圆柱段数预算、Python 边属性。

## 技能目的

做出轮廓准、倒角干净、法线正确、能直接进游戏或烘焙的硬表面资产。

## 技能作用

- **三种流程对照**：中模（倒角加权法线，不烘焙，现代游戏与近景道具，直接出游戏网格）、高转低（高模布尔加倒角或细分，低模烘焙，英雄资产）、细分（支撑循环/折痕加 Subsurf，渲染与产品可视化）。
- **六步流程**：方块（真实尺寸定轮廓比例）→ 应用缩放 → 主 → 次 → 细三级形体（布尔切面板、倒角，小细节进法线/贴花或高模浮件）→ 现在给基础网格展 UV → 建修改器栈（apply_stack.py --preset midpoly，顺序镜像 → 布尔 → 倒角 → 加权法线 → 导出时三角化）→ 着色检查（平滑着色加权法线，平坦面无渐变）→ 质检后只在导出副本上应用栈。
- **修改器栈规则**：布尔（切割器放 Cutters 集合，线框显示、不渲染；求解器 EXACT 稳健默认、MANIFOLD 更快但要求闭合流形、FLOAT 旧版快但共面脆弱）；倒角（按角度 30° 或权重，限重叠、硬化法线、斜接外角圆弧，宽度约零件尺寸 0.5–2%）；加权法线在倒角后（FACE_AREA 模式、保留锐边、权重 50）；按角度平滑（4.1+ 替代自动平滑）。
- **拓扑规则**：n-gon 只用于平坦不变形面；极点（5 条边以上）放平坦区；圆柱段数按屏幕尺寸：小 6–8、中 12–16、大 24–32、英雄/特写 48+，用 4 或 8 的倍数；面板线用内插挤入或高模布尔槽再烘焙。
- **Python 边属性**：bevel_weight_edge、crease_edge、sharp_edge 三个属性名（4.0+），接缝仍是边属性；按角度（> 30°）在 bmesh 里选锐边。

## 技能使用方法

1. 选流程：中模、高转低或细分，按用途（游戏近景、英雄资产、渲染）定。
2. 方块：用基本体按真实尺寸（ob.dimensions）定轮廓与比例，先对参考图确认。
3. 应用缩放（transform_apply(scale=True)），再做主 → 次 → 细三级形体；布尔切面板与切口，倒角；小细节进法线/贴花或高模浮件。
4. 现在给基础网格展 UV（中模）：倒角/布尔修改器会传递 UV，但倒角后没有边够锐可自动分缝；再用 apply_stack.py --preset midpoly 建栈（镜像 → 布尔 → 倒角 → 加权法线）。
5. 着色检查：平滑着色加加权法线（保留锐边），平坦面无渐变；用 matcap 或 look 的 solid 着色看。
6. 质检：跑 blender-asset-qa；只在导出副本上应用修改器栈（--apply），保留可编辑源文件。

### 使用流程图

![Blender 硬表面建模技能 使用流程图](/blog/images/posts/skill-blender-hardsurface-modeling/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **着色检查**：平滑面无渐变，平坦面干净。
- **质检**：blender-asset-qa 通过。
- **导出副本应用栈**：源文件保持可编辑。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 硬表面建模技能 全流程总结图](/blog/images/posts/skill-blender-hardsurface-modeling/summary.svg)

