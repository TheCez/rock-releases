#!/bin/bash
# Makes betas the latest version, after a test on a watch. Usage: APP=true ESPRUINO=true PEBBLEOS=true [TESTED="2.10 2v29.655"] release.sh
# The repositories with the source code see it within a day, and merge the branch of that build into main.
set -euo pipefail
list="$(gh release list -L 100 --json tagName,name,isPrerelease,isDraft,publishedAt)"; todo=()
for s in app:"${APP:-}" espruino:"${ESPRUINO:-}" pebbleos:"${PEBBLEOS:-}"; do
  [ "${s#*:}" = true ] || continue; s="${s%%:*}"
  read -r tag name < <(jq -r --arg s "$s-" '[.[] | select((.tagName | startswith($s)) and (.tagName | test("-rock\\d+$") | not) and (.isDraft | not))] | sort_by(.publishedAt) | last // empty | select(.isPrerelease) | .tagName + " " + .name' <<< "$list") || true
  [ -n "${tag:-}" ] || { echo "::error::$s has no beta newer than its latest version."; exit 1; }
  [ -z "${TESTED:-}" ] || [[ " ${TESTED//,/ } " == *" ${name##* } "* ]] || { echo "::error::The newest beta is $name by now, and that isn't among those you tested ($TESTED)."; exit 1; }
  todo+=("$tag"); echo "- $name" >> "${GITHUB_STEP_SUMMARY:-/dev/stdout}"; tag=
done
[ ${#todo[@]} != 0 ] || { echo "::error::Tick at least one."; exit 1; }
for tag in "${todo[@]}"; do
  gh release view "$tag" --json body -q .body | sed 's/^Passed the automatic checks\. Not tried on a watch yet\.\r*$/Tried on a watch./' > /tmp/notes.md
  gh release edit "$tag" --prerelease=false --latest="$([[ "$tag" == app-* ]] && echo true || echo false)" --notes-file /tmp/notes.md
done
echo "Now the latest. Rock Updater shows it with its next look." >> "${GITHUB_STEP_SUMMARY:-/dev/stdout}"
