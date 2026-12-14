---
title: "Design 统一设计技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "design"]
categories: ["技能收录"]
summary: "品牌、token、UI、Logo、CIP、幻灯片、横幅、社交图、图标：九条设计线收进一个技能。"
cover:
  image: "images/posts/skill-design/cover.svg"
  alt: "Design 统一设计技能 封面图"
  caption: "标题图"
---

## 技能总结

Design（v2.1.0，MIT 协议，作者 claudekit）是一套统一设计技能，把九条设计线收进一个入口：品牌、设计 token、UI 样式走三个捆绑子技能（brand、design-system、ui-styling），Logo、企业形象（CIP）、幻灯片、横幅、社交图、图标走六个内置模块。覆盖 Facebook、X、LinkedIn、YouTube、Instagram、Pinterest、TikTok、Threads 与 Google Ads。它本身不做具体设计，而是按任务路由到对的模块，再按模块的脚本与参考执行。

## 技能目的

让一次设计需求不用在多个技能之间来回切换：要品牌走 brand、要 token 走 design-system、要写代码实现走 ui-styling、要出 Logo、CIP、演示文稿、横幅、社交图或图标走内置模块。两个现成的工作流串起常见组合：完整品牌包（Logo → CIP → 演示文稿）与新设计系统（品牌 → token → 实现）。

## 技能作用

- **子技能路由表**：品牌身份、声音与资产 → brand；token、规格与 CSS 变量 → design-system；shadcn/ui 与 Tailwind 代码实现 → ui-styling。
- **Logo 设计**：55+ 风格、30 个配色、25 个行业指南；Gemini、Atlas Cloud、MuAPI、UberLLM 四路图像生成，输出 logo 图片一律白底。
- **CIP 设计**：50+ 交付物、20 种风格、20 个行业；可带 logo 出 mockup，或 `--set` 出整套；模型分 flash 与 pro 两档。
- **幻灯片**：策略型 HTML 演示，Chart.js 图表、设计 token、文案公式，知识库在 `references/slides-*.md`。
- **横幅设计**：22 种艺术方向，覆盖社交、广告、网页与印刷；安全区、单 CTA、字体与文字占比规则齐全。
- **社交图**：多平台社交图片，HTML/CSS → 截图导出，尺寸表覆盖 IG、FB、X、LinkedIn、YouTube 与 Pinterest。
- **图标设计**：15 种风格、12 个类别，用 Gemini 生成 SVG 文本输出，支持批量变体与多尺寸导出。

## 技能使用方法

1. 按任务路由：品牌 → brand 子技能，token → design-system 子技能，代码实现 → ui-styling 子技能，其余走内置模块。
2. 做 Logo：先用 `scripts/logo/search.py` 查风格、配色、行业出设计简报，再用 `scripts/logo/generate.py` 生成，输出一律白底。
3. 做 CIP：先用 `scripts/cip/search.py` 查交付物、风格、行业与 mockup，再用 `scripts/cip/generate.py` 带 logo 出 mockup；没有 logo 时先做 Logo。
4. 做幻灯片：读 `references/slides-create.md` 按创建流程，用设计 token 与 Chart.js 构建 HTML 演示。
5. 做横幅、社交图或图标：按各自参考与尺寸表制作；横幅按平台精确尺寸导出，社交图走 HTML → 截图导出，图标用 `scripts/icon/generate.py` 生成 SVG。
6. 组合走现成工作流：完整品牌包按 Logo → CIP → 演示文稿，新设计系统按品牌 → token → 实现；生成后问用户是否要 HTML 预览，脚本失败直接修脚本。

### 使用流程图

![Design 统一设计技能 使用流程图](/blog/images/posts/skill-design/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **生成后确认**：Logo 生成后一律问用户是否要 HTML 预览，同意才用 ui-ux-pro-max 技能做画廊展示。
- **前置依赖**：CIP 没有 logo 时先用 Logo 模块生成；脚本失败时直接修复脚本，而不是绕过。
- **配置要求**：图像生成需先配置相应服务的 API key（文件给出的是占位符，具体值由用户自行填入，不在此抄录）。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Design 统一设计技能 全流程总结图](/blog/images/posts/skill-design/summary.svg)
