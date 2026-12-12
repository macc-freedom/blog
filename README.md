# Run 的 Hugo 博客

Hugo Extended 0.172.1 + PaperMod 主题，中文站。

## 目录

- `hugo.yaml` — 全站配置，部署前只改 `baseURL`
- `content/posts/` — 文章（Markdown）
- `content/about.md` — 关于页
- `.github/workflows/hugo.yaml` — GitHub Pages 自动部署
- `deploy/` — VPS（RackNerd）部署脚本 + Nginx 配置

## 本地预览

```bash
# Mac（Homebrew）：
brew install hugo
# 或用本仓库自带的 Linux 版：~/workspace/tools/hugo/hugo

hugo server -D
# 打开 http://localhost:1313/blog/
# （因为 baseURL 带 /blog/ 子路径；改成根域名部署后就是 http://localhost:1313/）
```

写新文章：

```bash
hugo new content posts/文章标题.md
# 写完把 front matter 里的 draft: false，推上去即发布
```

构建：

```bash
hugo --minify
# 生成在 public/ 里
```

## 路线 A：GitHub Pages（推荐先走这条，免费、零运维）

1. GitHub 新建仓库，例如 `blog`（公开库）
2. 把本目录推上去：
   ```bash
   git remote add origin git@github.com:<你的用户名>/blog.git
   git add . && git commit -m "init blog" && git push -u origin main
   ```
   注意：`themes/PaperMod` 是直接 clone 的目录，不是 submodule，推送无额外操作。
3. GitHub 仓库 → Settings → Pages → Build and deployment → Source 选 **GitHub Actions**
4. 再推一次代码，Action 跑完后访问 `https://<你的用户名>.github.io/blog/`
5. 把 `hugo.yaml` 里的 `baseURL` 改成上面这个地址，再推一次

自定义域名：域名 DNS 做 CNAME 到 `<用户名>.github.io`，再在仓库 Settings → Pages 里填域名，`hugo.yaml` 的 `baseURL` 改成 `https://<你的域名>/`。

## 路线 B：RackNerd VPS（172.245.123.51，Ubuntu 24.04）

已在用的端口注意：443 被 sing-box（VLESS/Hysteria2）占了，博客走 **80 端口 Nginx**，不要动 443。

1. 服务器上装 Nginx 并建目录（只做一次）：
   ```bash
   ssh root@172.245.123.51
   apt update && apt install -y nginx rsync
   mkdir -p /var/www/blog
   cp deploy/blog.conf /etc/nginx/sites-available/blog
   ln -s /etc/nginx/sites-available/blog /etc/nginx/sites-enabled/blog
   nginx -t && systemctl reload nginx
   ufw allow 80/tcp
   ```
   有域名再加 HTTPS：`apt install -y certbot python3-certbot-nginx && certbot --nginx -d <你的域名>`，无域名就先用 `http://172.245.123.51` 访问。
2. 本地构建 + 同步（每次发文后跑）：
   ```bash
   bash deploy/deploy-vps.sh
   ```
   脚本会先 `hugo --minify`，再 rsync 到服务器 `/var/www/blog/`。

## 换主题 / 改配置

- 主题在 `themes/PaperMod`，升级：`cd themes/PaperMod && git pull`
- 首页介绍、菜单、社交链接都在 `hugo.yaml` 的 `params` 里改
- 评论默认关闭，想开用 giscus（GitHub Discussions）再配

## 备份提醒

文章就是 `content/` 下的 Markdown，定期推 GitHub 就是备份。不要只放在本地一处。
