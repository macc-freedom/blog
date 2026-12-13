---
title: "Blender 渲染技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-rendering"]
categories: ["技能收录"]
summary: "Cycles/EEVEE/Workbench 渲染：质量预设、GPU、自适应采样、色彩管理与批量渲染。"
cover:
  image: "images/posts/skill-blender-rendering/cover.svg"
  alt: "Blender 渲染技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 渲染技能（v1.2.0，MIT）是 Blender 5.3 的渲染技能（Cycles/EEVEE/Workbench），执行模型在 blender-core，场景布光与相机在 blender-lighting-lookdev。它覆盖质量预设、GPU 设置、自适应采样、降噪、光线路径、色彩管理（AgX、Khronos PBR Neutral、ACES）、PNG/EXR/MP4 输出、通道、5.0 合成器 API、CLI 与多相机批量渲染。

## 技能目的

按用途选对引擎与预设，用最少的算力拿到干净、可交付的渲染结果。

## 技能作用

- **一键渲染**：render_batch.py --engine CYCLES --preset final --res 1920 1080 --out //render/hero_#### --frames 1；预设 preview（Cycles 64 spp、阈值 0.05、50% 分辨率；EEVEE 16）、final（512 spp、0.01；EEVEE 128 加光线追踪）、product（1024 spp、透明背景）；GPU 自动挑（OptiX > CUDA > HIP > Metal > oneAPI），降噪器匹配（OptiX 或 OpenImageDenoise）。
- **引擎选择表**：Cycles（最终质量、产品、建筑、玻璃/次表面/焦散、烘焙，路径追踪）；EEVEE（5.x，原 Next，快速外观、风格化、动态图形、预览，光线追踪反射/GI、虚拟阴影贴图，无头也需 GPU）；Workbench（预演、黏土/matcap 评审、质检表，即时、无光照精度）。
- **Cycles 质量杠杆（按影响排序）**：自适应采样加降噪（只加采样效率最低）→ 光线路径（室内漫反射反弹 ≥ 4，产品总 12、光泽 4、透射 8–12，间接钳制 5–10 杀萤火）→ 光树与路径引导 → 少而大的灯胜过许多小灯 → 持久数据与 simplify 预览 → 5.2 纹理缓存省内存。
- **色彩管理**：AgX（默认，摄影感）、Khronos PBR Neutral（忠实显示反照率，产品/电商与资产评审，匹配 three.js NeutralToneMapping）、Standard（图形/UI/贴图须像素一致）、ACES 1.3/2.0（VFX 管线）；全局亮度用曝光调，不用灯功率。
- **输出格式**：静帧 PNG 8/16 位或 JPEG 网页预览；合成/VFX 用 EXR 多层（DWAA 16 位，含降噪数据、Cryptomatte、AO、雾、Z 通道）；视频先渲帧再编码（FFmpeg 或 VSE），中途崩溃不丢全部；透明用 film_transparent 加 PNG/EXR。
- **合成器（5.0+ API）**：scene.compositing_node_group 替代 scene.node_tree；无 Composite 节点，群组输出即最终图像；许多节点选项现为输入接口；5.3 合成器改为特效栈（scene.compositor_effects），Essentials 的 Bloom 节点组恢复旧 EEVEE 辉光。
- **CLI 渲染**：blender -b scene.blend -E CYCLES -o //out/frame_#### -F PNG -s 1 -e 120 -a 渲动画，-f 10 渲单帧；--cycles-device OPTIX 选设备；-s/-e 分帧跨机器，或占位加不覆盖在共享存储上并行。

## 技能使用方法

1. 选引擎：最终质量用 Cycles，快速外观与预览用 EEVEE，预演与质检用 Workbench。
2. 选预设：render_batch.py --preset preview/final/product；多相机用 --cameras CamA CamB CamC --format EXR_MULTI。
3. 按质量杠杆调 Cycles：自适应采样加降噪优先；室内漫反射反弹 ≥ 4；间接钳制 5–10 杀萤火；少而大的灯。
4. 定色彩管理：AgX 默认；产品与资产评审用 Khronos PBR Neutral；VFX 用 ACES；全局亮度用曝光调。
5. 选输出：静帧 PNG，合成用 EXR 多层，视频先渲帧再编码；透明加 film_transparent。
6. CLI 与批量：blender -b -E CYCLES -o //out/frame_#### -F PNG -s 1 -e 120 -a；分帧或占位加不覆盖并行；合成器用 5.0+ API（compositing_node_group）。

### 使用流程图

![Blender 渲染技能 使用流程图](/blog/images/posts/skill-blender-rendering/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **预设参数明确**：preview 64 spp、final 512 spp、product 1024 spp。
- **视频先渲帧再编码**：避免中途崩溃丢全部。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 渲染技能 全流程总结图](/blog/images/posts/skill-blender-rendering/summary.svg)

