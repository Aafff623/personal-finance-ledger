# 个人理财项目图片生成与素材规范

这份文件是 `personal-finance-ledger` 的唯一生图交接文档。生成后的图片统一放入
`assets/images/readme/`。不要把生成结果放进 `docs/images/` 或仓库根目录。

## 1. 项目上下文

项目是一个 Django 个人记账课程设计，主要功能包括：

- 用户注册、登录与个人资料
- 录入收入和支出
- 收入与支出列表、搜索、分页、编辑和删除
- 最近 15 天收入支出柱状图与占比饼图

受众是课程评审、Django 学习者和作品集浏览者。图片要表达“一个结构清楚的记账后台”，
不能包装成银行、证券交易或企业财务 SaaS。

## 2. 现有资产与缺口

### 已有真实素材

| 文件 | 内容 | 使用建议 |
|---|---|---|
| `showcase-01.jpg` | 风景背景登录页 | 可用于 README Showcase |
| `showcase-02.jpg` | 新增收入或支出表单 | 可用于主流程说明 |
| `showcase-03.jpg` | 收入记录表格 | 可用于功能展示 |
| `showcase-04.jpg` | 支出记录表格 | 可用于功能展示 |
| `showcase-05.jpg` | 柱状图与饼图 | 最适合放在统计功能章节 |
| `showcase-06.jpg` | 个人资料页 | 含明文演示密码、邮箱和手机号，脱敏前不要展示 |
| `source-login-background.jpg` | 登录页风景背景 | 只作为 Banner 色调与氛围参考 |
| `assets/images/avatar/source-avatar.png` | 原系统头像 | 可作为头像风格参考，不建议放大 |

### 已落地的正式资产

| 优先级 | 文件 | 尺寸 | 当前状态 |
|---|---|---:|---|
| P0 | `banner.png` | 1200×400 | AI 插图已落地 |
| P0 | `features.png` | 1600×900 | AI 插图已落地 |
| P0 | `architecture.png` | 1600×900 | 代码渲染已落地 |
| P1 | `workflow.png` | 1600×900 | 代码渲染已落地 |
| P1 | `tech-stack.png` | 1600×900 | 代码渲染已落地 |
| P1 | `structure.png` | 1600×900 | 代码渲染已落地 |
| P2 | `project-icon.png` | 1024×1024 | AI 插图已落地 |
| P2 | `preview-shell.png` | 1600×900 | README Preview 实机截图已落地 |

## 3. 全局视觉规范

### 色板

- 深灰蓝：`#2C3742`，用于顶栏、结构线和主轮廓
- 深蓝：`#254261`，用于次级块和强调边
- 会计蓝：`#4993C6`，用于主操作与支出
- 收入绿：`#81AD53`，用于收入、增长和正向状态
- 警告金：`#F1C359`，只用于小面积提醒
- 背景灰：`#F7F7F7`
- 面板白：`#FFFFFF`
- 危险红：`#D5393E`，只用于删除或风险

### 风格

- Flat editorial vector，轻量后台数据产品气质
- 线条清晰，圆角轻微，不用玻璃拟态和厚重 3D
- 不使用金币堆、钞票飞舞、豪华办公桌、股票 K 线等俗套金融元素
- 不生成虚构 UI 截图，不生成虚构金额和用户数据
- 图片内只允许 1 到 4 个短标签，复杂中文文字后期排版

### 安全区

- 四周保留至少 6% 空白
- README 在窄屏会缩放，关键元素不要贴边
- 主要视觉焦点放在画面中心 60% 区域

### 给生图模型的统一系统指令

```text
Create a clean technical illustration for a GitHub README about a Django personal finance ledger.
Use flat editorial vector graphics, precise spacing, restrained geometry, and a professional software-documentation tone.
Use deep slate blue, accounting blue, muted income green, warm light gray, and white.
Do not create a fake product screenshot. Do not invent user data, monetary totals, logos, or long readable text.
Avoid glossy 3D, glassmorphism, crypto imagery, stock trading charts, flying coins, excessive gradients, and stock-photo aesthetics.
Keep all important elements inside a 6 percent safe margin.
```

## 4. `banner.png`

### 用途与上下文

放在 README 标题下方。它应在三秒内表达“个人记账、收入支出、可视化统计”，
但不需要复刻现有登录页。

### 元素与位置

- 左侧 8% 到 34%：一本打开的数字账本，三条简洁记录线
- 中部 38% 到 58%：一组收入向上箭头和支出向下箭头，彼此平衡
- 右侧 62% 到 90%：小型柱状图和环形占比图
- 背景底部 65% 到 100%：非常淡的湖面或地平线轮廓，呼应原登录背景
- 顶部 10% 到 30%：保持留白，不生成项目名称

### Prompt

```text
A 1200 by 400 wide GitHub README banner for a Django personal finance ledger.
Composition: an open digital ledger on the left third, balanced income and expense arrows in the center,
and a compact bar chart plus donut chart on the right third.
Add a very subtle abstract lake horizon along the lower background as a reference to the original login screen.
Flat editorial vector style, deep slate blue #2C3742, accounting blue #4993C6,
muted income green #81AD53, warm light gray #F7F7F7, white panels.
Large calm negative space in the upper area. No readable text, no logo, no fake UI screenshot,
no currency symbols, no coins, no stock-market imagery.
```

### Negative Prompt

```text
photorealistic people, bank building, credit card, cryptocurrency, gold coins, stock candlesticks,
neon colors, glossy 3D, glassmorphism, large typography, fake dashboard screenshot, clutter
```

## 5. `features.png`

### 用途与上下文

放在 README 功能章节，展示六个已经存在的功能，不添加预算预测、自动分类、银行同步等未实现能力。

### 元素与位置

采用 3 列 × 2 行卡片：

- 左上：登录与注册，人物轮廓加钥匙
- 中上：新增收入，向上箭头加表单
- 右上：新增支出，向下箭头加表单
- 左下：账单搜索，表格加放大镜
- 中下：编辑与删除，铅笔加回收站
- 右下：统计图表，柱状图加饼图

卡片之间使用细灰线，不画闭环箭头。每张卡片底部只留一个短标签槽位。

### Prompt

```text
A 1600 by 900 flat editorial feature map for a Django personal finance ledger.
Use a precise three-column by two-row card grid.
Top row: sign in and register, add income, add expense.
Bottom row: search ledger records, edit or delete records, view bar and pie charts.
Each card uses one simple line icon and one small abstract UI fragment, not a screenshot.
Use deep slate navigation blue, accounting blue, muted income green, white cards, and a light gray background.
Leave a small empty label strip at the bottom of each card for later typography.
No invented banking features, no readable paragraphs, no monetary totals.
```

## 6. `architecture.png`

### 真实架构上下文

实际链路是 Browser → Django URL → `OAUser` function views → Django ORM → MySQL。
模板位于 `src/templates/login/`，静态资源位于 `src/OAUser/static/login/`，
登录态通过 Session 维护，图表由 pyecharts 与 ECharts 渲染。

### 元素与位置

- 左侧 6% 到 22%：Browser 与 Django Templates
- 中左 28% 到 44%：URL Router 和 `OAUser views`
- 中右 50% 到 64%：Django ORM，以及 `Users`、`Income`、`Pay`
- 右侧 72% 到 92%：MySQL `db_account`
- 上方横向细线：Session 登录态
- 下方横向资源带：Static CSS/JS/Images、pyecharts/ECharts
- 箭头只从左向右，避免循环和微服务图标

### Prompt

```text
A 1600 by 900 technical architecture diagram for a small monolithic Django personal finance application.
Four left-to-right zones: Browser and Django Templates, URL Router and OAUser function views,
Django ORM with Users Income and Pay entities, and MySQL db_account.
Add a thin session-authentication lane above the main flow.
Add a static-assets and chart-rendering lane below, containing CSS, JavaScript, images, pyecharts, and ECharts.
Use flat vector blocks, precise alignment, short labels only, directional arrows from left to right.
Deep slate blue outlines, accounting blue application blocks, muted green data blocks, white background.
Do not show microservices, cloud infrastructure, REST APIs, Redis, Docker, or components not present in the project.
```

## 7. `tech-stack.png`

### 元素与位置

采用从上到下的五层：

1. Presentation：HTML Templates、Bootstrap、jQuery
2. Visualization：pyecharts、ECharts
3. Application：Python、Django
4. Data Access：Django ORM、PyMySQL
5. Storage：MySQL

右下角保留一个小型“版本待统一”提示槽，但不要生成具体版本号。

### Prompt

```text
A 1600 by 900 layered technology stack illustration for a legacy Django personal finance project.
Five horizontal layers from top to bottom:
HTML Templates Bootstrap and jQuery,
pyecharts and ECharts,
Python and Django,
Django ORM and PyMySQL,
MySQL storage.
Use wide flat bands with simple monochrome technology symbols, generous spacing, and minimal short labels.
Use deep slate blue, accounting blue, muted green, light gray, and white.
Reserve a small neutral note area in the lower right for a later version-consistency warning.
Do not invent version numbers, deployment platforms, APIs, or cloud services.
```

## 8. `workflow.png`

### 真实业务上下文

主链路是：登录 → 新增一条收入或支出 → 查看账单 → 搜索或编辑 → 查看统计。
注册和个人资料是支线，不应抢占主流程。

### 元素与位置

- 主流程在画面中部横向排列，占高度 35% 到 65%
- 五个节点等距：登录、记账、账单、维护、统计
- 收入分支用绿色，支出分支用蓝色，在“记账”节点分叉，在“账单”节点合并
- 注册支线放左上角
- 个人资料支线放右上角

### Prompt

```text
A 1600 by 900 user workflow diagram for a Django personal finance ledger.
Place five equal main steps across the center: sign in, add a record, browse the ledger,
search or edit records, inspect charts.
At the add-record step, split into a muted green income branch and an accounting blue expense branch,
then merge both branches at the ledger step.
Place registration as a small secondary branch above the first step and personal profile as a small branch above the final area.
Use clean directional arrows, simple icons, short label placeholders, flat editorial vector style.
Do not add budgeting, bank synchronization, notifications, AI categorization, or approval flows.
```

## 9. `structure.png`

### 真实目录上下文

仓库根包含 Project Init 文档和资产，Django 产品代码位于 `src/`。

### 元素与位置

- 中央根节点：`personal-finance-ledger`
- 左支：`src/`，展开 `manage.py`、`OAProject/`、`OAUser/`、`templates/`
- 中支：`database/`，展开 `db_account.sql`
- 右支：`docs/`，展开 `agents/`、`knowledge/`、`output/`
- 下支：`assets/`，展开 `images/`、`video/`、`theme/`、本地 backup
- 外围小节点：README、AGENTS、CONTEXT、LANGUAGES

### Prompt

```text
A 1600 by 900 repository structure diagram for "personal-finance-ledger".
Use one central repository node with four major branches.
Left branch: src with manage.py, OAProject, OAUser, and templates.
Middle branch: database with db_account.sql.
Right branch: docs with agents, knowledge, and output.
Lower branch: assets with images, video, theme, and a local-only backup area.
Place README, AGENTS, CONTEXT, and LANGUAGES as small root-level document nodes.
Use a clean tree composition, flat folder icons, precise spacing, and minimal labels.
No Chinese delivery folders, no extracted directory, no virtual environment, no IDE files.
```

## 10. `assets/images/icon/project-icon.png`

### 元素与位置

- 1:1 正方形
- 中心为简化账本页
- 左上角绿色上箭头，右下角蓝色下箭头
- 底部一条短柱状图
- 不使用文字、货币符号和圆形 App Store 模板

### Prompt

```text
A square 1024 by 1024 project icon for a personal finance ledger.
Centered minimal ledger page, a small muted-green upward arrow in the upper left,
a small accounting-blue downward arrow in the lower right, and a short three-bar chart along the bottom.
Flat vector, deep slate outline, white background, restrained geometry, no text,
no currency symbol, no coins, no glossy app-store mockup.
```

## 11. `preview-shell.png`

已使用真实 README Preview 截图，不是生图结果。如需重拍：

1. 在仓库根运行 `python -m http.server 8801`
2. 打开 `http://127.0.0.1:8801/preview-readme.html`
3. 浏览器宽度设为 1440，完整加载 README
4. 截取工具栏、标题、功能章节顶部
5. 保存为 `assets/images/readme/preview-shell.png`

## 12. 真实截图清理要求

- `showcase-06.jpg` 必须遮盖密码、邮箱和手机号，建议替换为 `••••••`、`demo@example.com`、`138****0000`
- 其他截图中的 `Python222` 推广字样不要用生图模型凭空重绘
- 如需裁切，保留页面标题、侧栏和核心内容区，去掉浏览器边缘和无关空白
- Showcase 必须基于真实页面截图。可以脱敏、裁切和轻度校色，不能用生成图冒充实机界面

## 13. 交付检查

- 所有图片使用 sRGB
- PNG 单张建议不超过 1.5 MB
- 文件名与本规范完全一致
- README 插图不包含演示密码、手机号、邮箱或可识别个人信息
- 架构图和流程图不出现源码中不存在的功能
- README 已引用全部正式资产，后续迭代保持文件名不变即可原位替换
