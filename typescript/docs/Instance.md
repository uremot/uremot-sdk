
# Instance

An App that runs: a desk or a service.

## Properties

Name | Type
------------ | -------------
`id` | string
`name` | string
`kind` | [InstanceKind](InstanceKind.md)
`status` | [InstanceStatus](InstanceStatus.md)
`state` | [InstanceState](InstanceState.md)
`agent_id` | string
`app` | [InstanceApp](InstanceApp.md)
`region` | string
`compute_id` | string
`size` | string
`slug` | string
`sleep_when_idle` | boolean
`error` | [Problem](Problem.md)
`created_at` | Date

## Example

```typescript
import type { Instance } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "name": null,
  "kind": null,
  "status": null,
  "state": null,
  "agent_id": null,
  "app": null,
  "region": null,
  "compute_id": null,
  "size": null,
  "slug": null,
  "sleep_when_idle": null,
  "error": null,
  "created_at": null,
} satisfies Instance

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as Instance
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


