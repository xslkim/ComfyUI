#!/bin/bash
# ComfyUI 启动脚本
# 用法: ./start.sh [--listen-all] [--port 端口]
# 示例: ./start.sh                  # 仅本机访问 127.0.0.1:8188
#       ./start.sh --listen-all     # 允许外部访问 (0.0.0.0:8188)

cd /home/ubuntu/ComfyUI

# 默认仅本机访问，传 --listen-all 则开放外部
if [[ "$1" == "--listen-all" ]]; then
    LISTEN_ARG="--listen 0.0.0.0"
    shift
else
    LISTEN_ARG="--listen 127.0.0.1"
fi

PORT="${PORT:-8188}"

echo "========================================"
echo " ComfyUI 启动中..."
echo " 访问地址: http://$(hostname -I | awk '{print $1}'):${PORT}"
echo "   (若 --listen-all, 用公网/内网IP访问)"
echo " 按 Ctrl+C 停止"
echo "========================================"

exec ./venv/bin/python main.py $LISTEN_ARG --port $PORT "$@"
