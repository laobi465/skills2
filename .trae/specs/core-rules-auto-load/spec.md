# 核心规则自动加载 - Product Requirement Document

## Overview
- **Summary**: 将防AI幻觉、env配置安全规范、禁止硬编码三个技能整合为一份核心规则文件，作为每次AI对话前的硬性操作自动加载，确保三条规则在所有对话中全程生效。
- **Purpose**: 解决用户每次对话都需要手动复制三个技能提示词的问题，实现一次配置、永久生效。
- **Target Users**: 使用 skills2 技能包与 AI 智能体协作的开发者。

## Goals
- 将三个技能整合为一份精简的核心规则文件（CORE_RULES.md）
- CLI 新增 `core` 命令，一键输出/复制核心规则
- 提供各平台自动加载配置指南（Claude、ChatGPT、TRAE、Cursor 等）
- 核心规则精简但完整，不遗漏任何强制条款

## Non-Goals (Out of Scope)
- 不修改三个原始技能文件的内容
- 不开发 GUI 界面
- 不实现真正的"自动注入"（这取决于各 AI 平台的能力），而是提供配置指南

## Functional Requirements
- **FR-1**: 创建 CORE_RULES.md，整合三个技能的核心规则
- **FR-2**: CLI 新增 `core` 子命令，输出核心规则全文
- **FR-3**: CLI 新增 `core-copy` 子命令，复制核心规则到剪贴板
- **FR-4**: 创建 docs/auto-load.md 自动加载配置指南
- **FR-5**: 更新 README.md 添加核心规则说明

## Non-Functional Requirements
- **NFR-1**: 核心规则精炼，控制在合理篇幅内（不冗余重复）
- **NFR-2**: CLI core 命令零依赖

## Acceptance Criteria

### AC-1: 核心规则文件创建
- **Given**: 三个技能文件（anti-hallucination、env-security、no-hardcoding）
- **When**: 整合完成后
- **Then**: 生成 CORE_RULES.md，包含三条规则的完整强制条款
- **Verification**: `programmatic`

### AC-2: CLI core 命令可用
- **Given**: 安装好的技能包
- **When**: 运行 `skills2 core`
- **Then**: 输出核心规则全文
- **Verification**: `programmatic`

### AC-3: CLI core-copy 命令可用
- **Given**: 安装好的技能包
- **When**: 运行 `skills2 core-copy`
- **Then**: 核心规则复制到剪贴板
- **Verification**: `programmatic`

### AC-4: 自动加载配置指南
- **Given**: docs/auto-load.md
- **When**: 用户查看文档
- **Then**: 能找到至少 3 个主流 AI 平台的配置方法
- **Verification**: `human-judgment`

## Open Questions
- 无
