# 设计稿数据格式说明

`skill-design.html` 由固定模板生成，按以下说明填写设计稿数据并校验。

## 1. 生成方式

设计稿由固定的模板生成：把模板复制到目标 skill 的目录下，命名为 `skill-design.html`，只替换 `FLOW_DATA_START` 与 `FLOW_DATA_END` 两行标记之间的内容，写成一个 `const FLOW = {……}` 对象。布局、样式、校验和文字版导出都由模板完成，禁止修改模板的其他部分；`RES_CONTENT_START` 与 `RES_CONTENT_END` 之间存放引用文件的内容，禁止手动填写。

## 2. 顶层字段

| 字段 | 内容 |
| --- | --- |
| `name`、`description` | 名称和触发描述 |
| `artifacts` | 产物的形式，写成 `{ 产物名: { form } }`，例如 `{ '诊断结论': { form: '回复用户的文字' } }`。可以省略 |
| `globalRules` | 对所有步骤都适用的约束、原则或规范，导出为与“工作流”同级的“约束”标题；没有就写空数组 |
| `resources` | 正文引用的 references、scripts、assets 文件，每项写 `path`、`title`、`purpose`；脚本另写 `input`、`output` 和 `steps`（核心处理步骤的数组），供审阅者了解脚本做什么 |
| `steps` | 步骤数组 |

步骤最多两层。父步骤写成 `{ id, title, children: [子步骤……] }`；其余步骤写成 `{ id, title, body: [指令……], next, rules }`。没有增补的步骤，`body` 写空数组；`next` 是完成后的去向，`rules` 是这一步的约束。

## 3. 指令

| type | 字段 | 含义 |
| --- | --- | --- |
| `do` | `text` | 执行 |
| `std` | `text` | 标准，写成“……的标准是……” |
| `decide` | `text`、`branches` | 判断 |
| `ask` | `text`、`need`、`branches` | 卡点；`need` 写需要用户做什么：补充、选择、确认、验收或决定 |
| `check` | `text`、`items` | 带清单的指令 |
| `goto` | `to`、`text` | 进入或回到步骤 `to`；`text` 写到那里做什么，可以省略 |
| `retry` | `text` | 在本步骤内重做，导出为“然后……” |
| `end` | `text`、`delivers` | 结束，`text` 包含“结束本次任务”并写明交付什么 |

分支写成 `{ when, then: [……], why }`，`then` 里可以继续放判断或卡点。约束写成字符串，或 `{ text, act, checks, why }`。

指令和约束都可以带以下字段，页面据此生成审阅视图：

| 字段 | 内容 |
| --- | --- |
| `why` | 增补的理由，只显示在页面上，不导出到 SKILL.md |
| `add` | 增补类型，页面能自动判断时可以省略：卡点、约束、产物、标准、分支、做法 |
| `act` | 动作性质：`write`（修改文件）或 `external`（对外发送、不可逆） |
| `produces`、`uses`、`delivers` | 这一句产生、使用、交付的产物名 |
| `checks` | 标准或约束检查的产物名 |

## 4. 填写要求

- `text` 写 SKILL.md 中的完整原句，但不带句末标点，标点由导出时补上。
- 产物名必须原样出现在对应的 `text` 中。
- 引用文件时写成 Markdown 链接，链接文字用 `resources` 中登记的标题，地址用相对路径。页面会核对链接文字与登记的标题是否一致。

示例：

```js
{ id: '2', title: '定位根因', body: [
  { type: 'do', text: '形成诊断结论，写明现象、根因和证据', produces: ['诊断结论'], why: 'AI 常把推测和事实混在一起说' },
  { type: 'std', text: '根因成立的标准是：证据能从触发条件一路解释到实际表现', checks: ['诊断结论'], why: 'AI 容易停在看似合理的推测上' },
  { type: 'decide', text: '根因成立后，看用户是否要求了修复', branches: [
    { when: '用户已要求修复', then: [{ type: 'goto', to: '3' }] },
    { when: '用户只报告了现象或只要求查原因', then: [
      { type: 'ask', need: '决定', text: '问用户是否修复，并简要说明修法。等待回复', why: 'AI 容易直接动手修', branches: [
        { when: '用户要修', then: [{ type: 'goto', to: '3' }] },
        { when: '用户不修', then: [{ type: 'end', text: '结束本次任务，交付诊断结论', delivers: ['诊断结论'] }] },
      ] },
    ] },
  ] },
] }
```

## 5. 校验

在浏览器中打开 `skill-design.html`：顶部显示“结构校验通过”才算完成；未通过时，按页面列出的问题逐条修改。页面默认打开“概览”，依次列出骨架、增补与理由、结局、用户参与、修改与对外动作、产物和标准，交给用户审阅时请用户从这里看起。
