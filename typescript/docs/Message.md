
# Message

A message between you and an agent. People in the workspace who look after the agent see it in Agents Chat.

## Properties

Name | Type
------------ | -------------
`id` | string
`agent_id` | string
`sender` | [Party](Party.md)
`text` | string
`reply_to` | string
`created_at` | Date
`answer` | [Answer](Answer.md)
`error` | [Problem](Problem.md)

## Example

```typescript
import type { Message } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "agent_id": null,
  "sender": null,
  "text": null,
  "reply_to": null,
  "created_at": null,
  "answer": null,
  "error": null,
} satisfies Message

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as Message
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


