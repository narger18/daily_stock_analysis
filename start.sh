#!/bin/bash
# daily_stock_analysis 启动脚本

cd /home/narger/.openclaw/workspace/research/daily_stock_analysis

# 激活虚拟环境
source venv/bin/activate

# 启动参数
PORT=${1:-8001}
MODE=${2:-webui}

case $MODE in
    webui)
        echo "启动 Web 服务 (端口: $PORT)..."
        python main.py --webui-only --port $PORT
        ;;
    analyze)
        echo "执行股票分析..."
        python main.py --stocks 600519,300750
        ;;
    schedule)
        echo "启动定时任务模式..."
        python main.py --schedule --port $PORT
        ;;
    *)
        echo "用法: $0 [port] [webui|analyze|schedule]"
        echo "示例:"
        echo "  $0 8001 webui      # 启动 Web 服务"
        echo "  $0 8001 schedule   # 启动定时任务"
        echo "  $0 0 analyze       # 执行一次性分析"
        exit 1
        ;;
esac
