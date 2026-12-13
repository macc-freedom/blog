---
title: "Obsidian Markdown 技能"
date: 2026-12-12T23:20:00+08:00
draft: false
tags: ["技能收录", "obsidian-markdown"]
categories: ["技能收录"]
summary: "写出能在 Obsidian 里正确渲染的笔记：wikilink、嵌入、callout、属性、标签、高亮、数学公式与图表。"
cover:
  image: "images/posts/skill-obsidian-markdown/cover.svg"
  alt: "Obsidian Markdown 技能 封面图"
  caption: "标题图"
---

## 技能总结

Obsidian Markdown 是官方 Obsidian 技能之一，专门负责创建和编辑 Obsidian 风味 Markdown。Obsidian 在 CommonMark 与 GFM 的基础上扩展了 wikilink、嵌入、callout、属性、注释等语法，这个技能只覆盖这些 Obsidian 专属扩展，标准 Markdown（标题、加粗、列表、表格等）默认已会。

## 技能目的

让写出来的 `.md` 笔记在 Obsidian 里渲染正确，链接能自动跟踪重命名，嵌入、标注、属性都能按 Obsidian 的规则工作，而不是写成“通用 Markdown 但在 Obsidian 里半残”的样子。

## 技能作用

- **内部链接（wikilink）**：`[[笔记名]]`、`[[笔记名|显示文字]]`、`[[笔记名#标题]]`、`[[笔记名#^块 ID]]`、`[[#同笔记标题]]`；链接按文件名解析，别名本身不能单独成链。
- **嵌入**：链接前加 `!` 即可嵌入整篇笔记、某个章节、图片（可指定宽度）、PDF 指定页、音频、视频与搜索结果。
- **Callout**：`> [!note]` 等语法，支持自定义标题与折叠（`-` 默认折叠、`+` 默认展开），常用类型有 note、tip、warning、info、example、quote、bug、danger、success、failure、question、abstract、todo。
- **属性（frontmatter）**：标题、日期、标签、别名、CSS 类等，写在文件顶部。
- **标签**：行内 `#标签` 与嵌套 `#层级/标签`，至少含一个非数字字符，空格会截断标签。
- **注释与高亮**：`%%注释%%` 在阅读视图隐藏；`==高亮==`，Obsidian 1.14.1 起支持 `==🔴红色高亮==` 等彩色高亮。
- **数学与图表**：行内与块级 LaTeX 公式，Mermaid 流程图（节点可加 `internal-link` 样式链回笔记）。
- **脚注**：`[^1]` 与行内 `^[内容]` 两种写法。

## 技能使用方法

按技能文件的工作流操作：

1. 先在文件顶部写 frontmatter，填标题、标签、别名等属性。
2. 用标准 Markdown 写结构，再按需加入 Obsidian 专属语法。
3. 关联笔记用 `[[wikilink]]`（Obsidian 会自动跟踪重命名），外部网址才用标准 `[文字](链接)`。
4. 需要引用别处内容时用 `![[嵌入]]`，需要强调信息时用 callout。
5. 最后在 Obsidian 阅读视图里确认渲染正确。
6. 细节上注意：表格里的 wikilink 别名竖线要写成 `[[笔记\|别名]]`，否则会被当成表格分隔符；表格前要留空行；块 ID 对段落直接追加 `^id`，对列表和引用要另起一行写。

### 使用流程图

![Obsidian Markdown 技能 使用流程图](/blog/images/posts/skill-obsidian-markdown/steps.svg)

## 技能成果展示

技能文件给了一个完整示例笔记（Project Alpha），同时用到 frontmatter、wikilink、callout、高亮、任务列表、数学公式、图片嵌入与跨笔记引用，可直接作为“合格笔记”的样子对照。技能文件还引用了 Obsidian 官方文档（Obsidian Flavored Markdown、内部链接、嵌入、Callout、属性）作为依据。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Obsidian Markdown 技能 全流程总结图](/blog/images/posts/skill-obsidian-markdown/summary.svg)
