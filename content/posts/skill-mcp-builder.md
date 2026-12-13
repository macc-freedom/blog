---
title: "MCP Builder MCP 服务器开发技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "mcp-builder"]
categories: ["技能收录"]
summary: "四阶段做出高质量 MCP 服务器：调研规划、实现、评审测试、评测验证。"
cover:
  image: "images/posts/skill-mcp-builder/cover.svg"
  alt: "MCP Builder MCP 服务器开发技能 封面图"
  caption: "标题图"
---

## 技能总结

MCP Builder 是一套创建高质量 MCP（Model Context Protocol）服务器的开发指南，让 LLM 能通过设计良好的工具与外部服务交互。衡量服务器质量的标准是它能让 LLM 多好地完成真实任务。整个流程分四个阶段：深入调研与规划、实现、评审与测试、创建评测；并按语言（TypeScript / Python）给了配套的实施指南与参考文件。

## 技能目的

做出真正好用的 MCP 服务器，而不是把 API 端点机械地包一层：工具要好发现、返回要聚焦、报错要能指路，最后还要用评测证明 LLM 确实能用它答出复杂问题。

## 技能作用

- **第一阶段：调研与规划**：读 MCP 规范（从 sitemap 入手，页面加 `.md` 后缀取 Markdown）与框架文档；理解目标服务的 API、认证与数据模型；工具选型上优先全面覆盖 API，工作流工具为辅。
- **推荐技术栈**：语言用 TypeScript（SDK 支持好、静态类型、lint 工具全），远程用 Streamable HTTP（无状态 JSON）、本地用 stdio；Python 用 FastMCP。
- **SDK 版本**：TypeScript SDK 分 v2（`@modelcontextprotocol/server`，当前稳定版，新项目用它）与 v1（`@modelcontextprotocol/sdk`，只收 bug 与安全修复）；已有 v1 的项目可用 `npx @modelcontextprotocol/codemod@latest v1-to-v2 .` 迁移；同一项目不混用两个版本。
- **第二阶段：实现**：先搭基础设施（API 客户端、认证、错误处理、响应格式化、分页）；每个工具用 Zod（TypeScript）或 Pydantic（Python）定义输入 Schema，尽量定义 `outputSchema` 并用 `structuredContent` 返回结构化数据；工具描述要简明，参数与返回类型要说清；标注 `readOnlyHint` / `destructiveHint` / `idempotentHint` / `openWorldHint`。
- **第三阶段：评审与测试**：查重复代码、错误处理一致性、类型覆盖、工具描述清晰度；TypeScript 跑 `npm run build`，v2 项目跑指南里的自检脚本，再用 MCP Inspector（`npx @modelcontextprotocol/inspector`）实测。
- **第四阶段：评测**：按评测指南做 10 道评测题——独立、只读、复杂、真实、可验证、稳定；先自己解一遍确认答案，输出 XML 格式的问答对。

## 技能使用方法

1. 调研与规划：读 MCP 规范与 SDK 文档，理解目标 API，定技术栈与工具清单。
2. 选 SDK 版本：新项目用 TypeScript SDK v2，旧 v1 项目可留 v1 或用 codemod 迁移。
3. 搭基础设施：API 客户端、认证、错误处理、响应格式化与分页支持。
4. 实现工具：Zod / Pydantic 定义输入输出，加标注，报错要给出可操作的下一步。
5. 构建与测试：编译通过后跑自检脚本，用 MCP Inspector 实测。
6. 写评测：出 10 道只读、可验证的复杂评测题并自己解一遍验证，输出 XML。

### 使用流程图

![MCP Builder MCP 服务器开发技能 使用流程图](/blog/images/posts/skill-mcp-builder/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **构建验收**：TypeScript 项目 `npm run build` 编译通过；v2 项目跑指南里的自检脚本；Python 项目 `python -m py_compile` 语法通过。
- **实测验收**：用 MCP Inspector 测试服务器，工具能被正常调用。
- **评测验收**：10 道评测题全部满足六条要求（独立、只读、复杂、真实、可验证、稳定），且作者已亲自解出答案。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![MCP Builder MCP 服务器开发技能 全流程总结图](/blog/images/posts/skill-mcp-builder/summary.svg)
