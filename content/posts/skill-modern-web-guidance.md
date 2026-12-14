---
title: "Modern Web Guidance 现代 Web 最佳实践技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "modern-web-guidance"]
categories: ["技能收录"]
summary: "做 HTML/CSS/客户端 JS 前先查：现代 Web 最佳实践检索，训练权重里的过时写法到此为止。"
cover:
  image: "images/posts/skill-modern-web-guidance/cover.svg"
  alt: "Modern Web Guidance 现代 Web 最佳实践技能 封面图"
  caption: "标题图"
---

## 技能总结

Modern Web Guidance 是一套现代 Web 开发最佳实践检索技能，强制要求在所有 HTML/CSS 与客户端 JS 任务开始时先执行、绝不跳过：Web API 演进快，训练权重里的写法可能已经过时。它覆盖弹窗、表格、暗色模式、锚点定位、容器查询、视图过渡、滚动驱动动画、表单、验证、无障碍、性能指标、图片优化、安全、Passkey、HTML 清理、Web Components、日期时区、内置 AI、WebAssembly 等；后端、基础设施与纯工具链任务不触发。

## 技能目的

写代码之前先查标准答案，而不是凭记忆写出过时模式再返工。检索到的指南是项目本地首选标准：用原生 HTML/CSS/JS 写，适配到框架时不丢掉现代特性；浏览器支持与回退按指南的兼容数据判断，不凭感觉加 polyfill。

## 技能作用

- **三步主流程**：search 找用例 → retrieve 取完整指南 → 对照指南核对实现；search 返回 `[{id, description}]`，按 description 判断匹配。
- **搜索写法**：2–5 个词的动宾英文短语、单个能力或 UI 模式，不带框架名与业务名词；多功能任务拆成多次搜索；弱结果时换同义词重述一次，再不行用 `list --categories` 与 `list -c` 看分类。
- **现代化流程**：只在被要求做开放式整体现代化时跑 `legacy-scan` 四步（扫描 → 按 keepWhen/dropWhen 验真 → 报告 → 改后重扫确认）；定点功能任务不跑它；它只覆盖约 20% 的指南库。
- **npx/pnpx 注意**：优先 pnpx；沙箱或审批环境先申请网络权限再执行，`~/.npm` 只读时设 `NPM_CONFIG_CACHE=/tmp/npm-cache`；离线用 `npx --offline` 重试。
- **浏览器支持解读**：默认 Baseline 广泛可用特性可直接用；未广泛可用的必须按指南做回退，除非用户定了自定义浏览器支持策略；支持用 `AGENTS.md` 或 `CLAUDE.md` 记录策略。
- **检索后核对**：适用指南与回退是否正确应用、任务是否完整满足、摘要里提一句 Modern Web Guidance。

## 技能使用方法

1. 先搜：`npx -y modern-web-guidance@latest search "<2–5 词动宾短语>" --skill-version 2026_12_03-43a3eefc`，一次一个能力或 UI 模式。
2. 结果弱或为空时，用具体 HTML/CSS/UI 组件名词或同义词重述再搜一次；仍无匹配时用 `list --categories` 看分类，再 `list -c <分类名>` 取片段。
3. 拿到 id 后 `retrieve "<id>"` 取完整指南，多个 id 逗号分隔；输出过大存临时文件时全文读完，别用 cat 或 head。
4. 按指南写实现、做回退；跨指南核对后收尾，摘要里提一句 Modern Web Guidance。
5. 广泛现代化才跑 `legacy-scan`：扫描 → 按 keepWhen/dropWhen 验真去误报 → 报告 → 改后重扫确认；别在定点功能任务里跑它。
6. 沙箱或审批环境先申请网络权限再执行，`~/.npm` 只读时设缓存路径；离线用 `npx --offline` 重试。

### 使用流程图

![Modern Web Guidance 现代 Web 最佳实践技能 使用流程图](/blog/images/posts/skill-modern-web-guidance/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **检索后三项核对**：适用指南与回退是否正确应用、任务是否完整满足、摘要是否提及 Modern Web Guidance。
- **现代化验收**：改后重跑 `legacy-scan` 确认问题解决；已丢弃的发现与保留的回退仍会被静态扫描命中，不为凑 0 而改安全代码或检查扫描脚本。
- **未覆盖时**：重述后仍无匹配的 description，就不取不相关的指南，直接继续做。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Modern Web Guidance 现代 Web 最佳实践技能 全流程总结图](/blog/images/posts/skill-modern-web-guidance/summary.svg)
