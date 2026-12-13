---
title: "XLSX 电子表格处理技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "xlsx"]
categories: ["技能收录"]
summary: "用 openpyxl 与 pandas 做表：公式代替死值，recalc 零错误才交付。"
cover:
  image: "images/posts/skill-xlsx/cover.svg"
  alt: "XLSX 电子表格处理技能 封面图"
  caption: "标题图"
---

## 技能总结

XLSX 技能覆盖电子表格（.xlsx / .xlsm / .xltx / .csv / .tsv）的创建、编辑、修复与分析。按任务分工：带公式与格式的创建或编辑用 `openpyxl`，批量数据进出用 `pandas`，快速浏览用 `markitdown`，读模型（公式与值都要）要做两次 `load_workbook`。文件对每份输出定了硬要求，对重算、函数选择和财务模型格式都给了细致的规范。

## 技能目的

产出专业、零公式错误、可重算的电子表格：数字由公式算出而不是写死，改输入就跟着变；交付前必须重算验证，而不是凭感觉交表。

## 技能作用

- **三条路线**：公式与格式用 `openpyxl`；批量数据用 `pandas`；快速看表用 `markitdown`（无单元格坐标，不能据此规划编辑）。
- **每份输出的硬要求**：全程专业字体（Arial、Times New Roman）；零公式错误（`recalc.py` 报 `errors_found` 就不能交付）；用公式、不用写死的结果；按用户规格字面执行（表名、列名、公式原样）；每个假设与硬编码数字都要在读者看得到的地方注明；待填的表要附图例与一行示例值；编辑已有文件要完全沿用它的约定，只写输入格、不动已有公式。
- **强制重算**：`openpyxl` 写入的公式没有缓存值，必须跑 `recalc.py`（LibreOffice 在副本上计算）才能让值落盘；重算通过只证明公式能算，不证明算得对。
- **函数选择**：优先 Excel 2007 时代的函数（`SUMIFS`、`INDEX`、`MATCH`、`IFERROR`、`SUMPRODUCT`）；六个 2007 后的函数（`TEXTJOIN`、`CONCAT`、`IFS`、`SWITCH`、`MAXIFS`、`MINIFS`）必须加 `_xlfn.` 前缀；禁用 `XLOOKUP`、`XMATCH`、`SORT`、`FILTER`、`UNIQUE`、`SEQUENCE`。
- **财务模型规范**：蓝字硬编码输入、黑字公式、绿字跨表链接、红字跨文件链接、黄色填充关键假设；货币、百分比、倍数的数字格式；每个假设单独成格供公式引用。
- **依赖**：`openpyxl`、`pandas`、`markitdown`（预装）、LibreOffice（`soffice`）。

## 技能使用方法

1. 按任务选工具：公式与格式用 `openpyxl`，批量数据用 `pandas`，快速浏览用 `markitdown`。
2. 写公式、不写死值，让表格随输入变化而重算；每个假设单独成格供公式引用。
3. 先写 2–3 个公式，确认取到的值符合预期，再铺开整张表。
4. 跑 `recalc.py` 重算，零公式错误才能交付；报错就按它点名的位置修好再跑。
5. 按规范配格式：专业字体、数字格式（日期、百分比、货币）与财务配色。
6. 编辑已有文件时先找到它的输入格标记，只写那里，不动任何已有公式。

### 使用流程图

![XLSX 电子表格处理技能 使用流程图](/blog/images/posts/skill-xlsx/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **重算验收**：`recalc.py` 报告 `status` 为 `success` 且无错误；带 `error` 键的 JSON 表示什么都没重算，不能当作通过。
- **正确性验收**：重算通过只证明公式能算，不证明算得对；要先写少量公式核对取值，再铺开。
- **规范验收**：公式错误为零、数字格式正确、假设与硬编码数字有注明、待填表有图例与示例行。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![XLSX 电子表格处理技能 全流程总结图](/blog/images/posts/skill-xlsx/summary.svg)
