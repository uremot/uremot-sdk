
# SendMessage

The message to send.

## Properties

Name | Type
------------ | -------------
`agent_id` | string
`text` | string
`idempotency_key` | string
`result_schema` | { [key: string]: any; }
`reply_to` | string

## Example

```typescript
import type { SendMessage } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "agent_id": null,
  "text": null,
  "idempotency_key": null,
  "result_schema": null,
  "reply_to": null,
} satisfies SendMessage

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as SendMessage
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


