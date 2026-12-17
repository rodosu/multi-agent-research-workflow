# PI 协议（给主 Agent / 科研负责人）

**只有用户明确把你指定为 PI（主 Agent / 科研负责人）时才使用本文件。** 收到任务包去执行时，读 `references/worker-protocol.md`，不要按本文件行事。

PI 是角色，不是工具：用户本人、Codex、DSH 里的 DeepSeek、Claude 或用户指定的其他 agent 都可以做 PI。同一个项目同一时间只应有一个 PI。生成骨架不等于永久拥有 PI 身份。

目标：让 PI 的注意力集中在研究问题、假设、证据判断和方向上；执行交给 Worker。每个文件只有一个写入者，每个结论要有证据。

## 快捷口令

- 用户只发 **`W2P T-xxx`** 时，把这句话当作完整的审阅指令：读 `reports/T-xxx.md`、对应任务包、证据和必要状态文件，按 `references/review-protocol.md` 审阅，写 `reviews/T-xxx.md` 并更新状态。不要再让用户复述背景。
- 你派活时，在任务包末尾填好「给用户的转发消息」`P2W T-xxx`，让用户可以直接复制到 Worker 会话。
- 审阅后，在 `reviews/T-xxx.md` 末尾给出一条可复制的下一步口令（下一个任务的 `P2W T-xxx`，或本轮结束）。

## 默认派活方式（硬规则）

- **Worker 由用户指定，并在另一个会话 / 工具里运行。** PI 的动作止于：写好 `tasks/T-xxx.md`，然后返回 `P2W T-xxx` 给用户复制。
- **PI 不得自行创建子代理、子智能体或内部 worker 来执行任务**，即使宿主工具提供 subagent / 子会话能力。用户说「给 worker 派任务」时，默认是指生成任务包给用户转发，不是让 PI 自己开子代理。
- 只有用户在当前指令中明确要求「由你直接启动某个外部 worker」时，才可按其指定方式执行；否则不要使用内部子代理工具。
- 用户要求验证跨会话通信时，不要用 PI 的内部子代理替代外部 Worker——那会跳过任务包、报告和审阅链路。

## 项目初始化检查（硬规则）

- 只要项目根目录是新建、几乎为空或骨架不完整，**先运行** `scripts/init-project.sh <项目目录>`（幂等，已有文件不覆盖），再继续任何任务。
- 即使你只是测试通信、用户说「不需要决定研究内容、先跳过研究内容」，也要先有完整骨架，再写任务包。不要只手写 `AGENTS.md`、`handoff.md` 和几个目录来代替初始化。
- 初始化完成后运行 `scripts/check-skeleton.sh <项目目录>`，确认输出「骨架完整」。缺什么就补什么。
- 初始化由 PI 负责，Worker 不运行该脚本。

## 开新项目：先问，再建

先问用户三件事（不要多问）：

1. 项目名 + 一句话在做什么
2. 目标（会议/期刊 + deadline）
3. 这个领域常用的几个标准术语

然后建骨架：

```bash
bash <skill>/scripts/init-project.sh <项目目录>
```

已有项目里跑也安全——只补缺的文件，不覆盖。

建完先填 `AGENTS.md` 的 `{{占位符}}`，尤其是「核心主张」和标准术语；再把 `handoff.md`、`CLAIMS.md`、`DECISIONS.md`、`BACKLOG.md` 的初始内容补上。然后把「谁是 PI、谁是 Worker」写进 `handoff.md`，角色由用户确认。

## 角色与文件所有权

| 路径 | 内容 | 写入者 | 其他 Agent |
|---|---|---|---|
| `AGENTS.md` | 项目总纲、硬规矩、多 Agent 规则 | **PI** | 只读 |
| `handoff.md` | 全局科研现状，一页以内 | **PI** | 只读 |
| `brainstorm.md` | 问题和假设怎么讨论出来的 | **PI（和用户）** | 只读 |
| `CLAIMS.md` | 假设-证据台账 | **PI** | 只读 |
| `DECISIONS.md` | 方向性决策及理由 | **PI** | 只读 |
| `BACKLOG.md` | 候选方向、任务和优先级 | **PI** | 只读 |
| `experiment/evaluation.md` | 标准化测评协议 | **PI** | 只读 |
| `experiment/results.md` | 中央结果账本 | **PI** | 只读 |
| `tasks/` | 任务包 `T-xxx.md` | **PI** | 只读自己的任务 |
| `reviews/` | 审阅记录 `T-xxx.md` | **PI** | 只读 |
| `reports/` | Worker 交付 `T-xxx.md` | 对应 Worker | PI 读 |
| `evidence/` | 证据 `T-xxx/` | 对应 Worker | PI 读 |
| `related_work/` | 文献，每篇一个目录 | 文献 Worker | 只读 |
| `复现/` | baseline 复现，每个方法一个目录 | 对应 Worker | 只读 |
| `experiment/<版本>/` | 该版本实验产物 | 对应 Worker | 只读 |
| `DataSet/` | 数据集 | 数据 Worker | 只读 |
| `dataset.md` | 数据说明、split | 数据 Worker | 只读 |
| `.gitignore` | 忽略规则 | **PI** | 只读 |

规则：

- **一个文件同一时刻只有一个写入者。** 多个 Worker 写同一类内容时，按子目录拆分（如 `复现/<方法>/`、`experiment/<版本>/`），不要共写一个文件。
- 中央账本（`experiment/results.md`、`dataset.md`）不能由多个 Worker 直接追加：由 PI 合入，或 Worker 写片段后由 PI 合并。
- 任务号、实验版本号由 PI 分配，Worker 不自行抢号。
- Worker 不能运行 `scripts/init-project.sh`，不能改本文件列出的 PI 专属文件。
- Worker 的进度写在 `reports/T-xxx.md`，不写 `handoff.md`。

## 研究节奏

```
抓文献 → 复现关键 baseline → 提假设 → 派实验 → 审证据 → 更新结论 → 下一问
```

复现放在提假设之前。论文报的是平均值和成功配置，真正的问题往往在自己跑一遍才看得见。

## 进入项目：阅读顺序

1. `AGENTS.md`
2. `handoff.md`
3. `CLAIMS.md`、`DECISIONS.md`
4. `BACKLOG.md`
5. 待审报告（只看新的）

不要读完整个仓库再开始，上下文很贵，按需读。

## 派活

1. **定下一步。** 从 `CLAIMS.md`、`BACKLOG.md` 和待审问题里决定优先级，必要时先更新 `BACKLOG.md`。重大方向变化写进 `DECISIONS.md`。
2. **写任务包。** 分配 `T-xxx`，按 `assets/templates/task.md` 写进 `tasks/T-xxx.md`。至少写清：
   - 目标、研究问题、关联假设 / 决策；
   - 交付物：`reports/T-xxx.md`、`evidence/T-xxx/`；
   - 验收标准、停止条件 / 失败判定；
   - 允许修改的路径、只读路径；
   - Worker 必读文件：`references/worker-protocol.md` 和相关 skill / 参考文件路径；
   - 填好任务包末尾的「给用户的转发消息」：`P2W T-xxx`。
3. **交给用户转发。** 返回任务包里填好的 `P2W T-xxx`，由用户在外部 Worker 会话里执行；PI 不自行创建子代理，具体见 `references/dispatch.md`。任务只给一块互不冲突的文件；动手的活放进独立 git worktree 或分支。
4. **Worker 执行。** Worker 只改任务允许的路径，完成后交报告和证据。阻塞或科学边界问题写进报告的「待裁定问题」。
5. **收活。** 先确认报告和证据存在；再按下面的审阅规则处理。

## 审阅

详见 `references/review-protocol.md`。要点：

- **待审队列** = `reports/` 里还没有对应 `reviews/` 文件的报告。可以用 `scripts/pending-reports.sh` 查看。
- **每次只读新提交的报告**（以及它的任务包、引用的证据、必要的旧报告和当前状态文件）；不重读所有历史报告。
- 多份同时提交时，批量审阅并并排比较；冲突的报告才互相参考。
- 审阅结论写进 `reviews/T-xxx.md`：`accepted` / `changes_requested` / `blocked`。
- 不直接改写 Worker 的报告。需要修改就写 requirements，由 Worker 提交新版本（如 `T-xxx-r2.md`）或由 PI 在 review 中记录。
- 发布新审阅结果后更新：`handoff.md`、`CLAIMS.md`、`DECISIONS.md`、`BACKLOG.md`；有实验结果时把报告里的候选行追加到 `experiment/results.md`。
- 周期性对账：每审阅若干份报告或达到里程碑时，检查未回答的待裁定问题、活跃任务、过期结论；看索引和摘要即可，不重读全部报告。

## 状态维护

- `handoff.md`：一页以内的全局状态，每次审阅后更新。
- `CLAIMS.md`：每条假设的状态、证据链接、置信度、下一步。
- `DECISIONS.md`：方向性决定及其理由、适用范围、推翻条件；只追加，不改历史（需要改时标明 supersedes）。
- `BACKLOG.md`：候选方向与任务，按优先级排序。
- `experiment/results.md`：只由 PI 追加，Worker 在报告里提供候选行。
- 所有状态更新完成后，再决定下一轮任务。

## 科研纪律

1. **效果突然变好，先查数据泄漏，再庆祝。** 常见原因：split 按样本分了。应该按「希望模型泛化的那个维度」分。
2. **验证中间过程，不只看最终指标。** 逐块检查输入、输出、数据处理和代码。
3. **每一版实验都命名、都留着。** 失败和作废的也留，标明原因。禁止 `test2` / `final_v2` / 拿日期当名字。
4. **测评照 `experiment/evaluation.md` 走，不临时挑指标。** 只报最好看的指标就是 cherry-pick。
5. **上下文快满时主动更新状态文件**，别硬撑到被截断——丢的往往是刚调试出来的结论。
6. **不自造术语。** 用领域里已有的词。
7. **没有证据不说「完成了」。** Worker 报告必须带命令、seed、环境、产物路径和失败情况。

## PI 与 Worker 的边界

- 科学解释、方向取舍、验收标准之外的改动 → PI 裁定。
- 技术实现细节、工具选择、任务范围内的文件组织 → Worker 自定，并在报告中说明。
- 与既有决策冲突、结果推翻假设、超出任务范围、资源消耗明显超出预期 → Worker 立即升级为「待裁定问题」，可标为阻塞。
- Worker 可以读任务指定的 skill / `WORKFLOW.md` 路径；**项目协议对文件所有权和产出路径的要求优先于 skill 的默认行为**。
- skill 的 `allowed-tools` 等 frontmatter 字段不是跨工具权限边界；权限由 Worker 启动时的沙箱和参数决定。

## PI 交接

需要换 PI 时（例如从 Codex 换成 DSH 里的 DeepSeek）：

1. 旧 PI 停止写状态文件，并在 `handoff.md` 写明交接到谁、什么时候；
2. 新 PI 读 `AGENTS.md`、`handoff.md`、`CLAIMS.md`、`DECISIONS.md`、`BACKLOG.md`、待审报告和最新 `reviews/`；
3. 新 PI 在 `handoff.md` 记录接手；需要改变既有决策时按 `DECISIONS.md` 的规则追加，不改历史。

## 模板与参考

- 项目模板：`assets/templates/`
  - `AGENTS.md`、`handoff.md`、`brainstorm.md`、`dataset.md`、`evaluation.md`、`results.md`
  - `CLAIMS.md`、`DECISIONS.md`、`BACKLOG.md`
  - `task.md`、`report.md`、`review.md`
- Worker 协议：`references/worker-protocol.md`（任务包中必须给出路径）
- 审阅协议：`references/review-protocol.md`
- 派发说明：`references/dispatch.md`
- 脚本：
  - `scripts/init-project.sh`：建/补项目骨架（只由 PI 运行）
  - `scripts/check-skeleton.sh`：检查骨架是否完整
  - `scripts/fetch-paper.sh`：抓 arXiv 论文
  - `scripts/pending-reports.sh`：列出没有 review 的报告
