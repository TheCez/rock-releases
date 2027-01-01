#!/bin/bash
# Makes betas the latest version, after a test on a watch. Usage: APP=true ESPRUINO=true PEBBLEOS=true [TESTED="2.10 2v29.655"] release.sh
# merge.sh then brings main of the repositories with the source code to those builds.
set -euo pipefail
list="$(gh release list -L 100 --json tagName,name,isPrerelease,isDraft,publishedAt)"; todo=()
for s in app:"${APP:-}" espruino:"${ESPRUINO:-}" pebbleos:"${PEBBLEOS:-}"; do
  [ "${s#*:}" = true ] || continue; s="${s%%:*}"
  read -r tag beta name < <(jq -r --arg s "$s-" '[.[] | select((.tagName | startswith($s)) and (.tagName | test("-rock\\d+$") | not) and (.isDraft | not))] | sort_by(.publishedAt) | last // empty | .tagName + " " + (.isPrerelease | tostring) + " " + .name' <<< "$list") || true
  [ -n "${tag:-}" ] || { echo "::error::$s has no build."; exit 1; }
  ticked=1; [ "$beta" = true ] || { echo "- $name is the latest already" >> "${GITHUB_STEP_SUMMARY:-/dev/stdout}"; tag=; continue; }
  [ -z "${TESTED:-}" ] || [[ " ${TESTED//,/ } " == *" ${name##* } "* ]] || { echo "::error::The newest beta is $name by now, and that isn't among those you tested ($TESTED)."; exit 1; }
  todo+=("$tag"); echo "- $name" >> "${GITHUB_STEP_SUMMARY:-/dev/stdout}"; tag=
done
[ -n "${ticked:-}" ] || { echo "::error::Tick at least one."; exit 1; }
for tag in "${todo[@]}"; do
  gh release view "$tag" --json body -q .body | sed 's/^Passed the automatic checks\. Not tried on a watch yet\.\r*$/Tried on a watch./' > /tmp/notes.md
  gh release edit "$tag" --prerelease=false --latest="$([[ "$tag" == app-* ]] && echo true || echo false)" --notes-file /tmp/notes.md
done
echo "Now the latest. Rock Updater shows it with its next look." >> "${GITHUB_STEP_SUMMARY:-/dev/stdout}"
