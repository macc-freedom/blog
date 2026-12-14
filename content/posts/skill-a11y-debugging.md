---
title: "A11y Debugging 无障碍调试技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "a11y-debugging"]
categories: ["技能收录"]
summary: "用 Chrome DevTools MCP 做无障碍调试：Lighthouse 审计、无障碍树、焦点、触摸目标、对比度。"
cover:
  image: "images/posts/skill-a11y-debugging/cover.svg"
  alt: "A11y Debugging 无障碍调试技能 封面图"
  caption: "标题图"
---

## 技能总结

A11y Debugging 是一套基于 Chrome DevTools MCP 的无障碍调试与审计技能，依据 web.dev 的指南，覆盖语义 HTML、ARIA 标签、焦点状态、键盘导航、触摸目标与颜色对比度。核心判断是：无障碍树（assistive technologies 看到的结构）比 DOM 更可信，`take_snapshot` 返回的就是它；视觉上隐藏元素的方式不同，读屏软件看到的也不同。需要查某条具体指南时，可在 web.dev 文章地址后加 `.md.txt` 取干净的 Markdown 原文。

## 技能目的

把无障碍问题从"感觉"变成可复现的检查：先用 Lighthouse 拿基线分数，再用浏览器原生问题检查、快照、脚本逐项验证语义、标签、焦点、触摸目标与对比度，修完有据可查。

## 技能作用

- **Lighthouse 自动审计**：navigation 模式刷新页面捕获加载期问题；类别分 0–100，另有 Passed 与 Failed 计数；结构化内容开时读 `summary.scores` 与 `summary.audits.failed`。
- **浏览器原生问题检查**：`list_console_messages` 用 `types: ["issue"]` 与 `includePreservedMessages: true`，常直接暴露缺标签、无效 ARIA 等关键错误。
- **语义与结构**：用 `take_snapshot` 看标题层级是否跳级、地标是否合理，DOM 顺序与视觉阅读顺序是否一致。
- **标签、表单与替代文本**：找无障碍树里的按钮、输入与图片，确认交互元素有可访问名称、输入都有对应标签、图片有 alt；孤儿输入用 `references/a11y-snippets.md` 的脚本找。
- **焦点与键盘**：`press_key` 按 Tab/Shift+Tab 移动焦点，再快照确认焦点落到预期元素；弹窗打开后焦点要移入并困在其中。
- **触摸目标与视觉**：web.dev 要求触摸目标不小于 48×48px 且有足够间距，用脚本测量；颜色对比度用脚本验证。
- **全局页面检查**：用脚本核对文档级常被遗漏的无障碍设置。
- **排障**：自动化脚本测不出对比度时（如渐变图上的文字）用截图目测可读性，模型看图给不出精确对比度数值。

## 技能使用方法

1. 用 `list_pages` 或 `new_page` 拿 pageId，所有页面级工具都要它。
2. 先跑 `lighthouse_audit`（navigation 模式）拿基线分数与失败清单，报告默认存临时目录。
3. 用 jq 或 Node 单行命令从返回的 report.json 只抽失败项，别全文通读。
4. 用 `list_console_messages`（types 为 issue、includePreservedMessages 为 true）看浏览器原生检查。
5. 用 `take_snapshot` 看无障碍树：标题层级是否跳级、DOM 顺序与视觉阅读顺序是否一致。
6. 按需逐项查：标签与表单（孤儿输入脚本）、焦点键盘（Tab 轨迹与焦点陷阱）、触摸目标（不小于 48×48px）、对比度与全局检查，脚本都在 `references/a11y-snippets.md`。

### 使用流程图

![A11y Debugging 无障碍调试技能 使用流程图](/blog/images/posts/skill-a11y-debugging/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **Lighthouse 基线**：类别分 0–100（100 为满分），附 Passed 与 Failed 计数；失败项要逐个看 selector 与 snippet 再修。
- **无法自动测定时**：渐变图上的文字等场景用截图目测可读性，但要明说模型看图给不出精确对比度数值。
- **焦点验收**：弹窗打开后焦点必须移入并困在其中，直到关闭。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![A11y Debugging 无障碍调试技能 全流程总结图](/blog/images/posts/skill-a11y-debugging/summary.svg)
