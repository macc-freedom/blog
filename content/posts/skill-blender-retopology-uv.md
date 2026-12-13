---
title: "Blender 拓扑与 UV 技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-retopology-uv"]
categories: ["技能收录"]
summary: "拓扑与 UV：自动重拓扑、变形边流、展 UV、纹素密度与 UDIM。"
cover:
  image: "images/posts/skill-blender-retopology-uv/cover.svg"
  alt: "Blender 拓扑与 UV 技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 拓扑与 UV 技能（v1.2.0，MIT）是 Blender 5.3 的拓扑与 UV 技能，执行模型在 blender-core。它覆盖自动重拓扑（Quadriflow、Decimate、平面）、变形边流、接缝、展 UV（Angle Based、Minimum Stretch、Smart）、像素边距打包、纹素密度测量/设置、光照 UV2、UDIM、镜像 UV。

## 技能目的

把雕刻、扫描、AI 网格变成可变形、可贴图、可烘焙的游戏网格，并把 UV 做到引擎友好。

## 技能作用

- **自动重拓扑 auto_retopo.py**：quadriflow（有机道具、静态角色、扫描，干净四边形，先体素重网格保证流形，UV 丢失需重展）、decimate（背景道具、LOD、AI 网格，保留 UV/形状，出三角形，快速）、planar（硬表面 CAD/布尔结果，溶平坦区，保留接缝/锐边/材质/UV 边界）；生成 <name>_low，源隐藏。
- **手工重拓扑**：英雄角色与任何变形网格；新网格对象加 Shrinkwrap 修改器（PROJECT，目标为雕刻），吸附 FACE_PROJECT；LoopTools（5.3 内置）清理循环；自动重拓扑不够格做变形英雄网格，因为边流规则。
- **变形边流规则**：眼口周围同心循环（≥ 3 圈）；每弯曲关节 3 个循环，关节两侧各一圈保体积；极点避开弯曲区放平坦硬区；四边形分布均匀，密度给变形与轮廓需要处；三角形只放隐藏非变形处；角色三角预算（2026）：移动 5–15k、Roblox 身体 ≤ 10.7k、主机/PC 第三人称 30–80k、英雄/电影 100k+。
- **UV 六步**：接缝（藏起来，跟硬边走，圆柱背面切；游戏网格每条硬边（> ~60°）必须为 UV 接缝，否则法线贴图出伪影）→ 展（seams/min_stretch/smart）→ 拉直矩形岛 → 平均岛缩放加像素边距打包（2k→8px、4k→16px、移动 1k→4px）→ 纹素密度（texel_density.py，同一资产内 spread ≤ 1.3）→ 质检（blender-asset-qa 报零面积 UV 面与重叠率）。
- **纹素密度目标表**：第一人称英雄/武器 1024–2048、第一人称环境 512–1024、第三人称游戏 512（主机/PC）/256（移动）、俯视/策略 128–256、Roblox 约 256–512；同一场景共用一个密度，英雄资产可放宽到 2 倍。
- **特殊情况**：镜像/堆叠 UV（烘焙时把重复岛移 +1U 再移回）；光照 UV2（--lightmap，无重叠、全在 0–1 内、边距宽）；UDIM（影视/英雄，1001+ 瓦片）；trim sheet（岛缩放到 trim 行）；Roblox（恰好一个 UV 集，全在 0–1 内，重叠允许）。

## 技能使用方法

1. 选重拓扑方式：自动（auto_retopo.py --method quadriflow/decimate/planar）或手工（Shrinkwrap 加吸附，英雄角色与变形网格必须手工）。
2. 守变形边流：眼口 ≥ 3 圈同心循环，每弯曲关节 3 个循环，极点避开弯曲区，密度给变形与轮廓处。
3. 画接缝：藏在腋下、腿内侧、脑后、部件下；每条硬边（> ~60°）必须为 UV 接缝；uv_pack.py --seams-from-sharp 60 可自动做。
4. 展 UV 并打包：--method seams/min_stretch/smart；拉直矩形岛；平均岛缩放后按像素边距打包（2k→8px）。
5. 测纹素密度：texel_density.py --res 2048，同一资产内 spread ≤ 1.3；--set 设目标密度，fits_0_1 为假则改分辨率或密度。
6. 质检与特殊处理：blender-asset-qa 查零面积 UV 与重叠；需要时做光照 UV2、UDIM 或 trim sheet；镜像 UV 烘焙时移 +1U。

### 使用流程图

![Blender 拓扑与 UV 技能 使用流程图](/blog/images/posts/skill-blender-retopology-uv/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **纹素密度**：同一资产内 spread ≤ 1.3。
- **质检**：blender-asset-qa 的零面积 UV 面与重叠率通过。
- **角色三角预算对照目标平台**：移动 5–15k、Roblox 身体 ≤ 10.7k 等。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 拓扑与 UV 技能 全流程总结图](/blog/images/posts/skill-blender-retopology-uv/summary.svg)

