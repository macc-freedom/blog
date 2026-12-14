---
title: "Motionmaxxing 动态设计技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "motionmaxxing"]
categories: ["技能收录"]
summary: "以资深动态设计师的水准做动态影片：先找到只有这个品牌能拍的点子，再用实测曲线搭建、用脚本门禁诚实自查。"
cover:
  image: "images/posts/skill-motionmaxxing/cover.svg"
  alt: "Motionmaxxing 动态设计技能 封面图"
  caption: "标题图"
---

## 技能总结

Motionmaxxing 是动态影片导演、设计师与批评家合一的技能。动手画之前先决定：什么点子只有这个品牌能拍、发生在什么世界、每个节拍让观众相信什么、每个镜头如何变成下一个。然后用从 53 个专业复刻逐帧测出的曲线搭建，并用脚本门禁（look.py、lint.mjs）诚实地检查自己的渲染，而不是自我认证。给网站 URL 就抓取品牌（颜色、字体、官方 logo、文案、截图）；有 ElevenLabs key 就写配音稿、配音、配乐、画面声音一起剪。

## 技能目的

让动态影片读起来像资深动态设计师做的，而不是 AI 味的堆砌。

## 技能作用

- **证据**：约 4,300 个实测动作，来自 53 个逐帧精确的专业时刻（编号 M913–M974）、52 部排名过的人类影片、约 30 部盲评 AI 影片，以及用户的 verdicts。
- **好片的 8 条判断**：点子属于品牌；观众在看事情发生；每个节拍导致下一个；强调花在刀刃上；时间会呼吸；声音像品牌；一个世界；有野心（高光时刻值得截图）。
- **绝不交付的 12 项**：页面 chrome / HUD、deck 式排版、通用网页组件 UI、名字第一联想、编造的数据与证明、口号文案、把自家风格当默认、每场景平色底或虚空中小卡片、钉住不动的物件、网页页脚式结尾、自我认证、没看过的片子。
- **工艺法则（53 个时刻上测出）**：每个节拍买一个信念；先展示、再说；镜头交接；切在运动上、不切在静止上；落地减速、离开加速；几乎不淡入；到达从超大缩小；没有死帧；一个片子一个系统；一个焦点在建好的世界里；文字按说话节奏走；演示是物理的。
- **门禁（在渲染上算出，失败就修、绝不争辩）**：G0 渲染存在（look.py）、G1 证明可读（肉眼看 sheet 与静帧）、G2 无空帧（look.py）、G3 结尾卡片短（≤1.4 秒）、G4 每帧一个主角（肉眼）、G5 无页面 chrome（lint.mjs）。
- **工作流 10 步**：工具箱与品味 → 认识品牌（brand.mjs 抓取、看 board.png 与截图、写 inventory 表）→ 一个真实点＋PAGE → 找点子（先写一个，再写至少两个不同种类的，cover-the-logo 与竞品互换测试）→ 设计世界与时间（写 STORYBOARD.md）→ 写稿与配音（voice.py、sync.mjs）→ 先建最难的节拍 → 诚实地看再修（render、look.py、lint.mjs；每张 sheet 帧用一句话描述再判断）→ 声音对画面 → 终版与交付（final.mp4、可编辑 index.html 与强制 NOTE.md）。

## 技能使用方法

1. 跑 providers.sh 检查工具链；读 taste/verdicts.md 与 judgment.md。
2. 认识品牌：brand.mjs 抓取网站，看 board.png 与截图，写 inventory 表。
3. 定 PAGE 与点子：写一个点子，再写至少两个不同种类，过 cover-the-logo 测试。
4. 设计世界与时间：写 STORYBOARD.md，每节拍写 buys、画面、动效、交接。
5. 写稿与配音（可选）：voice.py 配音，sync.mjs 对齐节拍。
6. 先建最难的节拍，再建其余：渲染静帧看，不行先修点子或调度。
7. 诚实检查与交付：render、look.py、lint.mjs 过 G0–G5，修两到三轮；交付 final.mp4、index.html 与 NOTE.md。

### 使用流程图

![Motionmaxxing 动态设计技能 使用流程图](/blog/images/posts/skill-motionmaxxing/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **G0–G5 门禁数字引自 look.py 与 lint.mjs**：G1、G4 肉眼判断并在 NOTE.md 写明；绝不估算数字。
- **绝不自我认证**：没有脚本数字的门禁声称不算通过；没看过的片子不交付。
- **NOTE.md 强制内容**：点子与理由、每节拍买什么、什么是真实的、G0–G5 数字、一句话帧描述、还想改进什么。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Motionmaxxing 动态设计技能 全流程总结图](/blog/images/posts/skill-motionmaxxing/summary.svg)
