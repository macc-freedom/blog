---
title: "Remotion 授权许可技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "remotion-license"]
categories: ["技能收录"]
summary: "Remotion 授权：读许可与定价文档，MCP 完成购买与团队管理，购买前先展示条款并经用户同意。"
cover:
  image: "images/posts/skill-remotion-license/cover.svg"
  alt: "Remotion 授权许可技能 封面图"
  caption: "标题图"
---

## 技能总结

Remotion License（v4.0.549）是 Remotion 的授权技能，回答授权问题、打开已配置授权的购买、管理项目成员与邀请。购买与团队管理走 Remotion MCP 服务器，MCP 不可用时指到 Remotion Dashboard。

## 技能目的

按官方流程处理 Remotion 授权购买与团队管理：先读文档、再确认配置、展示条款、用户同意后付款。

## 技能作用

- **读官方资料**：授权问题先读 License、License FAQ、Terms and Conditions；购买入口见 License & Pricing。
- **MCP 服务器**：购买或团队管理时先调 `list_projects`，找到目标项目、用户角色与可用计费周期；让用户完成客户端 OAuth 登录；后续调用用返回的项目 ID；MCP 工具不可用时，指到 Remotion Dashboard。
- **购买授权**：标准计费的新项目用 MCP 购买，计费周期选 `monthly`；祖父级或自定义定价、自动计费、已关联 Stripe 客户或订阅（含已取消订阅）的项目，分享 `buy_license` 返回的项目 Plan 页链接。按要求的 Creator 席位数、Automators 选择与 render packs 下单，一个 pack 覆盖每月 1000 次渲染；仅 Player 用途时启用 Automators、选 0 个 pack；标准价的企业授权设 `enterprise`；项目无已保存用途描述时，先问用户用途并作 `usagePurpose` 传入。
- **展示条款**：调用 `buy_license` 前展示授权条款，用户同意后才把 `acceptedTerms` 设为 `true`；客户端可直接开 Stripe Checkout，否则展示返回的 `checkoutUrl`，让用户在浏览器里核对价格并完成支付。
- **团队管理**：`list_team_members` 查在职成员与待处理邀请；`invite_team_member` 邀请（成员只能邀 MEMBER，负责人可邀 MEMBER 或 OWNER）；`update_team_member_role` 改角色（需负责人）；`remove_team_member` 移除成员或退出项目（移除他人需负责人，项目至少留一位负责人）；`revoke_team_invitation` 撤销待处理邀请（需负责人）。

## 技能使用方法

1. 先读官方资料：许可、FAQ、条款与定价页。
2. MCP 找项目：`list_projects` 确认项目、角色与计费周期。
3. 确认购买配置：席位、Automators、render packs 与用途。
4. 展示条款：用户同意后才设 `acceptedTerms` 为 true。
5. 完成支付：开 Stripe Checkout 或展示 `checkoutUrl`。
6. 团队管理：邀请、改角色、移除、撤销邀请按角色权限操作。

### 使用流程图

![Remotion 授权许可技能 使用流程图](/blog/images/posts/skill-remotion-license/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **验收方式**：条款先展示、用户同意后才购买；团队操作按角色权限执行；项目至少留一位负责人；MCP 不可用时走 Dashboard。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Remotion 授权许可技能 全流程总结图](/blog/images/posts/skill-remotion-license/summary.svg)
