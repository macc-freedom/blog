---
title: "Blender 灯光与外观技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-lighting-lookdev"]
categories: ["技能收录"]
summary: "灯光、相机与外观：三点布光、HDRI、灯光链接与可循环转盘展示。"
cover:
  image: "images/posts/skill-blender-lighting-lookdev/cover.svg"
  alt: "Blender 灯光与外观技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 灯光与外观技能（v1.2.0，MIT）是 Blender 5.3 的灯光、相机与外观技能，执行模型在 blender-core，渲染设置在 blender-rendering，完整昼夜、夜晚与雾效环境在 blender-time-of-day。它覆盖工作室三点与产品布光、HDRI 环境、阳光/天空室外、室内、灯光链接、物理光单位、相机焦距/构图/景深、单色背景、循环转盘展示。

## 技能目的

让资产在一致、可复现的光下展示与评审，材质判断不受布光随意性影响。

## 技能作用

- **一键展示场景**：scripts/turntable.py --objects Hero --rig studio --backdrop --frames 120 --lens 85；按包围球取景、按资产缩放的主/补/轮廓面光灯组、可选 18% 灰单色背景、轨道旋转相机加灯光加背景做无缝循环；资产本身不改动，全部在 LD_Lookdev 集合里，重跑即替换；先设渲染分辨率再跑（取景依赖长宽比）。
- **布光配方表**：资产/产品评审（三点式，主光 45° 侧、30–40° 上，补光对侧 1/3 功率更低，轮廓光在后勾轮廓，大面光、灰背景、Khronos PBR Neutral）；反光产品（用反射塑形而非照亮）；室外白天（阳光加天空或同时间 HDRI）；室内（窗外 HDRI/天空加窗口门户面光、反弹 ≥ 4、实用灯按真实瓦数）；人像（85–135mm）；风格化/游戏截图（按引擎配光）。
- **HDRI 与灯光链接**：Poly Haven（CC0）经 blender-mcp 搜资产导入，或 ShaderNodeTexEnvironment 加映射；强度 0.5–1.5；灯光链接（4.0+，Cycles 与 EEVEE）让指定灯只照指定集合；门户面光 light.cycles.is_portal = True。
- **物理单位**：点/聚/面光用瓦特（60W 灯泡约点光 40–60W），阳光用 W/m²（正午约 1000，但 AgX 下用 3–10 更自然），发光强度约 W/m²；整体亮度用曝光调。
- **相机规则**：焦距 24–35mm 环境/室内、50mm 自然、85–135mm 产品与人像、200mm+ 压缩长焦；构图三分法/产品居中对称、地平线偏离中心、3/4 视角微俯 10–25°；景深 f/2.8–5.6（真实尺寸产品）；裁剪起止收紧在主体周围。
- **外观流程**：中性布光 → 必要时加校准图（18% 灰球、铬球、色卡）→ 24–30fps、120–240 帧、85mm 转盘 → 预览渲染 → 2–3 个不同 HDRI 下检查材质。

## 技能使用方法

1. 先设渲染分辨率，再跑 turntable.py 建展示场景（--rig studio 或 --rig both 加 HDRI，--backdrop 加单色背景，--frames 120，--lens 85）。
2. 按场景选配方：产品评审用三点式；反光产品用大柔光箱塑形反射；室外用阳光加天空或 HDRI；室内加窗口门户光与实用灯。
3. HDRI 选 Poly Haven（CC0）或 TexEnvironment 节点加映射对齐太阳；强度 0.5–1.5；阳光热点起萤火时 clamp。
4. 需要时用灯光链接：把灯的 receiver_collection/blocker_collection 设到指定集合，如英雄轮廓光不照背景。
5. 相机按用途选焦距（产品与人像 85–135mm），构图三分法或居中对称，景深 f/2.8–5.6，裁剪起止收紧。
6. 外观评审：中性布光加校准图，转盘预览渲染，再换 2–3 个 HDRI 检查材质是否都成立。

### 使用流程图

![Blender 灯光与外观技能 使用流程图](/blog/images/posts/skill-blender-lighting-lookdev/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **外观评审**：好 PBR 材质在 2–3 个不同 HDRI 下都成立。
- **转盘**：120–240 帧、85mm，预览渲染后检查。
- **接触阴影存在**：资产不悬空（blender-asset-qa 的 ground_z）。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 灯光与外观技能 全流程总结图](/blog/images/posts/skill-blender-lighting-lookdev/summary.svg)

