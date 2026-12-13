---
title: "Using Git Worktrees Git 工作树技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "using-git-worktrees"]
categories: ["技能收录"]
summary: "先检测是否已隔离，再建工作区：原生工具优先，git worktree 回退，基线测试通过才开工。"
cover:
  image: "images/posts/skill-using-git-worktrees/cover.svg"
  alt: "Using Git Worktrees Git 工作树技能 封面图"
  caption: "标题图"
---

## 技能总结

Using Git Worktrees 是为功能开发准备隔离工作区的技能，核心原则是：先检测已有隔离，再用原生工具，最后才回退到手动 git worktree，绝不跟运行环境对着干。流程分四步：检测是否已在隔离工作区、创建隔离工作区、项目装配、验证干净基线。

## 技能目的

让开发工作发生在隔离的工作区里，保护当前分支不被改动；开工前先确认基线是干净的，避免脏基线让后续每个失败都说不清。

## 技能作用

- **Step 0：检测已有隔离**：用 `git rev-parse --git-dir` 与 `--git-common-dir` 比较判断是否已在链接 worktree；用 `git rev-parse --show-superproject-working-tree` 排除子模块误判；在 worktree 里直接跳到装配，在普通 checkout 里才继续。
- **Step 1：创建隔离工作区**：优先用平台原生 worktree 工具（自动处理目录、分支与清理）；没有原生工具才回退到 `git worktree add`，目录优先用项目内的 `.worktrees/`（其次 `worktrees/`），创建前必须用 `git check-ignore` 验证目录已被忽略，未忽略就先加进 `.gitignore` 并提交。
- **Step 2：项目装配**：按项目类型自动装依赖（Node 用 `npm install`、Rust 用 `cargo build`、Python 用 `pip install -r requirements.txt` 或 `poetry install`、Go 用 `go mod download`）。
- **Step 3：验证干净基线**：用项目对应的测试命令跑一遍；通过才报告就绪，失败先报用户、问是否继续或先调查。
- **沙箱回退**：`git worktree add` 因权限被拒时，告诉用户沙箱挡住了创建，改为在当前目录工作并就地跑装配与基线测试。

## 技能使用方法

1. 先检测隔离：用 `git rev-parse` 判断是否已在 worktree 或子模块。
2. 征得同意：未声明偏好时先问用户是否建隔离工作区。
3. 优先原生工具：有平台原生 worktree 工具就用它，不用 git 命令。
4. 回退 git 建树：`git worktree add` 建分支，先确认目录已忽略。
5. 装依赖：按 package.json 等自动装依赖。
6. 跑基线测试：确认测试通过再开工，失败先报用户。

### 使用流程图

![Using Git Worktrees Git 工作树技能 使用流程图](/blog/images/posts/skill-using-git-worktrees/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **就绪报告验收**：报告要写明工作区完整路径、通过的测试数与 0 失败、准备实施的功能名。
- **基线验收**：基线测试通过才算就绪；失败时先报告、由用户决定是否继续或调查。
- **目录验收**：worktree 目录必须已被 `.gitignore` 忽略，否则不得创建。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Using Git Worktrees Git 工作树技能 全流程总结图](/blog/images/posts/skill-using-git-worktrees/summary.svg)
