> **Output Style**: `humanizer-output-style` skill，统一语气与去 AI 味。详见 `skills/humanizer-output-style/SKILL.md`

# Claude 工作入口

本项目使用单一 `CONTEXT.md`，产品代码根为 `src/`。执行任务前按顺序读取：

- `CONTEXT.md`
- `LANGUAGES.md`
- `docs/agents/workflow.md`
- `docs/agents/domain.md`
- 当前 `.scratch/` Issue 或 `docs/output/handoff/` 交接文档

## Gate

当前只完成初始化、深度分析、README 和资产整理。修复遗留 Bug、升级 Django、
改造认证或数据库结构都属于业务 Theme，必须先写 PRD 并由用户批准。

## README 本地预览

在项目根目录运行：

```bash
python -m http.server 8801
```

打开 `http://127.0.0.1:8801/preview-readme.html`。
