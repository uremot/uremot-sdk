
# HireAgent

The agent to hire.

## Properties

Name | Type
------------ | -------------
`name` | string
`instructions` | string
`connection` | string
`idempotency_key` | string
`harness` | string
`model` | string
`effort` | string
`desk` | [DeskOptions](DeskOptions.md)

## Example

```typescript
import type { HireAgent } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "name": null,
  "instructions": null,
  "connection": null,
  "idempotency_key": null,
  "harness": null,
  "model": null,
  "effort": null,
  "desk": null,
} satisfies HireAgent

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as HireAgent
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


