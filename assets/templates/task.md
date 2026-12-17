# T-{{编号}} · {{任务名}}

- 状态：dispatched
- 创建日期：{{}}
- PI（实际执行者）：{{名字 / 会话}}
- 执行 Worker：{{名字 / 工具}}
- 所属假设 / 决策：{{C-xxx / D-xxx}}
- 优先级：{{高 / 中 / 低}}
- 关联任务：{{T-xxx / 无}}
- 版本号（实验任务）：{{vN / 不适用}}

## 研究问题与动机

{{做这个任务是在回答什么问题？它和核心主张 / 当前假设是什么关系？}}

## 目标与交付物

- 目标：{{}}
- 报告：`reports/T-{{编号}}.md`
- 证据：`evidence/T-{{编号}}/`
- 代码 / 其他产物：{{}}

## 允许修改 / 新建的路径

- {{只列这次真正需要改的路径，例如 experiment/v3/**、src/model.py}}
- 报告和证据按上面的路径写

## 只读路径

- `AGENTS.md`、`handoff.md`、`CLAIMS.md`、`DECISIONS.md`、`BACKLOG.md`
- `tasks/`、`reviews/`、`experiment/evaluation.md`、`experiment/results.md`
- {{本次任务需要参考的其他只读文件 / 目录}}

## 必读

- `tasks/T-{{编号}}.md`（本文件）
- `references/worker-protocol.md`（Worker 行为边界，路径由派发方给出）
- {{任务相关的论文 / 文件 / skill 路径，例如某个 WORKFLOW.md；只列本次需要的}}

## 验收标准

- {{具体、可检查的标准}}
- {{如果涉及实验：按 experiment/evaluation.md 的标准化测评执行，报告完整指标和失败样例}}

## 停止条件 / 失败判定

- {{什么结果算支持假设，什么算推翻 / 无结论}}
- {{什么情况停止并升级给 PI：例如连续失败、资源消耗超限、与已有结论冲突}}
- {{阻塞时写什么、交给谁}}

## 约束

- 科学解释、方向取舍、超出任务范围的改动，写进报告「待裁定问题」，由 PI 裁定。
- 不修改 PI 专属文件；不运行 `scripts/init-project.sh`；不改 `experiment/results.md`。
- {{任务特有的约束，例如不得使用某数据集、必须使用某个随机种子}}

## 报告要求

- 按 `references/worker-protocol.md` 的格式写 `reports/T-{{编号}}.md`。
- 列出改动文件、证据路径、命令 / seed / 环境、失败情况。
- 在报告中附上「候选 experiment/results.md 行」（如适用）。
- 完成后不要只在聊天里说结果；必须落盘报告和证据。
- 报告末尾附上 `W2P T-{{编号}}`，方便用户复制给 PI。

## 给用户的转发消息（复制到 Worker 会话）

```
P2W T-{{编号}}
```

如果 Worker 没装 skill 或不认识这个口令，复制下面这段：

```
你是 T-{{编号}} 的 Worker，不是 PI。
先读 AGENTS.md、handoff.md、tasks/T-{{编号}}.md，再读 {{worker-protocol.md 的绝对路径}}。
按任务包执行：只写任务允许的路径、reports/T-{{编号}}.md、evidence/T-{{编号}}/；
不要修改任何 PI 专属文件。完成后在报告末尾写 W2P T-{{编号}}。
```
