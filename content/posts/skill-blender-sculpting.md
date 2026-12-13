---
title: "Blender 雕刻技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-sculpting"]
categories: ["技能收录"]
summary: "雕刻：基础到细节流程、体素重网格、多分辨率与雕刻到游戏的交接。"
cover:
  image: "images/posts/skill-blender-sculpting/cover.svg"
  alt: "Blender 雕刻技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 雕刻技能（v1.2.0，MIT）是 Blender 5.3 的雕刻技能，执行模型在 blender-core，交接走 blender-retopology-uv → blender-texture-baking。它覆盖基础到细节流程、体素重网格、动态拓扑、多分辨率、5.x 笔刷类型、遮罩/面组、对称，另有无头安全的程序化操作（重网格、对称、多分辨率、膨胀、噪波细节、平滑）与雕刻到游戏的交接。

## 技能目的

做出形准、层次分明、能烘焙回游戏网格的有机雕刻。

## 技能作用

- **代理能与不能**：雕刻模式算子在后台模式（-b）会崩溃（含 mesh_filter），绝不在无头进雕刻模式；无头或 MCP 用 scripts/sculpt_ops.py 做对象级操作（remesh、symmetrize、multires、inflate、detail、smooth、apply），配几何节点做程序化有机形态；有界面的实时会话可用 bpy.ops.sculpt.brush_stroke，但需 3D 视图区域覆盖且脆弱，细笔刷交给人。
- **专业流程六步**：基础网格/方块（基本体、融球、Skin 修改器或低模，真实尺寸，先对比例）→ 统一（体素重网格融合部件、密度均匀，大形变化时重复）→ 主形态（低分辨率）→ 次形态（中分辨率肌肉群、褶皱）→ 三级细节（Multires 4–6 级毛孔、划痕、织物，或做法线/置换贴图）→ 交接（导出高模或留文件内，重拓扑成 _low，展 UV，烘焙法线/AO/曲率，再贴图）。
- **笔刷表（5.x 笔刷为 Essentials 库资产）**：建体积（CLAY_STRIPS、CLAY、CLAY_THUMB、LAYER、INFLATE、BLOB）、塑形/移动（GRAB、SNAKE_HOOK、ELASTIC_DEFORM、POSE、BOUNDARY、CLOTH、NUDGE、ROTATE、THUMB）、细节/边缘（DRAW、DRAW_SHARP、CREASE、PINCH）、压平/硬表面（PLANE、MULTIPLANE_SCRAPE）、清理（SMOOTH、SIMPLIFY、DISPLACEMENT_ERASER/SMEAR）、遮罩/分组（MASK、DRAW_FACE_SETS、Expand、腔体遮罩）；5.0 笔刷工具名改为 sculpt_brush_type，5.1 笔触选项并入 stroke_method，5.2 自动遮罩移到 automasking 设置。
- **经验法则**：真实尺寸雕刻且缩放已应用；角色用对称直到最后的不对称处理；面组组织部件；密度注意（2 米角色体素 0.005 已是数百万面）；轮廓优先，平板 matcap 多角度检查后再加细节；硬表面细节用浮件/套件，烘焙时合并。
- **参考**：references/forms-and-bake-sources.md（人体比例米与头数、形态顺序、硬表面雕刻、Multires 重建/重塑、准备高模烘焙源），做角色、生物或烘焙源前先读。

## 技能使用方法

1. 基础网格：基本体、融球、Skin 修改器或低模，按真实尺寸做，先对比例与参考（对 1.75 米人体）。
2. 统一：体素重网格（2 米角色 remesh=0.02，细节再小）融合部件、密度均匀；大形变化时重复。
3. 分层做形态：低分辨率主形态（Grab、Snake Hook、Clay Strips、Inflate、Smooth），中分辨率次形态，高分辨率三级细节（Multires 4–6 级或贴图）。
4. 动态拓扑只用于概念雕刻（随笔触加细节，毁 UV 与多分辨率）；生产用体素重网格加多分辨率。
5. 多分辨率：在干净四边形基础（重拓扑后）细分雕高细节，再烘回基础级；拓扑改动后绝不继续细分。
6. 交接：导出高模或留文件内，重拓扑成 _low，展 UV，烘焙法线/AO/曲率；烘焙前对高模跑 blender-asset-qa。

### 使用流程图

![Blender 雕刻技能 使用流程图](/blog/images/posts/skill-blender-sculpting/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **轮廓优先**：平板 matcap 多角度检查通过后再加细节。
- **烘焙前对高模跑 blender-asset-qa**：无翻转件、无超烘焙范围的大自相交。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 雕刻技能 全流程总结图](/blog/images/posts/skill-blender-sculpting/summary.svg)

