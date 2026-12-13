---
title: "DOCX Word 文档处理技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "docx"]
categories: ["技能收录"]
summary: "新建、编辑、读取、批注一条龙：docx-js 建新文档，解包改 XML 修旧文档，渲染成图验收。"
cover:
  image: "images/posts/skill-docx/cover.svg"
  alt: "DOCX Word 文档处理技能 封面图"
  caption: "标题图"
---

## 技能总结

DOCX 技能覆盖 Word 文档（.docx / .dotx）的创建、读取、编辑与分析。`.docx` 本质上是一个装 XML 文件的 ZIP 包，技能按任务分三条路线：新建文档用 `docx`（npm）写脚本；编辑已有文档用解包、改 `word/document.xml`、再打包的方式；读取内容用 `pandoc` 转 Markdown。文件里还给出了一长串新建与编辑时的易错点、修订与批注的配套脚本，以及渲染验收的方法。

## 技能目的

让 AI 能可靠地产出格式正确的 Word 文档：新建时不踩 `docx-js` 的坑，编辑旧文档时不破坏结构，交付前用渲染结果验收，而不是凭感觉交稿。

## 技能作用

- **三条路线**：新建写 `docx` 脚本；编辑解包改 XML（`docx-js` 打不开已有文件）；读取用 `pandoc -t markdown`。
- **新建的易错点**：页面默认 A4（美式 Letter 要显式设尺寸）；横向要传纵向尺寸加方向参数；表格要同时设列宽与每格宽度；底纹用 `ShadingType.CLEAR` 而不是 `SOLID`；列表用编号配置而不用字面 `•`；`ImageRun` 要带 `type`；`PageBreak` 必须放在段落内；不用 `\n`，用独立段落；每级标题都要在样式里配齐字体、间距与 `keepNext`；目录依赖内置标题级别或 `outlineLevel`；点引导线用 `PositionalTab`。
- **编辑旧文档**：先用 `merge_runs.py` 合并被 Word 拆碎的文本 run（否则肉眼可见的词在 XML 里不连续），再改 `word/document.xml`；改完用 `validate.py` 做 XSD 检查，`--auto-repair` 可修常见问题。
- **修订与批注**：修订用 `<w:ins>` / `<w:del>` 包裹，删除段落标记表示与下段合并；`validate.py --author` 可检查每处修改是否都被修订标记包住；`accept_changes.py` 生成接受全部修订的干净副本；批注用 `comment.py`，它会写好六个交叉链接的文件并给出锚点片段。
- **依赖**：`docx`（npm，预装）、`pandoc`、LibreOffice（`soffice`）、`pdftoppm`。

## 技能使用方法

1. 按任务选路线：新建写 `docx` 脚本，编辑解包改 XML，读取用 `pandoc`。
2. 新建时直接 `require('docx')` 写脚本，按文件里的易错点逐项避开（页边、表格、列表、标题样式等）。
3. 编辑旧文档先解包（用 `zipfile` 解压，不用 `unzip`），再改 `word/document.xml`。
4. 改之前先跑 `merge_runs.py` 合并碎 run，让文本可查找；改完用 `validate.py` 检查。
5. 修订与批注用配套脚本：修订包在 `<w:ins>` / `<w:del>` 里，批注用 `comment.py` 生成并贴锚点。
6. 渲染验收：转 PDF 再转图片，逐页看渲染结果确认排版无误。

### 使用流程图

![DOCX Word 文档处理技能 使用流程图](/blog/images/posts/skill-docx/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **渲染验收**：写完 `.docx` 后转 PDF 再转图片，逐页查看渲染结果。
- **结构验收**：`validate.py` 做 XSD 检查；修订场景下用 `--author` 检查每处修改是否都有修订标记。
- **删段落验收**：接受修订后，段落合并是否正确要在 XML 里检查，空项目符号可能是视图 artifact 而非文档缺陷。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![DOCX Word 文档处理技能 全流程总结图](/blog/images/posts/skill-docx/summary.svg)
