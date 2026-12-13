---
title: "PPTX 演示文稿处理技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "pptx"]
categories: ["技能收录"]
summary: "用 pptxgenjs 结构化建 deck：主题先行、布局占位分区，四项 QA 后再交付。"
cover:
  image: "images/posts/skill-pptx/cover.svg"
  alt: "PPTX 演示文稿处理技能 封面图"
  caption: "标题图"
---

## 技能总结

PPTX 技能覆盖演示文稿（.pptx / .potx）的创建、编辑与分析。`.pptx` 本质上是一个装 XML 文件的 ZIP 包，按任务分三条路线：新建 deck 用 `pptxgenjs` 写脚本并按结构化方式搭建；编辑已有 deck 或从模板出发用解包、改 `ppt/slides/slideN.xml`、再打包的方式；读取内容用 `slide_text.py`，看布局用 `thumbnail.py`。文件还给了新建时的易错点清单、结构化 deck 的七步做法、设计建议与强制 QA 流程。

## 技能目的

产出在 PowerPoint 里能直接打开、不损坏、不溢出的专业演示文稿：新建时避开 `pptxgenjs` 的坑，编辑时不破坏模板结构，交付前四项 QA 全过。

## 技能作用

- **三条路线**：新建写 `pptxgenjs` 脚本（除非用户要快速一次性 deck，一律按结构化方式建）；编辑解包改 XML；读取用 `slide_text.py`（每页标题、文本、表格、图表数据、图片 alt 与演讲者备注），看布局用 `thumbnail.py`（带标注的缩略图网格）。
- **新建的易错点**：先定 `pres.layout`（默认 16:9 是 10" × 5.625"，不是 13.3" 宽）；颜色 hex 不带 `#`、不用 8 位；不共用同一个 shadow/options 对象（pptxgenjs 会原地改写）；阴影偏移不为负；`letterSpacing` 被静默忽略，真正有效的是 `charSpacing`；列表用 `bullet: true` 而不用字面 `•`；每文件一个 `new pptxgen()` 实例；渐变填充不支持；无占位符的 `addText` 要加 `isTextBox: true`；演讲者备注用 `slide.addNotes`；图表保持原生（`addChart`），只有 PowerPoint 没有原生形态的图表类型才用图片。
- **结构化 deck 七步**：主题先行（字体与配色）、用 `SchemeColor` 取色、加分区、每种 slide frame 一个布局（标题、分区、纯标题、图表+点评、表格）、按名填充占位符、写完再 `applyTheme` 把主题色写进 deck。
- **编辑要点**：先用缩略图选布局；结构操作（加、删、重排）先于内容编辑；用 `add_slide.py` 复制幻灯片（手工复制会漏注册）；删完跑 `clean.py` 清孤儿部件；改 XML 用 `defusedxml.minidom` 解析；模板槽位与内容数量对不上时删整组元素而不只是删文字。
- **内容与设计**：一页一个信息；常见结构是金字塔（主信息在前、执行摘要、各节、结论与下一步）；现场演讲约每页 1.5–2 分钟；每页必须有视觉元素；配色要贴合主题、不默认蓝色；避坑清单包括标题不加句号、正文不居中、不用标题下划线与装饰色条、不用奶油/米色默认底、文字不溢出。
- **依赖**：`pptxgenjs`（npm，预装）、`python-pptx`、`Pillow`、`defusedxml`、`lxml`、LibreOffice（`soffice`）、`pdftoppm`。

## 技能使用方法

1. 按任务选路线：新建用 pptxgenjs，编辑解包改 XML，读取用脚本。
2. 新建先定主题：主题、布局、占位符、分区，结构化建 deck。
3. 注意脚手架陷阱：颜色不带 #、阴影偏移非负、图表原生优先。
4. 编辑先看缩略图：thumbnail 选布局，结构改完再改内容。
5. 跑四项 QA：内容、文件校验、视觉渲染、占位残留检查。
6. 修完重渲染：只重渲染改过的页，确认无溢出再交付。

### 使用流程图

![PPTX 演示文稿处理技能 使用流程图](/blog/images/posts/skill-pptx/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **内容 QA**：`slide_text.py` 检查内容缺失、错字、顺序错误；模板 deck 要 grep 残留占位文本（`xxx`、`lorem`、`TODO`、`[insert` 等）。
- **文件 QA**：`validate.py` 检查结构、关系、内容类型、图表与幻灯片；模板来源的 deck 要加 `--original` 以模板为基线。
- **视觉 QA**：转 PDF 再转图片，逐页检查文字溢出（最常见）、重叠、间距、对齐、对比度与残留占位；修完只重渲染改过的页。
- **通过不等于有效**：`validate.py` 通过不证明文件一定有效，删动画形状时要连同 `<p:timing>` 一起删，否则 PowerPoint 会提示修复。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![PPTX 演示文稿处理技能 全流程总结图](/blog/images/posts/skill-pptx/summary.svg)
