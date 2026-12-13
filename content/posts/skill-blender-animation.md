---
title: "Blender 动画技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-animation"]
categories: ["技能收录"]
summary: "Blender 5.3 动画全流程：分层动作、关键帧、游戏循环、NLA 与动捕重定向。"
cover:
  image: "images/posts/skill-blender-animation/cover.svg"
  alt: "Blender 动画技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 动画技能（v1.2.0，MIT）是 Blender 5.3 的动画技能，执行模型在 blender-core，绑定在 blender-character-rigging。它覆盖 5.x 的分槽/分层动作与 channelbag API、Python 关键帧、F 曲线、带 pop/hitch 检查的游戏循环、NLA 片段、姿态库、动捕/BVH/Mixamo 重定向、控制绑定烘焙到导出骨架、根运动与分片段导出。

## 技能目的

让关键帧、动作、NLA、动捕或动画导出任务都按 5.x 的数据模型走，避免用已被移除的旧 API 写动画。

## 技能作用

- **5.x 数据模型**：一个 Action 含多个 slot（每个动画 ID 一个）与 layer → strip → channelbag → F 曲线；单个动作可同时驱动多个对象；action.fcurves 已不存在。
- **工作室式关键帧流程**：Blocking（黄金帧上摆关键姿态，CONSTANT 插值）→ Breakdowns（加中间帧定弧线与间距）→ Spline（切 BEZIER，在曲线编辑器修间距）→ Polish（偏移/跟随、弧线、移动定格、IK 锁脚）→ Review（MCP look 或 Workbench 预演）。
- **游戏动画规则**：每片段一个动作，命名 <Rig>_<Clip>，加假用户防丢失；循环首尾帧姿态相同；30（或 24）fps 制作；根骨骼带位移与偏航，髋部保留上下起伏；不给骨骼做缩放动画（除非引擎支持）。
- **循环检查**：scripts/loop_check.py 报告姿态 pop（首尾不等，按骨骼计角度/米）与过缝速度 hitch，--fix 把首帧值打到末帧。
- **烘焙**：bake_action.py 把控制绑定烘焙到导出骨架，每片段一个烘焙动作并加假用户，每片段一条静音 NLA 轨道，FBX 与 glTF 都能导出全部片段；支持根运动 xy 与自烘焙。
- **动捕与重定向**：BVH/FBX 导入，retarget.py 按世界旋转变化量重定向，自动骨骼映射理解 Mixamo、Rigify DEF-/ORG-、UE/Unity/BVH 命名；文件给出的实测：Mixamo 风格绑定重定向到腿长 15% 的 Rigify 命名绑定，17 根骨骼，误差 < 0.1°。
- **NLA 与姿态库**：动作下推为片段做分层/混合（REPLACE/ADD/COMBINE），Tweak 模式编辑；姿态库把姿态存为资产，用于手形、面部姿态与 T/A 休息姿态。

## 技能使用方法

1. 先理解 5.x 模型：Action → slot → layer/strip/channelbag/F 曲线；用 pb.keyframe_insert("rotation_quaternion", frame=f) 让它自动建动作、slot 与 channelbag。
2. 按 Blocking → Breakdowns → Spline → Polish → Review 五步做关键帧动画，间距在曲线编辑器里修，自动钳制手柄防超调。
3. 游戏片段按 <Rig>_<Clip> 命名并加假用户；循环片段首尾帧相同，用 loop_check.py 检查 pop 与 hitch，必要时 --fix。
4. 根运动用 bake_action.py --root-motion xy 把髋部地面运动移到根骨骼；原地片段根骨骼留在原点。
5. 动捕先导入 BVH/FBX，retarget.py 先 --show-map 确认 unmapped_key_parts 为空，再重定向并清理、加根运动、烘焙导出。
6. 用 bake_action.py 把控制绑定烘焙到导出骨架，生成每片段的烘焙动作与静音 NLA 轨道，再按导出管线导出。

### 使用流程图

![Blender 动画技能 使用流程图](/blog/images/posts/skill-blender-animation/steps.svg)

## 技能成果展示

技能文件给出了一项可量化的实测数据（Mixamo 风格绑定重定向到 Rigify 命名绑定：17 根骨骼，误差 < 0.1°），除此之外没有给出其他实测数据或截图，因此不编造数字；验收方式如下：

- **循环检查**：loop_check.py 报告的 pop 与 hitch 通过，首尾帧姿态一致。
- **重定向**：--show-map 的 unmapped_key_parts 为空，静姿匹配（T 与 A 最关键）。
- **烘焙后**：每片段一个动作、一条静音 NLA 轨道，FBX/glTF 导出全部片段。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 动画技能 全流程总结图](/blog/images/posts/skill-blender-animation/summary.svg)

