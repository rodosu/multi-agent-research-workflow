# multi-agent-research-workflow

把 [skJack/research-workflow](https://github.com/skJack/research-workflow)（Apache-2.0）改造成多 Agent 科研协作版本：**PI（由用户指定的主 Agent / 科研负责人）负责方向和审阅，Worker 负责执行**，通过任务包、报告、证据、审阅和科研状态文件协作。

## 角色不由工具决定

- **PI 是一个项目角色，不是某个工具的名字。** 用户本人、Codex、DSH 里的 DeepSeek、Claude 或其他 agent 都可以做 PI；也可以在不同阶段更换 PI。
- 同一个项目同一时间只应有一个 PI。**生成项目骨架不会自动成为永久 PI**，初始化后由用户确认。
- **PI 默认不自己创建 Worker。** PI 写任务包并返回 `P2W T-xxx`，由用户转发到外部 Worker 会话；即使宿主有子代理工具，也不自行启动子代理，除非用户在当前指令中明确授权。
- Worker 收到 `tasks/T-xxx.md` 后只执行任务，不承担 PI 职责。
- 启动后角色不明确，就问用户：「这次我是 PI 还是 Worker？」不要自行假设。
- 对应协议：PI 读 `references/pi-protocol.md`，Worker 读 `references/worker-protocol.md`，入口 `SKILL.md` 只负责分流。

## 两个快捷口令

用户不用每次手打整段说明，协议识别这两个口令：

| 发到哪个会话 | 口令 | 含义 |
|---|---|---|
| Worker 会话 | `P2W T-001` | 以 Worker 身份执行 `tasks/T-001.md`，按 Worker 协议交付 |
| PI 会话 | `W2P T-001` | 审阅 `reports/T-001.md`，按审阅协议处理并更新状态 |

配套机制：

- PI 写任务包时，`tasks/T-xxx.md` 末尾自带「给用户的转发消息」`P2W T-xxx`；复制这一行发给 Worker 即可。
- Worker 写报告时，`reports/T-xxx.md` 末尾自带「给用户的转发消息」`W2P T-xxx`；复制这一行发回 PI 即可。
- PI 审阅完，`reviews/T-xxx.md` 末尾给出下一条 `P2W` 口令或「本轮结束」。
- 只有 Worker 第一次接入、没加载 skill 时，才需要用任务包里的完整版提示词（带 `worker-protocol.md` 的绝对路径）；之后用口令即可。

## 目录

```
multi_agent_research_workflow/
├── SKILL.md                      # 入口：先确认角色，再路由到 PI / Worker 协议
├── README.md
├── LICENSE                       # Apache-2.0（源自 research-workflow）
├── assets/templates/             # 项目骨架模板
│   ├── AGENTS.md
│   ├── handoff.md
│   ├── brainstorm.md
│   ├── CLAIMS.md
│   ├── DECISIONS.md
│   ├── BACKLOG.md
│   ├── dataset.md
│   ├── evaluation.md
│   ├── results.md
│   ├── task.md                   # 任务包
│   ├── report.md                 # Worker 报告
│   └── review.md                 # PI 审阅记录
├── references/
│   ├── pi-protocol.md            # PI 的行为指南
│   ├── worker-protocol.md        # Worker 的行为边界
│   ├── review-protocol.md        # 增量审阅、周期性对账
│   └── dispatch.md               # 派活与收活说明
└── scripts/
    ├── init-project.sh           # 建/补项目骨架（只由 PI 运行）
    ├── check-skeleton.sh         # 检查骨架文件是否齐全
    ├── fetch-paper.sh            # 抓 arXiv PDF + LaTeX
    └── pending-reports.sh        # 列出没有 review 的报告
```

## 安装

把本目录放到所用 agent 的 skills 目录即可（例如 Codex 默认是 `~/.codex/skills/`，Windows：`C:\Users\<你>\.codex\skills\`）。如果某个 Worker 不需要自动加载 skill，也可以只把 `references/worker-protocol.md` 的绝对路径写进任务包。

> **命名提示：** Agent Skills 规范要求技能目录名与 `SKILL.md` 里的 `name` 一致，且只使用小写字母、数字、连字符。本目录按你的要求命名为 `multi_agent_research_workflow`；安装进 skills 目录时，请把目录名改成 `multi-agent-research-workflow`，与 frontmatter 的 `name` 对齐。

## 快速开始

先由用户指定谁做 PI，然后让 PI 说：

```
用 multi-agent-research-workflow 给新项目建一个多 Agent 科研骨架，项目在 <路径>。
```

PI 按 `SKILL.md` → `references/pi-protocol.md` 问三件事（项目名 + 一句话、目标会议/期刊 + deadline、领域标准术语），然后运行：

```bash
bash <skill>/scripts/init-project.sh <项目路径>
bash <skill>/scripts/check-skeleton.sh <项目路径>
```

**模板是一次性全量生成，不是按需生成。** `init-project.sh` 会创建完整骨架（`related_work/`、`复现/`、`experiment/`、`DataSet/`、`tasks/`、`reports/`、`reviews/`、`evidence/` 以及 `AGENTS.md`、`handoff.md`、`brainstorm.md`、`CLAIMS.md`、`DECISIONS.md`、`BACKLOG.md`、`dataset.md`、各级模板）。如果项目里只有 `AGENTS.md`、`handoff.md` 和几个空目录，说明初始化脚本没有跑；先补跑并检查，不要继续派活。

再把 `AGENTS.md` 的占位符补上，并在 `handoff.md` 写明当前 PI 是谁。

### 派活给 Worker

PI 写 `tasks/T-xxx.md`，其中必须写清：

- 目标、验收标准、停止条件；
- 允许修改的路径、只读路径；
- 必读文件：`<skill>/references/worker-protocol.md`、相关 skill / `WORKFLOW.md` 路径。

Worker 进场读 `AGENTS.md` → `handoff.md` → 自己的 `tasks/T-xxx.md` → Worker 协议；只写 `reports/T-xxx.md`、`evidence/T-xxx/` 和任务允许的路径；不改 `handoff.md`、`CLAIMS.md`、`DECISIONS.md`、`BACKLOG.md`、`experiment/results.md`；科学边界问题写进报告「待裁定问题」。

### 在 DSH 里让 DeepSeek 当 Worker

1. 打开 DSH，点击**选择工作区**，添加项目根目录（含 `AGENTS.md`、`tasks/` 的目录）并选中；
2. 新建会话，在第一条消息里明确角色，例如：

```
你是 T-001 的 Worker，不是 PI。
先读：
- <项目根目录>\AGENTS.md
- <项目根目录>\handoff.md
- <项目根目录>\tasks\T-001.md
- <skill 目录>\references\worker-protocol.md
然后按任务包执行。只写任务允许的路径、reports/T-001.md、evidence/T-001/。
不要改 handoff.md、CLAIMS.md、DECISIONS.md、BACKLOG.md、experiment/results.md 和 tasks/。
完成后在回复里给出报告路径和摘要。
```

Worker 跑完后，由你把结果交回 PI；报告末尾会带好 `W2P T-001`，直接复制这一行发回 PI 即可。或者 PI 在项目里运行 `pending-reports.sh` 查看待审报告。不同工具的会话之间没有自动通知，项目目录就是消息通道。

### 审阅报告

PI 用下面的脚本查看待审队列：

```bash
bash <skill>/scripts/pending-reports.sh <项目路径>
```

审阅时只看新报告 + 它引用的证据 + 当前状态文件；结果写到 `reviews/T-xxx.md`。已审过、没被引用的旧报告不重读。具体规则见 `references/review-protocol.md`。

## 生成的项目骨架

```
<项目>/
├── AGENTS.md                 # 项目总纲 + 多 Agent 规则
├── handoff.md                # 全局科研现状（PI 写）
├── brainstorm.md             # 问题和假设的讨论记录（PI 写）
├── CLAIMS.md                 # 假设-证据台账（PI 写）
├── DECISIONS.md              # 方向性决策（PI 写）
├── BACKLOG.md                # 候选方向 / 优先级（PI 写）
├── dataset.md                # 数据说明（数据 Worker 写，任务授权时）
├── related_work/             # 文献，每篇一个目录
├── 复现/                     # baseline 复现，每个方法一个目录
├── experiment/
│   ├── evaluation.md         # 标准化测评协议（PI 写）
│   ├── results.md            # 中央结果账本（PI 写）
│   └── <版本>/               # 各版本实验产物（对应 Worker 写）
├── DataSet/                  # 数据集（数据 Worker 写）
├── tasks/                    # 任务包（PI 写）
│   └── _template.md
├── reports/                  # Worker 报告
│   └── _template.md
├── reviews/                  # PI 审阅记录
│   └── _template.md
└── evidence/                 # evidence/T-xxx/（Worker 写）
```

## 与原版的区别

| 原版 | 多 Agent 版 |
|---|---|
| `handoff.md` 是唯一进度文件，所有 Agent 都可更新 | `handoff.md` 只由 PI 更新；Worker 写 `reports/T-xxx.md` |
| 假设和结论主要在 `brainstorm.md` 和聊天里 | 增加 `CLAIMS.md`（假设-证据台账）和 `DECISIONS.md`（方向决策） |
| 没有任务包 / 报告 / 审阅协议 | 增加 `tasks/`、`reports/`、`reviews/`、`evidence/` 与对应模板 |
| `experiment/results.md` 由跑实验的 Agent 追加 | `experiment/results.md` 只由 PI 追加，Worker 提供候选行 |
| 没有明确的目录写入权 | 项目骨架写明每个文件/目录的写入者，实行单写者规则 |
| 所有 Agent 都可以改整体项目 | Worker 只写任务授权路径；科学方向由 PI 裁定 |
| 审阅 = 读 `handoff_sub.md` | 审阅 = 指定任务的新报告 + 证据 + 关联状态；周期性对账 |

原版的科研纪律（数据泄漏检查、中间过程验证、版本命名、标准化测评、失败实验保留）都保留在模板和 Worker 协议中。

## 注意事项

- 脚本用 bash，Windows 上请用 Git Bash 或 WSL 运行。
- `init-project.sh` 是幂等的：已有文件会跳过，只补缺少的；只由 PI 运行。
- 并行改代码时，每个 Worker 使用独立分支 / worktree；合并和审阅由 PI 负责。
- 任务包、版本号由 PI 分配；两个 Worker 不要同时写同一个 `reports/T-xxx.md`、`experiment/<版本>/` 或中央账本。
- skill 路径在任务包中写绝对路径更稳；Worker 在不同容器/机器时，先把 skill 目录和项目目录挂载或复制过去。
- PI 可以换人：先停写，再交接状态，避免两个 PI 同时写 `handoff.md` 等状态文件。
- 原版版权归原作者，本改编版保留 Apache-2.0 许可（见 `LICENSE`）。
