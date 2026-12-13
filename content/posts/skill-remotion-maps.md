---
title: "Remotion 地图动画技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "remotion-maps"]
categories: ["技能收录"]
summary: "Remotion 地图动画：静态图、Mapbox、MapLibre、MapTiler、CesiumJS 五种技术路线，每次只选一种、只读该技术的指南。"
cover:
  image: "images/posts/skill-remotion-maps/cover.svg"
  alt: "Remotion 地图动画技能 封面图"
  caption: "标题图"
---

## 技能总结

Remotion Maps（v4.0.549）是 Remotion 的地图动画技能，覆盖静态地图、动画路线与标记、地理讲解、Mapbox、MapLibre、MapTiler、GeoJSON 与 3D 地理飞越。核心规则：按镜头从五种技术里恰好选一种，只读该技术的 `TECHNIQUE.md`；每种技术目录自包含，可单独移除而不影响其他。

## 技能目的

按镜头选一种地图技术，做出静态地图、动画路线、标记或 3D 飞越。

## 技能作用

- **静态地图**：抓一张卫星图挂在 `<Img>` 里，在上面做动画。
- **Mapbox**：需要 Mapbox key；默认样式更好；缩小时可显示圆形地球；带 Eiffel 铁塔这类精美 3D 建筑。
- **MapLibre**：不需要 API key，完全免费；不带 3D 建筑。
- **MapTiler**：用 MapTiler；可在国界、河流、标签等地物上叠加标注。
- **CesiumJS**：穿越地形与山脉的飞行，“飞行模拟器”视角。

## 技能使用方法

1. 按镜头定技术：静态、Mapbox、MapLibre、MapTiler 或 CesiumJS。
2. 只读该技术的 TECHNIQUE.md：不混读其他技术。
3. 准备地图素材或 key：静态图抓卫星图，Mapbox 要 key。
4. 按技术指南实现：路线、标记、飞越按指南做。
5. 在 Studio 里预览：确认地图与标注渲染正确。

### 使用流程图

![Remotion 地图动画技能 使用流程图](/blog/images/posts/skill-remotion-maps/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **验收方式**：只选一种技术、只读该技术的指南；地图与标注在 Studio 里渲染正确。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Remotion 地图动画技能 全流程总结图](/blog/images/posts/skill-remotion-maps/summary.svg)
