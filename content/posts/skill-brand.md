---
title: "Brand 品牌管理技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "brand"]
categories: ["技能收录"]
summary: "品牌声音、视觉识别、信息框架、资产管理：品牌指南改一处，设计 token 跟着同步。"
cover:
  image: "images/posts/skill-brand/cover.svg"
  alt: "Brand 品牌管理技能 封面图"
  caption: "标题图"
---

## 技能总结

Brand（v1.0.0，作者 claudekit）是一套品牌管理技能，覆盖品牌声音、视觉识别、信息框架、资产管理与品牌一致性。它的核心约定是：`docs/brand-guidelines.md` 是唯一事实来源，改一处品牌定义，就通过脚本同步到设计 token；资产要过命名、尺寸、格式校验，颜色要与色板比对。技能自带 10 份参考文档与 1 份品牌指南 starter 模板，另有 `update` 一个子命令。

## 技能目的

让品牌在所有内容与资产上保持一致：声音有框架、视觉有标准、信息有结构、资产有组织与审批。品牌指南不是写完就扔的文档，而是能注入提示词、能同步成代码 token、能拿去校验每一份产出物的活规范。

## 技能作用

- **品牌同步工作流**：编辑 `docs/brand-guidelines.md` → `sync-brand-to-tokens.cjs` 同步到 `assets/design-tokens.json` 与 `assets/design-tokens.css` → `inject-brand-context.cjs --json` 验证。
- **4 个脚本**：`inject-brand-context.cjs`（抽品牌上下文注入提示词）、`sync-brand-to-tokens.cjs`（品牌指南同步为设计 token）、`validate-asset.cjs`（校验资产命名、尺寸、格式）、`extract-colors.cjs`（提取并比对颜色）。
- **10 份参考文档**：声音框架、视觉识别、信息框架、一致性清单、指南模板、资产组织、色彩管理、排版规范、logo 使用规则、审批清单。
- **模板**：`templates/brand-guidelines-starter.md`，一份完整的品牌指南起点。
- **适用场景**：品牌声音定义与内容语气指导、视觉识别标准与风格指南、信息框架、品牌一致性评审与审计、资产组织命名审批、色板管理与排版规范。

## 技能使用方法

1. 以 `docs/brand-guidelines.md` 为唯一事实来源编辑品牌定义，或用 `update` 子命令走对应参考流程。
2. 跑 `node scripts/sync-brand-to-tokens.cjs`，把品牌指南同步为 `assets/design-tokens.json` 与 `assets/design-tokens.css`。
3. 用 `node scripts/inject-brand-context.cjs --json` 验证同步结果。
4. 校验资产：`node scripts/validate-asset.cjs <asset-path>` 检查命名、尺寸与格式。
5. 提取或比对颜色：`node scripts/extract-colors.cjs --palette` 看色板，或对图片提取颜色再比对。
6. 按需查参考文档：声音、视觉、信息、一致性、资产组织、色彩、排版、logo、审批各有专篇；脚本路径以 SKILL.md 所在目录为准，工作目录保持在项目根目录。

### 使用流程图

![Brand 品牌管理技能 使用流程图](/blog/images/posts/skill-brand/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **同步保护**：同步脚本检测到已有的 token 文件、`:root` 自定义属性、Tailwind v4 `@theme` 变量或主题色预设时会停下并报告来源；确认要替换的是此前同步生成的 `assets/design-tokens.*` 输出时，才用 `--force` 重跑。
- **验证方式**：同步后用 `inject-brand-context.cjs --json` 的输出核对品牌上下文是否正确注入。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Brand 品牌管理技能 全流程总结图](/blog/images/posts/skill-brand/summary.svg)
