---
name: multi-agent-research-workflow
description: 多 Agent 科研项目工作流。PI（由用户指定的主 Agent / 科研负责人）负责研究问题、假设、方向、任务派发与证据审阅；Worker 负责文献、复现、实验、数据等执行工作并提交报告与证据。用于创建多 Agent 科研项目骨架、拆分和派发科研任务、增量审阅 Worker 报告、维护假设-证据台账与决策记录，或继续已有项目。触发：多 agent 科研、把执行分给 worker、开新课题、科研任务拆分、审阅 worker 报告、安排 worker 跑实验。
---

# 多 Agent 科研工作流

**角色由用户指定，不由你运行了哪个工具、加载了哪个 skill 决定。** 同一个项目同一时间只应有一个 PI（主 Agent / 科研负责人）。

## 先确定你的角色

- 用户明确让你当 **PI**，或让你定研究方向、派任务、审阅 Worker 报告 → 读 `references/pi-protocol.md`，然后照它执行。
- 你拿到 `tasks/T-xxx.md` 任务包，或用户让你执行某个任务 → 读 `references/worker-protocol.md`。
- 角色不清楚 → 问用户：「这次我是 PI 还是 Worker？」不要自行假设。

PI 可以是用户本人，也可以是用户指定的任意 agent：Codex、DSH 里的 DeepSeek、Claude 或用户指定的其他工具都可以。角色是项目里的分工，不是模型或工具的身份。

## 快捷口令

用户不需要每次打长句。协议识别两个口令：

- **`P2W T-xxx`**：PI → Worker。你以 Worker 身份执行 `tasks/T-xxx.md`，读 `references/worker-protocol.md`。
- **`W2P T-xxx`**：Worker → PI。你以 PI 身份审阅 `reports/T-xxx.md`，按 `references/pi-protocol.md` 和 `references/review-protocol.md` 处理。

口令里的 `T-xxx` 是任务号。角色和口令冲突时先问用户，不要同时扮演 PI 和 Worker。任务包、报告、审阅模板都带有可直接复制的口令行。

## PI 与 Worker 怎么通信

通信介质是**项目目录里的文件**，二者不需要共用同一个对话：

1. PI 写 `tasks/T-xxx.md`；
2. Worker 读任务包，执行后写 `reports/T-xxx.md` 和 `evidence/T-xxx/`；
3. PI 读新报告，写 `reviews/T-xxx.md`，再更新 `handoff.md` / `CLAIMS.md` / `DECISIONS.md` / `BACKLOG.md` / `experiment/results.md`；
4. PI 写下一个任务，循环继续。

在不同工具之间使用时，**没有自动通知**：Worker 完成后要有人（通常是你）把结果交回 PI，或者 PI 用 `scripts/pending-reports.sh` 查待审报告。二者共享同一个项目目录时，文件本身就是消息；任务号 `T-xxx` 是关联键。

约定：

- 一个文件同一时刻只有一个写入者。
- Worker 只写自己的 `reports/T-xxx.md`、`evidence/T-xxx/` 和任务授权路径。
- Worker 不改 PI 专属文件；边界问题写进报告「待裁定问题」。
- PI 不改 Worker 报告正文；需要修改时写在 `reviews/T-xxx.md` 里。
- **默认由用户把 `P2W T-xxx` 转发给外部 Worker 会话。PI 不自行创建子代理、子智能体或内部 worker；只有用户在当前指令中明确要求时，才允许由 PI 直接启动某个 worker。**
- **新项目/空工作区必须先运行 `scripts/init-project.sh` 生成完整骨架，并用 `scripts/check-skeleton.sh` 检查。** 不要按需手写几个文件代替初始化；测试通信也一样。

## 角色切换

- 用户可以在不同阶段更换 PI。交接时：旧 PI 停止写状态文件，在 `handoff.md` 写明交接；新 PI 读 `AGENTS.md`、`handoff.md`、`CLAIMS.md`、`DECISIONS.md`、`BACKLOG.md`、待审报告和最新 `reviews/`，再记录接手。
- 生成项目骨架不等于永久成为 PI。初始化完成后，由用户确认谁继续做 PI。
- 同一时间出现两个 PI 时，先停写并让用户裁定，不要让两个会话同时改状态文件。

## 文件与模板

- 项目模板：`assets/templates/`
  - `AGENTS.md`、`handoff.md`、`brainstorm.md`、`dataset.md`、`evaluation.md`、`results.md`
  - `CLAIMS.md`、`DECISIONS.md`、`BACKLOG.md`
  - `task.md`、`report.md`、`review.md`
- 角色协议：
  - PI：`references/pi-protocol.md`
  - Worker：`references/worker-protocol.md`
- 其他参考：
  - `references/review-protocol.md`（增量审阅与周期性对账）
  - `references/dispatch.md`（派活与收活）
- 脚本：
  - `scripts/init-project.sh`：建/补项目骨架（只由 PI 运行）
  - `scripts/check-skeleton.sh`：检查骨架是否完整
  - `scripts/fetch-paper.sh`：抓 arXiv 论文（文献 Worker 可用）
  - `scripts/pending-reports.sh`：列出没有 review 的报告
