#!/usr/bin/env bash
# Takes the contract the live API serves into openapi.yaml and writes the next VERSION and changes.md, what a release's
# notes say. Nothing to release: it changes nothing. A break: it fails. The release workflow runs it (release.yml).
set -euo pipefail
cd "$(dirname "$0")"
out=${GITHUB_OUTPUT:-/dev/null} page=${GITHUB_STEP_SUMMARY:-/dev/stdout}
oasdiff() { docker run --rm -v "$PWD:/w:ro" tufin/oasdiff:v1.46.0@sha256:67581554d27e2ea46d16723da327be473d4d5480541f57dabb91fee8a7ae06cf "$@"; }

if [ -n "${GITHUB_SHA:-}" ] && [ "$(git ls-remote origin refs/heads/main | cut -f1)" != "$GITHUB_SHA" ]; then
  echo "::error::main has moved on since this run was started, so its version is taken. Start the workflow again."
  exit 1
fi

IFS=. read -r major minor patch < VERSION
curl -fsS --retry 5 --retry-all-errors -o deployed.yaml https://api.uremot.com/v1/openapi.yaml
if ! cmp -s openapi.yaml deployed.yaml; then
  # A new value in a list is no break. A renamed operation is one: it renames a method.
  printf '%s\n' "response-property-enum-value-added info" "api-operation-id-removed err" > levels.txt
  oasdiff breaking /w/openapi.yaml /w/deployed.yaml --fail-on ERR --severity-levels /w/levels.txt
  oasdiff changelog /w/openapi.yaml /w/deployed.yaml --severity-levels /w/levels.txt -f markdown | sed 1d | cat -s > changes.md
  grep -q '^### ' changes.md || echo "Only descriptions and examples changed." > changes.md
  minor=$((minor + 1)) patch=0
  rm levels.txt
elif [ "${PATCH:-}" = true ]; then
  echo "The API is the same. The clients were generated and packaged again." > changes.md
  patch=$((patch + 1))
else
  echo "The API serves the contract of $major.$minor.$patch. Nothing to release." >> "$page"
  rm deployed.yaml
  exit 0
fi
mv deployed.yaml openapi.yaml
echo "$major.$minor.$patch" > VERSION
echo "version=$major.$minor.$patch" >> "$out"
{ echo "# $major.$minor.$patch"; cat changes.md; } >> "$page"
