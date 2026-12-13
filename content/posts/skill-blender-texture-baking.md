---
title: "Blender 贴图烘焙技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-texture-baking"]
categories: ["技能收录"]
summary: "贴图烘焙：高转低法线、AO、曲率、ID 与 ORM 打包，附常见伪影修法。"
cover:
  image: "images/posts/skill-blender-texture-baking/cover.svg"
  alt: "Blender 贴图烘焙技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 贴图烘焙技能（v1.2.0，MIT）是 Blender 5.3 的 Cycles 贴图烘焙技能，执行模型在 blender-core，UV 来自 blender-retopology-uv，材质来自 blender-pbr-materials。它覆盖高转低法线贴图（笼子/挤出）、AO、曲率、ID、厚度、程序化转基色/粗糙度/金属度、ORM 打包、OpenGL vs DirectX、边距、GPU 烘焙、修斜偏/波纹/接缝。

## 技能目的

把雕刻或高模细节搬到游戏网格上，或把程序化材质转成贴图。

## 技能作用

- **一键烘焙**：bake_maps.py --low SM_Crate --high Crate_high Crate_bolts --maps normal ao curvature id --res 2048 --samples 64 --margin-px 16 --pack-orm --out //textures；自烘焙（程序化转贴图，无 --high）：--low SM_Crate --maps basecolor roughness metallic normal --pack-orm；脚本自动挑 GPU（OptiX/CUDA/HIP/Metal/oneAPI）失败回 CPU，建目标图像并设正确色彩空间，清理临时节点，保存 T_<name>_<N|AO|CURV|BC|R|M|ORM...>.png。
- **准备清单（多数烘焙 bug 出自这张表，6 条）**：低模 UV 展好、无重叠、边距 ≥ 8px、缩放已应用；硬边即 UV 接缝；低模按引擎方式三角化；高模完全盖住低模、只微露；命名 X_low/X_high 配对，逐件烘或爆炸开再合回；高模修改器按需应用。
- **射线：挤出 vs 笼子**：--extrusion（米）把射线原点向外推，须大于高模露出低模的最远距离，默认低模对角线 2%，max_ray_distance 为 2 倍挤出；笼子（--cage）为低模同拓扑复制后膨胀，均匀挤出失效时用（锐凹角、薄件），局部可编辑；太小漏细节，太大串件（重影）。
- **贴图指南表**：normal（Non-Color、切线、OpenGL，--directx 给 Unreal；16 采样抗锯齿足够，8 位 PNG 游戏够用）、ao（Non-Color，64–256 采样，只用高模烘）、curvature（Non-Color，0.5 为平；有高模从高模 Pointiness 烘，无则从烘后法线推导）、id（sRGB，每高模材质一纯色）、thickness（Non-Color，内向射线 AO，暗为薄）、basecolor/metallic/opacity（经自发光覆盖读 Principled 输入，也含程序化链）、roughness/emit/combined（原生 Cycles 通道）、position（浮点，渐变遮罩）；ORM = R:AO G:粗糙 B:金属，glTF/Unreal 标准，Unity 打包不同。
- **常见伪影修法表**：圆柱波纹线、斜偏细节、黑/垃圾区、引擎可见接缝、邻件细节串入、绿通道反了、阶梯/带状。
- **非 PBR 数据烘焙**：顶点色（VERTEX_COLORS，移动端与 Roblox 免着色）、光照贴图（combined 烘到 UV2，带场景灯光）、多分辨率（use_multires，NORMALS/DISPLACEMENT/VECTOR_DISPLACEMENT）。

## 技能使用方法

1. 按准备清单检查：低模 UV、无重叠、边距 ≥ 8px、缩放应用；硬边即接缝；低模按引擎方式三角化；高模盖住低模；命名 X_low/X_high 配对。
2. 选射线方式：默认 --extrusion（大于高模露出距离，默认低模对角线 2%）；均匀挤出失效用 --cage（同拓扑膨胀，局部可编辑）。
3. 烘焙：bake_maps.py --low SM_Crate --high Crate_high --maps normal ao curvature id --res 2048 --samples 64 --margin-px 16 --pack-orm --out //textures；自烘焙不传 --high。
4. 检查伪影：按修法表处理波纹、斜偏、黑区、接缝、串件、绿通道反、阶梯/带状。
5. 需要时烘非 PBR 数据：顶点色、光照贴图（combined 到 UV2）、多分辨率（use_multires）。
6. 保存与验证：图像不会自动保存，img.save() 或 save_render；打包或内部图像重载即消失；低模加高模先跑 blender-asset-qa。

### 使用流程图

![Blender 贴图烘焙技能 使用流程图](/blog/images/posts/skill-blender-texture-baking/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **准备清单逐条通过**：挤出大于高模露出距离，笼子局部可编辑。
- **伪影修法表逐项检查**：无波纹、斜偏、黑区、接缝、串件、绿通道反、阶梯。
- **图像已保存**：打包或内部图像重载即消失。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 贴图烘焙技能 全流程总结图](/blog/images/posts/skill-blender-texture-baking/summary.svg)

