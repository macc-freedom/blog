---
title: "Blender 毛发造型技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-hair-grooming"]
categories: ["技能收录"]
summary: "毛发与皮毛：引导线加插值子代、内置发束资产、游戏发片与发束导出。"
cover:
  image: "images/posts/skill-blender-hair-grooming/cover.svg"
  alt: "Blender 毛发造型技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 毛发造型技能（v1.2.0，MIT）是 Blender 5.3 的毛发与皮毛技能，执行模型在 blender-core，毛发物理细节在 blender-simulation，外观在 blender-lighting-lookdev。它覆盖表面上的毛发曲线、引导线加插值子代（内置毛发节点资产：成簇、卷曲、噪波、下垂）、密度遮罩、Principled Hair BSDF（黑色素）、Curves Sculpt 梳理、5.2 节点毛发动力学、带渲染发束图集的游戏发片、Alembic/USD 发束导出。

## 技能目的

做出形状可控、渲染真实、游戏里也能用的头发与皮毛。

## 技能作用

- **专业流程五步**：表面先行（头皮网格带 UV 与密度顶点组）→ 引导线到子代（数百到数千引导线定形，数千插值子代给体积，只打理引导线）→ 分层塑形（长度、成簇、卷曲/波浪、毛躁/噪波、发梢轮廓，各为可开关的修改器）→ 手工梳理（Curves Sculpt 笔刷）→ 在最终灯光下做外观（毛发主要靠高光与深度读形）。
- **groom.py**：跑 5.2 的 Add Empty Hair，父级到表面，设 surface 与 surface_uv_map，加 Capture Rest Geometry 与 Hair Dynamics 修改器，再叠内置资产：生成 → 插值 → 成簇 → 卷曲 → 位移加收缩包裹（下垂）→ 噪波 → 设发束轮廓；成簇/卷曲引导距离 = 长度的 10%。
- **数值表**：人头皮约 10–15 万根发、约 200/cm²；CG 渲染 3–15 万股、300–3000 引导线；发丝半径真实 0.03–0.05mm；黑色素黑 1.0、深棕 0.8、棕 0.65、浅棕 0.45、金 0.25、铂金 0.1；粗糙度 0.25–0.35（亮）到 0.5（干）；皮毛长 1–5cm、密度 20 万–200 万/m²。
- **游戏发片**：--cards 按最远点采样挑发束建带状片，UV v 从发根 0 到发梢 1，每发片一列图集；渲染图集含 T_<name>_BC、T_<name>_RootTip 与 T_<name>_ID；预算英雄 2–6 万三角、NPC 5 千–1.5 万。
- **导出**：股状毛发用 Alembic 或 USD（export_curves=True）导出到 UE Groom/Houdini；文件给出的实测：246/246 条曲线往返。

## 技能使用方法

1. 准备表面：头皮网格带 UV，画好毛发生长的顶点组做密度遮罩（柔和边缘给自然发际线）。
2. 生成发束：groom.py --surface Head --mask Scalp --length 0.15 --children 150000 --clump 0.5；胡须、皮毛换对应参数。
3. 分层塑形：长度 → 成簇 → 卷曲/波浪 → 毛躁/噪波 → 发梢轮廓，各为可开关的修改器；成簇/卷曲引导距离为长度的 10%。
4. 手工梳理：英雄发型用 Curves Sculpt 笔刷（Comb、Add、Puff、Pinch、Grow/Shrink、Smooth、Slide、Density、Delete、Pull Tips）手工梳。
5. 外观与材质：Principled Hair BSDF 按黑色素表设颜色，粗糙度 0.25–0.35（亮）到 0.5（干）；在最终灯光下检查高光与深度。
6. 游戏发片或导出：--cards Hair --card-count 150 --atlas-res 2048 生成发片与图集；股状导出用 Alembic/USD，目标只要引导线先烘焙修改器栈。

### 使用流程图

![Blender 毛发造型技能 使用流程图](/blog/images/posts/skill-blender-hair-grooming/steps.svg)

## 技能成果展示

技能文件给出了一项可量化的实测数据（Alembic/USD 导出往返 246/246 条曲线），除此之外没有给出其他实测数据或截图，因此不编造数字；验收方式如下：

- **groom.py 报告**：曲线数、平均长度、根部到表面的最大间隙（必须约 0）与修改器栈。
- **发片**：从各角度检查，弯成 S/C 形而非平板；预算英雄 2–6 万三角、NPC 5 千–1.5 万。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 毛发造型技能 全流程总结图](/blog/images/posts/skill-blender-hair-grooming/summary.svg)

