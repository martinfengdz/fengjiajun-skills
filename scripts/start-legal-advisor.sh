#!/bin/bash
unset FEISHU_APP_ID FEISHU_APP_SECRET FEISHU_CONNECTION_MODE FEISHU_REQUIRE_MENTION FEISHU_DOMAIN
exec /opt/hermes/.venv/bin/hermes -p legal-advisor gateway run --replace "$@"
