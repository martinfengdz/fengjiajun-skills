#!/bin/bash
# 机械研发马专家 网关启动脚本
# 自动从 .env 读取 DEEPSEEK_API_KEY
# 用法: bash /home/agent/.hermes/scripts/start-machinery-expert.sh

set -a
source /home/agent/.hermes/.env 2>/dev/null
set +a

/home/agent/.hermes/home/.local/bin/hermes -p machinery-expert gateway run --replace
