---
title: "Remotion 文档查询技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "remotion-docs"]
categories: ["技能收录"]
summary: "查最新 Remotion 文档：Algolia 搜索定位页面，URL 后加 .md 取 Markdown 源码，按现行文档实现。"
cover:
  image: "images/posts/skill-remotion-docs/cover.svg"
  alt: "Remotion 文档查询技能 封面图"
  caption: "标题图"
---

## 技能总结

Remotion Docs（v4.0.549）是 Remotion 的文档查询技能，教如何发现并阅读最新的 Remotion 文档。核心方法：用 Algolia 搜索 API 定位文档页，再把文档 URL 后加 `.md` 取 Markdown 源码，按现行文档而不是凭记忆实现。

## 技能目的

查到最新、最准的 Remotion 文档，避免凭记忆用上已变的 API。

## 技能作用

- **搜索文档**：用 Algolia 搜索 API 查 `remotion` 索引，搜要找的概念或 API；每条结果含 `url` 字段，指向对应的文档页。
- **取 Markdown 源码**：任意 Remotion 文档 URL 后加 `.md`，即可取到该页的 Markdown 源码，省 token。
- **工作流**：先搜索概念或 API → 从结果里挑最相关的 URL → 取 `.md` 读全文 → 按现行文档实现。

## 技能使用方法

1. 用 Algolia 搜索：查要找的概念或 API。
2. 挑最相关的 URL：从搜索结果里选页面。
3. 取 `.md` 源码：URL 后加 `.md` 读 Markdown 全文。
4. 按现行文档实现：不用记忆中的旧 API。
5. 不相关时切回：不相关就加载最佳实践技能。

### 使用流程图

![Remotion 文档查询技能 使用流程图](/blog/images/posts/skill-remotion-docs/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **验收方式**：搜索 → 挑 URL → 读 `.md` → 按现行文档实现；实现依据的是刚读到的文档，而不是记忆。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Remotion 文档查询技能 全流程总结图](/blog/images/posts/skill-remotion-docs/summary.svg)
