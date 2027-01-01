#!/bin/bash
# Brings main of a source repository to the build that is now the latest version. Usage: [KEY=<private key>] merge.sh app|espruino|pebbleos [--dry-run]
set -euo pipefail
case "$1" in
  app) repo=rock-updater; version() { sed -n 's/.*versionName = "\(.*\)"/\1/p' app/build.gradle.kts; } ;;
  espruino) repo=espruino-kospet-rock; version() { tools/version.sh; } ;;
  pebbleos) repo=pebbleos-kospet-rock; version() { scripts/version.sh; } ;;
  *) echo "unknown: $1" >&2; exit 1 ;;
esac
say() { echo "- $repo: $*" | tee -a "${GITHUB_STEP_SUMMARY:-/dev/null}"; }
key="${KEY:-}"; unset KEY # not for the scripts of the other repository
latest="$(gh release list -L 100 --json tagName,isPrerelease,isDraft,publishedAt | jq -r --arg s "$1-" '[.[] | select((.tagName | startswith($s)) and (.isPrerelease or .isDraft | not))] | sort_by(.publishedAt) | last // empty | .tagName')"
[ -n "$latest" ] || { say "nothing released yet"; exit 0; }
dir="$(mktemp -d)"; trap 'rm -rf "$dir"' EXIT
git clone -q -b beta "https://github.com/TheCez/$repo" "$dir/repo"; cd "$dir/repo"
git merge-base --is-ancestor origin/main origin/beta || { echo "::error::$repo: main has changes that beta lacks: merge main into beta."; exit 1; }
# The newest commit of beta that makes the released version
for c in $(git rev-list origin/main..origin/beta); do
  git checkout -q "$c"
  [ "$1-$(version)" = "$latest" ] || continue
  printf '%s\n' "$key" > "$dir/key"; chmod 600 "$dir/key"
  GIT_SSH_COMMAND="ssh -i $dir/key -o IdentitiesOnly=yes -o IdentityAgent=none -o StrictHostKeyChecking=accept-new" git push -q ${2:-} "git@github.com:TheCez/$repo.git" "$c:refs/heads/main"
  say "main is now at $latest"; exit 0
done
say "main already has $latest"
