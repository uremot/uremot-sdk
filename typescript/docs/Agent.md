
# Agent

An AI that works on its own desk.

## Properties

Name | Type
------------ | -------------
`id` | string
`name` | string
`status` | [AgentStatus](AgentStatus.md)
`state` | [AgentState](AgentState.md)
`instructions` | string
`connection` | string
`harness` | string
`model` | string
`effort` | string
`instance_id` | string
`hired_by` | [Party](Party.md)
`created_at` | Date
`retired_at` | Date

## Example

```typescript
import type { Agent } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "name": null,
  "status": null,
  "state": null,
  "instructions": null,
  "connection": null,
  "harness": null,
  "model": null,
  "effort": null,
  "instance_id": null,
  "hired_by": null,
  "created_at": null,
  "retired_at": null,
} satisfies Agent

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as Agent
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


