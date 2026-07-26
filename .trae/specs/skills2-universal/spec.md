# Skills2 通用技能包 - Product Requirement Document

## Overview
- **Summary**: 将 skills2.zip 中的 13 个 AI 提示词转换为具有执行命令、跨智能体/AI工具/AI平台通用的标准化技能包。每个技能包含清晰的触发命令、标准化的元数据、结构化的使用说明，可在 TRAE、Claude、GPT 等多种 AI 平台上使用。
- **Purpose**: 解决原始 .txt 提示词难以管理、无法快速触发、平台不通用的问题，让软件开发全流程的 AI 辅助能力可以一键调用、跨平台复用。
- **Target Users**: 全栈开发者、产品经理、测试工程师、AI 智能体使用者，需要在开发全流程中快速调用专业 AI 能力的团队和个人。

## Goals
- 将 13 个原始提示词转换为标准化的 SKILL.md 格式
- 每个技能配备明确的触发命令（shortcut）和使用场景说明
- 支持跨平台通用（TRAE / Claude / GPT / 其他 AI 智能体）
- 技能包可一键安装、统一管理
- 提供命令行工具，支持快速查看/调用技能

## Non-Goals (Out of Scope)
- 不修改原始提示词的核心内容和逻辑
- 不新增 13 个技能以外的技能
- 不开发 GUI 界面，仅提供命令行和文件级别的技能包
- 不集成到特定平台的插件市场

## Background & Context
- 原始数据来源于 GitHub 仓库 https://github.com/laobi465/skills2.git 中的 skills2.zip
- 包含 13 个软件开发全流程的 AI 提示词：需求访谈、PRD生成、原型设计、项目初始化、开发流程、代码自检、Bug调试、代码Review、智能体交接、GitHub部署、防止幻觉、硬编码约束、交互式学习
- 原始格式为纯文本 .txt 文件，没有统一结构，无法被 AI 工具直接识别和触发
- 参考 TRAE skill 格式和 Superpowers skill 格式，制定通用技能标准

## Functional Requirements
- **FR-1**: 技能标准化转换 — 将 13 个 .txt 提示词全部转换为标准化 SKILL.md 格式，包含 YAML front matter 和结构化内容
- **FR-2**: 命令触发机制 — 每个技能配备 1-2 个快捷命令（shortcut），用户可通过命令快速触发对应技能
- **FR-3**: 跨平台通用格式 — 技能内容采用纯 Markdown 格式，不依赖特定平台的 API 或工具，可在任何支持 Markdown 的 AI 平台使用
- **FR-4**: 技能包索引 — 提供统一的索引文件（README / skills.json），列出所有技能及其命令、用途
- **FR-5**: 命令行工具 — 提供 `skills2` CLI 命令，支持列出技能、查看技能详情、复制技能到剪贴板
- **FR-6**: 一键安装脚本 — 提供安装脚本，可将技能包部署到指定目录

## Non-Functional Requirements
- **NFR-1**: 兼容性 — 技能文件为纯 Markdown，兼容所有支持文本的 AI 平台
- **NFR-2**: 可维护性 — 每个技能独立文件，便于单独更新和维护
- **NFR-3**: 易用性 — 命令简洁易记，3 步内即可调用任何技能
- **NFR-4**: 零依赖 — 核心技能文件不依赖任何第三方库或工具

## Constraints
- **技术**: 纯 Markdown + 可选的 Shell/Python CLI 工具
- **业务**: 保持原始提示词内容完整性，不做删改
- **依赖**: 无强依赖；CLI 工具可选依赖 Node.js 或 Python

## Assumptions
- 用户主要在命令行环境或支持 Markdown 的 AI 平台中使用这些技能
- 技能触发方式为：复制技能内容到 AI 对话中，或通过平台原生的 skill 机制加载
- 原始 13 个提示词的内容质量和逻辑是可靠的，不需要修改

## Acceptance Criteria

### AC-1: 13 个技能全部转换完成
- **Given**: 原始 skills2.zip 中的 13 个 .txt 文件
- **When**: 执行转换流程后
- **Then**: 生成 13 个对应的 SKILL.md 文件，每个文件包含完整的 YAML front matter（name, version, description）和结构化的技能内容
- **Verification**: `programmatic`
- **Notes**: 检查文件数量、文件名、YAML 格式正确性

### AC-2: 每个技能有明确的触发命令
- **Given**: 任意一个技能的 SKILL.md
- **When**: 用户查看技能描述
- **Then**: 能清楚知道用什么命令/关键词触发该技能，以及适用场景
- **Verification**: `human-judgment`
- **Notes**: description 字段必须包含"当用户需要...时使用"的模式

### AC-3: 技能内容完整保留原始提示词
- **Given**: 原始 .txt 文件和转换后的 SKILL.md
- **When**: 对比两者内容
- **Then**: 原始提示词的所有核心内容完整保留在 SKILL.md 中，无遗漏、无篡改
- **Verification**: `programmatic`
- **Notes**: 可以通过文本相似度或字数比对验证

### AC-4: 技能包索引完整
- **Given**: 技能包根目录
- **When**: 查看索引文件
- **Then**: 索引中列出所有 13 个技能，包含技能名称、命令、简要说明
- **Verification**: `programmatic`

### AC-5: CLI 工具可用
- **Given**: 安装好的技能包
- **When**: 运行 `skills2 list` 命令
- **Then**: 列出所有技能；运行 `skills2 show <name>` 显示对应技能详情
- **Verification**: `programmatic`

### AC-6: 跨平台兼容性
- **Given**: 转换后的 SKILL.md 文件
- **When**: 在 TRAE、Claude、ChatGPT 等不同平台中加载
- **Then**: 技能内容可以正常读取和使用，不依赖特定平台的专有格式
- **Verification**: `human-judgment`

## Open Questions
- [ ] CLI 工具使用什么语言实现？Shell / Python / Node.js？
- [ ] 技能包的安装目录默认在哪里？
- [ ] 是否需要提供将技能导入特定平台（如 Claude Desktop）的脚本？
