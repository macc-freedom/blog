---
title: "Webapp Testing Web 应用测试技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "webapp-testing"]
categories: ["技能收录"]
summary: "用原生 Python Playwright 测本地 Web 应用：先侦察再行动，等 networkidle 再看 DOM。"
cover:
  image: "images/posts/skill-webapp-testing/cover.svg"
  alt: "Webapp Testing Web 应用测试技能 封面图"
  caption: "标题图"
---

## 技能总结

Webapp Testing 是一套用 Playwright 测试本地 Web 应用的技能。做法是写原生 Python Playwright 脚本，配一个管理服务器生命周期的辅助脚本 `with_server.py`（支持多服务）。核心方法是“侦察再行动”：先等页面加载完成、截图或查看渲染后的 DOM 找选择器，再执行操作。

## 技能目的

让本地 Web 应用的前端功能、UI 行为、浏览器截图与日志都能用可复现的脚本验证，而不是靠手工点。

## 技能作用

- **辅助脚本**：`scripts/with_server.py` 管理服务器生命周期，支持单个或多个服务器（例如后端 + 前端）；用之前先跑 `--help` 看用法；把它当黑盒直接调用，确实需要定制方案时才读源码。
- **决策树**：任务先看是不是静态 HTML——是就直接读 HTML 文件找选择器；不是就看服务器是否已在跑——没跑就用 `with_server.py` 起，已跑就走侦察再行动。
- **侦察再行动**：先导航并等 `networkidle`，再截图或查看 DOM、找选择器，最后用发现的选择器执行操作。
- **常见坑**：动态应用没等 `networkidle` 就去 inspect DOM；正确做法是等 JS 执行完再检查。
- **最佳实践**：优先把 `scripts/` 里的现成脚本当黑盒用；用 `sync_playwright()` 写同步脚本；始终用无头模式启动 Chromium；用描述性选择器（`text=`、`role=`、CSS 或 ID）；适当加等待；用完关闭浏览器。
- **示例**：`examples/` 下有元素发现、静态 HTML 自动化、控制台日志捕获三个示例脚本。

## 技能使用方法

1. 先看 --help：辅助脚本先跑 --help，用黑盒方式调用。
2. 静态先读 HTML：静态页直接读文件找选择器。
3. 动态等 networkidle：等 JS 跑完再 inspect DOM，勿提前看。
4. 侦察再行动：截图或看 DOM 定选择器，再执行操作。
5. 服务器交给助手：with_server.py 管多服务生命周期。
6. 无头跑 Chromium：同步 Playwright 脚本，跑完关浏览器。

### 使用流程图

![Webapp Testing Web 应用测试技能 使用流程图](/blog/images/posts/skill-webapp-testing/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **等待验收**：动态应用必须等 `networkidle` 后再检查 DOM，否则看到的是未渲染完成的状态。
- **脚本验收**：自动化脚本只含 Playwright 逻辑，服务器由 `with_server.py` 管理；跑完要关闭浏览器。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Webapp Testing Web 应用测试技能 全流程总结图](/blog/images/posts/skill-webapp-testing/summary.svg)
