#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

echo "开始构建（Docker 容器内运行）..."
docker compose run --rm jekyll bundle exec jekyll build

echo "运行链接检查..."
docker compose run --rm jekyll bundle exec htmlproofer _site --disable-external

echo "构建完成：$PWD/_site"
