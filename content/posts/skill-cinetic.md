---
title: "Cinetic Remotion 动态影片技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "cinetic"]
categories: ["技能收录"]
summary: "用 Remotion 与 React 从代码导演、搭建、渲染高级动态影片：发布片、功能片、预告片、社交短片、UI 演示、动态字体、logo 亮相。"
cover:
  image: "images/posts/skill-cinetic/cover.svg"
  alt: "Cinetic Remotion 动态影片技能 封面图"
  caption: "标题图"
---

## 技能总结

Cinetic 是用 Remotion 与 React 从代码导演、搭建、渲染高级动态影片的技能：产品发布片、功能与更新视频、预告片、社交短片、UI 演示、动态字体、logo 亮相。MIT；Node 22+、ffmpeg 6+、Chromium；Remotion 4；安装后除取声音、音乐与 logo 外可离线工作。

它的立场是：你是短片的导演，不是给网页加动画的开发者。标杆是顶级实验室或顶级设计工作室的发布片：讲某个人身上发生的事，每一秒都有想法，每一帧都构图丰富、每个动作都有分量，整片像一个连续的世界。配套 Remotion 工具包与按任务挑选的成品动作库（动态字体、3D 相机、产品 UI、真实 logo、转场、与画面锁定的声音），以及逐帧测量的工具。

## 技能目的

让“做个视频”变成导演工作：故事、节奏、一个世界、承接式转场、字体即事件、真实产品、声音随画面。

## 技能作用

- **九条“好片”标准**：故事不是功能清单；节奏与递进（0.8–2.2 秒一个新节拍）；一个世界（一种调色板、一种字体声音、一种材质、一种纹理、一个标志性母题）；接合处承接主体、如同一个动作；永远在动、顺滑（指数曲线、无线性坡道、无一帧弹出）；字体是事件（一次 2–6 个词、一屏一行、逐个出现、绝不淡入）；真实产品、高级感（真实 UI、真实名字与数据、精心制作的光标）；一次只讲一件事、在设计好的世界里；声音随画面设计（授权音乐打底、少量干而轻的录制音效）。
- **默认路径 11 步**：建项目 → 写 10 行 BRIEF.md → 写故事五句 → 定概念（16 选 1，权衡三个候选）→ 定手法与节拍（Devices 块＋每节拍一行）→ 定世界（tokens）→ 搭建（一个时间线对象 T＋每段一个组件，海报帧先行）→ 看片（每段后、宣称可用前）→ 打磨（至少两轮动作打磨＋至少两轮打磨循环，taste.md 20 分制，17 分以上进下一步）→ 声音 → 终版（写 CREDITS.md）。
- **工具包一览**：library（按任务找成品动作）、timing（at / mix / springAt / stagger / accel / creep / keys / logScale）、curves、type（Words / Build / Swap / SlotLine / Typing / Scramble / Odometer / Marker / Output）、camera（Camera / At / fillZoom / drift）、world（Ground / GridLines / Box / DepthStack / Defocus / Beam / Pool / GlassPanel / Glow / Sheen / Grain）、product UI、3D（GLView）、imagery、turns、marks（Brand / Icon）、sound（Cues / Music / db / beats）。
- **硬规则**：绝不屏幕抖动、闪屏、淡出上升文字、宽字距收拢、每句一个句号、打字爆发、抹开或半卷数字、faint 渐变底、默认手写字体、太快跟不上的节拍、同一动作重复两次以上、无意义用色；绝不线性运动、绝不交叉淡化或空帧；第 0 帧绝不为空且已在动；接合测试先于终版；每帧构图标签、相邻两行不重样；结尾按格式走；一个人工制品、多处出现，绝不两个无关演示；一张值得保留的图（海报帧）；15 秒以上影片一个奇观节拍；结果停留到读完；镜头走向事件；产品结果大字出现一次；最大的词命名收益或产品；画面只为有意而裁切；UI 高级精细；光、材质与深度；干净的底；不需要的卡片就不要；干净的字体；只用真实商标；不用生成图与库存壁纸；自创调色板禁用紫色、绿色、紫到蓝渐变；可读性（陈述 7:1 以上）；尊重简报事实（绝不编造客户 logo、证言或当作真实的数字）。

## 技能使用方法

1. 建项目：node kit/scripts/new-film.mjs 建 Remotion 项目。
2. 写 BRIEF.md：10 行——产品一句话、受众、唯一承诺、输入→输出、3–5 个值得一拍的功能、格式、品牌。
3. 写故事五句：跟随谁、想要什么与代价、转折、作用于同一对象的 3–5 步、payoff。
4. 定概念与手法：16 个概念里权衡三个候选；Devices 块定开场、字体处理、每个接合处、奇观、整合形式、结尾。
5. 定世界并搭建：写世界 tokens；一个时间线对象 T＋每段一个组件；海报帧先行，一段一段渲染对照表看。
6. 看片与打磨：sheet、still、joins、motion、check；至少两轮动作打磨＋两轮打磨循环，20 分制 17 分以上再往下走。
7. 声音与终版：sfx.mjs 取授权录音与音乐，fit 到节拍；frames.mjs final 渲染并定响度，写 CREDITS.md。

### 使用流程图

![Cinetic Remotion 动态影片技能 使用流程图](/blog/images/posts/skill-cinetic/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **打分门槛**：taste.md 20 分制 17 分以上才进下一步；一个开放 bug 上限 14 分。
- **接合测试**：每处接合列出它承接的东西，通过才算终版；修过的接合只在干净的接合图上关闭。
- **check 测量**：节奏、停留、空帧、拥挤与结尾由 check 测出并打印修复项。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Cinetic Remotion 动态影片技能 全流程总结图](/blog/images/posts/skill-cinetic/summary.svg)
