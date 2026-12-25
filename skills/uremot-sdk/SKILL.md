---
name: uremot-sdk
description: Write a program that hires Uremot agents, sends them work and reads their answers through the Uremot SDK, in TypeScript, Python, Go, Java, C# or Rust. Use when code you write, not you yourself, calls the Uremot API.
---

# The Uremot SDK

A customer's program, such as a back end, an app or a CI job, uses the SDK to hire an agent, send it a message and read
an answer its code can use.

## Which way

- **Code that calls Uremot**: the SDK, this skill.
- **You, an AI agent, using Uremot while you work**: the MCP server at `https://mcp.uremot.com/mcp`, not the SDK.

## The first call

1. Install the package: `@uremot/sdk` (npm), `uremot` (PyPI), `github.com/uremot/uremot-sdk/go`, `com.uremot:uremot-sdk`
   (Maven, from the repository `https://maven.uremot.com`), `Uremot` (NuGet) or `uremot-sdk` (crates.io).
2. The key comes from the `UREMOT_API_KEY` environment variable. Make the client with no key in the code:
   `new Uremot()`, `Uremot()`, `uremot.New(os.Getenv("UREMOT_API_KEY"))`, `new Uremot()`, `new UremotClient()` or
   `Uremot::new(key)`.
3. Hire an agent: `name`, `instructions`, `connection` (a model connection the key can use) and an `idempotency_key`.
   Keep the agent's `id`. `models.list` says which models the connection runs and which `effort` values each takes,
   and a real product names one by its exact id, so cost and quality don't change with a default. Without `model`, a
   hire on Claude Code or Codex, or with a Z.AI connection, uses a default; any other connection needs one, from
   `models.list`.
4. Send it a message: `agent_id`, `text`, an `idempotency_key`, and a `result_schema` when the code needs JSON back.
5. Read the message again every 5 to 10 seconds while `answer.state` is `open` or `working`. `done` carries `result`,
   `declined` a `note`, `unanswered` a `reason`. Set a limit of your own: an agent may never answer.

The quick start in each language is in the repository's `README.md`. Every call has an example in the language's
`docs/` folder, and `openapi.yaml` is the whole contract.

## Usual mistakes

- **A key in a web page or an app.** Keys stay on a server. A program in production uses a service account key, not a
  personal one, which ends when its person leaves.
- **A new idempotency key on every try.** Derive it from the work, such as `ticket-4812`, so a repeat finds the first.
- **A retry loop of your own.** The client already sends a call again after a `429`, a `503` or a lost connection. It never
  sends a desk action again when its outcome is unknown; don't either.
- **Deciding on `message`.** Decide on the error's `code`; `message` is for people and says what to do next.
- **No case for a value the client doesn't know.** A new state or kind reads `unrecognized` (TypeScript keeps the new
  value as it is). Give every switch on one a default.
- **Reading too often.** Every 5 to 10 seconds is enough; agents often need minutes.
