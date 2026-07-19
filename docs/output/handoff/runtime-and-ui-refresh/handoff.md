# Runtime & UI Refresh Handoff

状态：done（用户后续自行维护，无需下一位 Agent 接手）

本交接记录一次会话内完成的运行环境现代化、账号准备、身份标识清理、UI 改造
和运维收尾，供你（仓库所有者）之后自行维护参考。

## 1. 改了什么

### 1.1 运行环境现代化（业务代码改动）
- `src/OAProject/urls.py`：把 Django 4 已移除的 `django.conf.urls.url()` 换成
  `re_path()`，是唯一的不兼容点。
- `src/requirments.txt`：统一到 `Django==4.2.16`（LTS，支持 Python 3.8–3.12），
  同时补上被漏掉的 `Pillow`（`django-simple-captcha` 的运行期依赖），
  `django-simple-captcha` 升到 `0.6.0`，`PyMySQL==1.1.1`、`cryptography==43.0.1`、
  `pyecharts==2.0.5`。删掉了脏依赖 `captcha==0.2`。
- `.env.example`：`DB_PORT` 由原交付的 `3308` 改成标准 `3306`（并加注释说明）。

### 1.2 身份标识清理
- 删除 4 处第三方推广链接/文案（`Python222收藏整理` 及其站外链接），涉及
  `login.html`、`index.html`。
- `database/db_account.sql` 种子用户名 `python222` → 中性 `demo`
  （`demo@example.com`）。
- `docs/output/prd/readme-diagrams/readme-image-prompts.md` 里提及该标识的
  一条规则也已删除。
- **注意**：当前正在使用的本机数据库（如果你之前导入过旧版 SQL）里可能还留着
  旧用户名 `python222`，需要你自己跑一次：
  ```sql
  UPDATE db_account.oauser_users SET uname='demo', uemail='demo@example.com' WHERE uname='python222';
  ```
  或者直接重新导入现在仓库里的 `database/db_account.sql`（已经是干净版本）。
- README 展示用的 showcase 截图（图片文件，非代码）里如果还看得到该文案，
  需要重新截图才能去除，不在本次代码改动范围内。

### 1.3 UI 现代化改造
- 新增 `src/OAUser/static/login/css/modern.css`，作为覆盖层样式表注入全部
  9 个模板（login/register/index/income/pay/chart/personal-info/
  update_income/update_pay），主题为翡翠绿/青色（emerald/teal）。
- 只加了样式覆盖，**没有改动任何模板结构、表单字段或后端逻辑**，所有原有
  class 名保持不变。

### 1.4 工程规范
- 新增 `.cursor/rules/windows-path-discipline.mdc` 和
  `windows-shell-discipline.mdc`：约束后续 Agent 会话在 Windows 上必须用
  反斜杠路径、正确的 Shell quoting 和 `nul` 重定向，减少 ENOENT 类报错。

### 1.5 测试账号（本机数据库）
在本机 MySQL（`db_account`，3306）里新增了两个业务账号：

| 账号 | 密码 | 说明 |
|---|---|---|
| `admin` | `123456` | 普通业务账号（本系统无角色区分） |
| `user` | `123456` | 普通业务账号 |

插入时**临时删除**了 `oauser_users.upwd` 上的 unique 索引（这本身是文档记录过的
既有 bug：密码字段被误设为唯一）。这个改动只作用于当前本机数据库实例，
没有改 SQL 文件或 model，如果你重新导入 `database/db_account.sql` 或重建库，
这个索引会恢复。

## 2. 验证命令与结果

- `python manage.py check` → 通过（仅 1 条非阻塞告警：`STATICFILES_DIRS`
  指向不存在的 `src/../static`，不影响运行）。
- `python manage.py runserver` → 正常启动，连上本机 MySQL(3306)。
- 端到端登录测试：`admin`/`user` 均登录成功，登录后 `/income/`、`/chart/`
  等受保护页面正常渲染真实数据。
- UI 改造后用 Playwright 截图核对了登录页、首页、收入列表页，样式生效且
  无版式错乱；改造前后对全部主要路由做了一次 200 状态码回归。

## 3. 已知风险 / 未完成项（既有 bug，非本次引入）

- `src/OAUser/views.py:28` 的 `personal` 视图未做登录校验，未登录直接访问
  `/personal/` 会 500（`KeyError: 'user_uid'`）。登录后访问正常。
- `Income`/`Pay` 记录没有用户外键，多账号共享同一账本（深度分析已记录）。
- 密码全程明文存储、多处写操作缺少登录校验——这些是原始课程设计的已知
  缺陷，属于后续如果要做安全加固 Theme 时处理，本次未触碰。
- 上面 1.2 提到的活库账号改名，如果你还没手动执行，`python222` demo 账号
  在当前数据库里可能仍存在。

## 4. 如何本地跑起来

```powershell
cd python-person-licai
# 首次：建 venv 并装依赖（.venv 已被 .gitignore 忽略）
py -3.11 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r src\requirments.txt

cd src
$env:DJANGO_SECRET_KEY = (python -c "import secrets;print(secrets.token_urlsafe(50))")
$env:DJANGO_DEBUG = "true"
$env:DB_PASSWORD = "你的 MySQL 密码"
$env:DB_PORT = "3306"
..\.venv\Scripts\python.exe manage.py runserver 127.0.0.1:8000
```

访问 `http://127.0.0.1:8000/login/`，用 `admin`/`123456` 登录。

## 5. 需要你 Review 的文件

- `src/OAProject/urls.py`（唯一的业务代码逻辑改动）
- `src/requirments.txt` / `.env.example`（依赖与运行配置）
- `src/OAUser/static/login/css/modern.css`（新增视觉主题，可自行继续调整配色）
- `database/db_account.sql`（demo 用户名清理）
