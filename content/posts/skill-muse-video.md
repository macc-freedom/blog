---
title: "Muse AI 生图生视频技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "muse-video"]
categories: ["技能收录"]
summary: "用 Meta Muse 生成图片与 10 秒带声视频：文生图、多图合成、老照片修复、照片开口说话、视频换人。"
cover:
  image: "images/posts/skill-muse-video/cover.svg"
  alt: "Muse AI 生图生视频技能 封面图"
  caption: "标题图"
---

## 技能总结

muse-video 是一套通过 useapi.net Muse API 调用 Meta Muse（muse.ai）生图与生视频的技能，跑在用户自己的 Muse 订阅上（免费计划可用），MIT 协议。能做的事：文生图、最多 9 张照片合成一张图、修图、老照片修复上色、图生视频（让照片开口说话）、视频改视频（如换掉片中人物）。每个视频约 10 秒、约 720p、带声音；文件靠 assetId 串联，不用重复上传。

计费按 Muse 的每周额度算整周百分比：免费计划下，一条视频占周额度 2–3%，一张图片占 0–1%，上传、下载、读任务与读账号不占额度，失败的任务不扣额度。useapi.net 本身按月收订阅费，不按张计费。

## 技能目的

不用打开 Muse 网页，在命令行里就能让照片动起来、让老照片变清晰、让几张图合成一张新图，生成结果还能直接喂给下一个任务接着改。

## 技能作用

- **一句话出图出片**：`image.sh "提示词"` 出 `.webp`，`video.sh "提示词"` 出 `.mp4`，进度打在 stderr，最终路径打在 stdout，任务记录以 `.json` 存在旁边。
- **链式传递 assetId**：每个生成结果的 assetId 可直接作为下一个任务的 `image_N` / `video_N` 输入，不用重复上传；`upload.sh` 上传用户自己的文件，免费且不占额度。
- **分步控制**：`generate.sh` 发任务、`wait-job.sh` 每 10 秒轮询、`download.sh` 下载，适合需要精细控制的流程。
- **额度可查**：`account.sh` 实时读套餐（`quota.tier`，免费计划为 `HATCH_FREE`）、本周已用百分比与重置时间；额度用完会返回 412。
- **提示词写法**：没有模型、比例、分辨率或时长参数，全部写进提示词，如 `in exactly 16:9 aspect ratio`；对话写在引号里；要保住什么就明说“keep her face exactly as in image_1”。
- **不重复扣费**：每个任务只发一次，绝不重试；中断后用 job id 续跑，不重发。

## 技能使用方法

1. 先确认 `USEAPI_TOKEN` 已设置，Muse 账号已加到 useapi.net；不要打印 token、不要回显、不要写进文件。
2. 需要时用 `account.sh` 看当前套餐与本周已用百分比；做两三个以上视频前先告诉用户要花多少额度。
3. 最快路径：`scripts/image.sh "提示词"` 或 `scripts/video.sh "提示词"`，图片要什么比例写进提示词里。
4. 多图合成先 `upload.sh` 拿 assetId，提示词里点名 `image_1`、`image_2`；提示词点了名却没传的输入会返回 400。
5. 链式传递 assetId，不重复上传；中断后用 `wait-job.sh <jobid>` + `download.sh` 续跑，不要重发任务。
6. 报错按码处理：412 是周额度用完（换账号或等重置），429 是并行任务太多（等一分钟再发一次，绝不循环），403 是 Muse 拒了（改提示词或换输入，重发没用），503 是什么都没生成（重发安全）。

### 使用流程图

![Muse AI 生图生视频技能 使用流程图](/blog/images/posts/skill-muse-video/steps.svg)

## 技能成果展示

技能文件没有给出实测截图或第三方评测数据，因此不编造；只写文件里明确给出的参考数字与验收方式：

- **文件给出的耗时**：一张图片 20–60 秒，一条视频 60–140 秒，视频任务要用后台跑或至少 10 分钟超时。
- **文件给出的额度**：免费计划下视频占周额度 2–3%，图片占 0–1%；失败的任务（503、403 拒绝）不扣额度。
- **验收看三样**：交付文件路径、Muse 自己的最后一句话（`result.text`，如 “Done. 10 seconds, 16:9 landscape”），以及视频约 10 秒的时长。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![Muse AI 生图生视频技能 全流程总结图](/blog/images/posts/skill-muse-video/summary.svg)

## 开源地址

https://github.com/useapi/muse-api
