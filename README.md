# Django 个人理财管理系统

_记录收入与支出，并用图表查看账本变化_

<p align="center">
  <img src="assets/images/icon/project-icon.png" alt="个人理财项目图标" width="96">
</p>

![个人理财管理系统](assets/images/readme/banner.png)

[项目定位](#项目定位) · [功能](#功能) · [快速开始](#快速开始) ·
[架构](#架构) · [主流程](#主流程) · [目录结构](#目录结构) ·
[演示资产](#演示资产) · [README 预览](#readme-本地预览) · [文档](#文档)

## 项目定位

一个基于 Django 模板与 MySQL 的个人记账课程设计，覆盖注册登录、收入支出 CRUD、查询分页、个人资料和收支图表。

这是课程设计整理版，不是生产系统。当前源码保留了遗留实现，已补齐仓库文档、
Agent 约定、深度分析、README 预览壳和资产目录。

## 功能

| 模块 | 当前实现 |
|---|---|
| 账号 | 注册、登录、退出和个人资料 |
| 记账 | 新增收入、支出、借入和借出 |
| 账单 | 列表、备注搜索、分页、编辑和删除 |
| 统计 | 近 15 天柱状图与饼图 |

![功能概览](assets/images/readme/features.png)

## 当前边界

- 收支记录当前没有用户外键，多账号共享同一账本。
- 密码明文保存，多处写操作缺少登录校验。
- 注册验证码、图表数据和依赖版本存在已知缺陷。
- 原始交付中的 Python 2.7 `venv/` 已归档到 `assets/backup/legacy-environment/`，不要用于运行。
- 本项目只适合教学、分析和作品集整理。

## 快速开始

1. 新建 Python 3 虚拟环境，不使用仓内遗留环境。
2. 安装与 `LANGUAGES.md` 口径一致的 Django 和 PyMySQL。
3. 参考 `.env.example` 在当前终端设置环境变量：

```powershell
$env:DJANGO_SECRET_KEY = python -c "import secrets; print(secrets.token_urlsafe(50))"
$env:DJANGO_DEBUG = "true"
$env:DB_PASSWORD = "你的本地数据库密码"
```

4. 创建 MySQL 数据库并导入 `database/db_account.sql`。
5. 根据本机环境设置 `DB_HOST`、`DB_PORT`、`DB_USER` 等变量。
6. 进入产品代码目录并运行：

```bash
cd src
python manage.py runserver
```

访问 `http://127.0.0.1:8000/login/`。

当前源码包含演示账号，但密码以明文形式存在于遗留 SQL 中。README 不复制这些口令。

## 架构

![系统架构](assets/images/readme/architecture.png)

```text
Browser
  -> Django URL routes
  -> OAUser views
  -> Django ORM
  -> MySQL db_account
```

前端：服务端 Django Template，混用 Bootstrap 2/4、jQuery 与 ECharts

### 技术栈

![技术栈](assets/images/readme/tech-stack.png)

## 主流程

1. 访问登录页，通过自定义 Users 表完成 Session 登录
2. 在首页选择收入或支出并提交记账
3. 进入收入或支出列表搜索、分页、编辑和删除
4. 聚合最近 15 天记录并渲染柱状图与饼图
5. 查看或更新个人资料

![用户主流程](assets/images/readme/workflow.png)

## 目录结构

![仓库目录结构](assets/images/readme/structure.png)

## 演示资产

原始交付的 6 张运行截图已整理到 `assets/images/readme/showcase-01.jpg`
至 `showcase-06.jpg`。个人资料截图含演示敏感字段，脱敏前不在 README 展示。

![登录页面](assets/images/readme/showcase-01.jpg)

![收支统计](assets/images/readme/showcase-05.jpg)

标准配图契约已写入：

- `docs/output/prd/readme-diagrams/readme-diagram-brief.md`
- `docs/output/prd/readme-diagrams/readme-image-prompts.md`

## README 本地预览

```bash
python -m http.server 8801
```

打开 `http://127.0.0.1:8801/preview-readme.html`。
这个页面只渲染 README，不是业务产品 Preview。

![README Preview](assets/images/readme/preview-shell.png)

## 文档

- [项目上下文](CONTEXT.md)
- [技术语言](LANGUAGES.md)
- [Agent 约定](AGENTS.md)
- [深度分析](docs/output/report/project-init/deep-analysis.md)
- [领域说明](docs/agents/domain.md)
- [资产说明](assets/README.md)
- [规范目录](docs/knowledge/project-structure.md)

## 下一步

初始化产物当前处于 `awaiting-review`。Review 通过后，再选择第一个业务 Theme。
推荐从运行环境统一与安全基线开始，不要直接堆新功能。
