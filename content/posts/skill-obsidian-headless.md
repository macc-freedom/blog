---
title: "Obsidian Headless 技能"
date: 2026-12-12T23:20:00+08:00
draft: false
tags: ["技能收录", "obsidian-headless"]
categories: ["技能收录"]
summary: "不用开桌面 App，在命令行里跑 Obsidian Sync 与 Publish：服务器、CI、沙箱都能用。"
cover:
  image: "images/posts/skill-obsidian-headless/cover.svg"
  alt: "Obsidian Headless 技能 封面图"
  caption: "标题图"
---

## 技能总结

Obsidian Headless 是官方 Obsidian 技能之一，用命令行工具 `ob` 运行 Obsidian Sync（同步）与 Obsidian Publish（发布），不需要桌面 App，因此可以在服务器、CI 和沙箱里工作。目前处于公开测试阶段。`ob` 只负责同步和发布文件；不通过 App 读写或改笔记时，直接编辑文件并按 obsidian-markdown 技能的规则写；要控制正在运行的桌面 App 则用 obsidian-cli 技能。

使用前提：需要 Node.js 22 或更高版本；Sync 与 Publish 各需要账户上有对应的有效订阅。

## 技能目的

把 Obsidian 的同步与发布从桌面 App 里解放出来，让 Vault 能在无人值守的环境下同步和发布，比如在服务器上定时同步、在 CI 里自动发布。

## 技能作用

- **登录与登出**：`ob login`（已登录时打印当前账户；否则提示输入邮箱、密码和两步验证码，应由用户在自己的终端操作，不索要密码）、`ob logout`。
- **Sync（同步）**：列出远端与本地 Vault（`sync-list-remote` / `sync-list-local`）、建远端 Vault（`sync-create-remote`，可加 `--encryption e2ee` 端到端加密）、配对（`sync-setup`）、同步一次（`sync`）、持续同步（`sync --continuous`）、看状态（`sync-status`）、断开（`sync-unlink`）。
- **同步设置**：`sync-config` 可改同步模式（bidirectional / pull-only / mirror-remote）、冲突策略（merge / conflict）、排除文件夹、同步的文件类型、同步的设置类别、配置目录。
- **Publish（发布）**：列出站点（`publish-list-sites`）、建站（`publish-create-site --slug my-notes`，站点地址为 `publish.obsidian.md/my-notes`）、配对（`publish-setup`）、发布（`publish`，默认只发属性里 `publish: true` 的笔记）、先演练（`--dry-run`）再确认（`--yes`）、改收录目录与站点选项（`publish-config` / `publish-site-options`）、断开（`publish-unlink`）。
- **通用能力**：多数命令支持 `--json` 输出机器可读结果；命令默认作用于当前目录的 Vault，也可用 `--path` 明确指定。

## 技能使用方法

1. 先跑 `ob --help` 检查工具是否可用；没有就用 `npm install -g obsidian-headless` 安装（需 Node.js 22+）。
2. 登录由用户在自己的终端完成，不要把密码传给工具。
3. 操作前用 `--path` 明确指定 Vault；改远端状态的命令执行前，先从 list 或 status 的输出里确认 Vault、站点与路径。
4. 同步注意两点：不要在同一台设备上对同一个 Vault 同时用桌面 App 的 Sync 和 Headless 的 Sync，会产生冲突；第一次同步前先问用户，并请对方先备份 Vault 文件夹。
5. 发布注意两点：先跑 `--dry-run` 并把变更展示给用户看；`--all` 会发布全部文件，只在用户明确要求时用。
6. `--continuous` 会一直运行到被停止，应放到后台或作为服务启动。

### 使用流程图

![Obsidian Headless 技能 使用流程图](/blog/images/posts/skill-obsidian-headless/steps.svg)

## 技能成果展示

如实说明：这个技能是静态的操作说明，云端环境无法实际运行本地 Obsidian，也没有登录过真实账户，因此没有可展示的同步或发布实测结果。上面列出的命令、参数与注意事项全部来自技能文件原文，未做改动与发挥。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Obsidian Headless 技能 全流程总结图](/blog/images/posts/skill-obsidian-headless/summary.svg)
