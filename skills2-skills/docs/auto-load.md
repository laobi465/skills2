# 核心规则自动加载配置指南

> 核心规则文件位置：技能包根目录的 `CORE_RULES.md`，整合了三条强制规则（防 AI 幻觉、禁止硬编码、env 配置安全规范），需在每次 AI 对话开始时自动加载，全程生效。

## CLI 快捷命令

```bash
skills2 core         # 输出核心规则全文
skills2 core-copy    # 复制核心规则到剪贴板
```

> 若未安装剪贴板工具（xclip / xsel / pbcopy），`core-copy` 会提示安装。可改用 `skills2 core > /path/to/file.md` 导出后手动复制。

---

## 1. TRAE IDE

TRAE IDE 原生支持 skill 机制与系统提示词配置，推荐通过以下两种方式之一加载核心规则。

### 方式一：项目级系统提示词（推荐）

1. 打开 TRAE IDE，加载目标项目。
2. 进入项目设置 → `Rules` / `System Prompt` 配置面板。
3. 执行以下命令获取核心规则全文：

   ```bash
   skills2 core
   ```

4. 将输出内容完整粘贴到项目级 System Prompt 输入框，保存。
5. 此后该项目内所有对话自动加载核心规则。

### 方式二：全局级系统提示词

1. 打开 TRAE IDE 设置中心 → `Global Rules` / `User System Prompt`。
2. 运行 `skills2 core-copy` 复制核心规则到剪贴板。
3. 粘贴到全局 System Prompt 输入框并保存。
4. 全局生效，所有项目对话自动应用核心规则。

### 方式三：通过 skill 机制加载

将 `CORE_RULES.md` 注册为 TRAE skill 资源，IDE 启动时自动注入到对话上下文。具体注册路径以 TRAE IDE 当前版本文档为准。

---

## 2. Claude (claude.ai / Claude Desktop)

通过 Custom Instructions 或 System Prompt 功能加载核心规则。

### 操作步骤

1. 在终端运行以下命令复制核心规则：

   ```bash
   skills2 core-copy
   ```

   或手动执行：

   ```bash
   cat $(dirname $(which skills2))/../skills2-skills/CORE_RULES.md
   ```

2. 打开 Claude 客户端：
   - **claude.ai**：点击左下角头像 → `Settings` → `Profile` → `Custom Instructions`。
   - **Claude Desktop**：进入 `Settings` → `Personalization` → `Custom Instructions`。
3. 将核心规则内容粘贴到 `Custom Instructions` 输入框。
4. 保存设置。后续每次新建对话自动应用。

> Claude Desktop 若使用 MCP / Plugin 形式接入，可将 `CORE_RULES.md` 作为系统提示词资源传入对应配置。

---

## 3. ChatGPT (chatgpt.com)

通过 Custom Instructions 功能加载核心规则。

### 操作步骤

1. 在终端运行：

   ```bash
   skills2 core-copy
   ```

   将核心规则复制到剪贴板。

2. 打开 [chatgpt.com](https://chatgpt.com)，登录账号。
3. 点击左下角头像 → `Settings`。
4. 选择 `Customization` → `Custom instructions`。
5. 在 `How would you like ChatGPT to respond?`（或第二个输入框）中粘贴核心规则内容。
6. 打开右上角开关启用 Custom instructions，保存。

> 启用后，所有新建对话自动注入核心规则。如需临时关闭，可在同一面板切换开关。

---

## 4. Cursor

通过 `Rules for AI` 设置项或项目根目录 `.cursorrules` 文件加载核心规则。

### 方式一：使用 Rules for AI（全局生效）

1. 运行命令复制核心规则：

   ```bash
   skills2 core-copy
   ```

2. 打开 Cursor → `Settings` → `General` → `Rules for AI`。
3. 将核心规则内容粘贴到 Rules for AI 输入框并保存。
4. 全局所有项目对话自动应用。

### 方式二：使用 .cursorrules 文件（项目级生效）

1. 在项目根目录创建 `.cursorrules` 文件：

   ```bash
   cd /your/project
   skills2 core > .cursorrules
   ```

2. Cursor 打开该项目时会自动读取 `.cursorrules` 并注入到对话上下文。
3. 如需手动编辑，直接打开 `.cursorrules` 文件修改内容。

> 建议将 `.cursorrules` 加入版本控制，保证团队成员共享同一套核心规则。

---

## 5. 通用方法（适用于所有平台）

适用于不支持持久化系统提示词的平台，或临时使用场景。

### 方法一：对话前粘贴

1. 每次开始新对话前，运行：

   ```bash
   skills2 core-copy
   ```

2. 在对话输入框开头直接粘贴（Cmd+V / Ctrl+V）。
3. 发送后再继续提出实际需求，确保核心规则先生效。

### 方法二：手动复制 CORE_RULES.md

1. 直接打开技能包根目录的 `CORE_RULES.md` 文件：

   ```bash
   cat /path/to/skills2-skills/CORE_RULES.md
   ```

2. 全选复制内容。
3. 粘贴到对话开头作为本次对话的约束上下文。

### 方法三：导出为文件后引用

```bash
skills2 core > ~/core-rules.md   # 导出到用户目录
```

随后在任意对话中引用该文件内容，或上传到支持文件附件的 AI 平台作为上下文输入。

---

## 验证核心规则是否生效

配置完成后，可在任意 AI 平台发起以下测试对话确认规则已加载：

1. **防幻觉测试**：询问一个不存在的 API 或函数，AI 应回复"不知道"或标注"待核实"，不编造内容。
2. **硬编码测试**：让 AI 生成一段访问数据库的代码，AI 应将连接参数抽离到环境变量或配置文件，不出现明文密码、写死 URL。
3. **env 规范测试**：让 AI 生成 `.env` 模板，AI 应只输出白名单参数（数据库、Redis、APP 基础运行参数），第三方密钥仅注释占位。

如以上三点均符合预期，说明核心规则已成功自动加载并全程生效。
