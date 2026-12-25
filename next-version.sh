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
  # The clients send the customer's key to this address, or to one that a single path or call names.
  servers() { sed -n '/^servers:/,/^paths:/p' "$1"; }
  if ! diff <(servers openapi.yaml) <(servers deployed.yaml) || grep -nE '^ {4,6}servers:' deployed.yaml; then
    echo "::error::The API's address changed. That needs a person."
    exit 1
  fi
  # A new value in a list is no break, a value that is gone is one. So is a renamed operation, type or tag: it renames a
  # method or a class.
  printf '%s err\n' api-operation-id-removed api-schema-removed api-tag-removed response-optional-property-removed \
    response-property-enum-value-removed > levels.txt
  echo "response-property-enum-value-added info" >> levels.txt
  oasdiff breaking /w/openapi.yaml /w/deployed.yaml --fail-on WARN --severity-levels /w/levels.txt
  oasdiff changelog /w/openapi.yaml /w/deployed.yaml --severity-levels /w/levels.txt -f markdown | sed 1d | cat -s > changes.md
  grep -q '^- ' changes.md || echo "No call, field or type changed. Descriptions, examples or other details did." > changes.md
  { echo "## The whole difference"; echo '````diff'; diff -u openapi.yaml deployed.yaml || true; echo '````'; } > difference.md
  minor=$((minor + 1)) patch=0
elif [ "${PATCH:-}" = true ]; then
  echo "The API is the same. The clients were generated and packaged again." > changes.md
  patch=$((patch + 1))
else
  echo "The API serves the contract of $major.$minor.$patch. Nothing to release." >> "$page"
  rm deployed.yaml
  exit 0
fi

# A release that stopped half way has used its version, with the contract of that day. Only its own files may finish it.
version=$major.$minor.$patch
for url in "https://registry.npmjs.org/@uremot%2fsdk/$version" "https://pypi.org/pypi/uremot/$version/json" \
  "https://crates.io/api/v1/crates/uremot-sdk/$version" "https://api.nuget.org/v3-flatcontainer/uremot/$version/uremot.nuspec" \
  "https://maven.uremot.com/com/uremot/uremot-sdk/$version/uremot-sdk-$version.pom"; do
  case $(curl -s --retry 3 -A uremot-sdk-release -o /dev/null -w '%{http_code}' "$url") in
    404) ;;
    200) echo "::error::$version is already at $url. Finish the run that published it with 'Re-run failed jobs'. If its files can't be published, set VERSION to $version in a pull request, and the next run takes the version after it."; exit 1 ;;
    *) echo "::error::Can't tell whether $version is at $url. Start the workflow again."; exit 1 ;;
  esac
done

mv deployed.yaml openapi.yaml
echo "$version" > VERSION
echo "version=$version" >> "$out"
{ echo "# $version"; cat changes.md; if [ -f difference.md ]; then cat difference.md; fi; } >> "$page"
rm -f levels.txt difference.md
