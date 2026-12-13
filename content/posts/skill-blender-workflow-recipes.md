---
title: "Blender 工作流配方技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-workflow-recipes"]
categories: ["技能收录"]
summary: "端到端工作流配方：道具、角色、Roblox、环境、产品与氛围九条管线。"
cover:
  image: "images/posts/skill-blender-workflow-recipes/cover.svg"
  alt: "Blender 工作流配方技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 工作流配方技能（v1.2.0，MIT）是 Blender 5.3 的端到端工作流配方技能，用 blender-* 各技能串联并设质检关。它覆盖游戏道具（中模、高转低）、游戏角色（雕刻/AI 网格到绑定动画导出）、Roblox 道具/配饰/化身、AI 或下载资产清理、程序化环境、Web/AR 资产、产品转盘、氛围/天气镜头（夜、雨、雪、雾）。

## 技能目的

把“做一个完整资产”拆成可执行、可设关、可复现的配方，而不是每次从零拼流程。

## 技能作用

- **通用约定**：S 为技能文件夹；每个 .py 经 run_in_blender.py 无头跑，或实时经 MCP 导入加 run()；Gate 为停下修好再继续；每阶段后保存（--save）。
- **配方 1 游戏道具中模（快，无烘焙）**：方块定尺寸 → 方块前展 UV 加纹素密度 → apply_stack 中模（导出副本才应用三角化）→ 材质（预设或平铺/trim）→ 关卡：qa_check game 通过加 look → 预算加 LOD → 导出加关卡（重导入尺寸/GLB 摘要）。
- **配方 2 游戏道具高转低（英雄质量）**：高模（细分预设或雕刻，X_high）→ 低模（auto_retopo，SM_X）→ 展 UV（边距 16px）→ 关卡：低模与高模双 QA → 烘焙（normal ao curvature id，加 ORM，Unreal 加 --directx）→ 建 PBR 材质加智能材质磨损，再自烘焙 → 关卡：look 无接缝/波纹，再走配方 1 的 6–7 步。
- **配方 3 游戏角色（雕刻或 AI 网格到动画导出）**：源网格真实身高、面向 -Y、脚在 Z=0，先 QA（render 配置）→ auto_retopo quadriflow 2 万三角、min_stretch 展 UV → 烘焙法线/AO/基色 → Rigify 元绑定适配、摆关节、生成 → 蒙皮、压力测试、look 逐帧、关卡：肘膝肩无塌陷 → 游戏骨架加 rig_check → 衣服与头发（garment.py、groom.py、发片，关卡：每压力姿态穿模检查）→ 控制绑定动画或动捕重定向、烘焙到游戏骨架、循环检查 → 导出骨骼预设、关卡：GLB/FBX 摘要含蒙皮与全部片段、引擎比例检查。
- **配方 4 Roblox**：网格件道具（配方 1 加 roblox 配置 QA：≤ 2 万三角、水密、无 n-gon、单 UV 0–1，分开灰度贴图，roblox 预设 FBX 或 roblox_gltf，贴图 1024²）；硬配饰（≤ 4k 三角，挂接点空对象匹配 R15 _Att 名）；分层服装（Roblox 官方笼子模板，InnerCage/OuterCage，顶点数/顺序/UV 绝不变，蒙皮到 R15 骨骼，≤ 4 影响，Root 无权重，Studio 配件适配工具验证）；化身身体（15 个 _Geo 件、R15 骨架、挂接点、外笼子、10742 三角预算，先读 roblox.md）；上传用 Studio AssetService:CreateAssetAsync 批量。
- **配方 5 清理 AI 生成/下载资产**：导入、真实尺寸、原点到底、地面 z=0、应用变换 → scene_audit --fix purge scale 加 qa_check game（典型问题：非流形、重复顶点、翻转岛、悬空碎片、z-fighting 壳）→ 修（make_lods --cleanup、重算法线、删悬空碎片或 remesh，auto_retopo decimate 到预算）→ 重展 UV 并从原稿重烘 → 关卡：QA 通过加 look；生成网格绝不经检查就交付。
- **配方 6 程序化环境**：terrain.py（或高度图）加每生物元素一层 scatter.py，自定义撒布用 gn_builder.py，模块化建筑用 kit_check.py --grid 0.5 --fix；撒布资产用带 LOD 的优化道具，保持实例（支持实例化的引擎不实例化）；关卡：求值后 mesh_stats 加游戏相机高度 look。
- **配方 7 Web/AR 资产**：配方 1 或 2 加 web 预算（≤ 3 万三角、1–2 材质、2k 贴图）→ web 预设导出（meshopt 加 WebP）→ 可选 gltf-transform optimize --texture-compress ktx2；iOS AR 用 USDZ；关卡：GLB 摘要（小于 5MB）与 Khronos PBR Neutral 外观一致。
- **配方 8 产品转盘**：实测值材质加 QA（特写下 z-fighting/悬空件极显眼）→ 先设渲染分辨率再 turntable.py（studio 架、背景、120 帧、85mm）→ 预览渲染一帧检查 → product 预设渲 1–120 帧 PNG 或 MP4 → 关卡：无萤火与裁切高光（AgX/Khronos PBR Neutral），产品落在背景上有接触阴影。
- **配方 9 氛围/天气镜头（雨夜、雪晨、雾晓）**：真实尺寸场景加相机，先 QA 英雄资产（潮湿反射与积雪暴露 z-fighting 与缝隙）→ scene_mood.py（夜加雾 250，或情绪）加真实色温实用灯 → 天气（雨加潮湿水洼涟漪水痕加闪电；雪加积雪）→ 关卡：最终长宽比预览渲染中段与闪光帧，雨须可读（背光）、水洼须反射灯光、夜晚须保持对比，再渲完整循环（帧范围等于降水循环）。

## 技能使用方法

1. 选配方：按目标（中模道具、高转低道具、角色、Roblox、清理、环境、Web/AR、产品、氛围）选 1–9 号配方。
2. 按配方顺序跑：每步调对应技能的脚本，参数按配方给。
3. 过每个 Gate：停下修好再继续，不带问题进下一步。
4. 每阶段后保存（--save），备份在手。
5. 关键 Gate 通用：qa_check 通过、look 多角度确认、导出后重导入或 GLB 摘要核对。
6. 配方 7 的 GLB 小于 5MB；配方 9 的帧范围等于降水循环，渲完整循环。

### 使用流程图

![Blender 工作流配方技能 使用流程图](/blog/images/posts/skill-blender-workflow-recipes/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **每个 Gate**：停下修好再继续；关键 Gate 为 qa_check 通过、look 确认、导出后重导入或 GLB 摘要核对。
- **配方 7**：GLB 小于 5MB，外观与 Khronos PBR Neutral 一致。
- **配方 9**：雨须可读（背光）、水洼须反射灯光、夜晚须保持对比。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 工作流配方技能 全流程总结图](/blog/images/posts/skill-blender-workflow-recipes/summary.svg)

