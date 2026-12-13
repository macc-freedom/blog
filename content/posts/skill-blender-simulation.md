---
title: "Blender 物理模拟技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-simulation"]
categories: ["技能收录"]
summary: "物理模拟：刚体、布料、节点动力学、流体与无头烘焙。"
cover:
  image: "images/posts/skill-blender-simulation/cover.svg"
  alt: "Blender 物理模拟技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 物理模拟技能（v1.2.0，MIT）是 Blender 5.3 的物理技能，执行模型在 blender-core，程序化模拟区在 blender-geometry-nodes。它覆盖刚体（密度质量、形状、烘焙到关键帧）、经典布料预设与固定、新节点布料/毛发动力学（XPBD、碰撞体、效应器）、Mantaflow 流体、毛发曲线、几何节点模拟区、无头烘焙。

## 技能目的

做出可信的破坏、垂布、旗帜、坠落、液体、烟火与毛发运动，且能烘焙后渲染或导出。

## 技能作用

- **一键设置**：sim_setup.py --rigid（主动/被动、密度、帧范围、烘焙、转关键帧）、--cloth（预设、固定、碰撞体、烘焙）、--gn-cloth（节点布料、设 Bendiness/Stretchiness、烘焙）；--bake 按顺序步进每帧（无头下点缓存与几何节点模拟区都可用），报告最终位置与 min_z 以验证接触；--to-keys 把刚体运动转关键帧供引擎用。
- **求解器选择表**：坠落/堆叠/破坏用刚体（Bullet，Cell Fracture 或几何节点 Voronoi 预破碎）；服装/旗帜/垂布（生产验证）用经典布料修改器加碰撞修改器；新节点布料/毛发、自定义力、程序化用布料动力学（实验性）/毛发动力学资产（5.2，XPBD）；液体/烟/火用 Mantaflow 流体域加流动/效应器；毛发用曲线对象加毛发节点资产；生长、轨迹、自定义逐帧逻辑用几何节点模拟区；游戏软抖动用引擎内弹簧骨骼或烘成关键帧的 Wiggle 式约束。
- **刚体**：真实尺寸与真实质量（质量 = 体积 × 密度，木 500–700、混凝土 2400、钢 7850、塑料 950 kg/m³，脚本计算）；碰撞形：动态用 CONVEX_HULL（快而稳），MESH 只给被动凹碰撞体，贴合时用基本体；稳定：子步 10、迭代 10（脚本设），碰撞边距 1mm，避免起始穿插；导出：烘到关键帧（内置 rigidbody.bake_to_keyframes 需界面，脚本自己采样 matrix_world），再按导出管线导出动作。
- **经典布料**：预设棉、牛仔、皮革、橡胶、丝绸；网格需均匀四边形密度（服装边长 2–5cm），用细分平面或重拓扑服装，绝不用 n-gon；固定用权重 1 的顶点组；碰撞体加 COLLISION 修改器（厚度 1–5mm），褶皱加自碰撞；快运动提高 quality；布料可应用为形态（modifier_apply_as_shapekey）或烘到 Alembic/点缓存；游戏用烘到骨骼或应用静态垂布。
- **节点动力学（5.2，实验性）**：资产在 datafiles/assets/nodes/geometry_nodes_dynamics_assets.blend（布料动力学、毛发动力学、碰撞体、设效应器、自定义力/效应器）；布料输入含固定组、拉伸、弯曲、子步（5）、约束步（15）、质量、摩擦、碰撞半径、线性阻尼、重力、撕裂；限制：尚无自碰撞、无内置风/湍流（用自定义力建），接口可能变，生产锁定 Blender 版本。
- **流体（Mantaflow）快速设置**：域对象（FLUID 修改器，LIQUID/GAS），分辨率 64 预览/128–256 最终，缓存目录设好且 cache_type="ALL" 供无头；流动对象（INFLOW/GEOMETRY）、障碍 EFFECTOR；用 fluid.bake_all() 在域激活的上下文覆盖下烘焙；慢，先低分辨率测试。
- **规则**：模拟依赖帧率与尺寸，先设 scene.render.fps 与尺寸再调；渲染/导出前务必烘焙，绝不依赖视口播放顺序；几何节点模拟区按修改器烘焙或按顺序步进帧；后台点缓存从 frame_start 步进填缓存；用 look(mode="frames") 加数字验证（min_z 约碰撞体顶即接触，无穿透）。

## 技能使用方法

1. 选求解器：刚体、经典布料、节点动力学、Mantaflow、毛发或几何节点模拟区，按需求对照选择表。
2. 刚体：sim_setup.py --rigid --active Crate1 Crate2 --passive Floor --density 500 --frames 1 120 --bake --to-keys；真实质量、凸包碰撞形、子步与迭代 10。
3. 经典布料：--cloth Flag --preset cotton --pin Pin --colliders Pole --bake；网格均匀四边形 2–5cm，固定组权重 1，碰撞体厚度 1–5mm。
4. 节点布料/毛发：--gn-cloth Sheet --colliders Table --set Bendiness=0.5 Stretchiness=0.1 --bake；碰撞体加 Collider 修改器并进效应器集合。
5. 流体：建域（分辨率 64 预览）、流动与效应器，缓存目录设好，fluid.bake_all() 烘焙；先低分辨率测试。
6. 验证：--bake 报告最终位置与 min_z，用 look(mode="frames") 看接触与穿透；渲染/导出前务必烘焙。

### 使用流程图

![Blender 物理模拟技能 使用流程图](/blog/images/posts/skill-blender-simulation/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **烘焙报告最终位置与 min_z**：min_z 约等于碰撞体顶部即接触，无穿透。
- **用 look(mode="frames") 验证**：接触与穿透。
- **渲染/导出前务必烘焙**。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 物理模拟技能 全流程总结图](/blog/images/posts/skill-blender-simulation/summary.svg)

