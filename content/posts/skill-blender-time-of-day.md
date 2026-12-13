---
title: "Blender 时间氛围技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-time-of-day"]
categories: ["技能收录"]
summary: "时间与氛围：实测天空加太阳做黎明、正午、黄昏、夜晚、雾效与风格化情绪。"
cover:
  image: "images/posts/skill-blender-time-of-day/cover.svg"
  alt: "Blender 时间氛围技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 时间氛围技能（v1.2.0，MIT）是 Blender 5.3 的时间与氛围技能，执行模型在 blender-core，工作室与产品布光在 blender-lighting-lookdev，渲染设置在 blender-rendering，雨、雪、潮湿与闪电在 blender-weather-fx。它覆盖实测天空加太阳的黎明、上午、正午、黄金时刻、日落、蓝调时刻、阴天、夜/月光（星与城市辉光）、曝光平衡、按能见度的高度雾、丁达尔光、Cycles vs EEVEE 体积、合成器调色、风格化情绪（赛博朋克霓虹、恐怖、水下、沙漠）。

## 技能目的

让昼夜与氛围在物理上站得住脚，而不是只加个蓝色滤镜。

## 技能作用

- **一键**：scene_mood.py --time golden（太阳 6°、暖、长影）；--time night --fog-visibility 250（月光加星加薄雾）；--time noon --overcast 0.8（柔和灰天）；--mood cyberpunk（无月、霓虹轮廓光对、雾、辉光）；--time morning --fog-visibility 120 --fog-height 4（谷雾）；时间：noon morning afternoon golden sunrise sunset blue_hour night moonless；情绪：cyberpunk horror underwater desert（各有默认值，显式标志可覆盖）；--elevation/--heading 覆盖太阳（负值在地平线下）；不传 --heading 时太阳在相机视向 135° 处，给侧/背光显形，正面光显平。
- **脚本建 ENV_World、ENV_Mood 集合**（太阳或月亮、雾盒、点缀灯），情绪另建 ENV_Grade（合成器树）；对象不动，重跑替换全部自建内容；返回主光强度、颜色、高度角、曝光与警告。
- **物理正确性**：天空用 ShaderNodeTexSky MULTIPLE_SCATTERING（5.0+；SINGLE_SCATTERING 为旧 Nishita），sun_disc=False（5.3 开启的日盘也会发光，等于多一盏太阳）；太阳用 Sun 灯（两引擎都有锐阴影）；灯色与相对天空的强度来自实测表（按 Blender 5.2 自身天空模型量取，5.3 复核在 0.1% 内；日落太阳约 [1.0, 0.22, 0]，正午约 [1.0, 0.86, 0.68]）；正午太阳约 4 W/m²，灰卡 0.18 在 AgX 曝光 0 下；曝光平衡：每预设在地面与向阳墙之间测灰卡，再缩放环境光使灰卡落到预设亮度（正午 1.0、黄金 0.85、日落 0.7、蓝调 0.35、夜 0.2、无月 0.1），实用灯保持常用瓦数；物理替代 --use-exposure 把差值放 view_settings.exposure，返回 practical_scale，灯瓦数乘它保外观。
- **夜晚**：月亮为 0.3 W/m² 的 Sun 灯（35°，冷色 [0.72, 0.82, 1.0]；月光物理约 4100K，因 Purkinje 位移显蓝）；夜空为天顶渐变、地平线城市辉光（钠灯橙，赛博朋克品红）与仅相机射线可见的星。
- **雾**：场景与相机周围的盒体积，密度 = 3.912/能见度（Koschmieder，能见度米 → 每米消光）；--fog-height 加指数地面雾；曝光补偿雾中损失的光（最多 4 EV），雾保持浓而不只变暗；相机看到的背景向雾色混合。
- **雾与体积表**：晴空/远雾 5000–20000m、霾/沙漠尘 1000–3000、薄雾 500–1000、雾 100–500、浓雾/恐怖 20–60、水下（清到浑）30→8；丁达尔光需四要素（强主光、遮挡物、前向散射 --fog-anisotropy 0.6–0.85、EEVEE use_volumetric_shadows，脚本打开）；Cycles 5.x 体积默认零散射（无偏，无步长），volume_biased=True 回到光线步进；EEVEE 体积为 froxel（volumetric_tile_size 4→2 提细节，volumetric_end 须盖住雾）；廉价远雾不用体积：Mist 通道加合成器混合。
- **规则**：先定光向（侧/背），再定时间；低太阳（黄金、日落）为长影与暖主光配冷天空补光，最上镜组合；夜晚不是“蓝色调”：保持对比（硬月影、暖实用灯光池、暗剪影），降饱和，加实用光源；实用灯用真实色温（钠灯 2000K、钨丝 2700K、暖 LED 3000K、中性 LED 4000K、霓虹作自发光管）；视图变换保持 AgX（脚本设，另加 AgX - Punchy 等情绪观感），--keep-view 保留自有设置；每种情绪用渲染验证而非视口（雾、星、辉光只在渲染输出里出现），用 blender-rendering 的 render_batch.py --preset preview。

## 技能使用方法

1. 先定光向（侧/背），再定时间；低太阳配暖主光与冷天空补光最上镜。
2. 跑 scene_mood.py：--time golden/night/noon/morning，或 --mood cyberpunk/horror/underwater/desert；--elevation/--heading 可覆盖太阳。
3. 加雾：--fog-visibility 按表选能见度（薄雾 500–1000、雾 100–500、浓雾 20–60）；--fog-height 加地面雾。
4. 夜晚加实用灯：按真实色温（钠灯 2000K、钨丝 2700K、暖 LED 3000K），保持对比与暖光池，勿只加蓝调。
5. 丁达尔光：强主光、遮挡物、前向散射 0.6–0.85、EEVEE 体积阴影；远雾便宜做法用 Mist 通道加合成器。
6. 渲染验证：render_batch.py --preset preview 渲一帧，雾、星、辉光只在渲染里出现；换引擎不用重跑（脚本同时设 EEVEE 与 Cycles 体积设置）。

### 使用流程图

![Blender 时间氛围技能 使用流程图](/blog/images/posts/skill-blender-time-of-day/steps.svg)

## 技能成果展示

技能文件给出了一项可量化的实测数据（太阳颜色与强度表按 Blender 5.2 自身天空模型量取，5.3 复核在 0.1% 内），除此之外没有给出其他实测数据或截图，因此不编造数字；验收方式如下：

- **每预设灰卡亮度**：正午 1.0、黄金 0.85、日落 0.7、蓝调 0.35、夜 0.2、无月 0.1。
- **雾密度 = 3.912/能见度**；曝光补偿最多 4 EV。
- **每种情绪用渲染验证而非视口**。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 时间氛围技能 全流程总结图](/blog/images/posts/skill-blender-time-of-day/summary.svg)

