---
title: "Blender 游戏优化技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-game-optimization"]
categories: ["技能收录"]
summary: "实时引擎减负：分平台预算、LOD 链、减面、合批与碰撞代理。"
cover:
  image: "images/posts/skill-blender-game-optimization/cover.svg"
  alt: "Blender 游戏优化技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 游戏优化技能（v1.2.0，MIT）是 Blender 5.3 的游戏优化技能，执行模型在 blender-core，优化后务必重跑 blender-asset-qa。它覆盖分平台三角/材质/贴图/骨骼预算（移动、Roblox、Web、VR、主机、PC）、LOD 链、减面模式、网格清理、draw call 缩减（材质合并、图集、trim sheet）、实例化、顶点分裂成本、碰撞代理、贴图显存。

## 技能目的

让资产在目标平台的预算内跑起来，而不是只在 Blender 里好看。

## 技能作用

- **六步流程**：测量（mesh_stats.py 按 mobile/roblox/web/vr/console/pc 预算出报告）→ 清理（make_lods.py --cleanup）→ 按顺序减面（隐藏面 → 多余循环边 → 过密圆柱 → Decimate → 烘焙到法线）→ 合并材质到 1–2 个 → 做 LOD（50/25/12.5%）→ 重测、质检、导出。
- **预算表（2026 年指导值）**：移动端英雄角色 5–15k 三角；Roblox 身体 ≤ 10,742；Web 10–30k；Quest 10–40k；主机/PC 50–150k；UE5 Nanite 静态网格数百万三角亦可；整场景限制比单个资产更重要。
- **减面模式表**：COLLAPSE（有机/扫描/LOD）、UNSUBDIV（细分过的网格）、DISSOLVE（硬表面/CAD，按角度溶边）。
- **隐藏成本**：GPU 顶点数 = 唯一（位置、法线、UV、颜色）组合数；每个 UV 接缝与硬边都会复制顶点，引擎顶点数常为 Blender 的 1.5–3 倍。
- **LOD 规则**：每级三角减半；切换点约屏幕尺寸 0.5/0.25/0.125；LOD 保持相同材质、轴心与包围盒；骨骼 LOD 在 LOD2+ 去手指/面部骨骼；Roblox 不用手工 LOD。
- **Draw call 与合批**：共享材质且总一起出现的静态网格合并；重复对象用关联复制或集合实例；图集/trim sheet 共用贴图；贴图显存上限：1k 约 5.3MB、2k 约 21MB、4k 约 85MB（未压缩 RGBA8 加 mips）。
- **碰撞与绑定成本**：碰撞用 ≤ 32–255 顶点的盒/凸包；每顶点限 4 影响；导出去掉非变形骨骼；约束与驱动烘成关键帧。

## 技能使用方法

1. 测量：mesh_stats.py --objects ... --budget mobile|roblox|web|vr|console|pc，看三角、预估 draw call、材质、贴图显存、骨骼与超预算项。
2. 清理：make_lods.py --cleanup（0.1mm 合并、溶退化面、删松散几何）；删隐藏面（背对背与被盖住的面）。
3. 按顺序减面：隐藏/内部几何 → 平坦区多余循环边（Limited Dissolve 1–5°）→ 过密圆柱 → Decimate → 细节烘到法线贴图。
4. 合并材质到 1–2 个（图集/trim sheet/共享平铺材质）；每网格每个材质槽约一个 draw call。
5. 做 LOD：make_lods.py --objects SM_X --rename 生成 _LOD1.._LOD3（50/25/12.5%）；硬表面用 --mode planar，细分过的用 --mode unsubdiv；每级看轮廓。
6. 重测、质检、导出：重跑 mesh_stats，再跑 blender-asset-qa，再按 blender-export-pipelines 导出。

### 使用流程图

![Blender 游戏优化技能 使用流程图](/blog/images/posts/skill-blender-game-optimization/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **测量报告**：三角、draw call、材质、显存、骨骼均在目标平台预算内。
- **每级 LOD 轮廓**：用 look/review_shots 检查通过。
- **优化后重跑 blender-asset-qa**。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 游戏优化技能 全流程总结图](/blog/images/posts/skill-blender-game-optimization/summary.svg)

