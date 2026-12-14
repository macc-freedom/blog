---
title: "X Post Reader 免登录读 X 技能"
date: 2026-12-13T20:00:00+08:00
draft: false
tags: ["技能收录", "x-post-reader"]
categories: ["技能收录"]
summary: "不用登录、不用 API key 读 X：帖子、长文、评论区、时间线、热榜，走免费公开镜像。"
cover:
  image: "images/posts/skill-x-post-reader/cover.svg"
  alt: "X Post Reader 免登录读 X 技能 封面图"
  caption: "标题图"
---

## 技能总结

X Post Reader 是一套免登录、免 API key 读 X 的技能：读帖子（含长文 X Articles）、拆 thread、读评论区、看用户时间线、关注与被关注、看热榜、搜帖子。关键做法是**绝不直接 fetch x.com**——那只是需要登录的 JS 空壳，普通 HTTP 客户端拿不到内容；改走免费公开镜像 API（FxEmbed / fxtwitter），无需 key、登录或代理，限速约 1000 请求/分钟。入口是自带脚本 `scripts/xpost.py`，输出干净的 UTF-8 文本。

## 技能目的

用户贴出 x.com 链接想知道写了什么、想看某条帖子的评论、想看某人的近况、想看热榜或搜某个话题时，不用登录、不用 key 就能读到全文。只读，不发帖；Bluesky 不走这条路，用 api.fxbsky.app。

## 技能作用

- **自带脚本**：`python scripts/xpost.py tweet|thread|replies|timeline|media|followers|following|user|trending|search|search-users|batch`，各命令支持 `--count` 等参数；跑不了脚本时可按端点表直接发 HTTP 请求。
- **端点表**：单帖详情（含长文正文、媒体、浏览量）走 v1 的 `/i/status/<id>`；thread 走 `/2/thread/<id>`；thread 加评论走 `/2/conversation/<id>`；时间线、媒体、关注、资料、热榜、搜索各有对应端点，基址 `https://api.fxtwitter.com/2`。
- **分页**：列表返回 `results` 与 `cursor.bottom`，传 cursor 才能翻页。
- **常见错误提醒**：直接 fetch x.com 只会拿到空壳或 fetch failed；`search` 对很多查询返回 404 或空——免费索引浅，空不等于不存在，改读具体帖子；Windows 下 PowerShell `>` 重定向会转成 UTF-16，直接捕获 stdout；代理后复用同一 HTTP 连接可能 401，每次请求用新连接；v2 的 status 对象没有 views、media、article，需要这些字段时用 v1 的 tweet 路径。
- **限速**：约 1000 请求/分钟每 IP；互动数是当时快照。

## 技能使用方法

1. 别直接 fetch x.com（JS 空壳、需登录、拿不到内容），走镜像 API 或自带脚本。
2. 按需求选命令：读帖用 `tweet`，拆 thread 用 `thread`，看评论区用 `replies`，看时间线用 `timeline`，看热榜用 `trending`，搜帖子或人用 `search` / `search-users`。
3. 需要浏览量、媒体或长文正文时用 v1 的 `tweet` 路径；v2 的 status 对象没有这些字段。
4. `search` 返回空时别当成不存在：免费索引浅，改读具体帖子作为回退。
5. 批量处理用 `batch urls.txt`；Windows 下直接捕获 stdout，别用 PowerShell `>` 重定向。
6. 每次请求用新连接；列表用 `cursor.bottom` 翻页；记住限速约 1000 请求/分钟，互动数是当时快照。

### 使用流程图

![X Post Reader 免登录读 X 技能 使用流程图](/blog/images/posts/skill-x-post-reader/steps.svg)

## 技能成果展示

技能文件没有给出可量化的实测数据或截图，因此只写它明确规定的验收方式，不编造数字：

- **验收方式**：按端点表拿到对应内容——单帖含长文正文、媒体与浏览量，thread 拆开，评论区可翻页，时间线与热榜可取；拿不到时按常见错误表排查，而不是换说法编造。
- **空结果的判断**：`search` 为空不等于不存在，文件明确要求改读具体帖子作为回退。

本文内容依据技能文件整理，未做实际运行验证。

## 全流程总结

![X Post Reader 免登录读 X 技能 全流程总结图](/blog/images/posts/skill-x-post-reader/summary.svg)
