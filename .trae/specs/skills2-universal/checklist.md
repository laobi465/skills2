# Skills2 通用技能包 - Verification Checklist

## 技能文件完整性检查
- [x] Checkpoint 1: 技能包中包含恰好 13 个 SKILL.md 文件，不多不少
- [x] Checkpoint 2: 每个 SKILL.md 文件都有合法的 YAML front matter（包含 name, version, description 字段）
- [x] Checkpoint 3: 每个技能的 name 字段唯一且使用 kebab-case 命名
- [x] Checkpoint 4: 每个技能的 description 包含"当用户需要...时使用"的触发场景描述
- [x] Checkpoint 5: 每个技能的版本号统一为 1.0.0

## 内容完整性检查
- [x] Checkpoint 6: 每个技能的正文内容与对应原始 .txt 文件的核心内容一致，无关键信息遗漏
- [x] Checkpoint 7: 技能内容使用 Markdown 格式排版，标题层级清晰
- [x] Checkpoint 8: 原始提示词中的编号列表、分点说明等结构在转换后保持完整

## 索引文件检查
- [x] Checkpoint 9: README.md 存在且包含所有 13 个技能的列表
- [x] Checkpoint 10: README.md 中的技能列表包含名称、命令、简要说明三列
- [x] Checkpoint 11: skills.json 存在且格式合法（可被 JSON 解析器解析）
- [x] Checkpoint 12: skills.json 中包含所有 13 个技能的元数据

## CLI 工具检查
- [x] Checkpoint 13: `skills2 --help` 命令正常输出帮助信息
- [x] Checkpoint 14: `skills2 list` 命令列出全部 13 个技能
- [x] Checkpoint 15: `skills2 show <skill-name>` 能正确显示指定技能的完整内容
- [x] Checkpoint 16: `skills2 show` 对不存在的技能名给出友好的错误提示
- [x] Checkpoint 17: `skills2 copy <skill-name>` 能将技能内容复制到系统剪贴板（如系统支持）

## 安装脚本检查
- [x] Checkpoint 18: install.sh 脚本可正常执行，无语法错误
- [x] Checkpoint 19: 运行 install.sh 后，技能文件被正确复制到目标目录
- [x] Checkpoint 20: 运行 install.sh 后，`skills2` 命令可在终端中直接调用
- [x] Checkpoint 21: uninstall.sh 脚本可正常执行，能完整移除安装的文件

## 跨平台兼容性检查
- [x] Checkpoint 22: 所有 SKILL.md 文件为纯文本 Markdown 格式，不包含任何平台专有语法
- [x] Checkpoint 23: 技能内容可在普通文本编辑器中正常打开和阅读
- [x] Checkpoint 24: YAML front matter 格式标准，可被常见 YAML 解析器正确解析

## 目录结构检查
- [x] Checkpoint 25: 技能包根目录结构清晰，包含 skills/、bin/、docs/ 等标准目录
- [x] Checkpoint 26: 每个技能独立一个目录，目录名与技能 name 字段一致
- [x] Checkpoint 27: 所有脚本文件具有可执行权限
