---
title: "Blender 场景搭建技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-scene-setup"]
categories: ["技能收录"]
summary: "场景搭建与卫生：单位与真实尺寸、集合布局、命名规范与资产库。"
cover:
  image: "images/posts/skill-blender-scene-setup/cover.svg"
  alt: "Blender 场景搭建技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 场景搭建技能（v1.2.0，MIT）是 Blender 5.3 的场景搭建与卫生技能，执行模型与验证步骤在 blender-core。它覆盖单位与真实尺寸、集合布局、命名规范（SM_/SK_/T_/M_）、原点、链接 vs 追加、库覆盖、资产库与目录、集合导出器、孤儿/路径清理。

## 技能目的

让项目从一开始就干净、有序、可交接、可导出。

## 技能作用

- **七步流程**：跑 scene_audit.py（只在自有文件上加 --fix purge scale paths）→ 设单位（公制、单位缩放 1.0、长度米，Unreal/Roblox 也保持 1.0，导出器处理换算）→ 建集合布局 → 按规范命名 → 设原点（道具底面中心、角色世界原点双脚之间、门/铰链在轴心）→ 应用旋转与缩放 → 重跑审计，issues 为空或剩余项均有意且有说明才算完成。
- **集合布局**：每资产一个 .blend 或每资产一个集合，下分 _high（雕刻/细分源，排除导出）、_low（游戏网格 SM_ 加 LOD）、_bake（笼子与烘焙辅助）、_collision（UCX_/Godot -col）、_ref（参考图/方块，隐藏渲染）。
- **集合导出器（4.2+）**：每集合定义一次导出，bpy.ops.wm.collection_export_all() 一键重导出全部；5.3 的 glTF 导出器用 collection_center_mode 设原点；集合还有一个导入器（仅 USD）。
- **命名规范表**：静态网格 SM_<Name>[_LOD#]、骨骼网格/绑定 SK_<Name>/RIG_<Name>、材质 M_<Name>/实例 MI_<Name>、贴图 T_<Name>_<后缀>（_BC/_N/_ORM/_E/_M）、碰撞 UE UCX_<Mesh>_##、Godot 后缀 -col/-colonly/-convcolonly、骨骼/左右 .L/.R、动作 <Rig>_<Clip>；只用 ASCII、无空格、PascalCase 或 snake_case 全项目一致。
- **真实尺寸参考（米）**：门 2.0–2.1×0.9、天花板 2.4–2.7、桌 0.75、椅面 0.45、台面 0.9、台阶 0.18/0.28、成人 1.7–1.8（眼 1.6）、车 4.5×1.8×1.5；Roblox 1 stud 约 0.28m，默认角色约 5 studs 高；错尺寸会坏物理、灯光衰减、景深与纹素密度。
- **链接、追加与覆盖**：追加（本地副本，一次性复用）；链接（只读、随源更新，管线用），要编辑加库覆盖；库路径保持相对（//），检查 bpy.data.libraries 的断链。
- **资产库**：标记 ob.asset_mark() 并生成预览，元数据进 ob.asset_data；目录在库根的 blender_assets.cats.txt；注册库用 prefs.filepaths.asset_libraries.new；5.2+ 支持远程库；导入方式 LINK/APPEND/APPEND_REUSE（默认）。
- **卫生规则**：交付前清孤儿（orphans_purge）；图像路径相对或打包单文件交付；绝不交付带未应用逐对象缩放的多用户网格数据；辅助物 hide_render=True 且排除出导出集合；交付文件每文件一个活动场景。

## 技能使用方法

1. 审计：跑 scene_audit.py，看单位、未应用/负缩放、默认名、场景根对象、缺失图像、孤儿与远原点；只在自有文件上加 --fix。
2. 设单位：公制、单位缩放 1.0、长度米。
3. 建集合布局：每资产一个集合，下分 _high/_low/_bake/_collision/_ref；每对象必进命名集合，绝不留在场景根。
4. 按规范命名：SM_/SK_/T_/M_ 前缀，ASCII、无空格；每次复制或合并后重命名，不留 .001 后缀。
5. 设原点并应用变换：道具底面中心、角色世界原点双脚之间、门在铰链；网格应用旋转与缩放。
6. 重跑审计：issues 为空或剩余项有意且有说明；交付前清孤儿、图像路径相对或打包、辅助物排除出导出集合。

### 使用流程图

![Blender 场景搭建技能 使用流程图](/blog/images/posts/skill-blender-scene-setup/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **审计**：重跑 scene_audit.py，issues 为空或剩余项有意且有说明。
- **每对象在命名集合里**，无 .001 后缀；原点按规则设置。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 场景搭建技能 全流程总结图](/blog/images/posts/skill-blender-scene-setup/summary.svg)

