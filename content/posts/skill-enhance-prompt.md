---
title: "Enhance Prompt 提示词增强技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "enhance-prompt"]
categories: ["技能收录"]
summary: "把含糊的 UI 想法打磨成 Stitch 友好的提示词：补平台、结构、风格、颜色与设计系统。"
cover:
  image: "images/posts/skill-enhance-prompt/cover.svg"
  alt: "Enhance Prompt 提示词增强技能 封面图"
  caption: "标题图"
---

## 技能总结

Enhance Prompt（Stitch 提示词工程师）是一套把含糊 UI 想法打磨成 Stitch 优化提示词的技能：补具体性、加 UI/UX 关键词、注入设计系统上下文、结构化输出，让生成结果更好。开始前要先查 Stitch 官方 Effective Prompting Guide（文件给出文档地址），里面的最新建议可能优先于技能内的模式。默认输出是可复制的文本；用户要求时可写文件。

## 技能目的

用户说 "make me a login page" 这类一句话时，Stitch 拿不到足够信息。技能把这类输入补成带设计系统、页面结构、具体组件与颜色角色的完整提示词；对已有效果不好的提示词做针对性改进；多屏之间用同一份 DESIGN.md 保持视觉一致。

## 技能作用

- **四步增强管线**：评估输入 → 查 DESIGN.md → 应用增强 → 格式化输出。
- **评估表**：平台、页面类型、结构、视觉风格、颜色、组件六项，缺什么补什么。
- **DESIGN.md 集成**：项目里有 DESIGN.md 就读出设计系统块写进输出；没有就在末尾加提示，建议用 design-md 技能创建。
- **三类增强手法**：加 UI/UX 关键词（"menu at the top" → "navigation bar with logo and menu items"）、放大氛围（"modern" → "clean, minimal, with generous whitespace"）、组织页面结构（编号章节）。
- **颜色格式**：写成 "描述名 (#hex) 角色"，如 "Deep Ocean Blue (#1a365d) for primary buttons and links"。
- **输出格式**：一行页面目的与氛围 → DESIGN SYSTEM (REQUIRED) → Page Structure；针对性编辑则用 Specific changes 列表。
- **两个示例**：含糊输入 "make me a login page" 的完整增强结果，以及 "add a search bar" 的针对性编辑结果。

## 技能使用方法

1. 评估输入：平台、页面类型、结构、视觉风格、颜色、组件六项，缺什么记下来。
2. 查项目里有没有 DESIGN.md：有就读出设计系统块写进输出；没有就在末尾加创建 DESIGN.md 的提示。
3. 应用增强：模糊词换成具体组件名，氛围词加描述性形容词，内容组织成编号章节，颜色按 "描述名 (#hex) 角色" 格式化。
4. 按顺序格式化输出：单行描述 → DESIGN SYSTEM (REQUIRED) → Page Structure；针对性编辑改用 Specific changes 列表。
5. 默认以文本返回给用户复制；用户要求写文件时写 `next-prompt.md`（供 stitch-loop 技能用）或指定文件名。
6. 编辑类需求一次只改一处，别把不相关的改动打包；尽早具体化，按用户意图来，别过度设计。

### 使用流程图

![Enhance Prompt 提示词增强技能 使用流程图](/blog/images/posts/skill-enhance-prompt/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确给出的示例与验收方式，不编造数字：

- **示例对照**：文件给出两个完整示例——登录页的含糊输入如何变成带设计系统与四节结构的提示词，加搜索框的需求如何变成带位置、样式与行为的针对性编辑；可拿自己的输出与示例结构逐项对照。
- **文件未给出量化验收指标**：没有生成效果的对比数据或通过标准，验收以输出结构是否完整、设计系统是否注入为准。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Enhance Prompt 提示词增强技能 全流程总结图](/blog/images/posts/skill-enhance-prompt/summary.svg)
