# 核心规则自动加载 - Implementation Plan

## [x] Task 1: 创建 CORE_RULES.md 核心规则文件
- **Priority**: high
- **Depends On**: None
- **Description**: 
  - 将 anti-hallucination、env-security、no-hardcoding 三个技能整合为一份精简的核心规则文件
  - 保留所有强制条款，去除重复说明
  - 文件放在技能包根目录 CORE_RULES.md
- **Acceptance Criteria Addressed**: [AC-1]
- **Test Requirements**:
  - `programmatic` TR-1.1: CORE_RULES.md 存在且包含三条规则的完整条款
  - `human-judgement` TR-1.2: 规则内容精炼无遗漏

## [x] Task 2: CLI 新增 core 命令
- **Priority**: high
- **Depends On**: [Task 1]
- **Description**: 
  - 在 bin/skills2 脚本中新增 `core` 子命令，输出 CORE_RULES.md 全文
  - 新增 `core-copy` 子命令，复制核心规则到剪贴板
- **Acceptance Criteria Addressed**: [AC-2, AC-3]
- **Test Requirements**:
  - `programmatic` TR-2.1: `skills2 core` 输出核心规则全文
  - `programmatic` TR-2.2: `skills2 core-copy` 复制到剪贴板

## [x] Task 3: 自动加载配置指南
- **Priority**: medium
- **Depends On**: [Task 1]
- **Description**: 
  - 创建 docs/auto-load.md，提供 Claude、ChatGPT、TRAE、Cursor 等平台的自动加载配置方法
- **Acceptance Criteria Addressed**: [AC-4]
- **Test Requirements**:
  - `human-judgement` TR-3.1: 覆盖至少 3 个主流 AI 平台

## [x] Task 4: 更新 README 和索引
- **Priority**: medium
- **Depends On**: [Task 1]
- **Description**: 
  - README.md 新增核心规则说明章节
  - 更新 --help 输出，包含 core 命令
- **Acceptance Criteria Addressed**: [AC-2]
- **Test Requirements**:
  - `programmatic` TR-4.1: `skills2 --help` 包含 core 命令说明
