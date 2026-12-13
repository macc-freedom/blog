---
title: "Blender 插件开发技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-addon-development"]
categories: ["技能收录"]
summary: "按扩展时代规则写 Blender 5.3 插件：清单、算子、面板、GPU 绘制与无头测试一套流程。"
cover:
  image: "images/posts/skill-blender-addon-development/cover.svg"
  alt: "Blender 插件开发技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 插件开发技能（v1.2.0，MIT）是针对 Blender 5.3 的插件（扩展）开发技能，执行模型在 blender-core。它从 assets/addon_template/ 起步（已在 CI 中验证、构建并注册），包含 blender_manifest.toml、__init__.py、operators.py、ui.py。

技能覆盖清单、算子/面板/菜单/属性组/偏好设置、5.0 之后的 bpy.props 规则、撤销/重做、模态与计时器模式、gpu 绘制（bgl 已移除）、打包 Python wheel、CLI 验证/构建/安装、无头测试，以及 extensions 平台发布。

## 技能目的

让人按 5.x 扩展时代的规则写出可安装、可重载、可发布的插件，而不是沿用已被废弃的 bl_info 旧写法。

## 技能作用

- **清单与命名规范**：id 用小写下划线且永久有效；tagline 无句末句号且 ≤ 64 字符；license 用 SPDX；用 bpy 的代码须 GPL-3.0-or-later；blender_version_min 至少 "4.2.0"。
- **类前缀约定**：MYTOOL_OT_x（算子）、_PT_（面板）、_MT_（菜单）、_PG_（属性组）、_AP_（偏好设置）、_UL_（UI 列表）；算子 bl_idname 为 my_tool.verb_noun。
- **5.0+ 属性规则**：bpy.props 的值是属性而非字典项；只读属性用 options={'READ_ONLY'}；用 PointerProperty 注册到 ID 类型，注销时 del 掉。
- **算子与 UI 规则**：bl_options={"REGISTER","UNDO"} 支持撤销与重做面板；poll() 守卫上下文；返回 {"FINISHED"}/{"CANCELLED"}；用 gpu 模块 + gpu_extras.batch 做叠加绘制，bgl 已在 5.0 移除。
- **长任务与处理器**：模态算子加计时器，或 bpy.app.timers.register 分块执行，绝不阻塞 UI 数秒；持久处理器加 @bpy.app.handlers.persistent 装饰器。
- **第三方依赖与权限**：wheel 文件放 ./wheels/ 并在清单里列出，运行时绝不 pip install；导入/注册时不访问网络或文件，[permissions] 需声明并说明理由，联网前检查 bpy.app.online_access。
- **发布**：Blender ID 账号上传构建好的 zip，要求清单有效、许可证 GPL 兼容、无混淆代码、无未提供源码的二进制、权限已声明。

## 技能使用方法

1. 复制 assets/addon_template/ 模板，填好清单：id、name、tagline、maintainer、version（semver）、license，以及 blender_version_min（"4.2.0" 或更高）。
2. 按前缀约定写类：算子 MYTOOL_OT_x、面板 _PT_、菜单 _MT_、属性组 _PG_、偏好设置 _AP_、UI 列表 _UL_；算子 bl_idname 写成 my_tool.verb_noun。
3. 用 CLI 验证并构建：blender --command extension validate ./my_tool，再 build 到 ./dist，最后 install-file 安装到 user_default。
4. 无头测试：进程内注册包，用 temp_override 调用算子并对数据断言（参考仓库里的 tests/test_addon.py）。
5. 按规则收尾：相对导入、注销时按相反顺序清理类、属性、菜单、处理器、计时器、快捷键与绘制处理器，避免重载泄漏。
6. 发布到 extensions.blender.org：用 Blender ID 账号上传 zip，附截图与 README，升级时提高 version。

### 使用流程图

![Blender 插件开发技能 使用流程图](/blog/images/posts/skill-blender-addon-development/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **模板已在 CI 中验证**：验证、构建、安装三条 CLI 命令要依次通过。
- **无头测试对数据断言**：重载后不泄漏，注销顺序正确。
- **发布要求**：清单有效、GPL 兼容、无混淆代码、无未提供源码的二进制、权限已声明。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 插件开发技能 全流程总结图](/blog/images/posts/skill-blender-addon-development/summary.svg)

