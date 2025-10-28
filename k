#!/usr/bin/env bash
# 用法:
#   hypr-binds.sh          # 列出全部绑定
#   hypr-binds.sh KEY      # 只列出 KEY 对应的绑定（例如 "SUPER"）

if [[ $# -eq 0 ]]; then
    hyprctl binds
elif [[ $# -eq 1 ]]; then
    hyprctl binds | grep -ix $'^\tkey: '$1 -A 5 -B 2
else
    echo "Usage: $0 [KEY]" >&2
    exit 1
fi
