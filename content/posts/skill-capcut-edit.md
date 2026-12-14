---
title: "CapCut / 剪映草稿编辑技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "capcut-edit"]
categories: ["技能收录"]
summary: "用命令行读写 CapCut / 剪映草稿：改字幕、调时间轴、变速、调音量、套模板、做动效、长视频切短视频。"
cover:
  image: "images/posts/skill-capcut-edit/cover.svg"
  alt: "CapCut / 剪映草稿编辑技能 封面图"
  caption: "标题图"
---

## 技能总结

capcut-edit（v0.11）是一套用 CLI 编辑 CapCut / 剪映草稿的技能，直接读写草稿的时间轴文件：`draft_content.json`、`draft_info.json`、`draft_meta_info.json` 与 `template-2.tmp`，并在多个可读时间轴目标之间做版本感知的同步。项目位置分三个：macOS 在 `~/Movies/CapCut/User Data/Projects/com.lveditor.draft/`，Windows 在 CapCut 目录，剪映（JianyingPro）在对应的剪映目录。

技能的核心原则是“确定性脚本”：凡是涉及一次以上 `capcut` 调用、任何算术或任何分支的配方，都必须做成 `scripts/` 里的参数化 shell 脚本，由脚本跑固定顺序，而不是把步骤写成叙述让人手拼。

## 技能目的

不用打开剪映逐帧拖动，就能精确改好一条时间轴：改字幕、挪片段、调速度音量、套动画、长视频切短视频，改完在剪映里直接打开就是成品。

## 技能作用

- **渐进式查看**：`capcut info` 看概况、`doctor` 查已装媒体与转录能力、`diagnose` 查规范文件与编辑安全、`tracks` / `materials` / `segments` 看轨道、素材与片段，先看大局再钻细节，绝不整段倾倒项目 JSON。
- **三种输出模式**：JSON（默认，可接 jq）、`-H` 人类可读表格、`-q` 安静模式（只返回退出码，给脚本里的写命令用）。
- **批量写入**：`capcut batch` 支持 `set-text`、`shift`、`shift-all`、`speed`、`volume`、`opacity`、`trim`，事务性提交——一次操作失败就什么都不写。
- **枚举发现**：`capcut enums --<类别>` 列出全部 CapCut 效果名（转场、遮罩、出入场动画、场景特效、字体等），加 `--jianying` 切换剪映命名空间。
- **配套脚本**：`anim.sh`（9 种出入场动画）、`ken-burns.sh`（缩放平移动画关键帧）、`long-to-short.sh`（切范围、盖标题与 CTA）、`stamp-cta.sh`（套已保存的文字模板）。
- **v0.11 高价值路径**：整草稿编译（`capcut compile`）、卡拉 OK 字幕（Whisper 转录）、代理渲染、自动化服务（`capcut serve`），以及新版 CLI 的 `capcut describe` 命令契约发现。

## 技能使用方法

1. 先在 CapCut 里关闭要改的项目，改完再打开；绝不在编辑器开着时写草稿。
2. 先看概况：`capcut info <项目> -H`，再用 `doctor` 与 `diagnose` 查能力、规范文件与编辑安全。
3. 按需钻取：`tracks`、`materials`、`segments` 看轨道、素材与片段，需要才看单个片段的完整详情。
4. 多步操作写成参数化脚本放 `scripts/` 里跑，不要手拼一串命令；能做成脚本的配方必须做成脚本。
5. 批量写用 `capcut batch`：一次失败就什么都不写；`--continue-on-error` 只有用户明确接受部分提交时才用。
6. 动效用 `anim.sh` / `ken-burns.sh`；长切短用 `long-to-short.sh`；卡拉 OK 字幕用 `caption --karaoke`。
7. 新版 CLI（v0.28.0+）先用 `capcut describe --compact` 发现命令，再用 `describe --command <名字>` 取完整契约，以契约为准，不猜参数。

### 使用流程图

![CapCut / 剪映草稿编辑技能 使用流程图](/blog/images/posts/skill-capcut-edit/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此不编造数字，只写它明确规定的验收方式：

- **写前有关门检查**：编辑前项目必须已关闭，写入要做冲突检查、原子化准备，并同步到每一个可读时间轴目标，每个目标都有 `.bak` 与滚动历史快照。
- **批量写入是事务性的**：一次失败就什么都不写，`--continue-on-error` 仍以非零退出码收尾。
- **改完有测试脚本**：`scripts/_test.sh` 对着 fixture 跑全部封装脚本，改动脚本后要跑一遍。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![CapCut / 剪映草稿编辑技能 全流程总结图](/blog/images/posts/skill-capcut-edit/summary.svg)
