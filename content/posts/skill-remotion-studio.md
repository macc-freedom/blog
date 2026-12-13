---
title: "Remotion Studio 预览技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "remotion-studio"]
categories: ["技能收录"]
summary: "开 Remotion Studio 预览：npx remotion studio，Cursor 自动开浏览器，其他客户端可用 --no-open 拿 URL 再打开。"
cover:
  image: "images/posts/skill-remotion-studio/cover.svg"
  alt: "Remotion Studio 预览技能 封面图"
  caption: "标题图"
---

## 技能总结

Remotion Studio（v4.0.549）是 Remotion 的预览技能。做视频或改视频时，项目能跑就应打开 Studio，让用户预览改动并随时纠偏。

## 技能目的

打开 Studio 预览，让用户边看边改视频。

## 技能作用

- **Cursor**：跑 `npx remotion studio`，不加 `--no-open`，浏览器自动打开。
- **其他带内置浏览器的客户端**：也可用上面命令自动开浏览器；如打算用内置浏览器，可跑 `npx remotion studio --no-open`，再把打印出的 URL 在内置浏览器里打开，并确认 Studio 加载；有合成后确认视频预览加载；打不开 URL 就不用 `--no-open`。
- **已打开时**：Studio 已开着时，命令会打印 URL 并退出；否则启动长驻进程并打印 URL。
- **常用 flags**：`--log=<level>`（error、warn、info（默认）、verbose）；`--port=<number>`（指定端口，否则自动找空闲端口）；`--force-new`（同一项目同一端口再起一个实例）。

## 技能使用方法

1. 项目能跑就开 Studio：做视频或改视频时打开。
2. Cursor 直接开：`npx remotion studio`，浏览器自动打开。
3. 其他客户端：`--no-open` 拿 URL，在内置浏览器里打开。
4. 确认加载：Studio 加载后，有合成确认视频预览加载。
5. 按需加 flags：`--log`、`--port`、`--force-new`。

### 使用流程图

![Remotion Studio 预览技能 使用流程图](/blog/images/posts/skill-remotion-studio/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **验收方式**：Studio 加载；有合成时视频预览加载；打不开 URL 时不用 `--no-open`。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Remotion Studio 预览技能 全流程总结图](/blog/images/posts/skill-remotion-studio/summary.svg)
