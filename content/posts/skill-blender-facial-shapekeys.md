---
title: "Blender 面部表情技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-facial-shapekeys"]
categories: ["技能收录"]
summary: "面部绑定与形态键：ARKit 52 个混合形状、口型同步与引擎导出。"
cover:
  image: "images/posts/skill-blender-facial-shapekeys/cover.svg"
  alt: "Blender 面部表情技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 面部表情技能（v1.2.0，MIT）是 Blender 5.3 的面部绑定与形态键技能，执行模型在 blender-core，身体绑定在 blender-character-rigging。它覆盖 ARKit 52 个混合形状、口型同步的 viseme、雕刻表情、对称形态拆左右、镜像、修正与组合形态、驱动器与控制绑定、骨骼加混合形状的混合方案、导出到引擎（Unity、Unreal、Roblox 动态头、VRM/Web）。

## 技能目的

做出能在游戏、VTuber、动捕与 Web 间通用的面部表情系统。

## 技能作用

- **四种路线对照表**：Blendshapes（ARKit 52，游戏/VTuber/动捕/Web）、骨骼（风格化、低内存、移动端）、混合（多数生产游戏头：下颌/眼/舌用骨骼，柔软部分用混合形状）、Rigify 面部（影视风格关键帧，100+ 面部骨骼，引擎太重）。
- **混合形状流程**：头部网格眼口周围布线干净 → shapekeys.py --create arkit（或 visemes 生成 15 个 Oculus 音素）→ 逐键雕刻 → --split 拆左右 → --mirror 镜像 → --report 列未雕刻的键 → 可选 --drivers 加控制器 → 检查极限与组合。
- **形态键规则**：形态是相对 Basis 的增量，建键后绝不改 Basis 拓扑；范围 0–1；相对键才可导出；名称严格按规范区分大小写；带细分时在 0 级雕刻，细分修改器放形态键之后。
- **修正与组合形态**：骨骼姿态修正用 TRANSFORMS 驱动；组合形态（如 jawOpen_mouthSmile）用 SCRIPTED 表达式 a*b 驱动。
- **引擎说明**：Unity 用 FBX 混合形状；Unreal 用 morph target，接 Live Link Face；Roblox 动态头用 FACS 姿态，头部 ≤ 4000 三角；VRM/Web 用 glTF morph target。

## 技能使用方法

1. 准备头部网格：眼口周围布线干净，眼、牙、舌为独立对象，父级或权重到骨骼。
2. 创建空键：shapekeys.py --mesh Head --create arkit，或 --create visemes 生成 15 个 Oculus 音素。
3. 逐键雕刻：雕刻模式下在激活键上雕；对称表情雕一次后 --split eyeBlink 拆左右（--falloff 控 X=0 处柔和过渡）。
4. 镜像与报告：--mirror browDownLeft 生成右侧；--report 列未雕刻的键、每键最大偏移与缺失的 ARKit 名；每键都动且无遗漏才算完成。
5. 可选加驱动：--drivers FaceCtrl 加 0–1 自定义属性控制器，驱动每个键，便于在 Blender 里打关键帧。
6. 检查极限与组合：用 look 检查 jawOpen + mouthSmile、eyeBlink + eyeSquint 等组合，问题用组合修正键修；导出前删掉未用的键。

### 使用流程图

![Blender 面部表情技能 使用流程图](/blog/images/posts/skill-blender-facial-shapekeys/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **--report**：每键都动、无遗漏、无缺失的 ARKit 名。
- **极限与组合检查通过**：眼睑滑过眼球表面而不穿过（用 blender-asset-qa 的 zfighting 检查）。
- **导出前删掉未用的键**：每键按顶点占内存。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 面部表情技能 全流程总结图](/blog/images/posts/skill-blender-facial-shapekeys/summary.svg)

