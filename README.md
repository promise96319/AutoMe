# AutoMe

AutoMe 收集我在开发中反复用到的 AI skills 和工作规范。你可以让 Codex 或 Claude Code 帮你问清方案中的关键取舍、创建和修订 skill、排查和修复程序缺陷、按约定提交代码、逐行审阅改动，或把工作结果写成发给同事的飞书消息。安装到个人配置后，换一个项目也能继续用。

## 1 能力一览

| 能力 | 可以这样对 AI 说 | AI 会怎么做 | 安装方式 |
| --- | --- | --- | --- |
| [Git 提交规范](rules/git-commit.md) | “把这次解析器修复提交一下。” | 核对暂存差异，只提交这次修复，按仓库约定写提交说明。Codex 参与时附共同作者署名。说“提交并推送”时，再核对远程分支并推送。 | 默认 |
| [Diff 展示规范](rules/show-diff.md) | “只看解析器的改动，给我 diff。” | 按文件展示修改前后的行号和上下文。优先使用红删绿增的原生差异视图，在聊天里用标准 `diff` 代码块对照。 | 默认 |
| [create-skill](skills/create-skill/SKILL.md) | “把我写发布说明的做法整理成一个 skill。” | 先明确 skill 何时使用、交付什么，再生成 `skill-workflow.html` 供你审阅流程和引用文件。你确认后，AI 编写或修订 `SKILL.md`，并用实例走查。 | 按需 |
| [planning](skills/planning/SKILL.md) | “先把订单导出的需求和方案定下来，开发另排。” | 和你确定需求范围、方案和验收条件，写入设计文档。只定方案时交付文档路径，建议调用 development skill。 | 按需 |
| [development](skills/development/SKILL.md) | “按这份已确认的设计实现订单导出，并验证结果。” | 按确认稿拆任务、实现并验收。遇到待定的设计变更时调用 planning skill，确认后按更新的设计继续。 | 按需 |
| [fix-bug](skills/fix-bug/SKILL.md) | “查一下为什么刷新页面后草稿就丢了。” | 查明原因并说明依据。你只问原因时，AI 会询问是否继续修复。你确认具体方案后，AI 实施修复并按原场景复测。 | 按需 |
| [grilling](skills/grilling/SKILL.md) | “我想把组内周报自动化，动手前帮我把方案问透。” | 把当前能决定的问题放在同一轮，每题给出建议。根据你的回答追问受影响的事项，最后请你确认双方理解一致。 | 按需 |
| [draft-feishu-message](skills/draft-feishu-message/SKILL.md) | “把这次更新写成项目群通知。” | 按指定读者起草消息。群通知开头点明变化，多个要点分段写清，整条正文可以一次复制。 | 按需 |

## 2 快速安装

把下面这句话发给正在使用的 Codex 或 Claude Code，即可安装两条默认规范。

```text
请按 https://github.com/promise96319/AutoMe/blob/main/INSTALL.md 安装 AutoMe。
```

需要全部能力时，可以说“按这份说明安装默认规范和全部 skill”。也可以点名安装，例如“只安装 fix-bug”或“安装 planning 和 development”。安装位置、更新方式和核对步骤见[安装说明](INSTALL.md)。

## 3 了解项目

在本仓库参与开发时，可以查阅[协作约定](AGENTS.md)。想了解 `create-skill` 的设计过程和当前进度，可以从[工作索引](docs/README.md)进入。
