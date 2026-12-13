---
title: "Blender 几何节点技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-geometry-nodes"]
categories: ["技能收录"]
summary: "几何节点：字段、域、属性、实例化、区域与 JSON 建树，程序化建模的入口。"
cover:
  image: "images/posts/skill-blender-geometry-nodes/cover.svg"
  alt: "Blender 几何节点技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 几何节点技能（v1.2.0，MIT）是 Blender 5.3 的几何节点技能，执行模型在 blender-core。用 scripts/gn_builder.py 以紧凑 JSON 规格建树（比原生 bpy 便宜得多），先用 --describe 查确切的接口名（版本间会变）。它覆盖字段、域、属性、实例化、区域（模拟/重复/逐元素）、闭包/包、列表、SDF 网格、节点工具、烘焙，另有 JSON 转节点树的构建器与接口检查器。

## 技能目的

用节点树做撒布、程序化资产/环境、参数化工具与修改器输入，而不是手建重复几何。

## 技能作用

- **核心概念**：几何从左向右流经圆形接口；字段（菱形接口）是按元素求值的函数，在消费它的节点上求值；域有 Point、Edge、Face、Face Corner、Spline、Instance、Layer；Capture Attribute 在拓扑变化前冻结字段；实例便宜，Realize Instances 只在必须逐实例编辑或导出单网格时做，且越晚越好。
- **区域与高级类型表**：模拟区（生长、粒子、侵蚀）、重复区（L 系统、松弛、递归细分）、逐元素区、闭包/包（5.0+）、列表（5.2）、网格/SDF（平滑布尔、重网格、倒角、体素）、5.3 新增网格/列表/曲线节点、物理（5.2 实验性 XPBD 求解器）、小工具（视口手柄）。
- **构建器**：gn_builder.py --describe 查节点接口，--spec 读 JSON 规格并应用到对象，--set 给修改器输入赋值（Name=@attr 从命名属性取值）；结果报告求值后的顶点/面数与节点警告。
- **规则**：随机性总暴露 Seed，用 Random Value 配 ID/Index 字段保稳定；用 Object Info（相对）与真实单位做与缩放无关的设置；Set Material 在树内设材质；GN 输出会丢自动平滑，需加 Set Shade Smooth 与 Smooth by Angle；UV 要用 Store Named Attribute 存为 UVMap 才保留。
- **性能**：避免实例化数百万实例，撒布用点加实例，Merge by Distance 慎用，模拟区需烘焙才能播放/导出。

## 技能使用方法

1. 画数据流：源几何 → 选择/遮罩（字段）→ 生成/实例化 → 变换/随机化 → 实例化/合并 → 设材质/着色 → 输出。
2. --describe 每个要用的节点类型，确认接口名，再写 JSON 规格并构建；检查 node_warnings 与求值后的数量。
3. 只暴露有意义的输入（密度、种子、缩放范围、材质），并设好最小/最大值。
4. 看效果（look），要导出的实例化几何跑 blender-asset-qa，实例数与三角数对照 blender-game-optimization。
5. 交付：保留程序化（.blend/资产库），或应用修改器/转可视几何给导出器。
6. 节点工具：把群组设为工具（ng.is_tool = True），变成 3D 视图菜单里的算子，用于编辑流程。

### 使用流程图

![Blender 几何节点技能 使用流程图](/blog/images/posts/skill-blender-geometry-nodes/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **构建结果**：报告求值后的顶点/面数与节点警告，无警告才算通过。
- **导出前**：实例化几何跑 blender-asset-qa，实例数与三角数对照游戏优化预算。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 几何节点技能 全流程总结图](/blog/images/posts/skill-blender-geometry-nodes/summary.svg)

