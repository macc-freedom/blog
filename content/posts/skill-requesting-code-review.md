---
title: "Requesting Code Review 代码评审技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "requesting-code-review"]
categories: ["技能收录"]
summary: "任务后、重大功能后、合并前必请评审：给评审员精确上下文，不给整段会话历史。"
cover:
  image: "images/posts/skill-requesting-code-review/cover.svg"
  alt: "Requesting Code Review 代码评审技能 封面图"
  caption: "标题图"
---

## 技能总结

Requesting Code Review 是一套请代码评审的技能：通过派一个评审子代理，在问题扩散前抓住它们。核心原则是早评审、常评审。评审员拿到的是精确拼好的上下文——改了什么、应该做什么、起止提交——绝不是整段会话历史。

## 技能目的

让评审在问题扩散前发生：每任务后、重大功能后、合并前都审一遍，而不是攒到最后。

## 技能作用

- **必须评审的时机**：子代理驱动开发中的每个任务之后、完成重大功能之后、合并到主分支之前。
- **可选但有价值的时机**：卡住了需要新视角、重构前要个基线检查、修完复杂 bug 之后。
- **请评审三步**：先取 git 起止 SHA（`BASE_SHA` 用 `git merge-base origin/main HEAD` 或上一个提交，`HEAD_SHA` 用当前提交）；再按 `code-reviewer.md` 模板派 `general-purpose` 评审子代理，填上改动描述、计划或需求、起止 SHA；最后按反馈行动。
- **按级处理反馈**：Critical 立即修，Important 修完再继续，Minor 记下来以后处理；评审员错了就用技术理由反驳并出示代码或测试证据。
- **红线**：不因“简单”跳过评审；不忽略 Critical；不带着未修的 Important 继续；不跟正确的技术反馈争辩。
- **示例**：完成“加 `verifyIndex()` 与 `repairIndex()` 及 4 种问题类型”任务后，取 Task 1 的提交作 BASE、当前 HEAD 作 HEAD 派评审；评审返回“架构干净、测试真实；Important：缺进度提示；Minor：上报间隔用了魔法数字 100；结论：修完可继续”。

## 技能使用方法

1. 确认评审时机：每任务后、重大功能后、合并前必须评审。
2. 取起止 SHA：BASE 用 merge-base 或上一个提交，HEAD 为当前。
3. 派评审子代理：按 code-reviewer.md 模板填描述与需求。
4. 只给精确上下文：给评审员差异与需求，不给整段会话历史。
5. 按级处理反馈：Critical 立修，Important 修完再继续。
6. 评审员错了就反驳：用技术理由与代码证据反驳并要求澄清。

### 使用流程图

![Requesting Code Review 代码评审技能 使用流程图](/blog/images/posts/skill-requesting-code-review/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **评审结论验收**：评审员给出优缺点、按级分类的问题与“是否可以继续”的结论；Critical 与 Important 未处理完不得继续。
- **上下文验收**：评审员只拿到精确拼好的上下文（描述、需求、起止 SHA、差异），而不是整段会话历史——这是为了不烧掉协调者自己的上下文窗口。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Requesting Code Review 代码评审技能 全流程总结图](/blog/images/posts/skill-requesting-code-review/summary.svg)
