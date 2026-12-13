---
title: "Blender 角色绑定技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-character-rigging"]
categories: ["技能收录"]
summary: "Rigify 绑定全流程：元绑定适配、蒙皮、压力测试到 Unity/Unreal/Roblox 导出骨架。"
cover:
  image: "images/posts/skill-blender-character-rigging/cover.svg"
  alt: "Blender 角色绑定技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 角色绑定技能（v1.2.0，MIT）是 Blender 5.3 的角色绑定技能，执行模型在 blender-core，面部与形态键在 blender-facial-shapekeys，动画在 blender-animation。它覆盖 Rigify 元绑定适配/生成、骨骼命名/卷轴/集合、DEF/MCH/控制层、IK/FK、稳健蒙皮（热力 + 代理回退）、权重绘制规则、修正形态、引擎游戏骨架（Unity、Unreal、Roblox R15）、绑定验证与变形压力测试。

## 技能目的

做出动画师能用、引擎能认、极端姿态不变形的角色绑定。

## 技能作用

- **八步管线**：准备网格 → 元绑定 → 摆关节 → 生成 → 蒙皮 → 压力测试 → 引擎骨架 → 验证，每步脚本返回 JSON。
- **骨骼规则**：DEF（唯一导出层）、ORG、MCH、控制四层分工；.L/.R 后缀；骨骼集合替代旧骨骼层；卷轴一致；肢体链相连；脊柱 3–5 节；根骨骼在原点、不带权重、用于根运动。
- **蒙皮**：bind_mesh.py 用热力权重，热力失败时自动切体素代理传递，再清理到 4 影响并归一化。
- **权重绘制规则**：每顶点 ≤ 4 影响（移动/Roblox）或 PC ≤ 8；关节处 50/50 平滑过渡；肘膝外侧多留权重保体积；肩部混合锁骨、上臂与脊柱；头部刚性 100%。
- **修正形态**：骨骼旋转驱动的修正形态键修肘、膝、肩；游戏里导出为 blendshape，由引擎驱动或烘焙进动画。
- **引擎骨架**：Unity Humanoid 自动映射；Unreal 用 IK Retargeter 对 UE5 人体模型；Roblox R15 固定层级与命名，≤ 4 影响。

## 技能使用方法

1. 准备网格：缩放已应用、面向 -Y、脚在 Z=0、X=0 居中、对称，T 或 A 姿态；先跑 blender-asset-qa。
2. 加元绑定并适配：rigify_build.py --add basic_human --fit Body，在 X 光下把关节摆到旋转支点（体积内而非表面），肘膝微弯向自然方向，再对称化。
3. 生成控制绑定：--metarig META_Body --generate 得到 RIG_Body（FK/IK、IK/FK 切换、微调骨骼、骨骼集合）。
4. 蒙皮：bind_mesh.py --armature RIG_Body --meshes Body，热力失败自动走体素代理，再清理到 4 影响并归一化。
5. 压力测试：stress_poses.py 跑极限姿态并用 look 看各帧，修塌陷的肘、糖纸状前臂、下陷肩膀与髋部折痕。
6. 生成游戏骨架并验证：--game-skeleton 得到 GAME_RIG_Body，再用 rig_check.py 按 unity/unreal/roblox 配置验证，--fix 可修。

### 使用流程图

![Blender 角色绑定技能 使用流程图](/blog/images/posts/skill-blender-character-rigging/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **压力测试**：极限姿态下肘、膝、肩部不变形、不塌陷。
- **验证**：rig_check.py 按目标引擎配置通过。
- **动画**：用控制绑定做，再烘焙到游戏骨架导出（见 blender-animation 与 blender-export-pipelines）。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 角色绑定技能 全流程总结图](/blog/images/posts/skill-blender-character-rigging/summary.svg)

