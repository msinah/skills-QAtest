#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
CLI_VERSION="1.7.0"
CLI_PACKAGE="${SKILLS_CLI_PACKAGE:-msinah/skills-QAtest}"
REPRESENTATIVE_SKILLS=(
  requirements-analysis
  functional-testing
  api-testing
  performance-testing
  ai-agent-testing
  release-testing-workflow
  erp-qa-workflow
  skill-change-verification
)

python3 "${SCRIPT_DIR}/check_skills_cli_compatibility.py" \
  --skills-root "${REPO_ROOT}/skills" \
  --fail-on-findings \
  "$@"

TMP_ROOT="$(cd "${TMPDIR:-/tmp}" && pwd)"
CLI_OUTPUT="$(mktemp "${TMP_ROOT}/awesome-qa-skills-cli-discovery.XXXXXX")"
SMOKE_PROJECT="$(mktemp -d "${TMP_ROOT}/awesome-qa-skills-cli-project.XXXXXX")"
cleanup() {
  [[ "$CLI_OUTPUT" == "$TMP_ROOT"/awesome-qa-skills-cli-discovery.* ]] && rm -f "$CLI_OUTPUT"
  [[ "$SMOKE_PROJECT" == "$TMP_ROOT"/awesome-qa-skills-cli-project.* ]] && rm -rf "$SMOKE_PROJECT"
}
trap cleanup EXIT

run_cli() {
  npx --yes "skills@${CLI_VERSION}" "$@"
}

echo "[skills-cli] Discovering representative Skills with skills@${CLI_VERSION} from ${CLI_PACKAGE}"
(
  cd "${SMOKE_PROJECT}"
  run_cli add "${CLI_PACKAGE}" --list
) >"${CLI_OUTPUT}" 2>&1
grep -E "Found [0-9]+ skills|erp-qa-workflow" "${CLI_OUTPUT}"
for skill in "${REPRESENTATIVE_SKILLS[@]}"; do
  if ! grep -Fq "${skill}" "${CLI_OUTPUT}"; then
    echo "[skills-cli] missing representative Skill in CLI discovery: ${skill}" >&2
    exit 1
  fi
done

echo "[skills-cli] Installing English functional-testing into an isolated project Codex target"
(
  cd "${SMOKE_PROJECT}"
  run_cli add "${CLI_PACKAGE}" --skill functional-testing -a codex -y
)

INSTALLED_SKILL="${SMOKE_PROJECT}/.agents/skills/functional-testing/SKILL.md"
test -f "${INSTALLED_SKILL}"
grep -Fxq "name: functional-testing" "${INSTALLED_SKILL}"
grep -Fxq "# Functional Testing (English)" "${INSTALLED_SKILL}"
echo "[skills-cli] English functional-testing smoke passed"


echo "[skills-cli] Installing English ERP execution workflow in the isolated project"
(
  cd "${SMOKE_PROJECT}"
  run_cli add "${CLI_PACKAGE}" --skill erp-qa-workflow -a codex -y
)
ERP_SKILL="${SMOKE_PROJECT}/.agents/skills/erp-qa-workflow"
grep -Fxq "# ERP QA Execution Workflow" "$ERP_SKILL/SKILL.md"
test -f "$ERP_SKILL/references/execution.md"
test -f "$ERP_SKILL/references/review-rules.md"
test -f "$ERP_SKILL/agents/openai.yaml"
test ! -f "$ERP_SKILL/references/local-codex-agents.md"

echo "[skills-cli] Installing Chinese ERP execution workflow in a separate project"
mkdir "$SMOKE_PROJECT/chinese"
(
  cd "$SMOKE_PROJECT/chinese"
  run_cli add "$REPO_ROOT/skills/zh" --skill erp-qa-workflow -a codex -y
)
grep -Fxq "# ERP 测试执行工作流" "$SMOKE_PROJECT/chinese/.agents/skills/erp-qa-workflow/SKILL.md"
echo "[skills-cli] ERP workflow English/Chinese install smoke passed"
