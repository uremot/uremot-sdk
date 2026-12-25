#!/usr/bin/env bash
# Lints openapi.yaml, generates the six clients into their folders and runs use case 1 with each
# against a mock. Needs Docker, Node, Bun, uv, Go, Maven with a JDK, .NET 10 and Cargo.
# "clients.sh run" only runs the use case with the clients that are there.
set -uo pipefail
cd "$(dirname "$0")"
export REDOCLY_TELEMETRY=off UREMOT_URL=http://127.0.0.1:18998
langs=(typescript python go java csharp rust)
failed=0 pids=()
mkdir -p usecase/logs

generate() { # language, generator, options; then further flags
  local lang=$1 generator=$2 options=$3 templates=(); shift 3
  [ -d "generator/$lang" ] && templates=(-t "/w/generator/$lang")
  mkdir -p "$lang" && cp generator/ignore "$lang/.openapi-generator-ignore"
  docker run --rm --user "$(id -u):$(id -g)" -v "$PWD:/w" openapitools/openapi-generator-cli:v7.29.0 generate \
    -g "$generator" -i /w/openapi.yaml -o "/w/$lang" --git-user-id uremot --git-repo-id uremot-sdk \
    "${templates[@]}" "$@" \
    --additional-properties="disallowAdditionalPropertiesIfNotPresent=false,hideGenerationTimestamp=true,$options" \
    >"usecase/logs/generate-$lang.txt" 2>&1 || { echo "generate $lang FAILED, see usecase/logs"; return 1; }
}

if [ "${1:-all}" != run ]; then
  npx -y @redocly/cli@2.99.0 lint openapi.yaml || exit 1
  rm -rf "${langs[@]}" usecase/java/cp.txt
  java=com.uremot short=--remove-operation-id-prefix
  # Go keeps the prefix: all its operations share one package.
  generate typescript typescript-fetch npmName=@uremot/sdk,supportsES6=true,useSingleRequestParameter=false,modelPropertyNaming=original,prefixParameterInterfaces=true $short & pids+=($!)
  generate python python packageName=uremot,enumUnknownDefaultCase=true $short & pids+=($!)
  generate go go packageName=uremot,enumClassPrefix=true,enumUnknownDefaultCase=true & pids+=($!)
  generate java java library=okhttp-gson,groupId=$java,artifactId=uremot-sdk,invokerPackage=$java,apiPackage=$java.api,modelPackage=$java.model,openApiNullable=false,useJakartaEe=true,enumUnknownDefaultCase=true $short & pids+=($!)
  generate csharp csharp packageName=Uremot,library=httpclient,targetFramework=net8.0,nullableReferenceTypes=true,enumUnknownDefaultCase=true $short & pids+=($!)
  generate rust rust packageName=uremot,library=reqwest-trait,supportMiddleware=true,topLevelApiClient=true,useSingleRequestParameter=false,enumUnknownDefaultCase=true $short & pids+=($!)
  for pid in "${pids[@]}"; do wait "$pid" || exit 1; done

  # A value a client doesn't know becomes "unrecognized". Python and C# need to be told to read it so.
  grep -rlZi 'unknown_*default_*open_*api' "${langs[@]}" | xargs -0 sed -i 's/UNKNOWN_DEFAULT_OPEN_API/UNRECOGNIZED/g; s/UnknownDefaultOpenApi/Unrecognized/g; s/unknown_default_open_api/unrecognized/g'
  sed -i "s/^    UNRECOGNIZED = .*/&\n\n    @classmethod\n    def _missing_(cls, value: object) -> Self:\n        return cls.UNRECOGNIZED/" python/uremot/models/*.py
  sed -i 's/typeof(StringEnumConverter)/typeof(UnrecognizedEnumConverter)/' csharp/src/Uremot/Model/*.cs
  # The generator avoids the name "list" in Java, where it is allowed.
  sed -i 's/callList/list/g' java/src/main/java/com/uremot/api/*.java java/docs/*Api.md
  # Go and Rust would say only the status of a refused call.
  sed -i 's/^\treturn e\.error$/\treturn reason(e)/' go/client.go
  sed -i 's/format!("status code {}", e.status)/format!("{} {}", e.status, e.content)/' rust/src/apis/mod.rs
  # Python and Java would print every response header with it.
  perl -0pi -e 's{(class ApiException.*?def __str__\(self\):\n).*?return error_message\n}{$1        """The status and the API\x27s own reason."""\n        return f"{self.status} {self.reason} {self.body or str()}".strip()\n}s' python/uremot/exceptions.py
  perl -0pi -e 's{including HTTP response data\.}{with the status and the API\x27s own reason.}; s{        return String\.format\([^;]*"Message: .*?;\n}{        String message = super.getMessage();
        if (code == 0) return message;
        return (code + " " + (message == null ? "" : message)).trim() + (responseBody == null ? "" : " " + responseBody);
}s' java/src/main/java/com/uremot/ApiException.java
  # The examples in docs/ start from our Uremot class. TypeScript's and Python's come from generator/.
  perl -0pi -e 's{openapiclient "github.com/uremot/uremot-sdk"}{uremot "github.com/uremot/uremot-sdk/go"}g;
    s{\tconfiguration := openapiclient.NewConfiguration\(\)\n\tapiClient := openapiclient.NewAPIClient\(configuration\)}{\tapiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))}g;
    s{openapiclient\.}{uremot.}g' go/docs/*API.md
  perl -0pi -e '($api) = $ARGV =~ m{(\w+)Api\.md$};
    s{import com\.uremot\.ApiClient;.*?import com\.uremot\.api\.\w+;}{import com.uremot.ApiException;\nimport com.uremot.Uremot;\nimport com.uremot.model.*;}gs;
    s{    ApiClient defaultClient = .*?new ${api}Api\(defaultClient\);}{    Uremot uremot = new Uremot(); // reads UREMOT_API_KEY}gs;
    s{apiInstance\.}{uremot.\l${api}().}g' java/docs/*Api.md
  perl -0pi -e '($api) = $ARGV =~ m{(\w+)Api\.md$};
    s{using Uremot\.Api;}{using Uremot;}g;
    s{            Configuration config = new Configuration\(\);.*?new ${api}Api\(httpClient, config, httpClientHandler\);}{            var uremot = new UremotClient(); // reads UREMOT_API_KEY}gs;
    s{apiInstance\.}{uremot.${api}.}g' csharp/docs/*Api.md
  # Our files, then one version in each package file.
  cp -r overlay/. .
  for dir in typescript python rust java/src/main/resources/META-INF; do mkdir -p "$dir" && cp LICENSE "$dir/"; done
  version=$(cat VERSION)
  sed -i "0,/0\.0\.0/s//$version/" typescript/package.json python/pyproject.toml java/pom.xml csharp/src/Uremot/Uremot.csproj rust/Cargo.toml
  sed -i "s/\"version\": \"0\.0\.0\"/\"version\": \"$version\"/" typescript/package-lock.json
fi

cd usecase
uv run -q --no-project --with pyyaml python mock.py ../openapi.yaml & mock=$!
trap 'kill $mock' EXIT
for _ in $(seq 50); do curl -s "$UREMOT_URL/log" >/dev/null && break; sleep 0.1; done

one() { UREMOT_API_KEY="usk_$1" timeout 300 bash -c "set -eo pipefail; cd $2; $3" >"logs/$1.txt" 2>&1; }
pids=()
one typescript ts 'bun install; bunx tsc -p .; bun run main.ts' & pids+=($!)
one python py 'PYTHONPATH=../../python uv run -q --no-project --with urllib3 --with python-dateutil --with pydantic --with typing_extensions python main.py' & pids+=($!)
one go go 'go mod tidy; go vet .; go run .' & pids+=($!)
one java java '[ -s cp.txt ] || mvn -q -f ../../java/pom.xml dependency:build-classpath -Dmdep.outputFile="$PWD/cp.txt"; rm -rf cls; mkdir cls
  javac -nowarn -d cls -cp "$(cat cp.txt)" $(find ../../java/src/main -name "*.java") Main.java; java -cp "cls:$(cat cp.txt)" Main' & pids+=($!)
one csharp cs 'dotnet run -v q' & pids+=($!)
one rust rust 'CARGO_TARGET_DIR=$PWD/target cargo run -q' & pids+=($!)
for i in "${!pids[@]}"; do wait "${pids[$i]}" || { echo "${langs[$i]} FAILED, see usecase/logs/${langs[$i]}.txt"; failed=1; }; done

# A refused call must print the API's own reason, and not every response header.
for lang in "${langs[@]}"; do
  grep -q 'No agent with this id' "logs/$lang.txt" || { echo "$lang hides why a call was refused"; failed=1; }
  ! grep -qi 'response headers' "logs/$lang.txt" || { echo "$lang prints every response header"; failed=1; }
done

# The mock refuses the first hire and send with 503, drops the first read of /v1/me and every act, asks for a wait of
# over a minute on the agent "limited", and answers with values no client knows. A client must send the first three
# again, and the other two never.
curl -s "$UREMOT_URL/log" | python3 -c '
import json, sys, collections
calls, ok = collections.Counter((t, m, p.split("?")[0].rsplit("/", 1)[-1]) for t, m, p, _ in json.load(sys.stdin)), True
for lang in sys.argv[1:]:
    seen = {name: calls["usk_" + lang, method, name] for method, name in (("post", "agents"), ("post", "messages"), ("get", "me"), ("post", "act"), ("get", "limited"))}
    good = seen == {"agents": 2, "messages": 2, "me": 2, "act": 1, "limited": 1}
    print(lang, "ok" if good else f"WRONG number of calls: {seen}")
    ok &= good
sys.exit(not ok)' "${langs[@]}" || failed=1
exit $failed
