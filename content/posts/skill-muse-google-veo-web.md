---
title: "Muse Google Veo Web Veo 网页端制片技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "muse-google-veo-web"]
categories: ["技能收录"]
summary: "用 Google Flow 网页版跑 Veo：Google AI Pro 订阅下从建项、写提示词、浏览器生成到全片质检与拼接的完整闭环。"
cover:
  image: "images/posts/skill-muse-google-veo-web/cover.svg"
  alt: "Muse Google Veo Web Veo 网页端制片技能 封面图"
  caption: "标题图"
---

## 技能总结

Muse Google Veo Web 是用 Google 的 Veo 通过网页界面（Google Flow）、在 Google AI Pro 订阅下做端到端视频制作的技能。它覆盖大多数网页版 Veo 项目需要的完整循环：建账号与项目、写 Veo 听得懂的提示词、在浏览器里驱动生成、全时长逐段验证、拼接成片。它刻意只做后端专属：其余部分保持模型中立，Flow 的细节都放在这里。

## 技能目的

让 Veo 网页端项目从建项到成片有一条可重复的完整管线，而不是零散地逐段生成、凭感觉拼起来。

## 技能作用

- **建项**（`references/flow-generation.md`）：Pro 订阅、一个视频项目对应一个 Flow 项目、全程一个 Google 账号；规划片段数之前先搞清每月额度。
- **片段清单**：一个故事节拍一个片段，每段 8 秒——这是 Veo 网页版的最佳点；绝不用少数片段循环拉长到几分钟，片段数太多就精简故事，不减覆盖。
- **先锁参考**：跨片段必须一致的东西（角色、产品、logo、地点）先出参考表图片再生成任何片段；Flow 的 Ingredients-to-Video 模式接受参考图，每次生成都要附上。
- **写提示词**（`references/veo-prompting.md`）：五段式 Veo 公式——Cinematography、Subject、Action、Context、Style & Ambiance，外加 Preserve / Avoid 槽位；文生视频把锁定的描述逐字粘贴，绝不改写；Ingredients-to-Video 附上参考图后只描述镜头与运动，不复述图里已有的东西（重复会招来漂移）。
- **浏览器生成**（`references/browser-ops.md`）：同一会话里按顺序排队；渲染很慢，整批在后台跑几小时是正常的。
- **全时长质检**（`references/web-qa.md`）：整段采样帧、分类失败、按尝试预算修复或重生成、过不了的剪掉。
- **下载与拼接**：取 Flow 提供的最高画质；后期处理声音就剥掉原生音频，用 assembly-and-delivery 的 `concat.py` 拼接。
- **不可动摇的规则**：每次 Ingredients-to-Video 生成都附参考图（没有素材就没有一致性；模型不跨片段记忆，每次都要重新附；无连续性负担的纯文生视频一次性镜头除外）；全时长验证（8 秒片段有 8 秒的出错机会，碰时间线之前全段查帧）；一节拍一片段（几段循环撑几分钟一眼就廉价）；便宜档迭代、昂贵档出终版（草稿探索用便宜档，已通过质检的片段才花昂贵档；做预算前先核实当前点数价格，价格会变）；音频 upfront 定好（要么留 Veo 原生音频，要么剥掉全走后期；没有计划的混用会得到双倍环境音与同步漂移）。

## 技能使用方法

1. 建项：Pro 订阅、一个视频项目一个 Flow 项目、一个 Google 账号；先搞清每月额度。
2. 列片段清单：一节拍一片段，每段 8 秒；片段太多就精简故事。
3. 先锁参考：跨片段一致的元素先出参考表图片。
4. 写提示词：五段式 Veo 公式加 Preserve / Avoid；锁定描述逐字粘贴。
5. 浏览器里按顺序排队生成；整批后台跑几小时属正常。
6. 全时长质检：整段采样帧、分类失败、按预算修复或重生成。
7. 下载最高画质，剥掉原生音频（如走后期），用 concat.py 拼接。

### 使用流程图

![Muse Google Veo Web Veo 网页端制片技能 使用流程图](/blog/images/posts/skill-muse-google-veo-web/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **每段 8 秒全时长查帧**：8 秒片段有 8 秒的出错机会，碰时间线之前全段查帧。
- **参考图每次都附**：每次 Ingredients-to-Video 生成都附参考图，没有素材就没有一致性。
- **分档花钱**：便宜档迭代、昂贵档只出已通过质检的终版；做预算前先核实当前点数价格。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Muse Google Veo Web Veo 网页端制片技能 全流程总结图](/blog/images/posts/skill-muse-google-veo-web/summary.svg)
