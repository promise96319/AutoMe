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
| [create-skill](skills/create-skill/SKILL.md) | 想把重复工作做成 skill，或修订已有 skill。先审阅 HTML 设计稿，确认后编写 `SKILL.md` 并用实例验证。 | “把我写发布说明的做法整理成一个 skill。” |
| [test-skill](skills/test-skill/SKILL.md) | 写好或改好一个 skill，想知道它在真实对话里是否按预期工作。AI 编写用例，由全新的子 Agent 逐轮实测，交付完整对话、结论和复测提示词。 | “实测一下周报 skill，缺日期时它会怎么问我。” |
| [extract-principles](skills/extract-principles/SKILL.md)（试用中） | 看得出好坏，却说不清标准。AI 给出几种不同的版本，你只管挑选和标注，由它反推背后的原则。 | “这版差点意思，我又说不清，帮我把标准提炼出来。” |

### 1.3 个人工作流技能

[draft-feishu-message](skills/draft-feishu-message/SKILL.md) 适合日常用飞书私聊同事或发群通知的人。比如对 AI 说“把这次更新写成项目群通知”，它会先点明变化，再分段列出群成员关心的事项，整条消息可以直接复制。

[improve-workflow](skills/improve-workflow/SKILL.md) 分析你在一次会话中的参与，找出下次可以省掉的部分。比如对 AI 说“复盘一下这次对话”，它会指出哪些反复教的做法可以固定成 skill，哪些已有的 skill 没有按预期执行，并给出改进建议。它只给建议，是否采纳由你决定。

## 2 快速安装

把下面这句话发给正在使用的 Codex 或 Claude Code，即可安装两条默认规范。

```text
请按 https://github.com/promise96319/AutoMe/blob/main/INSTALL.md 安装 AutoMe。
```

需要全部能力时，可以说“按这份说明安装默认规范和全部 skill”。也可以点名安装，例如“只安装 fix-bug”或“安装 planning 和 development”。安装位置、更新方式和核对步骤见[安装说明](INSTALL.md)。
