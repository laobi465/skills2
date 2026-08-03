# Skills2 技能包

面向 AI 智能体的全栈开发辅助技能集合，将 14 个 AI 提示词标准化为跨平台通用技能，覆盖需求分析、开发、调试、部署全流程。

## 功能特点

- **14 个专业技能**，覆盖软件开发生命周期全流程
- **核心规则自动加载**，防AI幻觉+禁止硬编码+env安全规范每次对话强制生效
- **CLI 命令行工具**，`skills2` 命令一键管理，零依赖纯 Bash 实现
- **跨平台通用**，纯 Markdown 格式，兼容 TRAE / Claude / ChatGPT / Cursor 等
- **不绑定技术栈**，支持任意前后端框架，用户指定即适配
- **一键安装**，`./scripts/install.sh` 自动配置 PATH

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
| 11 | page-prototype-design | 页面原型设计 | `prototype` / `design-prototype` | 设计页面原型、UI原型、页面布局设计，支持用户指定任意设计风格，覆盖登录页、仪表盘、列表管理页等全类型页面 |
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

## 安装教程

### 方式一：一键安装（推荐）

适用于 macOS / Linux / WSL 环境，自动配置 PATH，安装后可直接使用 `skills2` 命令。

```bash
# 1. 克隆仓库
git clone https://github.com/laobi465/skills2.git
cd skills2

# 2. 一键安装（默认安装到 ~/.skills2/）
./scripts/install.sh

# 3. 让 PATH 配置生效（二选一）
source ~/.bashrc      # bash 用户
source ~/.zshrc       # zsh 用户

# 4. 验证安装
skills2 --version
# 输出: skills2 version 1.0.0
```

**自定义安装路径**：

```bash
./scripts/install.sh /opt/skills2          # 安装到指定目录
./scripts/install.sh ~/my-tools/skills2    # 安装到自定义目录
```

### 方式二：手动安装

适合想手动控制安装过程，或不方便运行脚本的用户。

```bash
# 1. 克隆仓库
git clone https://github.com/laobi465/skills2.git

# 2. 复制到目标目录
cp -r skills2 ~/.skills2

# 3. 添加 PATH（手动编辑 shell 配置文件）
echo 'export PATH="$HOME/.skills2/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc

# 4. 添加可执行权限（如需要）
chmod +x ~/.skills2/bin/skills2

# 5. 验证
skills2 list
```

### 方式三：直接使用（免安装）

不想安装？可以直接进入仓库目录使用：

```bash
git clone https://github.com/laobi465/skills2.git
cd skills2
./bin/skills2 list
./bin/skills2 show prd
```

### 卸载

```bash
# 一键卸载（清理文件 + 移除 PATH 配置）
./scripts/uninstall.sh

# 自定义路径卸载
./scripts/uninstall.sh /opt/skills2
```

### 安装要求

| 项目 | 要求 | 说明 |
|------|------|------|
| 操作系统 | macOS / Linux / WSL | Windows 用户建议使用 WSL 或 Git Bash |
| Shell | Bash 或 Zsh | 系统自带，无需额外安装 |
| Git | 已安装 | 用于克隆仓库 |
| 依赖 | 无 | CLI 工具零依赖，纯 Shell 实现 |
| 剪贴板（可选） | xclip / xsel / pbcopy | 仅 `copy` 命令需要，未安装不影响其他功能 |

### 常见安装问题

<details>
<summary><b>Q: 提示 "Permission denied" 权限不足？</b></summary>

```bash
chmod +x bin/skills2 scripts/install.sh scripts/uninstall.sh
```
</details>

<details>
<summary><b>Q: 安装后命令找不到 "command not found: skills2"？</b></summary>

```bash
# 方法1：重新加载配置
source ~/.bashrc    # 或 source ~/.zshrc

# 方法2：检查 PATH 是否包含 bin 目录
echo $PATH | grep skills2

# 方法3：手动添加
echo 'export PATH="$HOME/.skills2/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```
</details>

<details>
<summary><b>Q: Windows 用户如何使用？</b></summary>

推荐两种方式：
1. **WSL（推荐）**：在 WSL 中按正常流程安装
2. **Git Bash**：在 Git Bash 中运行 `./bin/skills2 list`
</details>

<details>
<summary><b>Q: `copy` 命令报错？</b></summary>

`copy` 命令依赖系统剪贴板工具，请安装其中之一：
```bash
# Ubuntu / Debian
sudo apt install xclip

# CentOS / RHEL
sudo yum install xclip

# macOS（自带 pbcopy，无需安装）
```
</details>

## 使用方式

### 1. CLI 命令行使用

```bash
# 列出所有技能
skills2 list

# 查看技能详情（支持技能名或触发词）
skills2 show prd              # 按技能名查找
skills2 show bug-debug        # 按触发词查找

# 复制技能内容到剪贴板（用于粘贴到 AI 对话）
skills2 copy code-review

# 核心规则（防AI幻觉+禁止硬编码+env安全规范）
skills2 core                  # 查看核心规则全文
skills2 core-copy             # 复制核心规则到剪贴板

# 查看帮助
skills2 --help
```

### 2. 配合 AI 平台使用

**TRAE IDE**：将 `skills/` 目录配置为技能目录，原生支持自动触发。

**Claude / ChatGPT / 其他 AI**：
```bash
# 复制技能内容
skills2 copy prd

# 粘贴到 AI 对话框，即可激活该技能
```

### 3. 使用场景示例

```bash
# 场景1：新项目启动，先做需求访谈
skills2 copy interview
# → 粘贴到 AI 对话，开始需求访谈

# 场景2：需求明确后，生成 PRD
skills2 copy prd
# → 粘贴到 AI 对话，自动生成完整 PRD 文档

# 场景3：开发完成后，代码评审
skills2 copy review
# → 粘贴到 AI 对话，进行生产级代码审计

# 场景4：遇到 Bug，深度调试
skills2 copy bug-debug
# → 粘贴到 AI 对话，按全流程排查 Bug
```

## 平台兼容性

| 平台 | 兼容性 | 使用方式 | 说明 |
|------|--------|----------|------|
| TRAE IDE | ✓ 完全支持 | 配置 skills 目录 | 原生 skill 机制，自动触发 |
| Claude | ✓ 支持 | `copy` + 粘贴 | 复制技能内容到对话框 |
| ChatGPT | ✓ 支持 | `copy` + 粘贴 | 复制技能内容到对话框 |
| Cursor | ✓ 支持 | `copy` + 粘贴 | 复制技能内容到对话框 |
| CLI 环境 | ✓ 支持 | `skills2` 命令 | 直接查看/管理技能 |
| Windows | ○ 需适配 | WSL / Git Bash | 推荐使用 WSL 环境 |

## 目录结构

```
skills2/
├── CORE_RULES.md              # 核心规则（防AI幻觉+禁止硬编码+env安全规范）
├── README.md                  # 项目说明
├── skills.json                # 机器可读技能索引
├── package.json               # 包描述
├── bin/
│   └── skills2                # CLI 命令行工具
├── docs/
│   ├── auto-load.md           # 各平台自动加载配置指南
│   └── usage.md               # 使用文档
├── scripts/
│   ├── install.sh             # 安装脚本
│   └── uninstall.sh           # 卸载脚本
└── skills/                    # 14 个技能目录
    ├── bug-debugging/SKILL.md
    ├── github-workflow/SKILL.md
    ├── prd-generation/SKILL.md
    ├── interactive-learning/SKILL.md
    ├── code-review/SKILL.md
    ├── agent-handover/SKILL.md
    ├── code-self-check/SKILL.md
    ├── development-workflow/SKILL.md
    ├── anti-hallucination/SKILL.md
    ├── requirements-interview/SKILL.md
    ├── page-prototype-design/SKILL.md
    ├── project-init/SKILL.md
    ├── no-hardcoding/SKILL.md
    └── env-security/SKILL.md
```

## License

MIT
