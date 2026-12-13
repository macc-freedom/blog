---
title: "Blender 视频剪辑技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "blender-video-editing"]
categories: ["技能收录"]
summary: "视频剪辑与运动跟踪：VSE 剪辑、交叉淡化、代理与相机求解。"
cover:
  image: "images/posts/skill-blender-video-editing/cover.svg"
  alt: "Blender 视频剪辑技能 封面图"
  caption: "标题图"
---

## 技能总结

Blender 视频剪辑技能（v1.2.0，MIT）是 Blender 5.3 的视频技能，执行模型在 blender-core，3D 镜头渲染与合成器（5.0 API）在 blender-rendering。它覆盖视频序列器剪辑（Python：片段、图像序列、交叉淡化、标题、音乐淡出、代理、色彩管理、H.264/AAC 输出）与运动跟踪（特征检测、相机求解、场景定向、三脚架与平面跟踪、稳定）做 VFX 镜头。

## 技能目的

把渲染/素材剪成片，或把相机运动匹配到实拍上。

## 技能作用

- **一键剪辑**：vse_edit.py --clips //renders/sh010/ //renders/sh020/ //logo.png --crossfade 12 --title "Project" --audio //music.wav --out //edit.mp4 --render；硬切出 PNG：--clips a.mp4 b.mp4 c.mp4 --crossfade 0 --fps 24 --out //review/f_#### --render。
- **vse_edit.py**：建独立 Edit 场景（--scene），3D 场景不动；片段放 1/2 交替通道，交叉淡化（CROSS）在 3，标题在 4，片段音频在 6/7（影片带声音条），音乐在 8（按剪辑裁剪，--audio-fade 音量淡出）；片段可为影片、静帧（--still-seconds）、帧文件夹或 #### 模板；每交叉淡化与前片段重叠 --crossfade 帧，剪辑因此每切短那么多；重跑替换上次剪辑；视图变换设 Standard（素材须原样通过，实测：AgX 把纯红变成 0.86/0.23/0.13），有意调色用条带修改器；输出 .mp4/.mov/.mkv 为 H.264（CRF 高、preset good）加 AAC 192k 立体声，其他路径出 PNG 帧；5.0+ 需先设 image_settings.media_type="VIDEO" 再设 file_format="FFMPEG"；报告文件大小，测试解码回读（帧数、尺寸）。
- **剪辑规则**：先匹配帧率（--fps 等于素材/渲染帧率），混帧率会音画漂移，重渲或重定时（SPEED 特效）；重素材建代理（strip.use_proxy=True，25/50%，sequencer.rebuild_proxy），5.2 只建代理（不再有 .blen_tc 时间码文件）；每条带色彩（sRGB 给 8 位视频，Linear Rec.709 给 EXR 渲染），独立剪辑场景隔离 3D 色彩设置；5.2 API：new_movie/new_sound 选多轨流，strip.connections 列关联条带，新特效类型 COMPOSITOR（节点树特效），文字条带有字幕/主标题/角标题预设，时间用 left_handle/right_handle/duration（5.1 名）；5.3 重叠模式 EXPAND → RIPPLE，条带默认不再按内容夹紧，场景条带跟随其场景帧范围，OpenTimelineIO 支持 wm.otio_import/wm.otio_export。
- **运动跟踪 track_camera.py（仅实时会话）**：Clip Editor 算子需窗口，借最大区域运行并恢复；-b 下报错；首末帧检测特征、双向跟踪、删短于 min_frames 的轨迹、求解（仅未知焦距时精修焦距）、删超 max_error 像素的轨迹再求解，再 setup_tracking_scene（相机加 Camera Solver 约束、背景素材、帧范围）；实测：合成 40 帧推轨 960×540，56 条轨迹，0.19px 求解误差，35mm 焦距分毫不差；质量线：< 0.3px 优秀、< 0.5 良好、> 1px 滑步；已知焦距/传感器尽量给（先设传感器再设焦距，焦距按像素存），求解远比精修焦距稳定；节点平移（仅旋转相机）用 tripod=True，无法线视差的求解会失败；求解后定向场景（UI，Clip Editor 上下文）：3 条地面轨迹设平面、1 条设原点、2 条已知距离设比例，否则比例与上向任意；其他活：屏幕/招牌替换用 clip.create_plane_track()（4+ 条平面轨迹），抖动素材用 2D 稳定，建模点用 clip.bundles_to_mesh()。
- **拍摄/素材建议**：快门快（少动态模糊）、真实视差（移动相机而非只摇）、多深度纹理静态面、无滚动快门甩摇、广角配镜头网格标定畸变。

## 技能使用方法

1. 先匹配帧率：--fps 等于素材/渲染帧率；混帧率重渲或重定时（SPEED 特效）。
2. 剪辑：vse_edit.py --clips 片段 --crossfade 12 --title 标题 --audio 音乐 --out //edit.mp4 --render；硬切出 PNG 用 --crossfade 0。
3. 重素材建代理：strip.use_proxy=True（25/50%），sequencer.rebuild_proxy；每条带按源设色彩空间。
4. 输出：.mp4/.mov/.mkv 为 H.264 加 AAC 192k；其他路径出 PNG 帧；脚本报告文件大小并解码回读验证。
5. 运动跟踪：track_camera.run(clip=..., focal=35, sensor=36)，已知焦距/传感器尽量给；节点平移用 tripod=True。
6. 求解后定向场景：3 条地面轨迹设平面、1 条设原点、2 条已知距离设比例；平面替换、2D 稳定、建模点按需用对应函数。

### 使用流程图

![Blender 视频剪辑技能 使用流程图](/blog/images/posts/skill-blender-video-editing/steps.svg)

## 技能成果展示

技能文件给出了一项可量化的实测数据（合成 40 帧推轨 960×540：56 条轨迹，0.19px 求解误差，35mm 焦距分毫不差），除此之外没有给出其他实测数据或截图，因此不编造数字；验收方式如下：

- **求解误差**：< 0.3px 优秀、< 0.5 良好、> 1px 滑步。
- **输出测试解码回读**（帧数、尺寸）与文件大小。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Blender 视频剪辑技能 全流程总结图](/blog/images/posts/skill-blender-video-editing/summary.svg)

