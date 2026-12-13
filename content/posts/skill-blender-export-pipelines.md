---
title: "Blender 导出管线技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-export-pipelines"]
categories: ["技能收录"]
summary: "资产出 Blender 的最后一站：Roblox/Unity/Unreal/Godot/Web 的验证导出预设。"
cover:
  image: "images/posts/skill-blender-export-pipelines/cover.svg"
  alt: "Blender 导出管线技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 导出管线技能（v1.2.0，MIT）是 Blender 5.3 的导出技能，执行模型在 blender-core，导出前先跑 blender-asset-qa（预算问题再加 blender-game-optimization）。它覆盖 Roblox（FBX/glTF、笼子、R15、SurfaceAppearance）、Unity（FBX、Humanoid）、Unreal（FBX 骨骼、Nanite、UCX）、Godot/Web（GLB、meshopt/Draco、WebP）、USD；含缩放/轴向、平滑、切线、叶骨骼、片段、批量导出与导出后验证。

## 技能目的

让资产离开 Blender 后在目标引擎里尺寸、朝向、法线、动画都正确。

## 技能作用

- **一键导出**：scripts/export_asset.py --preset unreal_skeletal/unity/web/roblox/godot/gltf/usd 等 10 种预设；支持 --batch 批量与 --set key=value 覆盖导出参数；每种预设都经过往返测试，缩放正确且无 100 倍骨架缩放。
- **引擎参考**：roblox.md、unity.md、unreal.md、godot-web.md 四份参考文档，按需只读目标引擎那份。
- **通用导出前检查清单（9 条）**：缩放、轴心/原点、修改器、法线、三角化、材质（仅图像贴图 → Principled 链，命名 M_*/T_*）、骨架（仅变形骨、无叶骨骼、休息姿态即绑定姿态、每顶点 ≤ 4 权重、根在原点）、动画（每片段一个动作，命名 Rig_Clip）、命名（唯一、ASCII、无空格）。
- **格式选择表**：Unity/Unreal 骨骼用 FBX；Godot/Web/Roblox 用 glTF 2.0；影视/VFX 用 USD；打印/CAD 用 OBJ/STL；点缓存/变形模拟用 Alembic。
- **导出后验证**：脚本返回 ok、文件大小，.glb 给解析摘要；FBX/USD 重新导入空场景核对尺寸、骨架缩放（必须为 1 而非 100）与动作数；引擎内对照参考物核对比例、法线、法线贴图绿通道与根运动。
- **集合导出器**：4.2+ 的 collection.exporters 按集合存格式与设置，wm.collection_export_all() 一键重导出全部。

## 技能使用方法

1. 导出前先跑 blender-asset-qa，预算问题再跑 blender-game-optimization。
2. 按通用检查清单过一遍：缩放 1、原点位置、修改器求值、法线、三角化、材质链、骨架、动画命名、ASCII 命名。
3. 按目标引擎选预设：export_asset.py --preset unreal_skeletal/unity/roblox/web/godot/gltf/usd，--out 指定输出。
4. 批量导出用 --batch（每个对象一个文件，位于原点）；用 --set key=value 覆盖个别导出参数。
5. 导出后验证：看脚本返回的 ok、文件大小与 .glb 摘要；FBX/USD 重新导入空场景核对尺寸、骨架缩放与动作数。
6. 引擎内验证：对照参考物（UE 人体模型 180cm、Unity 胶囊 2m、Roblox 角色 5 studs）核对比例、法线、法线贴图绿通道与根运动；集合导出器一次定义后可一键重导出。

### 使用流程图

![Blender 导出管线技能 使用流程图](/blog/images/posts/skill-blender-export-pipelines/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **每种预设都经过往返测试**：缩放正确且无 100 倍骨架缩放。
- **导出后验证**：文件大小、.glb 摘要、重导入的尺寸、骨架缩放为 1、动作数。
- **引擎内对照参考物**：核对比例、法线、法线贴图绿通道与根运动。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 导出管线技能 全流程总结图](/blog/images/posts/skill-blender-export-pipelines/summary.svg)

