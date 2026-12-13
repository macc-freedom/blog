---
title: "Blender 核心技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-core"]
categories: ["技能收录"]
summary: "所有 Blender 任务的入口：MCP 实时与无头 CLI 两种执行方式、5.x 规则与验收标准。"
cover:
  image: "images/posts/skill-blender-core/cover.svg"
  alt: "Blender 核心技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 核心技能（v1.2.0，MIT）是 Blender 5.2 LTS 及更新版本的基础技能，在 5.3 上验证，可选 blender-mcp 服务器做实时会话。任何 Blender、bpy、.blend 或 3D 资产请求先用它，再分流到各专项 blender-* 技能；文件里有一张 27 行的任务分流表。

## 技能目的

给所有 Blender 任务一个统一的执行模型、规则与验收标准，避免每个任务各写一套。

## 技能作用

- **任务分流表**：27 类任务各有归属技能（场景搭建、硬表面、雕刻、拓扑 UV、PBR、贴图、烘焙、几何节点、绑定、面部、动画、服装、毛发、优化、导出、渲染、灯光、风格化、环境、视频、时间氛围、天气、模拟、插件、管线自动化、质检、流程配方）。
- **两种执行方式**：实时用 blender-mcp 的 execute_blender_code，小步执行、每次调用重新 import；无头用 run_in_blender.py，输出只含 @@JSON@@ 行；覆盖 Windows + Git Bash 与 WSL2 + Windows Blender 的路径处理。
- **规则**：数据 API 优先于算子（bpy.data、bmesh、foreach_get/set）；算子不可避免时用 temp_override 并检查 {'FINISHED'}；节点按 type 查找（名称会本地化）；枚举先读合法值再赋值；1 单位 = 1 米，改前先应用旋转/缩放。
- **5.x 破坏性变化表**：action.fcurves → channelbag、scene.node_tree → scene.compositing_node_group、Boolean FAST → FLOAT、骨骼层 → 骨骼集合、bl_info 插件 → 扩展等，完整表在 references/api-changes-5x.md。
- **强制验收**：报数字不报形容词（三角数、对象数、材质数、尺寸、写出的文件）；几何改动跑 blender-asset-qa；用 look 或 review_shots 看图；重读输出确认导出文件存在且非空。

## 技能使用方法

1. 会话第一次调用先跑 scripts/env_report.py，拿到版本、引擎、GPU、插件、单位、色彩管理与场景统计。
2. 按分流表选专项技能：做绑定走 blender-character-rigging，做导出走 blender-export-pipelines，质检查 blender-asset-qa。
3. 实时会话用 blender-mcp 的 execute_blender_code 小步执行；调技能脚本时 import 并在改脚本后 reload；每次调用重新 import（命名空间是新的）。
4. 无头用 run_in_blender.py：python run_in_blender.py --blend in.blend <script.py> -- <参数>，或 --expr 直接跑表达式。
5. 写代码守规则：数据 API 优先；算子用 temp_override 包裹并检查返回；节点按 type 找；枚举先读合法值；1 单位 = 1 米，改前先应用旋转/缩放。
6. 收尾按验收清单：报数字、跑 blender-asset-qa、看图确认、确认导出文件存在且非空。

### 使用流程图

![Blender 核心技能 使用流程图](/blog/images/posts/skill-blender-core/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **验收四条**：报数字（三角数、对象数、材质数、尺寸、输出文件）；几何改动必跑 blender-asset-qa；用 look 或 review_shots 看图；确认导出文件存在且大小非零。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 核心技能 全流程总结图](/blog/images/posts/skill-blender-core/summary.svg)

