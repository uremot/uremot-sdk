# Contributing

Thank you for helping. The six clients are generated, so a change to a file in a language folder is lost at the next
release. Where a fix goes:

| What is wrong | Where it is fixed |
| --- | --- |
| A description, an example, a field or an error | the contract, [`openapi.yaml`](openapi.yaml). It is generated from the API's own code, so open an issue and we change it there. A release takes it from the live API, `https://api.uremot.com/v1/openapi.yaml` |
| The `Uremot` class, its retries or what a refused call says | [`overlay/`](overlay), one small file per language |
| An example in a `docs/` folder | [`generator/`](generator) for TypeScript and Python, [`clients.sh`](clients.sh) for the others |
| Anything else in the generated code | the generator's settings in [`clients.sh`](clients.sh), or the generator itself, [OpenAPI Generator](https://github.com/OpenAPITools/openapi-generator) |
| A package file, such as `package.json` or `pom.xml` | [`overlay/`](overlay) |

A pull request is welcome for anything outside the contract. Open an issue first for a larger change.

## Try a change

`./clients.sh` lints the contract, generates the six clients into their folders and runs
[use case 1](usecase) with each against a mock in [`usecase/mock.py`](usecase/mock.py). It needs Docker, Node, Bun, uv,
Go, Maven with a JDK, .NET 10 and Cargo. `./clients.sh run` runs the use case again without generating. `./packages.sh` then builds the six packages
into `dist/`. A pull request runs both.

Each client must pass the mock's checks: a refused call shows the API's reason, a refused hire, a refused send and a lost
read are sent again, and a lost desk action and a wait of over a minute are not.

## Releases

[`.github/workflows/release.yml`](.github/workflows/release.yml) starts after each deploy of the API. When the contract the API
serves has changed, it generates, tests and publishes all six with one version, once a maintainer approves. The release's notes
say what changed. One language failing publishes none.

A change that would break a program built on the last release, such as a renamed field, is refused
([`next-version.sh`](next-version.sh)).
