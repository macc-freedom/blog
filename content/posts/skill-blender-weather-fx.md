---
title: "Blender 天气特效技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-weather-fx"]
categories: ["技能收录"]
summary: "天气特效：循环雨雪尘埃、潮湿水洼、积雪与闪电。"
cover:
  image: "images/posts/skill-blender-weather-fx/cover.svg"
  alt: "Blender 天气特效技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 天气特效技能（v1.2.0，MIT）是 Blender 5.3 的天气特效技能，执行模型在 blender-core；天空、太阳/月亮、雾与情绪来自 blender-time-of-day，先跑 scene_mood.py 再加天气；渲染设置在 blender-rendering。它覆盖循环几何节点雨、雪、尘、灰与余烬（带地面命中与水花）、潮湿表面、带动画涟漪的水洼、墙面水痕、积雪（着色器加真实积雪几何）、带多段闪光与闪电的风暴闪电、引擎就绪天气遮罩。

## 技能目的

让雨夜、雪景、潮湿街道与风暴在画面里可信，且能循环播放。

## 技能作用

- **一键**：precipitation.py --type rain --intensity heavy --ground Street Roofs --wind 2 0；surface_weather.py --objects Street Car Walls --wetness 0.7 --puddles 0.4 --ripples 1 --streaks 0.5；lightning.py --flashes 2 --strokes 3；雪：--type snow --intensity moderate --ground Terrain；积雪：--snow 0.8 --snow-depth 0.06；--remove 精确还原；雨夜配方：scene_mood.py --time night --fog-visibility 250 → 雨 → 潮湿加水洼 → 闪电；夜里雨与水洼最卖座：潮湿表面反射每个实用灯。
- **precipitation.py（雨、雪、尘、灰、余烬）**：在 ENV_Weather_<Type> 上建几何节点修改器；盒子覆盖相机在帧范围内的视野（世界固定，移动相机不拖雨）；无相机时覆盖 18 米盒子；地面为 --ground 对象最低顶面；无缝循环且无模拟：每粒子每循环存活 N 个整次，末帧加 1 等于首帧，可单独渲染任意帧，无头可用；真实速度：雨 7 m/s（大/风暴 9）、雪 1、灰 0.6、尘 0.15、余烬上升 1.5，配 --wind X Y（m/s）；地面：对 --ground 对象射线检测，首命中即停（屋顶、雨棚、街道），雨在命中处按表面法线生成持续 80ms 的水花冠；雨为 3 面雨丝（长 = 速度 × 半帧，180° 快门），沿行进方向对齐，关动态模糊更便宜且观感相同；距相机 1.5 米内粒子隐藏（Near Clear），视口显示 10%（Viewport Fraction），渲染 100%；密度（粒子/m³）：雨 5/15/40/80、雪 10/30/80/160，可用 --density 覆盖，总数受 --max-count（40 万）上限，超限警告；全部值保留为修改器输入（Count、Speed、Wind、Lives、Particle Size、Streak Length、Sway、Ground、Splash...），调那里而非重跑。
- **surface_weather.py（潮湿、水洼、涟漪、水痕、积雪）**：在每个 Principled BSDF 前放一个 ENV_Weather 着色器组，记录原始值，--remove 精确恢复链接与数值；潮湿（Lagarde 模型）：多孔反照率变暗（最多 55% × --porosity），粗糙度下降，加水膜作 Coat；孔隙率沥青/混凝土/木/织物 0.6–0.9，金属/玻璃/塑料 0.1–0.2；水洼：朝上面上的域扭曲世界空间噪波，覆盖率约 --puddles，特征尺寸 --scale（米，默认 3），洼内全 Coat、镜面 Coat 粗糙 0.02、基底法线压平（水填裂缝）；涟漪：扩张环，每约 17cm 一格，由 frame 驱动器驱动（简单表达式，无需自动运行脚本），只在水洼内显示；水痕：墙面垂直噪波加 Coat 流痕；积雪：朝上面覆盖加噪波边缘，反照率 0.9、粗糙 0.6、细凹凸；--snow-depth 用 ENV_SnowCover 几何节点修改器加真实厚度：朝上面细分后按噪波高度向上挤出且永不为零，无 z-fighting；用带次表面的 ENV_M_Snow 材质；--vertex-mask 写 ENV_Weather 颜色属性（R 水洼、G 积雪、B 墙面）供引擎着色器。
- **lightning.py**：一次闪击为 3 次回击，间隔约 50ms（至少隔 2 帧，24fps 下闪烁可读），每次峰值后 2 帧衰减；--strokes、--flashes 或 --frames 定时间；闪光为冷色 ENV_Storm_Flash 太阳（12° 柔和），对场景主光键控（×2.5）；ENV_Storm_Bolt 为分支自发光曲线（中点位移加 4 分支），与闪光同键；默认 300 米外、入画且偏中；世界背景强度同闪（--no-sky 跳过）；关键帧用 LINEAR 插值（闪光须突变，不缓动）。
- **规则**：雨只在背光或侧光衬暗背景时可见，前面打光雨会消失，实用灯或亮天空放雨后；叠层：雾（大气）加雨丝（中层）加水花/涟漪（地面）加潮湿反射，单层显假；真实尺寸强制（速度、密度、水洼尺寸均按米）；最终分辨率渲染检查（雨密度与雨丝可见度在视口不显示：10% 数量、无雾）；雪几何要导出时跑 blender-asset-qa。
- **游戏与实时**：天气是引擎系统（Unreal Niagara、Unity VFX Graph、Roblox ParticleEmitter）；从 Blender 导出遮罩：顶点色属性（--vertex-mask）或烘焙贴图（blender-texture-baking 自烘焙潮湿材质），加积雪覆盖网格；细节在 references/realtime-engines.md，物理值与外观库在 references/weather-values.md。

## 技能使用方法

1. 先跑 scene_mood.py 定天空与雾（如 --time night --fog-visibility 250），再加天气。
2. 降水：precipitation.py --type rain --intensity heavy --ground Street Roofs --wind 2 0；雪用 --type snow --intensity moderate --ground Terrain。
3. 地面天气：surface_weather.py --objects Street Car Walls --wetness 0.7 --puddles 0.4 --ripples 1 --streaks 0.5；积雪加 --snow 0.8 --snow-depth 0.06。
4. 闪电：lightning.py --flashes 2 --strokes 3；关键帧 LINEAR 插值，闪光须突变。
5. 叠层检查：雾加雨丝加水花/涟漪加潮湿反射；雨放背光或侧光衬暗背景；最终分辨率渲染检查。
6. 引擎用：导出遮罩（--vertex-mask 顶点色或自烘焙贴图）加积雪覆盖网格；--remove 可精确还原。

### 使用流程图

![Blender 天气特效技能 使用流程图](/blog/images/posts/skill-blender-weather-fx/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **循环**：末帧加 1 等于首帧，可单独渲染任意帧。
- **雨在命中处生成持续 80ms 的水花冠**；总数超 --max-count（40 万）时警告。
- **最终分辨率渲染检查**：雨密度与雨丝可见度只在渲染里判断。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 天气特效技能 全流程总结图](/blog/images/posts/skill-blender-weather-fx/summary.svg)

