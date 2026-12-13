---
title: "Blender 贴图绘制技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-texturing"]
categories: ["技能收录"]
summary: "贴图绘制：智能材质分层（磨损、锈蚀、污垢、灰尘）、贴花与 trim sheet。"
cover:
  image: "images/posts/skill-blender-texturing/cover.svg"
  alt: "Blender 贴图绘制技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 贴图绘制技能（v1.2.0，MIT）是 Blender 5.3 的贴图绘制技能，执行模型在 blender-core，材质接线与实测值在 blender-pbr-materials，烘焙在 blender-texture-baking。本技能写的是“表面故事”：漆在哪里掉、脏在哪里积、印了什么。它覆盖智能材质层（边缘磨损、腔体污垢、灰尘、锈蚀、粗糙度打散）、无 z-fighting 的贴花与贴纸放置、trim sheet、平铺加顶点色混合、贴图绘制、把外观烘成游戏贴图集。

## 技能目的

让材质不止接线正确，还有使用痕迹与故事，而不是干净得假。

## 技能作用

- **一键**：smart_material.py --objects Crate --wear 0.5 --grime 0.4 --dust 0.3；锈铁 --rust 0.6 --under-color 0.3 0.29 0.28；传曲率/AO 贴图用 --curvature-map/--ao-map；decal.py --target Wall --at 0 -0.1 1.5 --image //decals/hazard.png --size 0.4 放贴花；--remove 精确还原。
- **专业分层**：干净基底（正确反照率/粗糙度）起步，由内到外叠 base → 边缘磨损 → 锈蚀 → 污垢 → 灰尘；每层有物理成因：边缘磨损（凸曲率加碎屑噪波，露底层：裸金属、底漆、原木）、锈蚀（腔体与磨损边加斑点噪波，橙棕、金属 0、粗糙约 0.85）、污垢（凹曲率加 1−AO，脏积在擦不到处，暗、更粗糙、非金属）、灰尘（世界朝上法线乘片状噪波，自上沉降，浅色、粗糙约 0.9）、打散（粗糙度细噪波 ±25%，最便宜的真实感提升，绝不交付平坦粗糙度）；纯曲率显程序化且均匀，务必乘噪波使磨损轻重不一；少即是多：磨损 0.2–0.4 显“用过”，0.7+ 显“废弃”。
- **smart_material.py**：在每个 Principled BSDF 前插一个 TX_Layers 组（基色、粗糙度、金属度），记录原始值，--remove 精确恢复链接与数值；重跑就地更新数值；各层量留在组节点输入上，可在那里调；曲率实时且便携（Cycles 与 EEVEE 通用，不烘焙）：TX_Curvature 点属性为 --edge-width（米，默认 0.02）内邻点平均高程，与密度无关，带宽约边宽，宽度约倒角宽（道具 1–3cm、建筑 5–10cm），成本约每 3 万顶点 1.5 秒；需中模密度（倒角/支撑），中位边长 > 4 倍边宽时结果带 note，磨损会糊满面；低模游戏网格从高模烘曲率/AO 后传 --curvature-map/--ao-map（按 Non-Color 加载，经 --uv 读取）；噪波在对象空间（--scale 为米级特征尺寸），遮罩随资产移动；颜色 sRGB 0–1，默认漆下钢（0.56, 0.57, 0.58，金属 1，粗糙 0.35），漆下木用 --under-color 0.45 0.32 0.2 --under-metallic 0 --under-roughness 0.7。
- **进游戏引擎**：引擎不跑 Blender 节点树；把结果烘成贴图集（bake_maps.py --low SM_Crate --maps basecolor roughness metallic normal --pack-orm，自烘焙，无 --high），再 build_pbr_material.py --textures 并导出；用 blender-asset-qa 与打光 look 检查。
- **贴花 decal.py**：在距 --at 最近的表面点放细分平面，按法线定向、按 --rotation 旋转；Shrinkwrap（投影，表面之上）保持 --offset（2mm）离面；已父级、无阴影、Dithered alpha、高度跟图像长宽比；按 blender-asset-qa 的方式逐三角测间隙，--subdiv 翻倍（到 128）直到平三角不再越过凸折痕下陷；结果报告 gap_min_m/gap_max_m；贴花绝不放 0 偏移，那是必定的 z-fighting；游戏里网格贴花每个一个 draw call 且需 alpha 排序，共图集的贴花合并成一个网格，动态的用引擎投影器（UE Decal Actor、Unity URP Decal Projector、Godot Decal），或烘进基色贴图。
- **Trim sheet、平铺与顶点色混合、手绘/贴图绘制（5.2 笔刷资产）与无头像素写入**：references/trims-tiling-painting.md。

## 技能使用方法

1. 先有干净基底：正确反照率/粗糙度（blender-pbr-materials），再叠层。
2. 智能材质：smart_material.py --objects Crate --wear 0.5 --grime 0.4 --dust 0.3；锈铁加 --rust 0.6 与 --under-color；低模传 --curvature-map/--ao-map。
3. 按层调量：磨损 0.2–0.4 显“用过”，0.7+ 显“废弃”；粗糙度打散 ±25%；曲率宽度约倒角宽。
4. 放贴花：decal.py --target Wall --at 0 -0.1 1.5 --image //decals/hazard.png --size 0.4；偏移 2mm，绝不放 0 偏移。
5. 需要 trim sheet、平铺混合或手绘时，读 references/trims-tiling-painting.md。
6. 进引擎：自烘焙成贴图集（bake_maps.py --maps basecolor roughness metallic normal --pack-orm），再 build_pbr_material.py 接线并导出；用 blender-asset-qa 与打光 look 检查。

### 使用流程图

![Blender 贴图绘制技能 使用流程图](/blog/images/posts/skill-blender-texturing/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **贴花报告 gap_min_m/gap_max_m**：偏移 2mm，绝不为 0。
- **烘焙后用 blender-asset-qa 与打光 look 检查**。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 贴图绘制技能 全流程总结图](/blog/images/posts/skill-blender-texturing/summary.svg)

