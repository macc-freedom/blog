---
title: "你好，Hugo"
date: 2026-12-12T20:00:00+08:00
draft: false
tags: ["Hugo", "博客"]
categories: ["博客搭建"]
summary: "这篇是博客的第一篇文章，顺便说明这个站是怎么搭的、文章怎么写、怎么发布。"
cover:
  image: "images/posts/hello-hugo/cover.svg"
  alt: "你好，Hugo 封面图"
  caption: "标题图"
---

这是你的 Hugo 博客的第一篇文章。

## 这个站是怎么搭的

- 生成器：Hugo Extended 0.172.1，主题 PaperMod
- 内容：Markdown，放在 `content/posts/` 里
- 部署（二选一，都已配好）：
  1. **GitHub Pages**：推到 GitHub，`.github/workflows/hugo.yaml` 自动构建发布，免费、不用管服务器
  2. **RackNerd VPS**：`deploy/deploy-vps.sh` 一键同步到 `/var/www/blog`，Nginx 托管

## 写新文章

在博客目录里跑：

```bash
hugo new content posts/我的文章标题.md
```

然后用 Markdown 写正文，`draft: false` 才会发布。

本地预览：

```bash
hugo server -D
# 打开 http://localhost:1313/blog/
```

### 写文章步骤图

![你好，Hugo 写文章步骤图](/blog/images/posts/hello-hugo/steps.svg)

## 下一步

1. 把 `hugo.yaml` 里的 `baseURL` 改成你的真实地址
2. 把这篇示例文章删掉或改成你自己的开篇
3. 选一条部署路线，按 `README.md` 走一遍

## 全流程总结

![你好，Hugo 全流程总结图](/blog/images/posts/hello-hugo/summary.svg)
