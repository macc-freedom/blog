---
title: "Remotion 升级技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "remotion-upgrade"]
categories: ["技能收录"]
summary: "升级 Remotion 与相关包：有 CLI 就 npx remotion upgrade，没有就手动对齐版本并更新技能，最后核对版本一致。"
cover:
  image: "images/posts/skill-remotion-upgrade/cover.svg"
  alt: "Remotion 升级技能 封面图"
  caption: "标题图"
---

## 技能总结

Remotion Upgrade（v4.0.549）是 Remotion 的升级技能，升级 Remotion 及相关包。两条路线：本地有 `@remotion/cli` 就跑 `npx remotion upgrade`；没有就手动升级并更新技能，最后核对版本一致。

## 技能目的

全项目 Remotion 包升到同一版本，辅助包对齐推荐版本，技能同步更新。

## 技能作用

- **先查清单**：检查项目清单与 lockfile，确认包管理器与 workspace，保留无关改动。
- **有 CLI 就升级**：`@remotion/cli` 本地可用时跑 `npx remotion upgrade`，它也会更新项目本地的 Remotion 技能，跳过手动升级。
- **手动升级**：`npm view remotion version` 取最新稳定版；全项目 `remotion` 与 `@remotion/*` 依赖升到该精确版本，保留依赖分区与 workspace/catalog 约定；用 `npm view @remotion/studio@<version> dependencies --json` 读目标版依赖，对齐 `zod`、mediabunny、`@huggingface/transformers` 等辅助包版本；`@mediabunny/*` 用 mediabunny 的版本；跑包管理器更新 lockfile。
- **更新技能**：无 CLI 时跑 `npx skills update remotion-best-practices remotion-captions remotion-create remotion-docs remotion-elements remotion-interactivity remotion-license remotion-maps remotion-markup remotion-multimedia remotion-render remotion-saas remotion-studio remotion-upgrade --yes`，更新已安装的 Remotion 技能。
- **核对**：检查清单与 lockfile 的 diff，确认全部 Remotion 包同一版本、辅助包为推荐版本；有 CLI 时再跑 `npx remotion versions` 复核。
- **更新日志**：Remotion releases 页有 changelog，可用于升级后总结相关变化。

## 技能使用方法

1. 查清单与 lockfile：确认包管理器与 workspace。
2. 有 CLI 就升级：`npx remotion upgrade`，跳过手动步骤。
3. 无 CLI 手动升级：取最新稳定版，全项目依赖升到该精确版本。
4. 对齐辅助包：按目标版 `@remotion/studio` 依赖对齐 zod 等版本。
5. 更新技能：`npx skills update` 14 个 Remotion 技能，`--yes`。
6. 核对版本：检查 diff，有 CLI 再跑 `npx remotion versions`。

### 使用流程图

![Remotion 升级技能 使用流程图](/blog/images/posts/skill-remotion-upgrade/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **验收方式**：全部 Remotion 包同一版本；辅助包为推荐版本；有 CLI 时 `npx remotion versions` 复核通过。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Remotion 升级技能 全流程总结图](/blog/images/posts/skill-remotion-upgrade/summary.svg)

## 开源地址

https://github.com/remotion-dev/remotion/releases
