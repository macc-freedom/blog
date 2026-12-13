---
title: "Obsidian Bases 技能"
date: 2026-12-12T23:20:00+08:00
draft: false
tags: ["技能收录", "obsidian-bases"]
categories: ["技能收录"]
summary: "把 Obsidian 笔记变成数据库：.base 文件配筛选、公式与五种视图，表格卡片看板随手可得。"
cover:
  image: "images/posts/skill-obsidian-bases/cover.svg"
  alt: "Obsidian Bases 技能 封面图"
  caption: "标题图"
---

## 技能总结

Obsidian Bases 是官方 Obsidian 技能之一，用于创建和编辑 Obsidian Bases（`.base` 文件），把 Vault 里的笔记组织成类似数据库的视图。核心是三件套：筛选（filters）决定哪些笔记出现，公式（formulas）算出新属性，视图（views）决定怎么展示。文件本身是合法的 YAML。

## 技能目的

让笔记不再只是“按文件夹翻”，而是能按标签、文件夹、属性、日期筛出来，再按表格、卡片、列表、地图或看板呈现，变成可查询、可汇总、可拖拽管理的工作台。

## 技能作用

- **筛选**：全局或分视图筛选，支持单个条件、`and` / `or` / `not` 组合与嵌套，运算符有 `==`、`!=`、`>`、`<`、`>=`、`<=`、`&&`、`||`、`!`，常用函数如 `file.hasTag()`、`file.inFolder()`、`file.hasLink()`。
- **公式**：在 `formulas` 里定义计算属性，如 `total: "price * quantity"`、条件 `if(done, "✅", "⏳")`、日期运算 `(date(due_date) - today()).days`；注意日期相减得到的是 Duration 类型，要先取 `.days`、`.hours` 等数字字段再做数值运算。
- **属性**：三类属性——笔记属性（frontmatter，如 `note.author`）、文件属性（`file.name`、`file.mtime`、`file.tags`、`file.links` 等）、公式属性（`formula.xxx`）；在顶层 `properties:` 里给笔记属性起显示名时必须写 `note.` 前缀，否则会被忽略。
- **汇总**：内置 Average、Min、Max、Sum、Range、Median、Stddev、Earliest、Latest、Checked、Unchecked、Empty、Filled、Unique 等汇总公式，也可自定义。
- **五种视图**：table（表格）、cards（卡片）、list（列表）、map（地图，需经纬度属性与 Maps 社区插件）、kanban（看板，需 Obsidian 1.14+，按 `groupBy` 分组，拖卡片会改对应属性）。
- **排序与分组**：多属性排序（`ASC` / `DESC` 必须大写）、按属性分组、`groupOrder` 指定分组顺序（含 `null` 表示无值分组）。
- **嵌入**：在任意笔记里用 `![[MyBase.base]]` 或 `![[MyBase.base#视图名]]` 嵌入，也可用 ` ```base ` 代码块把 Base 内联写进笔记（此时 `this` 指当前笔记，适合做单笔记的关联视图）。

## 技能使用方法

按技能文件的工作流操作：

1. 在 Vault 里新建 `.base` 文件，写合法 YAML。
2. 用 `filters` 定范围（按标签、文件夹、属性或日期）。
3. 可选：在 `formulas` 里定义计算属性。
4. 配一个或多个视图，`order` 指定显示哪些属性。
5. 校验：确认 YAML 无语法错误、引用的属性与公式都存在。常见坑：含特殊字符的字符串没加引号、公式里引号不匹配、引用了没定义的 `formula.X`。
6. 在 Obsidian 里打开确认渲染正常；如果根本打不开成 Base，先检查设置 → 核心插件里 Bases 是否已开启。
7. 写作细节：公式里含双引号时整个公式用单引号包起来；可能为空的属性用 `if()` 保护；排序方向只能写大写 `ASC` / `DESC`，写成字符串会被静默忽略。

### 使用流程图

![Obsidian Bases 技能 使用流程图](/blog/images/posts/skill-obsidian-bases/steps.svg)

## 技能成果展示

技能文件给了三个完整可直接用的示例：任务跟踪 Base（按标签筛任务，算剩余天数、是否逾期、优先级标签，分“进行中 / 已完成”两个视图）、阅读清单 Base（按 book / article 标签筛，算阅读时长与状态图标，分卡片与表格两个视图）、日报索引 Base（按文件夹与日期格式筛，算大约字数与星期几，取最近 30 条）。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Obsidian Bases 技能 全流程总结图](/blog/images/posts/skill-obsidian-bases/summary.svg)
