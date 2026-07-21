#!/usr/bin/env bash
# 生成公网链接（窗口保持打开，关掉就失效）
set -e
cd "$(dirname "$0")"
PORT="${1:-5180}"

if ! curl -sf "http://127.0.0.1:${PORT}/" >/dev/null; then
  echo "正在启动本地服务 ${PORT}..."
  ruby serve.rb "$PORT" &
  sleep 1
fi

if [[ ! -x ./bore ]]; then
  echo "缺少 ./bore，无法创建公网链接。"
  exit 1
fi

echo ""
echo "正在创建公网链接…请保持此窗口打开。"
echo "把下面出现的 http://bore.pub:端口 发给任何人即可打开。"
echo ""
exec ./bore local "$PORT" --to bore.pub
