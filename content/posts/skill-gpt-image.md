---
title: "GPT Image 生图技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "gpt-image"]
categories: ["技能收录"]
summary: "用 GPT Image 2 / 2.5 / 2.6 生图修图：海报、排版、局部重绘、原生 GIF，默认 2.6 Flare。"
cover:
  image: "images/posts/skill-gpt-image/cover.svg"
  alt: "GPT Image 生图技能 封面图"
  caption: "标题图"
---

## 技能总结

gpt-image 是一套用打包 CLI 与参考画廊调用 GPT Image 2 / 2.5 / 2.6 生图修图的技能，默认模型是 GPT Image 2.6 Flare。用途覆盖海报、排版、参考编辑、局部重绘、原生 GIF、精灵图动画、图片主导的网站，以及明确要求 Image 2 / 2.5 / 2.6 的请求。需要 Python 3.11+ 与 `gpt-image`、`uv` 或 `uvx` 之一；CLI 调用读 `OPENAI_API_KEY`，成功的 API 调用可能产生 OpenAI 账单。

## 技能目的

把生图从“每次现写调用代码”变成“一条命令出图”：模型、尺寸、质量、参考图、遮罩都有明确参数，提示词怎么写、失败怎么停，都有规矩。

## 技能作用

- **模型选择表**：2.6 Flare（默认，快速生成与编辑）、2.6 Sunburst（精细视觉与精确编辑）、2.5 Flare（快速通用）、2.5 Sunburst（精确参考编辑）、Image 2（兼容旧流程）；无明确要求或要求“最新 / Image 2.6”时直接用 2.6 Flare，不用再确认。
- **三路端点**：无参考图走文生图，有参考图走编辑，参考图加遮罩走局部重绘。
- **原生 GIF**：`--format gif`，帧数 2–16、帧间隔 20–2000 毫秒；GIF 不用遮罩与压缩。
- **精灵图转 GIF**：先出一张均匀网格精灵图，再用 `gpt-image animate` 本地切帧成 GIF，这一步不花 key、不调 API。
- **图片主导网站**：先生视觉素材，再用真实 HTML / CSS / JS 搭页面，控件与可读文字放 HTML 里，截图不算可用网站。
- **质量与尺寸档位**：质量 `low` / `medium` / `high`（默认）/ `xhigh` / `max`；尺寸 `1k` / `2k` / `4k` / `portrait` / `landscape` / `square` / `wide` / `tall`。

## 技能使用方法

1. 先分类请求：generate、edit、inpaint 或多参考，并定模型；默认 2.6 Flare，不用确认。
2. 预检：确认 `gpt-image` 可用、`OPENAI_API_KEY` 已设置；不要重装、不要写密钥、不要改 `.env`。
3. 用 CLI 执行：`gpt-image --model <模型 ID> -p "提示词" -f 输出路径`，参考图用 `-i`，局部重绘加 `-m` 遮罩。
4. 尺寸与质量按档位选：默认 1k / 1024 方图，海报用 `portrait`，横图用 `landscape`，精修用 `high`。
5. 原生 GIF 用 `--format gif`；精灵图先出一张均匀网格，再用 `gpt-image animate` 切帧成 GIF。
6. 失败按码处理：模型无效、403、额度或政策失败就上报并停下，不自动换模型重试。

### 使用流程图

![GPT Image 生图技能 使用流程图](/blog/images/posts/skill-gpt-image/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此不编造数字，只写它明确规定的验收方式：

- **调用前核对**：模型 ID 与显式 `--model`、端点模式、尺寸、质量、输出路径、参考图与遮罩文件是否存在，缺一不可。
- **调用后报告**：报 CLI 打印的输出路径，失败时把 stderr 贴出来；编辑与局部重绘要先验 `-i` 与 `-m` 路径存在。
- **退出码**：0 成功、1 是 API 或拒绝、2 是参数错或缺 key。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![GPT Image 生图技能 全流程总结图](/blog/images/posts/skill-gpt-image/summary.svg)

## 开源地址

https://github.com/wuyoscar/gpt_image_2_skill
