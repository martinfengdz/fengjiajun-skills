#!/bin/bash
# 兼职专家马顾问 网关启动脚本
# 自动从 profile 目录加载 .env
# 用法: bash /home/agent/.hermes/scripts/start-parttime-job-expert.sh

set -a
source /home/agent/.hermes/.env 2>/dev/null
source /home/agent/.hermes/profiles/parttime-job-expert/.env 2>/dev/null
set +a

/home/agent/.hermes/home/.local/bin/hermes -p parttime-job-expert gateway run --replace
