#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
cat > "$work/main.swift" <<'SWIFT'
let idle = MenuSummary.text(pending: 0, waiting: 0, stale: 0, running: 0, degraded: false)
precondition(idle == "Claude Dispatch · 暂无活跃任务")
let busy = MenuSummary.text(pending: 1, waiting: 2, stale: 3, running: 4, degraded: true)
precondition(busy == "Claude Dispatch · 1 个等你处理 · 2 个等待输入 · 3 个可能卡住 · 4 个运行中 · 数据降级（正在用会话注册表兜底）")
print("Menu summary OK")
SWIFT
swiftc Sources/MenuSummary.swift "$work/main.swift" -o "$work/check"
"$work/check"
