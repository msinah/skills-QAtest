<div align="right"><a href="ERP_QA_WORKFLOW_EN.md">English</a></div>

# ERP 测试执行工作流：安装与适配

`erp-qa-workflow` 将需求/评审规则、用例设计、QA 数据、UI/API 执行、异常查日志和 XMind 回写串联起来。仅设计、只读排查和续测也可单独使用。它提供工作规范，实际连接与业务操作由当前 Agent 和已授权工具执行。

## 安装一个语言版本

```bash
# 中文；按客户端选择 -a codex / cursor / claude-code 等目标
npx --yes skills@1.7.0 add https://github.com/msinah/skills-QAtest/tree/main/skills/zh --skill erp-qa-workflow -a codex

# 英文
npx --yes skills@1.7.0 add msinah/skills-QAtest --skill erp-qa-workflow -a codex
```

也可在克隆仓库根目录使用现有安装器，先预览：

```powershell
.\install-skills-windows.ps1 -Tool codex -Lang zh -Skill erp-qa-workflow -DryRun
.\install-skills-windows.ps1 -Tool codex -Lang zh -Skill erp-qa-workflow
```

```bash
bash ./install-skills-mac.sh --tool cursor --lang zh --skill erp-qa-workflow --dry-run
bash ./install-skills-mac.sh --tool cursor --lang zh --skill erp-qa-workflow
```

同一客户端建议只安装一种语言，EN/ZH 共享 canonical name。CLI 使用 `claude-code`，仓库脚本使用 `claudecode`/`claude`，二者参数名称不要混用。也可完整复制叶子技能目录；修改后重新载入客户端。

## 工具适配

| 客户端 | 仓库安装器参数 | 提供的文件/方式 |
| --- | --- | --- |
| Codex | `codex` | 标准 SKILL.md、agents/openai.yaml、Windows/macOS/Linux 安装入口 |
| Cursor | `cursor` | 同一独立技能包，安装到该工具的 skills 根目录 |
| Claude Code | `claudecode` 或 `claude` | 同一技能包，无需写入权限绕过配置 |
| Kiro | `kiro` | 复用仓库对应安装入口 |
| OpenCode | `opencode` | 复用仓库对应安装入口 |
| Trae | `trae` | 复用仓库对应安装入口 |

单技能快捷安装器见 [中文入口](../../installers/zh/erp-qa-workflow/)。安装脚本复制成功、结构检查和 CLI 兼容性验证不代表六种客户端均已完成实机业务验收；实际发现路径、会话权限及工具连接应在使用者客户端核实。

## 接入自己的环境

- 使用技能内的 [环境适配说明](../../skills/zh/testing-workflows/erp-qa-workflow/references/environment.md)与[无凭据模板](../../skills/zh/testing-workflows/erp-qa-workflow/assets/environment.example.md)，私有配置保存在仓库外。
- 文档、数据库、日志、浏览器工具按当前能力发现，不固定某个 MCP 前缀。按任务需要提供授权；安装本身不安装这些工具、不迁移登录态。
- 需求分析/用例 Skill 可组合，缺少可选 Skill 时有内置同阶段规则。完整测试仍需实际的环境、数据和工具访问能力。
- 公共包不携带本机账号、密码、内部知识库链接、测试域名或含认证信息的用户说明。

## 使用与验证

从 [启动示例](../../skills/zh/testing-workflows/erp-qa-workflow/examples/start.md)选择设计、实际执行或只读排查。续测沿用当前台账和原 Case ID；没有实测证据不报通过。

每种语言附六个评测用例，覆盖设计、信息缺失、只读边界、异步验收、规则变更和 XMind 来源。运行方式：

```bash
bash scripts/run_skill_eval.sh skills/zh/testing-workflows/erp-qa-workflow/evals/eval.yaml
```

需要本机安装 skill-up 与可用 Agent engine。评测文件存在/可解析不等于模型评测已通过，也不等于真实 ERP 验收；交付时按实际完成情况报告。

Windows 行为评测需要 Git Bash；可通过进程环境变量 `SKILL_UP_BASH` 指定本机 Bash 可执行文件，随后运行上述 `skill-up` 命令。
