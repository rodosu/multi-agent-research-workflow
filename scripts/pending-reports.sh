#!/bin/bash
# 列出还没有对应 reviews/<同名>.md 的报告。
#
#   ./pending-reports.sh [项目目录]
#
# 默认在当前目录运行。报告修订版 T-014-r2.md 需要 reviews/T-014-r2.md。

set -euo pipefail

ROOT="${1:-.}"
cd "$ROOT"

if [ ! -d reports ]; then
  echo "没有 reports/ 目录：$ROOT" >&2
  exit 1
fi

pending=0
for r in reports/T-*.md; do
  [ -e "$r" ] || continue
  base="$(basename "$r")"
  if [ ! -e "reviews/$base" ]; then
    echo "$r"
    pending=$((pending + 1))
  fi
done

if [ "$pending" -eq 0 ]; then
  echo "没有待审报告"
else
  echo "待审报告：$pending 份" >&2
fi
