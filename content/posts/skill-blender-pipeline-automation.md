---
title: "Blender 管线自动化技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-pipeline-automation"]
categories: ["技能收录"]
summary: "Blender 规模化自动化：无头 CLI、批量转换、资产库维护与 CI 配方。"
cover:
  image: "images/posts/skill-blender-pipeline-automation/cover.svg"
  alt: "Blender 管线自动化技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 管线自动化技能（v1.2.0，MIT）是 Blender 5.3 的管线自动化技能，执行模型在 blender-core（run_in_blender.py 找 Blender 且只打印 JSON 结果）。它覆盖无头 CLI 标志、批量转换/盘点/对文件夹里的 .blend/.fbx/.glb/.obj/.usd 跑任意技能脚本、分片、bpy pip 模块、库链接、路径管理、渲染农场与 CI 模式。

## 技能目的

把 Blender 从单文件手工操作变成可批量、可重复、可进 CI 的管线。

## 技能作用

- **批量一行命令**：batch_process.py --in 配 --op convert（转格式）、report（盘点 JSON 行）、script（对整个库跑任意技能脚本，如全库 QA 或全库 LOD）；每文件流式输出一行 JSON（ok、耗时、结果），失败不中断批量，汇总列出失败；并行用 --shard 0/N…N-1/N 分片（Blender 的 Python 单核，进程数随 CPU/GPU 扩展）。
- **无头 CLI 要点表**：-b 放最前、文件顺序、-P/--python-expr、--python-exit-code 1（CI）、--factory-startup（可复现）、--addons、渲染标志、--command 扩展工具、-- 后接脚本参数、--log 调试；环境变量 BLENDER_USER_SCRIPTS、BLENDER_USER_EXTENSIONS、BLENDER_SYSTEM_PYTHON、OCIO。
- **bpy 做 Python 模块**：pip install bpy==5.3.*（或 5.2.* 对 LTS），Python 3.13，与目标 Blender 版本锁定；无 UI、无 GPU 模块，约 300MB，适合 pytest/CI/Web 服务；与 CLI 在数据 API 工作上行为一致。
- **库模式**：追加/链接（libraries.load，5.2 可见嵌套库路径）、写子集（libraries.write）、找文件（file_path_foreach、blend_paths）、重映射/搬迁（find_missing_files、make_paths_relative、pack_all）、遍历全部 ID（bpy.data.all_ids，5.3 顺序不稳定，确定性输出先按名排序）与清理孤儿（orphans_purge）。
- **稳健性规则**：尽量一任务一进程（长会话泄漏）；默认不写源文件夹，用单独 --out/--save-to，写时 copy=True；脚本幂等（重跑替换自有输出）；记 JSON 日志而非散文；锁定 Blender 版本并在输出里记版本串与构建哈希；无头批量用绝对路径或 open_mainfile 后再设；容器内 GPU 需 NVIDIA 容器运行时，否则用 CPU。
- **CI 配方**：下载 Linux tarball 并缓存，再 blender -b --factory-startup --python-exit-code 1 -P tests/run_all.py；仓库的 .github/workflows/ci.yml 是可用示例。

## 技能使用方法

1. 单文件先在无头验证：blender -b --factory-startup --python-exit-code 1 -P 脚本，确认通过再批量。
2. 批量转换：batch_process.py --in "assets/**/*.fbx" --op convert --to glb --out export/；输出目录与输入分开，避免覆盖输入。
3. 盘点与批量脚本：--op report 出盘点 JSON 行；--op script --script 任意技能脚本 --kwargs 传参，对整个库跑 QA 或 LOD。
4. 并行分片：起 N 个进程，--shard 0/N 到 N-1/N；输入在共享输出目录时用唯一基名防碰撞。
5. 库维护：追加/链接、写子集、找文件、重映射路径、遍历 ID、清理孤儿，按库模式操作。
6. 进 CI：锁定 Blender 版本（5.2 LTS 或 5.3），在输出里记版本串与构建哈希；日志记 JSON，每文件一行。

### 使用流程图

![Blender 管线自动化技能 使用流程图](/blog/images/posts/skill-blender-pipeline-automation/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此这里只写它明确规定的验收方式，不编造数字：

- **每文件一行 JSON**：ok、耗时、结果；失败不中断批量，汇总列出失败。
- **输出不覆盖输入**：输入在共享输出目录时基名唯一。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 管线自动化技能 全流程总结图](/blog/images/posts/skill-blender-pipeline-automation/summary.svg)

