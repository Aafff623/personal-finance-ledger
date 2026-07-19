# Languages and runtime

| 层级 | 当前事实 |
|---|---|
| Python | 遗留配置存在 Python 2.7 与 3.11 冲突，运行应新建 Python 3 环境 |
| Django | 依赖文件写 2.2，settings 注释写 4.0.4，尚未统一 |
| 数据库 | MySQL + PyMySQL，遗留配置使用 3308 |
| 前端 | Django Templates、Bootstrap、jQuery、ECharts/pyecharts |

## 版本口径

仓内版本信息彼此矛盾。初始化阶段不替项目选择升级路线。建议先以 Python 3.8 到 3.10 和 Django 2.2 做保守复现，或单独批准 modernization Theme 后统一升级。

## 编码与区域

Python 与文档统一使用 UTF-8。时区按 `Asia/Shanghai`。数据库脚本使用 utf8mb4。
