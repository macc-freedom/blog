---
title: "Blender 资产质检技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-asset-qa"]
categories: ["技能收录"]
summary: "任何模型交付前的必过质检关：自动检查加多角度审片，问题修完才放行。"
cover:
  image: "images/posts/skill-blender-asset-qa/cover.svg"
  alt: "Blender 资产质检技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 资产质检技能（v1.2.0，MIT）是强制质检关技能，任何在 Blender 里新建或编辑过的网格/资产在交付前都要过它。它检测 z-fighting、悬空/脱离部件、翻转或不一致法线、非流形/开放几何、退化面、重复顶点、n-gon、未应用缩放、UV 问题、蒙皮权重问题、材质/贴图错误，并渲染多角度审片。

## 技能目的

绝不默认生成或编辑过的网格就是正确的——先拿数字检查，再用眼睛看。

## 技能作用

- **自动检查**：scripts/qa_check.py -- --objects Body Head Hat --profile game；配置有 game（默认）、render（宽松）、print（要求水密）、roblox（每网格 2 万三角、水密、无 n-gon、≤ 4 影响）。
- **逐项修复表**：z-fighting、back_to_back、floating、enclosed、inside_out_islands、法线不一致、非流形/线边、边界边、退化面、重复顶点、n-gon、未应用/负缩放、UV 为 0/零面积/重叠、权重缺失或超 4 影响、ground_z ≠ 0、空材质槽、贴图色彩空间错、贴图缺失、未用槽位等，每项都给成因与修法。
- **可视检查**：实时用 MCP look 的 angles 模式，material/solid 与 wireframe 各看一次，xray 看内部；无头用 review_shots.py 渲染随机着色与线框审片。
- **手工检查项**：轮廓与比例、硬边平滑、穿插、隐藏几何浪费三角、极限姿态变形、材质是否分对。
- **可调参数**：--eps（z-fight 距离，默认 1mm）、--tol（接触容差）、--no-modifiers（检查基础网格）、--max-tris（30 万以上跳过 z-fight 与悬空检查）。

## 技能使用方法

1. 自动检查：把一个资产的对象一起传给 qa_check.py，选好 profile（game/render/print/roblox）。
2. 修掉每一个 errors 条目再重跑，直到 "pass": true；每个 warning 要么修掉，要么明确接受并向用户报告理由。
3. 可视检查：实时用 MCP look 看多角度（材质/实体与线框各一次，xray 看内部）；无头用 review_shots.py 渲染审片并打开 PNG。
4. 补手工检查：轮廓比例、平滑伪影、穿插、隐藏几何、极限姿态变形、材质分配是否符合预期。
5. 报告：每对象三角数、修掉的问题、剩余已接受的 warning。

### 使用流程图

![Blender 资产质检技能 使用流程图](/blog/images/posts/skill-blender-asset-qa/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收标准，不编造数字：

- **自动检查 "pass": true**：每个 warning 有修复或明确接受的理由。
- **可视检查**：覆盖材质/实体、线框与 xray 三种视角。
- **报告**：三角数、修复项与剩余 warning。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 资产质检技能 全流程总结图](/blog/images/posts/skill-blender-asset-qa/summary.svg)

