---
title: "Obsidian CLI 技能"
date: 2026-12-12T23:20:00+08:00
draft: false
tags: ["技能收录", "obsidian-cli"]
categories: ["技能收录"]
summary: "在终端里直接操作正在运行的 Obsidian：读写搜索笔记、管理任务属性，还能调试插件与主题。"
cover:
  image: "images/posts/skill-obsidian-cli/cover.svg"
  alt: "Obsidian CLI 技能 封面图"
  caption: "标题图"
---

## 技能总结

Obsidian CLI 是官方 Obsidian 技能之一，用 `obsidian` 命令行与正在运行的 Obsidian 桌面 App 交互，读、建、搜、管理笔记、任务和属性，也支持插件与主题开发（重载插件、跑 JavaScript、抓错误、截图、检查 DOM）。前提是 Obsidian 处于打开状态。

注意：`obsidian` 命令随 Obsidian 安装包自带，不要装 npm 上那个同名的 `obsidian-cli` 包；找不到 Obsidian 时先请用户打开桌面 App 再重试。WSL 下要用 Windows 安装目录里的 `Obsidian.com`（会打印输出的控制台包装器），而不是直接跑 `Obsidian.exe`（它会直接退出且不打印任何东西）。

## 技能目的

不用点鼠标，在终端里完成 Vault 的日常操作与插件开发调试，让笔记管理可以写进脚本、批量执行。

## 技能作用

- **读写笔记**：`read`（读）、`create`（新建，可用模板或直接给内容）、`append`（追加）、`rename`（重命名）、`move`（移动）、`delete`（删除，进回收站）。
- **检索与关系**：`search`（搜索）、`backlinks`（反向链接）、`tags`（标签统计）、`tasks`（任务列表）。
- **日报与属性**：`daily:read` / `daily:append`（日报）、`property:set`（改属性）。
- **输出选项**：`--copy`、`--json`、`--md`、`--tsv`、`--csv`，必须放在命令名之后；很多列表命令也支持 `format=json`。
- **插件开发调试**：`plugin:reload`（重载插件）、`dev:errors`（看错误）、`dev:screenshot`（截图）、`dev:dom`（检查 DOM）、`dev:console`（看控制台）、`dev:css`（查 CSS 值）、`dev:mobile`（切换移动端模拟）、`eval`（在 App 上下文里跑 JavaScript），以及 CDP 与调试器控制。

## 技能使用方法

1. 先跑 `obsidian help` 检查可用性，并以它的输出为准（命令列表以 `obsidian help` 为准，始终最新）。
2. 参数用 `=` 赋值，有空格的值加引号，如 `obsidian create name="My Note" content="Hello world"`；开关是没有值的布尔标志，如 `open`、`overwrite`（只在确实要覆盖时用）、`newtab`。
3. 定位文件用 `file=<名>`（按 wikilink 方式解析，`.md` 可省略）或 `path=<路径>`（从 Vault 根目录起的精确路径）；不给则默认用当前活动文件。定位 Vault 用 `vault=<名>`，且只能放在第一个参数位置。
4. 改名和移动用 `rename` / `move` 命令，不要用文件系统的 `mv` 或 `obsidian eval`，这样 Obsidian 才能更新指向该文件的链接；`delete` 默认进回收站，不要传 `permanent` 除非用户要求。
5. 内容里的 `\n` 会被转成换行、`\t` 转成制表符且无法转义，所以含反斜杠（如 LaTeX 的 `\theta`、路径 `C:\notes`）或超过约 4KB 的内容要直接写文件，不要走 `content=`。
6. 文件名含点时要带扩展名写全，如 `create name="Meeting 2026.11.06.md"`。
7. CLI 即使命令失败也会返回状态码 0，判断成败要看输出文字，不要只看退出码。
8. 插件开发循环：先 `obsidian dev:debug on` 打开控制台捕获，改完代码后 `plugin:reload` → `dev:errors` 查错 → `dev:screenshot` / `dev:dom` 看效果 → `dev:console level=error` 查控制台。

### 使用流程图

![Obsidian CLI 技能 使用流程图](/blog/images/posts/skill-obsidian-cli/steps.svg)

## 技能成果展示

如实说明：这个技能是静态的操作说明，云端环境没有正在运行的 Obsidian 桌面 App，因此没有可展示的实测运行结果。上面列出的命令、参数规则与开发循环全部来自技能文件原文。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Obsidian CLI 技能 全流程总结图](/blog/images/posts/skill-obsidian-cli/summary.svg)
