#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

echo "预览地址：http://127.0.0.1:4000"
echo "远程访问请先建立 SSH 隧道："
echo "  ssh -L 4000:127.0.0.1:4000 <user>@<server>"
echo "按 Ctrl+C 可停止服务。"

exec docker compose up
