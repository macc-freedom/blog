---
title: "Video QA 视频质检技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "video-qa"]
categories: ["技能收录"]
summary: "每个 AI 片段播出前都要评审：对照简报、逐帧取证、检查接合处，只给播出、返修或剪掉三种结论。"
cover:
  image: "images/posts/skill-video-qa/cover.svg"
  alt: "Video QA 视频质检技能 封面图"
  caption: "标题图"
---

## 技能总结

Video QA 是 AI 生成片段的质检技能。每个 AI 片段播出前都要评审，不是“看过”，而是“评审过”：对照简报，关键处逐帧，有书面结论。评审很短，但要写下来，因为“看着还行”是坏镜头混进终剪的方式。

## 技能目的

在片段播出前决定它的去留：播出、返修还是剪掉，不留“也许剪辑里能用”的第四个选项。

## 技能作用

- **对照简报检查**：分镜简报就是规格（`references/qa-checklist.md`），片段要么完成它的故事任务，要么没有，其余都是次要的；缺陷按 `references/failure-taxonomy.md` 命名，每个缺陷对应一个修复。
- **拉帧证据**：片段边界与关键节拍的 contact sheet（`references/frame-evidence.md`、`scripts/contact_sheet.py`）；量大时先跑 embedding triage（`references/automated-identity-qa.md`、`scripts/identity_score.py`），人工评审失败项加通过项抽样；眼睛会漏掉静帧能抓住的漂移。
- **检查接合处**：每个剪辑点的连续性（`references/continuity.md`）：地理、光线、服装、屏幕方向。
- **写结论**：播出、返修（写明要改的唯一变量）或剪掉，没有第四种，没有“也许剪辑里能用”。
- **不可动摇的规则**：简报就是规格（“片段不错”不算通过）；查尾巴（AI 片段向末尾退化，最难看的是最后两秒，不是最初两秒）；一次返修只改一个变量；两次不过就重新规划（简化、缩短、改图生视频或剪掉）；写下来（片段 ID、结论、哪里错、改了什么——这份日志到项目结束会成为最有价值的文档）。

## 技能使用方法

1. 对照简报检查：按 qa-checklist.md，缺陷按 failure-taxonomy.md 命名。
2. 拉帧证据：边界与关键节拍出 contact sheet；量大先跑 embedding triage。
3. 检查接合处：地理、光线、服装、屏幕方向。
4. 写结论：播出、返修（写明唯一变量）或剪掉。
5. 返修只改一个变量；两次不过就重新规划镜头。
6. 写下评审日志：片段 ID、结论、问题、改动。

### 使用流程图

![Video QA 视频质检技能 使用流程图](/blog/images/posts/skill-video-qa/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **结论唯一性**：每个片段有书面结论，只能是播出、返修或剪掉三者之一。
- **返修纪律**：返修单上只写一个变量；失败两次的镜头重新规划，而不是第三次改提示词。
- **评审日志**：片段 ID、结论、问题、改动全部写下来，这份日志是项目结束时最有价值的文档。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Video QA 视频质检技能 全流程总结图](/blog/images/posts/skill-video-qa/summary.svg)
