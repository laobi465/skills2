# Skills2 技能包

面向 AI 智能体的全栈开发辅助技能集合，覆盖需求分析、开发、调试、部署全流程。

## 功能特点

- 14 个专业技能，覆盖软件开发生命周期全流程
- 每个技能配有快捷命令，一键触发
- 支持任意前后端技术栈，不强制绑定特定框架
- 结构化输出，可直接交付生产环境
- 中英文双语支持，适配不同使用场景

## 快速开始

通过快捷命令直接触发对应技能，例如：

```
/prd          # 触发 PRD 生成技能
/bug-debug    # 触发 Bug 调试技能
/review       # 触发代码评审技能
```

## 技能列表

| 序号 | 技能名称 | 中文名 | 快捷命令 | 简要说明 |
|------|----------|--------|----------|----------|
| 1 | bug-debugging | Bug调试 | `bug-debug` / `debug` | 排查调试代码Bug、报错信息、业务异常，支持任意技术栈提供完整闭环的Bug排查调试服务 |
| 2 | github-workflow | GitHub工作流 | `github` / `git-deploy` | GitHub代码拉取更新方案、部署方案、冲突处理、回滚方案，输出两套最适配的稳定方案 |
| 3 | prd-generation | PRD生成 | `prd` / `write-prd` | 生成产品需求文档(PRD)，覆盖B端后台、SaaS系统、管理系统等场景 |
| 4 | interactive-learning | 交互式学习 | `learn` / `study` | 交互式学习、一对一教学、边学边练、带问答自测的沉浸式学习 |
| 5 | code-review | 代码评审 | `review` / `code-review` | 代码评审、代码审查、Code Review，提供全方位零遗漏的生产级严格代码审计 |
| 6 | agent-handover | 智能体交接 | `handover` / `continue` | 智能体交接、继承项目规范、接续对话、无缝接力项目开发，确保零遗忘零降级 |
| 7 | code-self-check | 代码自检 | `self-check` / `check-code` | 对生成的代码进行自检、质量检查、自动核查修复，覆盖硬编码、异常容错、安全、规范等维度 |
| 8 | development-workflow | 开发流程 | `dev-flow` / `develop` | 执行完整项目开发流程、从需求拆解到部署全流程开发，覆盖架构设计、数据库设计、前后端开发、联调、部署 |
| 9 | anti-hallucination | 防AI幻觉 | `truthful` / `no-hallucination` | 确保回答基于事实、防止AI编造内容、生成真实可运行代码，不确定内容标注待核实 |
| 10 | requirements-interview | 需求访谈 | `interview` / `req-interview` | 项目需求访谈、需求调研、需求分析、挖掘业务细节，覆盖角色权限、业务流程、功能模块等全维度 |
| 11 | page-prototype-design | 页面原型设计 | `prototype` / `design-prototype` | 设计页面原型、UI原型、页面布局设计，采用明亮清爽商务风，覆盖登录页、仪表盘、列表管理页等全类型页面 |
| 12 | project-init | 项目初始化 | `init` / `project-init` | 初始化项目、搭建项目骨架、项目脚手架，支持任意前后端技术栈提供企业级工程化完整初始化方案 |
| 13 | no-hardcoding | 禁止硬编码 | `no-hardcode` / `config-first` | 确保代码无硬编码、配置化、环境变量化，覆盖后端、前端、Python、PHP、Docker等多场景硬编码规避约束 |
| 14 | env-security | env配置安全规范 | `env-security` / `env-spec` | 强制执行env白名单制度，数据库/Redis/APP基础参数可存env，第三方业务密钥、SMTP邮箱凭证严禁写入env，配套密钥管理方案 |

## 核心规则自动加载

将**防AI幻觉**、**env配置安全规范**、**禁止硬编码**三条规则整合为 `CORE_RULES.md`，作为每次对话的硬性前置规则，对话全程强制生效，无例外、无折中。所有回答、代码生成、配置输出、文档撰写、方案设计均必须刚性遵守。

### 使用方式

```bash
# 查看核心规则
skills2 core

# 复制核心规则到剪贴板（粘贴到AI对话前）
skills2 core-copy
```

### 自动加载配置

各平台可将 `CORE_RULES.md` 内容配置为系统提示词（System Prompt）或自定义指令（Custom Instructions），实现每次对话自动加载核心规则。详见 [docs/auto-load.md](docs/auto-load.md)。

## 安装说明

> 待补充

## 使用方式

1. **快捷命令触发**：使用 `/` + 快捷命令直接调用对应技能
2. **自然语言触发**：直接描述需求，系统会自动匹配并激活最适合的技能
3. **技能组合使用**：可在对话中切换不同技能，完成复杂的多步骤任务

## 平台兼容性

| 平台 | 兼容性 | 说明 |
|------|--------|------|
| TRAE IDE | ✓ 完全支持 | 原生支持，直接安装即可使用 |
| CLI 环境 | ✓ 支持 | 通过 skills2 CLI 工具调用 |
| 其他 AI 平台 | ○ 部分支持 | 需适配对应的技能加载机制 |
