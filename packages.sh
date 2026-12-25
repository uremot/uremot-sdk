#!/usr/bin/env bash
# Builds the six packages into dist/ from the clients that clients.sh generated. It publishes nothing.
set -euo pipefail
cd "$(dirname "$0")"
version=$(cat VERSION)
rm -rf dist && mkdir dist
(cd typescript && npm ci --no-audit --no-fund && npm run build && npm pack --pack-destination ../dist)
(cd python && uv build -o ../dist)
(cd csharp/src/Uremot && dotnet pack -c Release -o ../../../dist)
# The generated code isn't committed until the release is out, which Cargo would refuse.
(cd rust && cargo package --allow-dirty && cp "target/package/uremot-sdk-$version.crate" ../dist/)
(cd java && mvn -B -q package && cp target/uremot-sdk-"$version"*.jar ../dist/ && cp pom.xml "../dist/uremot-sdk-$version.pom")
(cd go && go vet ./...)
# What each publishing job looks for.
for file in "uremot-sdk-$version.tgz" "uremot-$version.tar.gz" "uremot-$version-py3-none-any.whl" "Uremot.$version.nupkg" \
  "uremot-sdk-$version.crate" "uremot-sdk-$version.pom" "uremot-sdk-$version.jar" "uremot-sdk-$version-sources.jar" \
  "uremot-sdk-$version-javadoc.jar"; do
  test -s "dist/$file" || { echo "dist/$file is missing"; exit 1; }
done
ls -l dist
