
# LaunchInstance

What to launch.

## Properties

Name | Type
------------ | -------------
`name` | string
`app_id` | string
`idempotency_key` | string
`variant` | string
`region` | string
`compute_id` | string
`size` | string
`slug` | string
`sleep_when_idle` | boolean
`tailnet` | boolean
`env` | { [key: string]: string; }
`secrets` | { [key: string]: string; }

## Example

```typescript
import type { LaunchInstance } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "name": null,
  "app_id": null,
  "idempotency_key": null,
  "variant": null,
  "region": null,
  "compute_id": null,
  "size": null,
  "slug": null,
  "sleep_when_idle": null,
  "tailnet": null,
  "env": null,
  "secrets": null,
} satisfies LaunchInstance

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as LaunchInstance
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


