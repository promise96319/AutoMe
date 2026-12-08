# AutoMe

**让 AI 按我的方式干活，并且越干越好。**

用 AI 做开发，最累的是同一件事反复教。AutoMe 把教过的做法固定成 skill，再从每次使用中找出仍要人插手的地方，继续改进。目标是人只做关键的决定，其余交给 AI。

支持 Claude Code 和 Codex，安装到个人配置后，换一个项目也能用。

## 1 怎么运转

```mermaid
flowchart LR
    work["<b>干活</b><br/>fix-bug、planning 等"]
    review["<b>复盘</b><br/>improve-workflow"]
    change["<b>修改</b><br/>create-skill"]
    test["<b>实测</b><br/>test-skill"]
    work -->|仍要人插手的地方| review
    review -->|你认可的建议| change
    change --> test
    test -->|更好的 skill| work
```

平时只用最左边：说一句话，skill 完成任务，只在关键处问你。用得不顺时再走后面三步，让下次少教一遍。

## 2 有哪些 skill

### 2.1 干活的

| 你想做什么 | Skill | 它会怎么做 | 可以这样对 AI 说 |
| --- | --- | --- | --- |
| 修好出错的功能 | [fix-bug](skills/fix-bug/SKILL.md) | 复现并找到根因，你确认方案后再改代码，按原场景复测。只问原因时交付诊断。 | “查一下为什么刷新页面后草稿就丢了。” |
| 动手前定好方案 | [planning](skills/planning/SKILL.md) | 把需求、方案和验收条件写进一份设计文档，你确认后可以直接接着开发。 | “帮我把订单导出的方案整理好，给我确认。” |
| 按方案开发 | [development](skills/development/SKILL.md) | 按确认过的设计拆任务、实现并验收。设计需要变时，回到 planning 重新确认。 | “按这份已确认的设计实现订单导出，并验证结果。” |
| 把想法问透 | [grilling](skills/grilling/SKILL.md) | 分轮追问其中的取舍，每题给出建议，最后核对双方理解。 | “我想把组内周报自动化，动手前帮我把方案问透。” |
| 把进展告诉同事 | [draft-feishu-message](skills/draft-feishu-message/SKILL.md) | 写成可以直接复制的飞书私聊或群通知。 | “把这次更新写成项目群通知。” |

### 2.2 让它们变好的

| 你想做什么 | Skill | 它会怎么做 | 可以这样对 AI 说 |
| --- | --- | --- | --- |
| 下次少参与一点 | [improve-workflow](skills/improve-workflow/SKILL.md) | 分析你在会话中的参与，指出哪些做法可以固定下来、哪些 skill 没有按预期执行。只给建议。 | “复盘一下这次对话。” |
| 新建或修改 skill | [create-skill](skills/create-skill/SKILL.md) | 先对齐需求，再给你审设计稿，确认后写成正文并走查。 | “把我写发布说明的做法整理成一个 skill。” |
| 验证 skill 好不好用 | [test-skill](skills/test-skill/SKILL.md) | 编写用例，由全新的子 Agent 逐轮实测，交付完整对话和结论。 | “实测一下周报 skill，缺日期时它会怎么问我。” |
| 说清自己的标准 | [extract-principles](skills/extract-principles/SKILL.md)（试用中） | 给出几种不同的版本，你只管挑选和标注，由它反推背后的原则。 | “这版差点意思，我又说不清，帮我把标准提炼出来。” |

### 2.3 通用规则

规则不单独完成任务，而是约束 AI 在所有任务中的做法。

| 规则 | 约定的做法 |
| --- | --- |
| [Git 提交规范](rules/git-commit.md) | 只提交这次相关的改动，按仓库约定写说明，你要求推送时才推送。 |
| [Diff 展示规范](rules/show-diff.md) | 按文件逐行对照修改前后的内容。 |

## 3 设计原则

1. **人只做四类事。** 说清意图、做取舍、验收，以及授权不可逆或对外的操作。
2. **卡住了才问人。** 提问时带上分析和推荐，单纯告知进度不停下来。
3. **只写 AI 会做偏的地方。** 先写出几个步骤名，AI 照着能做好就到此为止。每多写一条，都要说得出它在防什么错。
4. **先审设计稿，再写正文。** 每个 skill 目录下都有一页 `skill-design.html`，列出流程、需要你参与的地方，以及每条要求存在的理由。正文 `SKILL.md` 由它导出。

## 4 安装

把下面这句话发给正在使用的 Claude Code 或 Codex，即可安装两条通用规则。

```text
请按 https://github.com/promise96319/AutoMe/blob/main/INSTALL.md 安装 AutoMe。
```

需要全部能力时，可以说“按这份说明安装默认规范和全部 skill”。也可以点名安装，例如“只安装 fix-bug”或“安装 planning 和 development”。安装位置、更新方式和核对步骤见[安装说明](INSTALL.md)。

## 5 深入了解

| 想知道 | 看哪里 |
| --- | --- |
| 整个项目由什么组成，还缺什么 | [项目全景](docs/overview.html)，下载仓库后用浏览器打开 |
| 为什么这样划分人和 AI 的工作 | [设计根基](docs/foundation.md) |
| 有哪些工作场景，怎样复盘 | [工作场景、人机分工与复盘](docs/workflow-design.md) |
| 一个 skill 该怎么拆、怎么写、怎么审 | [create-skill 需求分析](docs/create-skill-requirements.md) |
