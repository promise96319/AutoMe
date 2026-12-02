# AutoMe

AutoMe 收集我在开发中反复用到的 AI skills 和工作规范。你可以让 Codex 或 Claude Code 帮你问清方案中的关键取舍、创建和修订 skill、排查和修复程序缺陷、按约定提交代码、逐行审阅改动，或把工作结果写成发给同事的飞书消息。安装到个人配置后，换一个项目也能继续用。

## 1 能力一览

**规则**约定 AI 在某类操作中应遵循的做法，目前两条规则默认安装。**技能（skill）**用于完成具体任务，按需安装。

### 1.1 工作规则

| 规则 | 适用场景 | 约定的做法 | 可以这样对 AI 说 |
| --- | --- | --- | --- |
| [Git 提交规范](rules/git-commit.md) | 通用开发协作 | 核对暂存范围，按仓库约定写提交说明。Codex 参与时附共同作者署名，收到推送要求后核对远程分支再推送。 | “把这次解析器修复提交一下。” |
| [Diff 展示规范](rules/show-diff.md) | 个人代码审阅习惯 | 按文件展示行号和上下文，优先用红删绿增的差异视图，在聊天里用 `diff` 代码块对照。 | “只看解析器的改动，给我 diff。” |

### 1.2 通用技能

| Skill | 什么时候用 | 可以这样对 AI 说 |
| --- | --- | --- |
| [planning](skills/planning/SKILL.md) | 把需求、方案和验收条件写进一份设计文档。请你审阅时会说明，确认后将调用 development skill 开发并验证。你明确只定方案时，就交付文档。 | “帮我把订单导出的方案整理好，给我确认。” |
| [development](skills/development/SKILL.md) | 有了确认稿，要按它拆任务、实施并验收。遇到待定的设计变更时，调用 planning skill，确认后按更新的原文继续。 | “按这份已确认的设计实现订单导出，并验证结果。” |
| [fix-bug](skills/fix-bug/SKILL.md) | 已有功能出现异常。只问原因时先交付诊断，确认修复方案后再改代码、按原场景复测。 | “查一下为什么刷新页面后草稿就丢了。” |
| [grilling](skills/grilling/SKILL.md) | 有个想法或计划，想先问透其中的取舍。AI 分轮追问，每题给出建议，最后和你核对理解。 | “我想把组内周报自动化，动手前帮我把方案问透。” |
| [create-skill](skills/create-skill/SKILL.md) | 想把重复工作做成 skill，或修订已有 skill。先审阅 HTML 工作流，确认后编写 `SKILL.md` 并用实例验证。 | “把我写发布说明的做法整理成一个 skill。” |

### 1.3 个人工作流技能

[draft-feishu-message](skills/draft-feishu-message/SKILL.md) 适合日常用飞书私聊同事或发群通知的人。比如对 AI 说“把这次更新写成项目群通知”，它会先点明变化，再分段列出群成员关心的事项，整条消息可以直接复制。

[improve-workflow](skills/improve-workflow/SKILL.md) 在一次会话结束后复盘这次对话。比如对 AI 说“复盘一下这次对话”，它会从你的每一次纠正和补充中找出流程该改的地方，给出优化提案；你确认后修改 AutoMe 中的 skill 和 rules，提交并同步到已安装的副本。它写死了本机的 AutoMe 仓库路径，仅供个人使用。

## 2 快速安装

把下面这句话发给正在使用的 Codex 或 Claude Code，即可安装两条默认规范。

```text
请按 https://github.com/promise96319/AutoMe/blob/main/INSTALL.md 安装 AutoMe。
```

需要全部能力时，可以说“按这份说明安装默认规范和全部 skill”。也可以点名安装，例如“只安装 fix-bug”或“安装 planning 和 development”。安装位置、更新方式和核对步骤见[安装说明](INSTALL.md)。
