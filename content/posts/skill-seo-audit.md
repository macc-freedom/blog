---
title: "SEO Audit SEO 审计技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "seo-audit"]
categories: ["技能收录"]
summary: "按抓取、基础、页面、内容、权威的优先级做 SEO 审计，分领域查参考文件出报告。"
cover:
  image: "images/posts/skill-seo-audit/cover.svg"
  alt: "SEO Audit SEO 审计技能 封面图"
  caption: "标题图"
---

## 技能总结

SEO Audit（v2.3.1）是一套 SEO 审计技能，目标是找出 SEO 问题并给出可执行的改进建议，提升自然搜索表现。它先做初步评估（网站类型、业务目标、优先关键词、已知问题、审计范围、Search Console 权限），再按优先级诊断：抓取与索引、技术基础、页面优化、内容质量、权威与链接。每个细分领域都有对应的参考文件，审计时按需加载。

## 技能目的

用户说“SEO 不好”、流量掉了、页面排不上、或想确认 canonical、hreflang、重定向等配置是否正确时，有一套分轻重缓急的诊断流程，而不是凭感觉给建议。

## 技能作用

- **参考路由**：抓取与索引、技术、速度、移动端、HTTPS、URL 结构查 `technical-seo.md`；标题、描述、 headings、图片、内链、关键词、内容深度、E-E-A-T 查 `on-page-and-content.md`；标题批量审计与 Google 改写查 `title-tags.md`；多语言查 `international-seo.md`；本地商家查 `local-seo.md`；8–20 名冲首页查 `rankings-push.md`；AI 写作痕迹查 `ai-writing-detection.md`；AI 搜索优化用 ai-seo 技能。
- **诊断优先级**：抓取与索引 → 技术基础 → 页面优化 → 内容质量 → 权威与链接；基础打牢后，最快的赢面通常是已排在 8–20 名的页面。
- **Schema 检测限制**：`web_fetch` 与 `curl` 看不到经 JavaScript 注入的 JSON-LD 结构化数据，不能据此报告“无 schema”；要用浏览器工具、Google Rich Results Test 或 Screaming Frog 渲染后检查。
- **常见问题分站型**：SaaS、电商、内容/博客、多语言、多区域、本地商家各有典型问题清单。
- **输出格式**：执行摘要（整体健康度、Top 3–5 优先问题、速赢）、技术/页面/内容发现（每条写问题、影响、证据、修复、优先级）、分级行动计划（关键修复、高影响改进、速赢、长期建议）。
- **工具表**：Google Search Console、PageSpeed Insights、Bing Webmaster Tools、Rich Results Test、Schema Markup Validator、Screaming Frog、SEOmator、Sitebulb、Ahrefs、Semrush 等，各有适用场景。

## 技能使用方法

1. 先读产品背景：有 `.agents/product-marketing.md` 就先读，只问未覆盖的信息。
2. 摸清现状：网站类型、业务目标、优先关键词、已知问题、近期改动与审计范围。
3. 按优先级诊断：抓取与索引、技术基础、页面优化、内容质量、权威与链接。
4. 按用户意图加载对应参考文件，分领域深入检查。
5. 出审计报告：每条问题写影响、证据、修复方法与优先级。
6. 排行动计划：关键修复、高影响改进、速赢、长期建议四档。

### 使用流程图

![SEO Audit SEO 审计技能 使用流程图](/blog/images/posts/skill-seo-audit/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **报告验收**：每条发现都要有问题、影响（高/中/低）、证据、具体修复方法与优先级（1–5 或高/中/低）。
- **工具验收**：每次审计从 Google Search Console 开始；页面速度用 PageSpeed Insights 的实地数据；schema 校验用能渲染 JavaScript 的工具，不能用 `web_fetch` / `curl` 下“无 schema”的结论。
- **速赢验收**：基础打牢后优先处理已排在 8–20 名的页面。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![SEO Audit SEO 审计技能 全流程总结图](/blog/images/posts/skill-seo-audit/summary.svg)

## 开源地址

https://github.com/coreyhaines31/marketingskills
