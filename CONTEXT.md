# Django 个人理财管理系统 context

## 定位

一个基于 Django 模板与 MySQL 的个人记账课程设计，覆盖注册登录、收入支出 CRUD、查询分页、个人资料和收支图表。

## 受众

课程评审、Django 学习者、作品集浏览者和后续维护 Agent。

## 当前事实

- Django 入口：`src/manage.py`
- 项目包：`OAProject`
- 业务 App：`OAUser`
- 数据库：`db_account`
- 登录入口：`http://127.0.0.1:8000/login/`
- Issue tracker：本地 `.scratch/`
- 产品代码根：`src/`
- Context 结构：单一 `CONTEXT.md`

## 领域模型

- `Users：自定义用户，当前使用明文密码`
- `Income：收入或借入记录`
- `Pay：支出或借出记录`

## 核心链路

1. 访问登录页，通过自定义 Users 表完成 Session 登录
2. 在首页选择收入或支出并提交记账
3. 进入收入或支出列表搜索、分页、编辑和删除
4. 聚合最近 15 天记录并渲染柱状图与饼图
5. 查看或更新个人资料

## 明确边界

- 收支记录当前没有用户外键，多账号共享同一账本。
- 密码明文保存，多处写操作缺少登录校验。
- 注册验证码、图表数据和依赖版本存在已知缺陷。
- 原始交付中的 Python 2.7 `venv/` 已归档到 `assets/backup/legacy-environment/`，不要用于运行。
- 本项目只适合教学、分析和作品集整理。

## 当前 Gate

Project Init 已完成到 awaiting-review。任何业务修复、依赖升级、认证改造和数据库迁移，
都需要单独 Theme、PRD 和用户批准。
