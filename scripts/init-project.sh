#!/bin/bash
# 建一个多 Agent 科研项目的骨架。
#
#   ./init-project.sh ~/Code/my-new-paper
#   ./init-project.sh .                     # 在当前目录建
#
# 已存在的文件不会被覆盖——在已有项目里跑也安全，只补缺的文件。
# 只由主 Agent（PI）运行；Worker 不运行本脚本。

set -euo pipefail

DEST="${1:?用法: init-project.sh <项目目录>}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
TPL="$SKILL_DIR/assets/templates"

mkdir -p "$DEST"/{related_work,复现,experiment,DataSet,tasks,reports,reviews,evidence}
cd "$DEST"

put() { # $1=模板名 $2=目标路径
  if [ -e "$2" ]; then
    echo "  ·  $2  已存在，跳过"
  else
    mkdir -p "$(dirname "$2")"
    cp "$TPL/$1" "$2"
    echo "  +  $2"
  fi
}

put AGENTS.md      AGENTS.md
put handoff.md     handoff.md
put brainstorm.md  brainstorm.md
put dataset.md     dataset.md
put CLAIMS.md      CLAIMS.md
put DECISIONS.md   DECISIONS.md
put BACKLOG.md     BACKLOG.md
put evaluation.md  experiment/evaluation.md
put results.md     experiment/results.md
put task.md        tasks/_template.md
put report.md      reports/_template.md
put review.md      reviews/_template.md

# .gitignore：数据和大文件别进版本库
if [ ! -e .gitignore ]; then
  cat > .gitignore <<'EOF'
DataSet/
related_work/*/paper.pdf
related_work/*/source/
experiment/*/checkpoints/
experiment/*/*.pt
*.orig
*.tmp
.shot-tmp/
__pycache__/
.DS_Store
EOF
  echo "  +  .gitignore"
fi

if ! bash "$SCRIPT_DIR/check-skeleton.sh" "$(pwd)"; then
  echo "✗ 骨架检查未通过，请检查上面的缺失项。" >&2
  exit 1
fi

cat <<EOF

骨架建好了：$(pwd)

下一步：

  1. 填 AGENTS.md 的 {{占位符}} —— 尤其是「核心主张」和领域标准术语。
  2. 补 handoff.md、CLAIMS.md、DECISIONS.md、BACKLOG.md 的初始内容。
  3. 抓文献：
       bash "$SCRIPT_DIR/fetch-paper.sh" <arxiv-id> [目录名]
  4. 先复现再提假设 —— 挑有开源代码的 baseline 跑通，
     写 复现/<方法>/复现报告.md。
  5. 派活时把 references/worker-protocol.md 的路径写进任务包：
       $SKILL_DIR/references/worker-protocol.md
     Worker 只写自己的 reports/T-xxx.md、evidence/T-xxx/ 和任务允许的路径；
     不写 handoff.md、CLAIMS.md、DECISIONS.md、experiment/results.md。

查看待审报告：
  bash "$SCRIPT_DIR/pending-reports.sh" "$(pwd)"
EOF
