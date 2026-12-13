---
title: "Blender PBR 材质技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-pbr-materials"]
categories: ["技能收录"]
summary: "PBR 材质：金属/粗糙度规则、色彩空间、ORM 打包与引擎导出规则。"
cover:
  image: "images/posts/skill-blender-pbr-materials/cover.svg"
  alt: "Blender PBR 材质技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender PBR 材质技能（v1.2.0，MIT）是 Blender 5.3 的物理材质技能，执行模型在 blender-core，实测值在 references/pbr-values.md。它覆盖金属/粗糙度规则、Principled BSDF 输入、色彩空间（sRGB vs Non-Color）、实测反照率/F0 值、贴图集自动接线、ORM 通道打包、DirectX vs OpenGL 法线、Alpha 模式、置换、视图变换（AgX、Khronos PBR Neutral）、引擎就绪材质规则。

## 技能目的

让材质在渲染与引擎里都物理可信，不再一眼看出“CG 味”。

## 技能作用

- **快捷路径**：build_pbr_material.py --textures 按文件名识别贴图（Poly Haven、ambientCG、Substance、UE 后缀），设色彩空间、拆 ORM、翻 DirectX 法线、把 AO 路由到 glTF；或 --preset gold|iron|plastic|rubber|wood|glass|skin 等直接生成物理可信的纯色材质。
- **七条规则**：金属度二值（0 或 1，过渡像素除外）；基色即无光照反照率（电介质 sRGB 约 30–240，金属基色即 F0，sRGB 180–255）；粗糙度承载真实感（加污渍磨损变化 ±0.1–0.2）；色彩空间（基色与自发光 sRGB，其余 Non-Color，错色彩空间是头号 bug）；镜面 IOR 1.5 与镜面等级 0.5 几乎不用动；法线贴图 OpenGL 与 DirectX 之分（Blender/glTF/Unity/Roblox 用 OpenGL Y+，Unreal 与 Substance DirectX 预设用 DirectX Y-）；AO 不进 Principled（引擎里放 ORM 红通道，Cycles 渲染不乘进基色）。
- **Principled BSDF（5.2）速查**：基色、金属度、粗糙度、IOR、Alpha、法线、薄壁（5.2）、次表面、镜面、各向异性、透射、清漆、绒面、自发光、薄膜、漫反射粗糙度、透射色散（5.3）。
- **引擎导出规则表**：glTF/Web/Godot（ORM：R=AO G=粗糙 B=金属，OpenGL）；Unreal（ORM 同，DirectX）；Unity URP/HDRP（金属平滑度/MaskMap 打包不同）；Roblox SurfaceAppearance（分开的灰度贴图，不打包）；只导出图像贴图 → BSDF 链，程序化节点需先烘焙；每材质一个贴图集，多一个材质多一个 draw call；贴图 2 的幂次。
- **Alpha 与置换**：DITHERED（镂空/剪裁，排序正确，适合叶/发片）或 BLENDED（真透明，玻璃/UI）；高度图经 Displacement 节点进材质输出，BUMP 只改着色，BOTH/DISPLACEMENT 需密或自适应细分几何。
- **视图变换**：AgX（默认，摄影感）、Khronos PBR Neutral（所见即反照率，资产/产品评审与 glTF 对齐）、Standard（UI/图形/贴图须像素一致）、ACES（VFX 管线）。

## 技能使用方法

1. 贴图集转材质：build_pbr_material.py --name M_Crate --textures //tex/crate --objects SM_Crate；或 --preset 生成纯色物理材质，可加 --color。
2. 按七条规则自查：金属度二值、基色无光照、粗糙度有变化、色彩空间正确、IOR 不动、法线方向与目标一致、AO 不乘基色。
3. 按 Principled BSDF 速查补输入：薄壁、次表面、透射、清漆、绒面、自发光、薄膜、色散按需填。
4. 按目标引擎打包：glTF/Unreal 用 ORM（R=AO G=粗糙 B=金属）；Unity URP 用金属平滑度、HDRP 用 MaskMap；Roblox 分开灰度贴图。
5. Alpha 与置换：镂空用 DITHERED、真透明用 BLENDED；置换经 Displacement 节点，缩放按米，8 位中值 0.5、32 位 EXR 中值 0。
6. 在正确的视图变换下评判：资产评审用 Khronos PBR Neutral，摄影感用 AgX；程序化节点要进引擎先烘成贴图集（blender-texture-baking）。

### 使用流程图

![Blender PBR 材质技能 使用流程图](/blog/images/posts/skill-blender-pbr-materials/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **规则自查**：七条规则逐条通过，色彩空间正确是头号检查项。
- **引擎导出**：只导出图像贴图 → BSDF 链；贴图 2 的幂次；数据贴图用 PNG/TGA，法线绝不用 JPEG。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender PBR 材质技能 全流程总结图](/blog/images/posts/skill-blender-pbr-materials/summary.svg)

