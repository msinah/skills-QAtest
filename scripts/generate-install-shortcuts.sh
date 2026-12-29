#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SKILLS_ROOT="$REPO_ROOT/skills"
TARGET_ROOT="$REPO_ROOT/installers"

TOOLS=(codex cursor claudecode kiro opencode trae)
LANGS=(zh en)

SKILL_FILTER="all"
if [[ "${1:-}" == "--skill" && $# == 2 ]]; then
  SKILL_FILTER="$2"
elif [[ $# != 0 ]]; then
  echo "Usage: bash scripts/generate-install-shortcuts.sh [--skill NAME]" >&2
  exit 1
fi
if [[ ! "$SKILL_FILTER" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
  echo "Invalid skill name: $SKILL_FILTER" >&2
  exit 1
fi

mkdir -p "$TARGET_ROOT"

write_mac_script() {
  local lang="$1"
  local skill="$2"
  local tool="$3"
  local file="$4"

  cat >"$file" <<EOF
#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="\$(cd "\$(dirname "\${BASH_SOURCE[0]}")" && pwd)"
LOCAL_REPO_ROOT="\$(cd "\$SCRIPT_DIR/../../../../" && pwd)"

if [[ -x "\$LOCAL_REPO_ROOT/install-skills-mac.sh" ]]; then
  exec bash "\$LOCAL_REPO_ROOT/install-skills-mac.sh" --tool "$tool" --lang "$lang" --skill "$skill" "\$@"
fi

echo "Installer wrapper not found: \$LOCAL_REPO_ROOT/install-skills-mac.sh" >&2
exit 1
EOF
  chmod +x "$file"
}

write_windows_script() {
  local lang="$1"
  local skill="$2"
  local tool="$3"
  local file="$4"

  cat >"$file" <<EOF
\$ScriptDir = Split-Path -Parent \$MyInvocation.MyCommand.Path
\$LocalRepoRoot = Resolve-Path (Join-Path \$ScriptDir "..\..\..\..") -ErrorAction SilentlyContinue
\$LocalScript = if (\$LocalRepoRoot) { Join-Path \$LocalRepoRoot "install-skills-windows.ps1" } else { \$null }

if (\$LocalScript -and (Test-Path \$LocalScript)) {
  & \$LocalScript -Tool "$tool" -Lang "$lang" -Skill "$skill" @args
  exit \$LASTEXITCODE
}

Write-Error "Installer wrapper not found: \$LocalScript"
exit 1
EOF
}

skill_count=0
script_count=0

for lang in "${LANGS[@]}"; do
  while IFS= read -r skill_dir; do
    [[ -n "$skill_dir" ]] || continue
    skill_name="$(basename "$skill_dir")"
    [[ "$SKILL_FILTER" == "all" || "$skill_name" == "$SKILL_FILTER" ]] || continue
    ((skill_count+=1))

    mac_dir="$TARGET_ROOT/$lang/$skill_name/mac"
    windows_dir="$TARGET_ROOT/$lang/$skill_name/windows"
    mkdir -p "$mac_dir" "$windows_dir"

    for tool in "${TOOLS[@]}"; do
      write_mac_script "$lang" "$skill_name" "$tool" "$mac_dir/$tool.sh"
      write_windows_script "$lang" "$skill_name" "$tool" "$windows_dir/$tool.ps1"
      ((script_count+=2))
    done
  done < <(find "$SKILLS_ROOT/$lang" -mindepth 2 -maxdepth 2 -type d | sort)
done

if [[ "$skill_count" == 0 ]]; then
  echo "Skill not found: $SKILL_FILTER" >&2
  exit 1
fi

# Report the generated files actually present, including selective invocations.
total_skills=0
total_scripts=0
for lang in "${LANGS[@]}"; do
  for skill_dir in "$TARGET_ROOT/$lang"/*; do
    [[ -f "$skill_dir/mac/codex.sh" ]] || continue
    ((total_skills+=1))
    for file in "$skill_dir"/mac/*.sh "$skill_dir"/windows/*.ps1; do
      [[ -f "$file" ]] || continue
      ((total_scripts+=1))
    done
  done
done

cat >"$TARGET_ROOT/README.md" <<EOF
# Skill Installers

This directory contains one-click installers for every skill.

Generated directory: edit \`scripts/generate-install-shortcuts.sh\`, then regenerate this directory instead of hand-editing installer files.

Structure:

\`\`\`
installers/{lang}/{skill-name}/{os}/{tool-script}
\`\`\`

Examples:

- \`installers/zh/functional-testing/mac/codex.sh\`
- \`installers/zh/functional-testing/windows/codex.ps1\`
- \`installers/en/discover-testing/mac/trae.sh\`
- \`installers/en/discover-testing/windows/claudecode.ps1\`

Supported tools:

- codex
- cursor
- claudecode
- kiro
- opencode
- trae

Supported systems:

- mac
- windows

Generated skills: $total_skills
Generated scripts: $total_scripts
EOF

echo "generated_skills=$skill_count"
echo "generated_scripts=$script_count"
