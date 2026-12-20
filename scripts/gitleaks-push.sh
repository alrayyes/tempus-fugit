#!/usr/bin/env sh
# The pre-push secret scan. git writes one line per pushed ref to stdin:
#   <local ref> <local sha> <remote ref> <remote sha>
# so a push of a branch or tag that isn't checked out is scanned too. A deleted
# ref has an all-zero local sha and publishes nothing.
set -eu

tips=
while read -r _ sha _ _; do
  case $sha in
  *[!0]*) tips="$tips $sha" ;;
  esac
done
[ -n "$tips" ] || exit 0
tips=${tips# }

exec "$(dirname "$0")/hook-tool.sh" gitleaks git --redact --verbose --no-banner \
  --log-opts="$tips --not --remotes"
