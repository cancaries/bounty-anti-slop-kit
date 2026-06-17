#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

echo "Validating Bounty Anti-Slop Kit at $REPO_ROOT"

required=(
  "README.md"
  "LICENSE"
  "DISCLAIMER.md"
  "CONTRIBUTING.md"
  "SECURITY.md"
  "CODE_OF_CONDUCT.md"
  "PROJECT_SCOPE.md"
  "SUPPORT.md"
  "docs/index.html"
  "docs/demo.md"
  "docs/adoption-playbook.md"
  "docs/customization-guide.md"
  "docs/limitations.md"
  "files/BOUNTY-RULES.md"
  "files/CONTRIBUTING-AI.md"
  "files/MAINTAINER-CANNED-REPLIES.md"
  "files/labels.json"
  "files/.github/PULL_REQUEST_TEMPLATE.md"
  "files/.github/ISSUE_TEMPLATE/bounty.yml"
  "files/.github/copilot-instructions.md"
  "files/.github/workflows/pr-evidence-check.yml.example"
  "scripts/install.ps1"
  "scripts/install.sh"
)

for path in "${required[@]}"; do
  if [ ! -f "$REPO_ROOT/$path" ]; then
    echo "Missing required file: $path" >&2
    exit 1
  fi
done

if [ -n "${PYTHON_BIN:-}" ]; then
  :
elif command -v python3 >/dev/null 2>&1; then
  PYTHON_BIN="python3"
elif command -v python >/dev/null 2>&1; then
  PYTHON_BIN="python"
else
  echo "Python is required to validate labels.json" >&2
  exit 1
fi

LABELS_JSON="$REPO_ROOT/files/labels.json"
if command -v cygpath >/dev/null 2>&1; then
  LABELS_JSON="$(cygpath -w "$LABELS_JSON")"
fi

"$PYTHON_BIN" -c 'import json, sys; json.load(open(sys.argv[1], encoding="utf-8"))' "$LABELS_JSON" >/dev/null
echo "labels.json parses"

while IFS= read -r file; do
  count="$(grep -c '^```' "$file" || true)"
  if [ $((count % 2)) -ne 0 ]; then
    echo "Unbalanced Markdown code fences: $file" >&2
    exit 1
  fi
done < <(find "$REPO_ROOT" -name '*.md' -type f)

echo "Markdown fences are balanced"

tmp="$REPO_ROOT/.tmp-validate-install"
rm -rf "$tmp"
mkdir -p "$tmp/.github"
printf '# Existing template\n' > "$tmp/.github/PULL_REQUEST_TEMPLATE.md"

bash "$REPO_ROOT/scripts/install.sh" "$tmp" >/dev/null

if [ ! -f "$tmp/.github/PULL_REQUEST_TEMPLATE.md.example" ]; then
  echo "Installer did not preserve existing PR template with .example file" >&2
  exit 1
fi

rm -rf "$tmp"

echo "Installer safety check passed"
echo "Validation complete"
