# Django 个人理财管理系统 深度分析

状态：completed

## 结论

功能面较小，适合展示 Django 模板、ORM 和基础 CRUD。当前最大问题不是缺功能，而是运行版本不一致、数据不隔离和认证安全薄弱。

## 架构

- 入口：`src/manage.py`
- Django 项目包：`OAProject`
- 单一业务 App：`OAUser`
- 页面形态：服务端 Django Template，混用 Bootstrap 2/4、jQuery 与 ECharts
- 数据库：MySQL `db_account`
- 数据脚本：`database/db_account.sql`

## 技术栈

| 层级 | 当前事实 |
|---|---|
| Python | 遗留配置存在 Python 2.7 与 3.11 冲突，运行应新建 Python 3 环境 |
| Django | 依赖文件写 2.2，settings 注释写 4.0.4，尚未统一 |
| 数据库 | MySQL + PyMySQL，遗留配置使用 3308 |
| 前端 | Django Templates、Bootstrap、jQuery、ECharts/pyecharts |

## 功能

| 模块 | 当前实现 |
|---|---|
| 账号 | 注册、登录、退出和个人资料 |
| 记账 | 新增收入、支出、借入和借出 |
| 账单 | 列表、备注搜索、分页、编辑和删除 |
| 统计 | 近 15 天柱状图与饼图 |

## 领域模型

- `Users：自定义用户，当前使用明文密码`
- `Income：收入或借入记录`
- `Pay：支出或借出记录`

## 主要执行流

1. 访问登录页，通过自定义 Users 表完成 Session 登录
2. 在首页选择收入或支出并提交记账
3. 进入收入或支出列表搜索、分页、编辑和删除
4. 聚合最近 15 天记录并渲染柱状图与饼图
5. 查看或更新个人资料

## 已确认问题

- 原始交付曾硬编码 SECRET_KEY、数据库密码并允许任意 Host；公开发布前已改为环境变量配置。
- `src/OAUser/models.py:8` 与 `src/OAUser/views.py:262` 使用明文密码。
- `src/OAUser/views.py:79-144,225-243` 多个修改和删除视图没有登录校验。
- `src/OAUser/views.py:217-222` 饼图数据循环没有正确配对 names 与 values。
- `src/OAUser/views.py:39-57` 表单无效时可能引用未定义的 iType。
- `src/OAUser/forms.py:21` 与 `src/templates/login/register.html:101-102` 验证码字段不一致。
- `src/OAProject/urls.py:18-22` 使用 Django 4 已移除的 url API。
- `src/requirments.txt`、settings 和 venv 的 Django/Python 版本互相冲突。

## 运行条件

需要新的 Python 3 虚拟环境、MySQL 8、PyMySQL、Django、django-simple-captcha 与 pyecharts。遗留配置使用 MySQL 3308。推荐导入原始 SQL 获取演示数据。

## 资产盘点

实际静态资源位于 `src/OAUser/static/login/`，约 102 个文件。模板位于 `src/templates/login/`，共 9 个。原始登录背景和头像已复制到新资产目录。

## 建议顺序

1. 先建立可重复的 Python 和 MySQL 环境。
2. 再修复阻塞启动和主链路的正确性问题。
3. 然后处理认证、授权、CSRF 和明文密码。
4. 最后统一命名、测试、依赖版本和前端资源。

本报告只记录现状，没有修改业务代码。
