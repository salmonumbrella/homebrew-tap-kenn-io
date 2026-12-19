#!/usr/bin/env bash
set -euo pipefail
cd -P "$(git rev-parse --show-toplevel)"

base=$(git rev-parse --verify --end-of-options "${1:?usage: check-docs.sh BASE}^{commit}")
paths=$(mktemp)
trap 'rm -f "$paths"' EXIT
git diff --name-only --diff-filter=AMR -z "$base" -- '*.md' \
  ':(exclude,glob)**/README.md' ':(exclude,glob)**/AGENTS.md' > "$paths"

guides=()
while IFS= read -r -d '' file; do
  guides+=("$file")
done < "$paths"

if [[ -s $paths ]]; then
  GOTOOLCHAIN=go1.27.5 go run go.kenn.io/kit/cmd/kennlint@v0.71.0 \
    frontmatter -changed "$base" -- "${guides[@]}"
fi
