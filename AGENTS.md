> **Output Style**: `humanizer-output-style` skill，统一语气与去 AI 味。详见 `skills/humanizer-output-style/SKILL.md`

# Agent 工作约定

本仓是 Django 个人理财管理系统 的课程设计整理版。Agent 开始工作前先读：

1. `CONTEXT.md`
2. `docs/agents/domain.md`
3. `docs/agents/workflow.md`
4. `docs/output/report/project-init/deep-analysis.md`

## 项目边界

- 仓库根：当前目录
- 产品代码：`src/`
- 数据库脚本：`database/`
- 原始交付：`assets/backup/original-package/`

## 工作边界

- 当前阶段是 Project Init Gate，不自动修改业务功能。
- PRD 未批准前，只允许文档、分析、资产整理和可逆的工程配置变更。
- 不提交密钥、真实账号、数据库口令或生产数据。
- 不使用仓内遗留虚拟环境、IDE 缓存和编译缓存作为运行依据。
- Bug 先记录到 `.scratch/`，包含根因、复现、代码位置和验证方式。

## 事实源

- 产品与架构：`CONTEXT.md`
- 技术语言：`LANGUAGES.md`
- 领域模型：`docs/agents/domain.md`
- 初始化分析：`docs/output/report/project-init/deep-analysis.md`
- 决策记录：`docs/adr/`
