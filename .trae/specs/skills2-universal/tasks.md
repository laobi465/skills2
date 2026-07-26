# Skills2 通用技能包 - The Implementation Plan (Decomposed and Prioritized Task List)

## [x] Task 1: 技能命名与元数据设计
- **Priority**: high
- **Depends On**: None
- **Description**: 
  - 为 13 个原始技能设计统一的英文命名（kebab-case）和版本号
  - 为每个技能编写 description，包含触发场景和使用说明
  - 设计每个技能的 shortcut 命令（1-2 个）
  - 建立技能名与原始 .txt 文件的映射关系
- **Acceptance Criteria Addressed**: [AC-1, AC-2]
- **Test Requirements**:
  - `programmatic` TR-1.1: 13 个技能全部有唯一的英文名称，命名风格统一
  - `programmatic` TR-1.2: 每个技能的 description 包含"当用户需要...时使用"模式
  - `human-judgement` TR-1.3: 命名和描述清晰准确，无歧义
- **Notes**: 参考 TRAE skill 的命名规范，使用 kebab-case，前缀统一为 skills2-

## [x] Task 2: 技能内容标准化转换
- **Priority**: high
- **Depends On**: [Task 1]
- **Description**: 
  - 将 13 个 .txt 文件转换为 SKILL.md 格式
  - 每个文件包含 YAML front matter（name, version, description, triggers）
  - 原始提示词内容完整保留在正文中，适当添加 Markdown 标题分层
  - 添加"快速开始"或"使用方式"说明部分
- **Acceptance Criteria Addressed**: [AC-1, AC-3, AC-6]
- **Test Requirements**:
  - `programmatic` TR-2.1: 生成 13 个 SKILL.md 文件，YAML 格式合法可解析
  - `programmatic` TR-2.2: 每个文件的正文内容与原始 .txt 文件相似度 >= 95%（核心内容无遗漏）
  - `human-judgement` TR-2.3: Markdown 排版清晰，标题层级合理，便于阅读
- **Notes**: 不修改原始提示词的核心逻辑和内容，仅做格式转换和结构化处理

## [x] Task 3: 技能包目录结构与索引
- **Priority**: high
- **Depends On**: [Task 2]
- **Description**: 
  - 设计技能包目录结构（skills/ 目录下放每个技能）
  - 创建 README.md 作为总索引，列出所有技能
  - 创建 skills.json 机器可读索引，包含技能元数据
  - 添加 package.json 或类似的包描述文件
- **Acceptance Criteria Addressed**: [AC-4]
- **Test Requirements**:
  - `programmatic` TR-3.1: README.md 列出全部 13 个技能，包含名称、命令、简述
  - `programmatic` TR-3.2: skills.json 格式正确，包含所有技能的元数据
  - `human-judgement` TR-3.3: 目录结构清晰，易于理解和维护
- **Notes**: 目录结构参考 TRAE plugins 和 superpowers 的组织方式

## [x] Task 4: CLI 命令行工具实现
- **Priority**: medium
- **Depends On**: [Task 3]
- **Description**: 
  - 使用 Shell 脚本实现 `skills2` CLI 命令
  - 支持子命令：`list`（列出所有技能）、`show <name>`（显示技能详情）、`copy <name>`（复制技能到剪贴板）
  - 支持 `--help` 查看帮助
  - 脚本零依赖，使用系统自带工具（awk, sed, grep 等）
- **Acceptance Criteria Addressed**: [AC-5]
- **Test Requirements**:
  - `programmatic` TR-4.1: `skills2 list` 正确列出所有 13 个技能
  - `programmatic` TR-4.2: `skills2 show <name>` 正确显示指定技能内容
  - `programmatic` TR-4.3: `skills2 --help` 显示帮助信息
  - `human-judgement` TR-4.4: CLI 输出格式清晰易读
- **Notes**: 优先使用 Shell 脚本实现，保证零依赖和跨平台（macOS/Linux）

## [x] Task 5: 安装脚本与部署
- **Priority**: medium
- **Depends On**: [Task 4]
- **Description**: 
  - 创建 install.sh 一键安装脚本
  - 支持自定义安装路径，默认安装到 ~/.skills2/
  - 自动将 CLI 工具添加到 PATH（可选）
  - 提供卸载脚本 uninstall.sh
- **Acceptance Criteria Addressed**: [AC-5]
- **Test Requirements**:
  - `programmatic` TR-5.1: install.sh 能成功安装技能包和 CLI 工具
  - `programmatic` TR-5.2: 安装后 `skills2` 命令可直接使用
  - `programmatic` TR-5.3: uninstall.sh 能完整卸载，不留残留
- **Notes**: 安装脚本需兼容 bash 和 zsh

## [ ] Task 6: 使用文档与示例
- **Priority**: low
- **Depends On**: [Task 3]
- **Description**: 
  - 编写详细的使用说明文档
  - 提供各平台使用指南（TRAE、Claude、ChatGPT 等）
  - 添加常见问题 FAQ
  - 提供技能调用示例
- **Acceptance Criteria Addressed**: [AC-6]
- **Test Requirements**:
  - `human-judgement` TR-6.1: 文档清晰易懂，新手能快速上手
  - `human-judgement` TR-6.2: 覆盖至少 3 个主流 AI 平台的使用说明
- **Notes**: 文档放在 docs/ 目录下

## [x] Task 7: 整体测试与验证
- **Priority**: high
- **Depends On**: [Task 2, Task 3, Task 4, Task 5]
- **Description**: 
  - 完整测试所有技能的 YAML 格式
  - 测试 CLI 工具所有命令
  - 验证原始内容完整性
  - 端到端安装测试
- **Acceptance Criteria Addressed**: [AC-1, AC-3, AC-4, AC-5]
- **Test Requirements**:
  - `programmatic` TR-7.1: 所有 13 个 SKILL.md 的 YAML front matter 格式正确
  - `programmatic` TR-7.2: CLI list/show/copy 命令全部正常工作
  - `programmatic` TR-7.3: 安装/卸载脚本正常工作
  - `human-judgement` TR-7.4: 技能内容完整，格式排版良好
- **Notes**: 这是最终验证任务，确保所有功能正常
