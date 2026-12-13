---
title: "Blender 环境套件技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-environment-kits"]
categories: ["技能收录"]
summary: "游戏环境制作：噪声地形、按坡度高度撒布生物群落与模块化套件校验。"
cover:
  image: "images/posts/skill-blender-environment-kits/cover.svg"
  alt: "Blender 环境套件技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 环境套件技能（v1.2.0，MIT）是 Blender 5.3 的游戏环境技能，执行模型在 blender-core，自定义几何节点工具在 blender-geometry-nodes，材质在 blender-texturing，氛围/天气在 blender-time-of-day 与 blender-weather-fx。它覆盖噪声或高度图地形（侵蚀、阶地、活动区、坡度/高度材质、16 位高度图与溅射图）、按坡度/高度/遮罩的生物群落撒布（泊松间距）、模块化套件度量与校验（网格、轴心、接缝、纹素密度）。

## 技能目的

做出可玩、可导入引擎、可复用的游戏地形与模块化环境。

## 技能作用

- **地形 terrain.py**：--res² 顶点覆盖 --size 米；2^n+1 尺寸适配 Unity（513/1025/2049）与 UE（505/1009/2017/4033）；fbm/ridged/hills 三种类型；--erosion 热侵蚀、--terrace 阶地、--flatten 压平活动区；写 ENV_Slope 与 ENV_Height 属性并据此生成草/岩/雪材质；可导出 16 位高度图与 splat 图，实测往返误差 < 0.001。
- **撒布 scatter.py**：每层一个几何节点修改器，泊松盘采样，按插值表面法线坡度与高度过滤，遮罩可用顶点组或属性；实例保持实例状态；密度参考：森林 0.01–0.05/m²、灌木 0.05–0.2、岩石 0.01–0.1、草丛 2–20/m²（仅近相机）。
- **模块化套件 kit_check.py**：先定度量（0.5m 吸附、1/2/4m 模数）；墙高 3–4m、门 ≥ 1×2.2m、地板 4×4m、台阶 0.18m 高/0.28m 深；轴心约定（默认角点）；接缝顶点必须落在网格上；纹素密度在套件中位数 25% 内；--fix 应用旋转/缩放并移动原点到轴心。
- **引擎对接**：glTF 用 EXT_mesh_gpu_instancing，或导出点位 JSON 供 UE foliage/PCG 或 Unity 实例化脚本；FBX 需要实例化后的真实几何。

## 技能使用方法

1. 生成地形：terrain.py --size 400 --res 513 --height 60 --type ridged --erosion 30 --flatten 0 0 40 --material；或用 --heightmap 导入高度图。
2. 导出引擎用地形数据：--export-heightmap（16 位 PNG/.raw）与 --export-splat（16 位 RGBA 权重图）供 UE/Unity 地形层使用。
3. 分层撒布：scatter.py 每层一个集合（树、灌木、岩石、草），按 --density、--min-distance、--max-slope、--height-max 过滤，先大后小分层。
4. 定模块化度量：选网格（0.5m 吸附、1/2/4m 模数），定轴心约定，门、墙、地板、台阶按参考尺寸做。
5. 校验套件：kit_check.py --objects SM_Wall_4m SM_Floor_4m SM_Door_4m --grid 0.5 --fix，修接缝、轴心与纹素密度。
6. 联合验证：地形与撒布用 blender-asset-qa 检查悬空实例与 z-fighting，用 blender-game-optimization 检查实例数、LOD 与 draw call。

### 使用流程图

![Blender 环境套件技能 使用流程图](/blog/images/posts/skill-blender-environment-kits/steps.svg)

## 技能成果展示

技能文件给出了一项可量化的实测数据（高度图与 splat 图往返误差 < 0.001），除此之外没有给出其他实测数据或截图，因此不编造数字；验收方式如下：

- **撒布结果**：逐实例对照真实表面检查（坡度上限、高度范围），并按源计数。
- **套件校验**：接缝顶点在网格上，纹素密度在套件中位数 25% 内。
- **联合验证**：用 blender-asset-qa 与 blender-game-optimization。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 环境套件技能 全流程总结图](/blog/images/posts/skill-blender-environment-kits/summary.svg)

