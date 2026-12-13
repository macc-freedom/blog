---
title: "Remotion 渲染导出技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "remotion-render"]
categories: ["技能收录"]
summary: "渲染 Remotion 视频与静帧：用自带浏览器渲染，传 props，免费授权传 free-license，透明视频与 OTIO 导出各有指南。"
cover:
  image: "images/posts/skill-remotion-render/cover.svg"
  alt: "Remotion 渲染导出技能 封面图"
  caption: "标题图"
---

## 技能总结

Remotion Render（v4.0.549）是 Remotion 的渲染技能，导出视频、静帧或可编辑的 OpenTimelineIO 时间线。核心是：用 Remotion 自带浏览器渲染、必须传合成 ID、按需传 props 与授权 key。

## 技能目的

把合成导出成 MP4、静帧或剪辑软件可编辑的时间线。

## 技能作用

- **渲染策略**：用 Remotion 自带浏览器渲染，包括用 `<HtmlInCanvas>` 的合成；它含所需的浏览器 API 与 Remotion 的浏览器修复；让 Remotion 下载或更新浏览器；除非用户明确要求其他浏览器，不设 `--browser-executable`、`browserExecutable` 或 `chromeMode`。
- **渲染视频**：`npx remotion render [composition-id] out/video.mp4`；必须传合成 ID，不传会弹交互选择器，或在非交互终端失败；用 `npx remotion compositions` 列 ID。
- **传 props**：`--props='{"title": "Hello"}'` 内联 JSON，或 `--props=./props.json` 传文件；输入 props 浅合并覆盖合成的 `defaultProps`。
- **授权 key**：需授权的公司每次渲染传 `--license-key`；符合免费授权条件时传 `free-license`；只有 key 可用时才传（空值不是有效 key）；测试渲染加 `--is-production=false`，以免计费。
- **静帧**：`npx remotion still` 渲染静帧；多帧一次出图用 `render --frames=0,30,90 --image-format=png`，输出 `element-[frame].[ext]`，帧号按最高帧位数补零（如 `--frames=4,30` 写出 `element-04.png` 与 `element-30.png`）。
- **透明视频**：见 `transparent-videos.md`。
- **OpenTimelineIO 导出**：用户要 DaVinci Resolve、Adobe Premiere 等可编辑时间线时，按 `opentimeline.md` 走；只用于明确要求的时间线导出，普通视频与静帧渲染用上面命令。

## 技能使用方法

1. 列合成 ID：`npx remotion compositions`。
2. 渲染视频：`npx remotion render [id] out/video.mp4`。
3. 传 props：内联 JSON 或 props.json 文件。
4. 传授权：有 key 就传 `--license-key`，免费传 `free-license`。
5. 静帧与多帧：still 出单帧，`--frames` 一次出多帧。
6. 特殊导出：透明视频与 OTIO 按专门指南走。

### 使用流程图

![Remotion 渲染导出技能 使用流程图](/blog/images/posts/skill-remotion-render/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **验收方式**：用自带浏览器渲染；必传合成 ID；测试渲染加 `--is-production=false`；多帧输出按补零规则命名。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Remotion 渲染导出技能 全流程总结图](/blog/images/posts/skill-remotion-render/summary.svg)
