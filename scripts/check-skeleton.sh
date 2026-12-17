#!/bin/bash
# 检查一个多 Agent 科研项目是否具有完整骨架。
#
#   ./check-skeleton.sh [项目目录]
#
# 缺少任何必需目录/文件时返回非零；不修改任何文件。

set -euo pipefail

ROOT="${1:-.}"
cd "$ROOT"

missing=0

for d in related_work 复现 experiment DataSet tasks reports reviews evidence; do
  if [ ! -d "$d" ]; then
    echo "缺少目录: $d"
    missing=1
  fi
done

for f in \
  AGENTS.md \
  handoff.md \
  brainstorm.md \
  dataset.md \
  CLAIMS.md \
  DECISIONS.md \
  BACKLOG.md \
  experiment/evaluation.md \
  experiment/results.md \
  .gitignore \
  tasks/_template.md \
  reports/_template.md \
  reviews/_template.md
do
  if [ ! -f "$f" ]; then
    echo "缺少文件: $f"
    missing=1
  fi
done

if [ "$missing" -ne 0 ]; then
  echo "骨架不完整：先运行 scripts/init-project.sh 补全（幂等，不覆盖已有文件）。" >&2
  exit 1
fi

echo "骨架完整：$(pwd)"
