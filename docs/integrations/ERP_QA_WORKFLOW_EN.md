<div align="right"><a href="ERP_QA_WORKFLOW.md">中文</a></div>

# ERP QA execution workflow: installation and adaptation

`erp-qa-workflow` coordinates requirements/reviews, case design, QA data, UI/API execution, proactive log diagnosis, and XMind results. Design-only, read-only diagnosis, and resumption can be used separately. The Skill supplies a working contract; the current Agent and authorized tools perform actual connections and business operations.

## Install one language

```bash
# English; select the client's target agent
npx --yes skills@1.7.0 add msinah/skills-QAtest --skill erp-qa-workflow -a codex

# Chinese
npx --yes skills@1.7.0 add https://github.com/msinah/skills-QAtest/tree/main/skills/zh --skill erp-qa-workflow -a codex
```

From a cloned repository, preview and install with existing wrappers:

```powershell
.\install-skills-windows.ps1 -Tool codex -Lang en -Skill erp-qa-workflow -DryRun
.\install-skills-windows.ps1 -Tool codex -Lang en -Skill erp-qa-workflow
```

```bash
bash ./install-skills-mac.sh --tool cursor --lang en --skill erp-qa-workflow --dry-run
bash ./install-skills-mac.sh --tool cursor --lang en --skill erp-qa-workflow
```

Install one language per target: EN/ZH share a canonical name. The CLI agent is `claude-code`; repository wrappers use `claudecode`/`claude`. Do not mix these argument names. Alternatively copy the complete leaf Skill directory and reload the client.

## Tool adaptation

| Client | Repository installer argument | Provided mechanism |
| --- | --- | --- |
| Codex | `codex` | Standard SKILL.md, agents/openai.yaml, Windows/macOS/Linux wrappers |
| Cursor | `cursor` | Same independent package under the tool's skills root |
| Claude Code | `claudecode` or `claude` | Same package; no permission-bypass settings |
| Kiro | `kiro` | Existing repository installer target |
| OpenCode | `opencode` | Existing repository installer target |
| Trae | `trae` | Existing repository installer target |

See [English shortcuts](../../installers/en/erp-qa-workflow/). Successful copying, static validation, and CLI compatibility do not establish live business acceptance in all six clients. Verify discovery paths, session permissions, and connections in the actual client.

## Connect your environment

- Use the [environment guide](../../skills/en/testing-workflows/erp-qa-workflow/references/environment.md) and [credential-free template](../../skills/en/testing-workflows/erp-qa-workflow/assets/environment.example.md), keeping private configuration outside the repository.
- Discover available document, database, log, and browser tools rather than hardcoding MCP prefixes. Installation does not install those tools, migrate sessions, or grant business writes.
- Optional requirement/case Skills can be composed; built-in stage requirements provide a fallback. Actual execution still requires real access, data, and tools.
- Public packages contain no local accounts/passwords, internal knowledge links, test domains, or credential-bearing user instructions.

## Use and validate

Choose design, execution, or read-only diagnosis from the [starting examples](../../skills/en/testing-workflows/erp-qa-workflow/examples/start.md). Resume the current ledger with stable Case IDs; do not report passes without evidence.

Six cases per language cover design, missing input, read-only boundaries, asynchronous acceptance, rule revisions, and XMind provenance:

```bash
bash scripts/run_skill_eval.sh skills/en/testing-workflows/erp-qa-workflow/evals/eval.yaml
```

This requires skill-up and an available Agent engine. Present or parseable eval files do not prove a passed model evaluation or live ERP acceptance. Report actual verification scope.

Behavior evaluation on Windows requires Git Bash. Set the process environment variable `SKILL_UP_BASH` to its executable before running the evaluation command.
