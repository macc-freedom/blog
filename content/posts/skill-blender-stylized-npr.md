---
title: "Blender 风格化渲染技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-stylized-npr"]
categories: ["技能收录"]
summary: "风格化/NPR：卡通着色、动漫脸、反向外壳描边、线条艺术与 Grease Pencil。"
cover:
  image: "images/posts/skill-blender-stylized-npr/cover.svg"
  alt: "Blender 风格化渲染技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 风格化渲染技能（v1.2.0，MIT）是 Blender 5.3 的风格化/NPR 技能，执行模型在 blender-core，基色仍来自 blender-pbr-materials/blender-texturing，本技能替换其受光方式。它覆盖卡通与赛璐璐着色（色带、阴影染色、轮廓光、硬高光）、动漫脸自定义法线、反向外壳描边（带平滑描边法线，供游戏引擎）、Line Art 与 Freestyle 线条、Grease Pencil 绘画、未光照导出。

## 技能目的

做出动漫、卡通、漫画、赛璐璐或描边风格，且在引擎里也能还原。

## 技能作用

- **一键设置**：toon_setup.py --objects Hero Sword --bands 2 --rim 0.4 --outline 0.004；--bands 3 加中间带；--spec 加硬高光；--smooth-normals 加引擎描边数据；--lighting scene（EEVEE 全灯光加投射阴影）；--line-art 全场景 Line Art；--remove 精确还原。
- **toon_setup.py**：在每个材质的 Principled 基色与输出之间插入 NPR_Toon 自发光组，并记录原始表面链接供 --remove；--lighting key（默认，Cycles 与 EEVEE）用一盏太阳的 N·L 着色，驱动器跟随太阳旋转，转太阳即可艺术指导阴影形状，与引擎卡通着色器原理一致，导出后外观匹配；--lighting scene 用白色漫反射的 Shader to RGB，全部灯光与投射阴影塑形色带，仅 EEVEE；实测：Cycles 下 Shader to RGB 不随光变（0、3、10 W/m² 太阳渲染相同）。
- **色带**：2 段（亮/暗，经典动漫）或 3 段（阈值上 0.45 加中间带）；--softness（0.02）为色带边缘半宽，0 即硬边；--shadow-tint 乘基色，用冷而饱和的色（0.6, 0.55, 0.75），绝不用灰/黑（灰阴影显脏）；--rim（0–1）加亮侧轮廓光，--spec（0–1）加硬 Blinn 高光盘（发/金属 0.2–0.4，皮肤 0）；视图变换设 Standard（AgX/Filmic 会去饱和并压缩平色），--remove 时恢复原始。
- **描边（专业多法并用）**：反向外壳（--outline，米；Cycles、EEVEE、引擎通用；向外 Solidify、翻转法线、描边槽、背面变透明；1.75 米角色宽 2–6mm；--outline-group 按顶点组控宽度）；--smooth-normals（引擎描边着色器用，NPR_OutlineNormal 角颜色为位置焊接后切空间法线，硬边/UV 分裂不再裂口）；Line Art（Grease Pencil，渲染用，轮廓加折痕加相交，需场景相机）；Freestyle（渲染用，最慢、选项最多）。
- **动漫脸与发**：面部阴影用真实法线显斑驳，从简单椭球代理转移自定义法线（Data Transfer 修改器，POLYINTERP_NEAREST，面顶点组遮罩）；风格化鼻/颊阴影多用 SDF 面部阴影贴图（按光角采样，引擎内）；头发用强 --spec 加手绘高光带（“天使环”）。
- **Grease Pencil（5.x API）**：grease_pencils.new 建画笔数据，层、帧、drawing、add_strokes；笔触属性 cyclic、material_index、fill_id、hide_stroke；原始属性 drawing.attributes（position、radius）；GreasePencilv3/grease_pencils_v3 已在 5.0 移除；5.2 Line Art 可发填充笔触。
- **进游戏引擎**：节点卡通着色不导出；导出基色贴图，在引擎重建卡通渐变（UE 材质/后期、Unity URP 卡通着色器、Godot ShaderMaterial），用同一太阳方向驱动；外壳可作第二材质槽（应用修改器）或 NPR_OutlineNormal 供着色器描边；glTF 平面未光照资产用 Background 着色器或 Light Path Is Camera Ray 混 Transparent→Background（均导出为 KHR_materials_unlit），自发光导出为黑底自发光而非未光照（实测）。

## 技能使用方法

1. 应用缩放（Solidify 厚度按对象空间算），再跑 toon_setup.py：--objects Hero Sword --bands 2 --rim 0.4 --outline 0.004。
2. 选光照模式：默认 --lighting key（一盏太阳，驱动器跟随，转太阳调阴影形状）；EEVEE 全灯光用 --lighting scene。
3. 调色带与染色：--bands 2 或 3，--softness 0.02，--shadow-tint 用冷而饱和的色（0.6, 0.55, 0.75），绝不用灰/黑；--spec 按发/金属 0.2–0.4、皮肤 0 设。
4. 加描边：反向外壳 --outline（1.75 米角色 2–6mm），引擎用加 --smooth-normals；渲染用 Line Art 或 Freestyle 补相交与内折痕线。
5. 动漫脸：从椭球代理转移自定义法线（Data Transfer，POLYINTERP_NEAREST，面顶点组遮罩）；头发加手绘高光带。
6. 导出到引擎：导出基色贴图，在引擎重建卡通渐变；外壳作第二材质槽或 NPR_OutlineNormal；平面未光照资产按 KHR_materials_unlit 方式导出；--remove 可精确还原。

### 使用流程图

![Blender 风格化渲染技能 使用流程图](/blog/images/posts/skill-blender-stylized-npr/steps.svg)

## 技能成果展示

技能文件给出了一项可量化的实测数据（Cycles 下 Shader to RGB 不随光变，0、3、10 W/m² 太阳渲染相同），除此之外没有给出其他实测数据或截图，因此不编造数字；验收方式如下：

- **视图变换 Standard 下**：所选反照率即所得像素。
- **描边宽度**：1.75 米角色 2–6mm。
- **引擎内用同一太阳方向驱动卡通渐变**：外观与 Blender 匹配。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 风格化渲染技能 全流程总结图](/blog/images/posts/skill-blender-stylized-npr/summary.svg)

