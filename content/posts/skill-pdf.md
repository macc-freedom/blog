---
title: "PDF 处理技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "pdf"]
categories: ["技能收录"]
summary: "读、拆、合、建、加密、水印、OCR：pypdf、pdfplumber 与 reportlab 各管一摊。"
cover:
  image: "images/posts/skill-pdf/cover.svg"
  alt: "PDF 处理技能 封面图"
  caption: "标题图"
---

## 技能总结

PDF 技能覆盖 PDF 文件的读取、提取、合并、拆分、旋转、加水印、新建、填表、加密解密、提图与 OCR。核心是三个 Python 库加一组命令行工具：`pypdf` 做基础操作（合并、拆分、旋转、元数据、水印、加密），`pdfplumber` 做带版式的文本与表格提取，`reportlab` 从零创建 PDF；命令行有 `pdftotext`、`qpdf`、`pdftk`、`pdfimages`。填表与进阶用法分别指到 `FORMS.md` 与 `REFERENCE.md`。

## 技能目的

提到 `.pdf` 文件或要产出 PDF 时，有一套现成的工具分工：按任务选对工具，不用临时拼凑做法。

## 技能作用

- **pypdf**：合并、拆分、旋转页面、提取元数据、加水印、加密码保护。
- **pdfplumber**：带版式提取文本、提取表格（可接 `pandas` 汇总后导出 Excel）。
- **reportlab**：从零创建 PDF（Canvas 画布或 Platypus 文档流）；上下标不能用 Unicode 字符（内置字体没有这些字形，会渲染成黑块），要用 `<sub>` / `<super>` 标签。
- **命令行工具**：`pdftotext` 提文本（可保版式、可指定页码）、`qpdf` 合并拆分旋转解密、`pdftk` 合并拆分旋转、`pdfimages` 提图。
- **扫描件 OCR**：先用 `pdf2image` 转图片，再用 `pytesseract` 逐页识别。
- **填表**：按 `FORMS.md` 的指引操作（`pdf-lib` 或 `pypdf`）。

## 技能使用方法

1. 按任务选工具：基础操作用 `pypdf`，文本表格提取用 `pdfplumber`，新建用 `reportlab`。
2. 读与提取：用 `pdfplumber` 提文本与表格；扫描件先转图再 OCR。
3. 合并、拆分、旋转：用 `pypdf` 写脚本，或用 `qpdf` / `pdftk` 一条命令完成。
4. 新建 PDF 用 `reportlab`：上下标用 `<sub>` / `<super>` 标签，不用 Unicode 上下标字符。
5. 加水印与加密：用水印页合并、或用 `pypdf` 的 `encrypt` 加用户密码与所有者密码。
6. 填 PDF 表单时先读 `FORMS.md`，按它的指引操作。

### 使用流程图

![PDF 处理技能 使用流程图](/blog/images/posts/skill-pdf/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **速查表验收**：文件末尾的速查表规定了每类任务的最佳工具（合并用 `pypdf`、提文本用 `pdfplumber`、建 PDF 用 `reportlab`、命令行合并用 `qpdf`、OCR 用 `pytesseract`、填表见 `FORMS.md`），按表选工具即为正确用法。
- **渲染注意**：`reportlab` 里误用 Unicode 上下标会渲染成黑块，是文件明确点名的可检查缺陷。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![PDF 处理技能 全流程总结图](/blog/images/posts/skill-pdf/summary.svg)
