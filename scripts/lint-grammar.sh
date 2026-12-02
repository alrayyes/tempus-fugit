#!/usr/bin/env sh
# Grammar, spelling and the phonetic article over the Markdown this repository owns.
# Mechanics have a right answer, so this fails rather than advises. The pre-push hook
# and the grammar CI job both run it, from the ltex-cli-plus image that
# .github/ltex/Dockerfile pins. A machine needs Docker and nothing else.
set -eu

cd "$(dirname "$0")/.."

image=$(grep -oE -m 1 'ghcr\.io/alrayyes/ltex-cli-plus:[^[:space:]]+@sha256:[0-9a-f]{64}' .github/ltex/Dockerfile) || true
if [ -z "$image" ]; then
  echo "no ltex-cli-plus image in .github/ltex/Dockerfile" >&2
  exit 1
fi
if ! command -v docker >/dev/null 2>&1; then
  echo "lint-grammar needs docker, and it is not on PATH" >&2
  exit 1
fi

# ltex-cli-plus exits 3 when it finds something, not 1, so testing for a specific code
# passes a failing document. Letting any non-zero fail is the test that works.
find . -name '*.md' \
  -not -path './node_modules/*' \
  -not -path './_site/*' \
  -not -path './.claude/commands/opsx/*' \
  -not -path './.claude/skills/openspec-*/*' \
  -not -path './openspec/changes/*' \
  -not -name 'CHANGELOG.md' \
  -print0 |
  xargs -0 --no-run-if-empty \
    docker run --rm --user "$(id -u):$(id -g)" -v "$PWD:/work:ro" -w /work \
    --entrypoint /usr/local/bin/ltex-cli-plus "$image" \
    --client-configuration=.ltex.json
