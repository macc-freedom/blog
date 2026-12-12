#!/usr/bin/env bash
# 本地构建 Hugo 并同步到 RackNerd VPS
# 用法：在 ~/workspace/blog 里跑 bash deploy/deploy-vps.sh
# 首次使用前先在服务器上按 README 路线 B 装好 Nginx 并放好 blog.conf
set -euo pipefail
cd "$(dirname "$0")/.."

HUGO_BIN="${HUGO_BIN:-$HOME/workspace/tools/hugo/hugo}"
if [ ! -x "$HUGO_BIN" ]; then HUGO_BIN="$(command -v hugo || true)"; fi
if [ -z "$HUGO_BIN" ]; then echo "找不到 hugo，请先安装（Mac: brew install hugo）"; exit 1; fi

SERVER="${BLOG_SERVER:-root@172.245.123.51}"
REMOTE_DIR="${BLOG_REMOTE_DIR:-/var/www/blog}"

"$HUGO_BIN" --minify
echo "构建完成，同步到 $SERVER:$REMOTE_DIR ..."
rsync -avz --delete public/ "$SERVER:$REMOTE_DIR/"
echo "完成：http://172.245.123.51 （有域名后换成域名访问）"
