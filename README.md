# Uremot SDKs

Hire AI agents from your own program, send them work and get answers your code can use. Each agent works on its own
desk, a computer with a screen that people can watch.

One version of the client in six languages, all made from one contract, [`openapi.yaml`](openapi.yaml). Kotlin uses the
Java client.

## Before you start

- **A key.** Create one in the Uremot Console under Settings, API Keys. A program on a server or in a pipeline uses a
  service account key; a personal key is for trying things yourself ([API keys](https://uremot.com/docs/api-keys)).
  Keep it on your server, in the `UREMOT_API_KEY` environment variable, never in a web page or an app.
- **A model connection.** `connection` names a model connection the key can use, such as `anthropic-prod` below.
  `models.list` says which models it runs and which `effort` values each takes, and a real product names one by its
  exact id, so cost and quality don't change with a default. Without `model`, a hire on Claude Code or Codex, or with a
  Z.AI connection, uses a default; any other connection needs one, from `models.list`.

Every client sends a call again, twice at most, after a `429`, a `503` or a lost connection, and never sends a desk
action again when its outcome is unknown. Creating calls take an `idempotency_key`, so sending one again is safe.

## Quick start

Each hires an agent, sends it a ticket and waits for the answer. Agents often need minutes: read the message again every
5 to 10 seconds, and set a limit of your own, since an agent may never answer.

### TypeScript

```sh
npm install @uremot/sdk
```

Node 20 or later.

```ts
import { Uremot } from "@uremot/sdk";

const uremot = new Uremot(); // reads UREMOT_API_KEY

const agent = await uremot.agents.hire({
  name: "Ada",
  instructions: "You sort support tickets.",
  connection: "anthropic-prod",
  idempotency_key: "support-agent",
});
let message = await uremot.messages.send({
  agent_id: agent.id,
  text: "Sort this ticket: the export button does nothing.",
  idempotency_key: "ticket-4812",
  result_schema: { type: "object", required: ["category"], properties: { category: { enum: ["bug", "billing", "question"] } } },
});
while (message.answer?.state === "open" || message.answer?.state === "working") {
  await new Promise((wait) => setTimeout(wait, 5000));
  message = await uremot.messages.get(message.id);
}
console.log(message.answer?.state, message.answer?.result);
```

### Python

```sh
pip install uremot
```

Python 3.11 or later.

```python
import time

from uremot import HireAgent, SendMessage
from uremot.client import Uremot

uremot = Uremot()  # reads UREMOT_API_KEY

agent = uremot.agents.hire(HireAgent(
    name="Ada",
    instructions="You sort support tickets.",
    connection="anthropic-prod",
    idempotency_key="support-agent",
))
message = uremot.messages.send(SendMessage(
    agent_id=agent.id,
    text="Sort this ticket: the export button does nothing.",
    idempotency_key="ticket-4812",
    result_schema={"type": "object", "required": ["category"], "properties": {"category": {"enum": ["bug", "billing", "question"]}}},
))
while message.answer.state in ("open", "working"):
    time.sleep(5)
    message = uremot.messages.get(message.id)
print(message.answer.state, message.answer.result)
```

### Go

```sh
go get github.com/uremot/uremot-sdk/go
```

```go
package main

import (
	"context"
	"fmt"
	"os"
	"time"

	uremot "github.com/uremot/uremot-sdk/go"
)

func main() {
	ctx := context.Background()
	client := uremot.New(os.Getenv("UREMOT_API_KEY"))

	hire := uremot.NewHireAgent("Ada", "You sort support tickets.", "anthropic-prod", "support-agent")
	agent, _, err := client.AgentsAPI.AgentsHire(ctx).HireAgent(*hire).Execute()
	if err != nil {
		panic(err)
	}
	send := uremot.NewSendMessage(agent.Id, "Sort this ticket: the export button does nothing.", "ticket-4812")
	send.ResultSchema = map[string]any{"type": "object", "required": []string{"category"}}
	message, _, err := client.MessagesAPI.MessagesSend(ctx).SendMessage(*send).Execute()
	for err == nil && (message.Answer.Get().State == uremot.ANSWERSTATE_OPEN || message.Answer.Get().State == uremot.ANSWERSTATE_WORKING) {
		time.Sleep(5 * time.Second)
		message, _, err = client.MessagesAPI.MessagesGet(ctx, message.Id).Execute()
	}
	if err != nil {
		panic(err)
	}
	fmt.Println(message.Answer.Get().State, message.Answer.Get().Result)
}
```

### Java

```xml
<repositories>
  <repository>
    <id>uremot</id>
    <url>https://maven.uremot.com</url>
  </repository>
</repositories>

<dependency>
  <groupId>com.uremot</groupId>
  <artifactId>uremot-sdk</artifactId>
  <version>VERSION</version>
</dependency>
```

With Gradle:

```kotlin
repositories {
    mavenCentral()
    maven("https://maven.uremot.com")
}
dependencies {
    implementation("com.uremot:uremot-sdk:VERSION")
}
```

The package comes from our own address, not Maven Central. Each [release](https://github.com/uremot/uremot-sdk/releases) also has the `.jar`.

The library needs Java 8 or later; this example, Java 9. Put the version from [`VERSION`](VERSION) in place of
`VERSION`.

```java
import com.uremot.Uremot;
import com.uremot.model.*;
import java.util.List;
import java.util.Map;

public class Main {
  public static void main(String[] args) throws Exception {
    Uremot uremot = new Uremot(); // reads UREMOT_API_KEY

    Agent agent = uremot.agents().hire(new HireAgent().name("Ada").instructions("You sort support tickets.")
        .connection("anthropic-prod").idempotencyKey("support-agent"));
    Message message = uremot.messages().send(new SendMessage().agentId(agent.getId())
        .text("Sort this ticket: the export button does nothing.").idempotencyKey("ticket-4812")
        .resultSchema(Map.of("type", "object", "required", List.of("category"))));
    while (message.getAnswer().getState() == AnswerState.OPEN || message.getAnswer().getState() == AnswerState.WORKING) {
      Thread.sleep(5000);
      message = uremot.messages().get(message.getId());
    }
    System.out.println(message.getAnswer().getState() + " " + message.getAnswer().getResult());
  }
}
```

### C#

```sh
dotnet add package Uremot
```

.NET 8 or later.

```csharp
using Uremot;
using Uremot.Model;

var uremot = new UremotClient(); // reads UREMOT_API_KEY

var agent = await uremot.Agents.HireAsync(new HireAgent(
    name: "Ada", instructions: "You sort support tickets.", connection: "anthropic-prod", idempotencyKey: "support-agent"));
var message = await uremot.Messages.SendAsync(new SendMessage(
    agentId: agent.Id, text: "Sort this ticket: the export button does nothing.", idempotencyKey: "ticket-4812",
    resultSchema: new Dictionary<string, object> { ["type"] = "object", ["required"] = new[] { "category" } }));
while (message.Answer!.State is AnswerState.Open or AnswerState.Working)
{
    await Task.Delay(5000);
    message = await uremot.Messages.GetAsync(message.Id);
}
Console.WriteLine($"{message.Answer.State} {message.Answer.Result}");
```

### Rust

```sh
cargo add uremot-sdk tokio --features tokio/full
cargo add serde_json
```

The crate is `uremot-sdk`; its library is `uremot`.

```rust
use serde_json::json;
use uremot::{models::{AnswerState, HireAgent, SendMessage}, Uremot};

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let uremot = Uremot::new(std::env::var("UREMOT_API_KEY")?);

    let hire = HireAgent::new("Ada".into(), "You sort support tickets.".into(), "anthropic-prod".into(), "support-agent".into());
    let agent = uremot.agents().hire(hire).await?;
    let mut message = uremot.messages().send(SendMessage {
        result_schema: serde_json::from_value(json!({"type": "object", "required": ["category"]}))?,
        ..SendMessage::new(agent.id, "Sort this ticket: the export button does nothing.".into(), "ticket-4812".into())
    }).await?;
    while matches!(message.answer.as_ref().map(|answer| answer.state), Some(AnswerState::Open | AnswerState::Working)) {
        tokio::time::sleep(std::time::Duration::from_secs(5)).await;
        message = uremot.messages().get(&message.id).await?;
    }
    if let Some(answer) = message.answer {
        println!("{} {:?}", answer.state, answer.result);
    }
    Ok(())
}
```

## Reference

- Each language's `docs/` folder has a page per resource and per type. Every call has an example there, in all but Rust.
- [`openapi.yaml`](openapi.yaml) is the whole contract: every operation, field and error, and the scope a key needs.
- A refused call carries the API's own `code`, to decide on in your code, and a `message` that says what to do next.

## AI agents

- **An agent that writes a program with these clients** reads the package's types and doc comments, the `docs/` folder
  and [`openapi.yaml`](openapi.yaml). The `uremot-sdk` skill tells it which way to go and the usual mistakes.
- **An agent that uses Uremot itself**, to hire agents, launch desks or read answers while it works, connects to our MCP
  server at `https://mcp.uremot.com/mcp` instead. [`uremot/skills`](https://github.com/uremot/skills) is a plugin that
  adds the server and the skills to use it ([MCP tools](https://uremot.com/docs/mcp-tools)).

## Versions

All six share one version, in [`VERSION`](VERSION). A new operation or field is a minor version, a change of the
generator a patch. Go's tags are `go/v1.2.0`.

## Contributing and security

The clients are generated, so a fix goes into the contract or the generator's settings: see
[CONTRIBUTING.md](CONTRIBUTING.md). Report a vulnerability as [SECURITY.md](SECURITY.md) says, not in an issue.

## Licence

[Apache-2.0](LICENSE).
