# {{项目名}}

{{一句话说清这个项目在做什么}}

**核心主张：{{你的主张——这是整个项目的锚，Agent 靠它判断什么该做什么不该做}}**

目标：{{会议/期刊 + deadline}}

> **PI 是用户指定的科研负责人角色，不是某个工具的身份。** 同一个项目同一时间只有一个 PI；生成骨架或安装 skill 不代表自动成为 PI。角色不明确时先问用户，不要自行假设。

---

## 你（Agent）每次进来先读什么

- **所有 Agent**：本文件 → `handoff.md`
- **Worker**：本文件 → `handoff.md` → `tasks/T-xxx.md`（自己的任务包）→ 任务包指定的必读文件
- **PI（科研负责人）**：本文件 → `handoff.md` → `CLAIMS.md` → `DECISIONS.md` → `BACKLOG.md` → 待审报告

**不要读完整个仓库再开始。** 上下文很贵，按需读。

---

## 会话快捷口令

用户可能只发一行：

- `P2W T-xxx`：PI → Worker。以 Worker 身份读 `tasks/T-xxx.md` 并按 Worker 协议执行。
- `W2P T-xxx`：Worker → PI。以 PI 身份审阅 `reports/T-xxx.md` 并按审阅协议处理。

口令和当前角色冲突时先问用户。任务包、报告里都带有可直接复制的口令行。

---

## 角色与写入权

- **PI（科研负责人）**：定研究问题、假设、优先级和验收标准；派任务、审报告、更新 `handoff.md` / `CLAIMS.md` / `DECISIONS.md` / `BACKLOG.md` / `experiment/results.md`。
- **Worker（执行）**：在任务包限定的范围内做文献、复现、实验、数据或整理工作；只写自己的报告、证据和任务允许的路径。

| 路径 | 写入者 | 其他人 |
|---|---|---|
| `AGENTS.md`、`handoff.md`、`brainstorm.md` | PI | 只读 |
| `CLAIMS.md`、`DECISIONS.md`、`BACKLOG.md` | PI | 只读 |
| `tasks/`、`reviews/` | PI | 只读自己的任务 |
| `reports/T-xxx.md`、`evidence/T-xxx/` | 对应 Worker | PI 读 |
| `experiment/evaluation.md`、`experiment/results.md` | PI | 只读 |
| `related_work/` | 文献 Worker | 只读 |
| `复现/` | 对应 Worker | 只读 |
| `experiment/<版本>/` | 对应 Worker | 只读 |
| `DataSet/` | 数据 Worker | 只读 |
| `dataset.md` | 数据 Worker（任务明确授权时） | 只读 |
| `.gitignore` | PI | 只读 |

**决定规则：**

1. 一个文件同一时刻只有一个写入者；多个 Worker 写同类内容时，按子目录拆开（`复现/<方法>/`、`experiment/<版本>/`），不要共写一个文件。
2. Worker 不写 `handoff.md`，自己的进度写进 `reports/T-xxx.md`。
3. Worker 不直接改 `experiment/results.md`；在报告中给出候选行，由 PI 追加。
4. 版本号、任务号由 PI 分配，Worker 不自行抢号。
5. Worker 不运行 `scripts/init-project.sh`，不改 `.gitignore` 和项目骨架。
6. 科学解释、方向取舍、与既有决策冲突、超出任务范围的问题，写进报告的「待裁定问题」，由 PI 裁定。
7. **默认派活**：PI 写任务包并返回 `P2W T-xxx`，由用户转发给外部 Worker 会话。PI 不自行创建子代理、子智能体或内部 worker，除非用户在当前指令中明确要求由 PI 直接启动某个 worker。
8. **骨架必须一次生成**：新项目或空工作区先运行 `scripts/init-project.sh`，再用 `scripts/check-skeleton.sh` 检查；不要按需手写几个文件代替完整骨架。

---

## 目录

| 路径 | 是什么 | 什么时候看 |
|---|---|---|
| `related_work/` | 相关文献，每篇 `paper.pdf` + `source/` | 要引用、要对比方法时 |
| `复现/` | 重要 baseline 的复现，每个方法一份报告 | 要确认 baseline 数字时 |
| `brainstorm.md` | 问题和假设是怎么聊出来的 | 想不通为什么这么设计时 |
| `experiment/` | 实验代码 + 每一版结果 | 跑实验时 |
| `DataSet/` | 数据集，处理说明见 `dataset.md` | 要动数据时 |
| `handoff.md` | 全局科研现状（PI 维护） | 每次都读 |
| `CLAIMS.md` | 假设-证据台账 | 判断结论状态时 |
| `DECISIONS.md` | 方向性决策及理由 | 需要知道为什么这样做时 |
| `BACKLOG.md` | 候选方向和任务的优先级 | 决定下一步时 |
| `tasks/` | 任务包 `T-xxx.md` | 接到任务后读自己的 |
| `reports/` | Worker 报告 `T-xxx.md` | PI 审阅时 |
| `reviews/` | PI 审阅记录 `T-xxx.md` | 跟进审阅结论时 |
| `evidence/` | 证据 `T-xxx/` | 核对报告时 |

---

## 读论文的规矩

`related_work/` 里每篇都是 `paper.pdf` + `source/`（LaTeX 源码），按要问什么选：

- 泛读（讲了什么、什么方法）→ `paper.pdf`
- 细查（表里的数、公式、引用）→ `source/*.tex`
- 看图 → 只能 `paper.pdf`，图不在源码里

用 `fetch-paper.sh` 抓的源码已清洗过（旧稿在 `source/.stale/`，注释已剥、原文存 `.orig`）。手动下的记得自己清一遍。宏多的论文先读 `commands.tex` / `macros.tex` 这类文件。

---

## 科研纪律

1. **不要自己发明术语。** 解释你在做什么的时候用论文里已有的词（{{列出这个领域的标准术语}}）。
2. **效果突然变好，先查数据泄漏，再庆祝。** 最常见原因：split 按样本分了；应该按「希望模型泛化的那个维度」分。
3. **验证中间过程，不只看最终指标。** 逐块检查输入、输出、数据处理和代码。
4. **每一版实验都要有名字、都要留着。** 命名规则见 `experiment/results.md`；失败和作废的也留，标明原因；禁止 `test2` / `final_v2` / 拿日期当名字。
5. **跑完必须走标准化测评。** 见 `experiment/evaluation.md`，不要临时挑指标。
6. **没有证据不说「完成了」。** 报告必须带命令、seed、环境、产物路径和失败情况。
7. **上下文快满了先说。** 先把关键发现写进报告 / 状态文件，别硬撑到被截断。
