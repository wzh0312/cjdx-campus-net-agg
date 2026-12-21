#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
for file in etc/drcom/*.sh etc/init.d/*; do
    sh -n "$file"
    if grep -Eq '(log|logger)[[:space:]].*\$\{?(MAC|MASK|WANIP|IP|ip|router|BODY|U|H)([^a-zA-Z0-9_]|$)' "$file"; then
        echo "$file: 请从日志中移除账号、凭据和网络地址" >&2
        exit 1
    fi
done
if grep -E -- '--data(-raw)?[[:space:]]+"?\$BODY' etc/drcom/*.sh >/dev/null; then
    echo '认证请求请从标准输入读取，避免凭据出现在进程参数中' >&2
    exit 1
fi
