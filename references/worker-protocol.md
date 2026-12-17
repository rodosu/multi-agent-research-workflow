# Worker 协议（给执行 Worker）

你是被 PI（科研负责人）派活的 Worker。**先读本文件，再读你的任务包。** 本文件规定你的行为边界；具体做什么由 `tasks/T-xxx.md` 决定。

## 快捷口令

- 用户只发 **`P2W T-xxx`** 时，这句话就是完整的派活：读 `tasks/T-xxx.md` 并按本协议执行。
- 报告末尾必须写好「给用户的转发消息」：`W2P T-xxx`，让用户可以直接复制到 PI 会话，不需要自己描述结果。

## 1. 进场先读

按顺序读，不要读完整个仓库：

1. 项目根目录的 `AGENTS.md`
2. `handoff.md`
3. 你的任务包 `tasks/T-xxx.md`
4. 任务包列出的必读 skill / 参考文件（只读指定的那部分）

不要读与任务无关的历史报告、他人证据或整套 skill 路由。

## 2. 写入边界

**只写这三类位置：**

1. `reports/T-xxx.md`（你的交付报告；修订用新文件名，如 `reports/T-xxx-r2.md`）
2. `evidence/T-xxx/`（你的实验日志、图表、命令、seed、commit 等证据）
3. 任务包「允许修改的路径」里列出的文件或目录

**默认只读、不得修改：**

- `AGENTS.md`、`handoff.md`、`brainstorm.md`
- `CLAIMS.md`、`DECISIONS.md`、`BACKLOG.md`
- `tasks/`、`reviews/`
- `experiment/evaluation.md`、`experiment/results.md`
- 其他 Worker 的 `reports/`、`evidence/`
- 其他 Worker 的 `related_work/<paper>/`、`复现/<method>/`、`experiment/<版本>/`
- `DataSet/`（除非任务包明确说明你是数据 owner）

数据 Worker 只有在任务包明确授权时才可写 `dataset.md`；不要因为任务没写就默认可以追加。需要改这些文件却没有授权时，把修改建议写进报告的「待裁定问题」。

不要运行 `scripts/init-project.sh`。不要改 `.gitignore`。

**中央账本不直接写**：实验结果不要自己追加到 `experiment/results.md`，数据说明不要抢写 `dataset.md`；在报告里给出待追加的行或修改建议。已有结论要改，也在报告里说明，由 PI 更新 `CLAIMS.md` / `DECISIONS.md`。

## 3. 怎么干

- 先确认任务目标、验收标准、停止条件和允许修改的路径；不清楚就写「待裁定问题」，不要猜着扩大范围。
- 不要自行创建子代理、子智能体或内部 worker 来替你完成本任务，除非任务包或用户明确要求。
- 只动任务范围。不要顺手重构、改名、格式化无关文件。
- 改代码的活：如果任务要求用分支 / worktree，就在分配的工作区里做；只改分配给你的文件。
- 跑实验：照 `experiment/evaluation.md` 的标准化测评执行；记录完整命令、随机种子、环境、数据 split、指标和失败情况。
- 每版实验命名按 `experiment/results.md` 的规则；失败的、作废的也保留并写原因。
- 效果异常好先查数据泄漏（尤其 split 是否按样本分）；验证中间过程，不只看最终指标。
- 上下文快满时，先把关键发现写进报告，不要硬撑到被截断。
- 需要更长的工作记录，就在 `evidence/T-xxx/notes.md` 里写；不要改 `handoff.md`。

## 4. 使用被指定的 skill

任务包可能指定一个 skill 路径（例如某个 `SKILL.md`、`WORKFLOW.md` 或 `references/` 文件）：

- 只读任务指定的文件 / 阶段，不要默认加载整套 suite 或 root router。
- 把其中的流程当作执行指令；但它默认的「更新 handoff」「改整个项目」等动作，**服从本项目和本协议的写入边界**。
- skill 里的 `allowed-tools`、`$ARGUMENTS`、斜杠命令等字段是否生效取决于你的运行时；你的实际权限由启动参数决定。
- 依赖缺失（Python、CLI、token、联网搜索等）时，在报告里写清缺什么，并标记阻塞；不要静默改用不可靠的替代方案。

## 5. 交付报告格式

写到 `reports/T-xxx.md`，一页左右，必须包含：

```md
# T-xxx 报告

- 状态：completed | partial | blocked
- Worker：
- 提交时间：
- 任务包：tasks/T-xxx.md
- 报告版本：r1
- 分支 / commit：

## 一句话结果

## 做了什么

## 证据
- 证据文件：
- 命令 / seed / 环境：
- 关键输出（摘要）：

## 对照验收标准
| 标准 | 结果 | 证据 |
|---|---|---|

## 与假设 / 决策的关系
- 结果：支持 / 推翻 / 无结论 / 不确定
- 置信度与局限：

## 改动文件

## 失败与阴性结果

## 待裁定问题
- 问题：
- 选项与建议：
- 是否阻塞：是 / 否

## 下一步建议

## 候选 experiment/results.md 行（如有）

## 给用户的转发消息
W2P T-xxx
```

要求：

- 结论必须带证据路径；没有证据就写「未验证」。
- 列出实际改动过的文件。
- 报告里写「待裁定问题」，不要直接改 PI 的文件。
- 阻塞时写清卡在哪、需要谁做什么；不要为了交差编造结果。
- 修订报告用新文件名，保留旧版；不要覆盖已审报告。
- 报告末尾的「给用户的转发消息」写 `W2P T-xxx`（修订版写对应任务/报告版本号），用户会直接复制它给 PI。

## 6. 完成自检

- 报告已写，状态和验收标准逐条对应；
- 证据已落盘，命令 / seed / 环境可复现；
- 只改了授权路径，没有碰 PI 专属文件；
- 没有直接改 `results.md`、`dataset.md`、`handoff.md`、`CLAIMS.md`、`DECISIONS.md`；
- 未决问题已经写入报告，阻塞项已标出；
- 报告末尾有可直接复制给 PI 的 `W2P T-xxx` 行。
