# 工作流

## 日常链路

Issue -> 调研报告 -> PRD draft -> 用户批准 -> Handoff -> 实施 -> awaiting-review

## 约束

- Issue 使用本地 `.scratch/` Markdown。
- PRD 放在 `docs/output/prd/{theme}/prd.md`。
- 分析报告放在 `docs/output/report/{theme}/`。
- 默认只启用 Handoff 场景 A，也就是明确实现任务的交接。
- Review 通过前不提交，不把顺手清理混入当前任务。

## Bug 模板

Bug 文档至少包含：问题描述、根因、复现、关键代码位置、修复方向、验证方法。
