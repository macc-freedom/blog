---
title: "Blender 服装制作技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-clothing"]
categories: ["技能收录"]
summary: "游戏服装制作：从身体取形、蒙皮权重传递、布料垂坠到穿模检查。"
cover:
  image: "images/posts/skill-blender-clothing/cover.svg"
  alt: "Blender 服装制作技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 服装制作技能（v1.2.0，MIT）是 Blender 5.3 的游戏服装技能，执行模型在 blender-core，绑定与权重在 blender-character-rigging，经典布料设置在 blender-simulation，Roblox 分层服装笼子在 blender-export-pipelines。它覆盖从身体区域取形（宽松偏移、厚度）、蒙皮权重传递、隐藏被盖住的身体面、布料模拟垂坠出褶皱、身体变形形态键、分层服装、姿态相关的穿模检查、模拟转游戏网格清理。

## 技能目的

做出合身、不穿模、能随身体变形与换装的游戏服装。

## 技能作用

- **garment.py 一站式**：--group 按身体顶点组或 --zmin/--zmax 按世界高度带取形；--offset 推宽松量（贴身棉 5–10mm、夹克 10–20mm、盔甲 15–30mm）；--thickness 经 Solidify 加厚度；--hide-body 隐藏被盖住的身体面；--drape 做布料垂坠；--morphs 生成身体形态键对应的服装形态键；--check 做穿模检查。
- **专业流程**：取形（贴身从身体提取，宽松用布料模拟缝合）→ 游戏网格（重拓扑成均匀四边形，关节处 3 个循环，褶皱烘进法线）→ 蒙皮（从身体复制权重，限 4 影响并归一化）→ 隐藏被盖部分 → 运动中验证。
- **穿模检查**：沿每条身体顶点法线投射，服装在内侧先命中或距离 < 0.5mm 即穿模；报告 covered_verts、poke_verts 与 poke_max_m；文件给出的实测：身体形态 30% 时无对应服装形态键会穿模 346 个顶点，有对应键为 0。
- **分层服装**：由内到外内衣 → 衬衫 → 马甲 → 夹克 → 盔甲，每层都从身体复制权重，保持同步运动；Roblox 分层服装需 InnerCage 与 OuterCage。

## 技能使用方法

1. 取形：garment.py --body Body --group Torso --name Shirt --hide-body，或按 --zmin/--zmax 取裤子等；--offset 给宽松量，--thickness 给厚度。
2. 宽松服装加垂坠：--drape 40（30–60 帧），在休息姿态下模拟，顶部 8% 固定，身体 3mm 碰撞，沉降后应用。
3. 蒙皮：权重从身体按名 Data Transfer 复制，限 --max-influences、归一化并清理；宽松部位只做平滑混合，必要时加额外骨骼。
4. 隐藏被盖身体面：--hide-body 生成 Hidden_<name> 顶点组与反向 Mask 修改器；导出时在身体副本上删掉这些面。
5. 加身体变形形态键：--morphs 为每个身体形态键生成同名服装形态键，经 Surface Deform 在休息姿态绑定后烘成形态键。
6. 运动中验证：先摆压力姿态，再 garment.py --check Shirt --body Body 检查穿模；最后跑 blender-asset-qa 并对照游戏优化预算看三角数。

### 使用流程图

![Blender 服装制作技能 使用流程图](/blog/images/posts/skill-blender-clothing/steps.svg)

## 技能成果展示

技能文件给出了一项可量化的实测数据（身体形态 30% 时，无对应服装形态键穿模 346 个顶点，有对应键为 0），除此之外没有给出其他实测数据或截图，因此不编造数字；验收方式如下：

- **穿模检查**：在每个压力姿态下 --check 通过，poke_verts 为 0。
- **服装跑 blender-asset-qa**：检查与身体的 z-fighting、悬空件、法线，三角数符合预算。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 服装制作技能 全流程总结图](/blog/images/posts/skill-blender-clothing/summary.svg)

