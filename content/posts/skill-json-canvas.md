---
title: "JSON Canvas 技能"
date: 2026-12-12T23:20:00+08:00
draft: false
tags: ["技能收录", "json-canvas"]
categories: ["技能收录"]
summary: "按 JSON Canvas 1.0 规范创建与编辑 .canvas 文件：节点、连线、分组，思维导图与流程图都能做。"
cover:
  image: "images/posts/skill-json-canvas/cover.svg"
  alt: "JSON Canvas 技能 封面图"
  caption: "标题图"
---

## 技能总结

JSON Canvas 是一套创建与编辑 JSON Canvas 文件（`.canvas`）的技能，遵循 JSON Canvas Spec 1.0。画布文件由顶层的 `nodes` 与 `edges` 两个数组组成，可用来做思维导图、流程图、项目看板与研究画布，在 Obsidian 里打开即为可视化白板。

## 技能目的

用纯 JSON 描述一张可视化画布，让节点与连线可以像代码一样生成、编辑与校验，而不是只能在图形界面里手工拖放。

## 技能作用

- **四种节点**：text（文本节点，支持 Markdown）、file（文件节点，指向 Vault 内文件，可加 `#标题` 或 `#^块` 子路径）、link（链接节点，指向外部 URL）、group（分组节点，作为视觉容器框住其他节点）。
- **连线（edges）**：用 `fromNode` / `toNode` 引用节点 ID，可指定起止锚点（top / right / bottom / left）、端点样式（none / arrow，目标端默认 arrow）、标签与颜色。
- **通用属性**：每个节点必填 `id`（唯一 16 字符十六进制）、`type`、`x`、`y`、`width`、`height`；可选 `color`，取预设 `"1"`–`"6"`（红、橙、黄、绿、青、紫）或十六进制颜色。
- **布局建议**：坐标可为负数，画布无限延伸；`x` 向右增大、`y` 向下增大，取节点左上角；节点间距留 50–100px，分组内边距 20–50px；对齐到 10 或 20 的网格；中文内容建议把建议宽度乘约 1.5 倍，避免排版拥挤。
- **校验清单**：ID 全局唯一、每条边的两端都指向已存在的节点、每种节点必填字段齐全、类型与方向、端点与颜色取值合法、JSON 可解析。

## 技能使用方法

1. 新建 `.canvas` 文件，先写基础结构 `{"nodes": [], "edges": []}`。
2. 给每个节点生成唯一的 16 字符十六进制 ID，填好必填字段后追加到 `nodes` 数组。
3. 连线时生成唯一边 ID，`fromNode` / `toNode` 写对应节点 ID，可选锚点、箭头与标签。
4. 改已有画布时先读并解析 JSON，按 ID 定位目标，改完写回，再重新校验 ID 唯一性与边的引用完整性。
5. 注意两个坑：文本里的换行要用 `\n`（不要写成字面 `\\n`，否则 Obsidian 会原样显示反斜杠加 n）；文本与文件名里的双引号要转义为 `\"`，最好用 JSON 序列化器生成而不是手工拼字符串。
6. 直接写 `.canvas` 文件，不要用 `obsidian create content=` 创建，它会把每个 `\n` 变成真实换行从而破坏 JSON。

### 使用流程图

![JSON Canvas 技能 使用流程图](/blog/images/posts/skill-json-canvas/steps.svg)

## 技能成果展示

技能文件给出了各类节点与连线的完整 JSON 示例（文本节点、文件节点、链接节点、分组节点、带标签的箭头连线），以及一张九条检查项的校验清单；更完整的示例（思维导图、项目看板、研究画布、流程图）见 `references/EXAMPLES.md`。本文未做实际渲染验证。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![JSON Canvas 技能 全流程总结图](/blog/images/posts/skill-json-canvas/summary.svg)

## 开源地址

https://github.com/obsidianmd/jsoncanvas

规范地址：https://jsoncanvas.org/spec/1.0/
