
# DeskOptions

Where the desk runs and what is on it. Leave out what you do not need.

## Properties

Name | Type
------------ | -------------
`app_id` | string
`variant` | string
`region` | string
`compute_id` | string
`size` | string
`sleep_when_idle` | boolean
`tailnet` | boolean
`env` | { [key: string]: string; }
`secrets` | { [key: string]: string; }

## Example

```typescript
import type { DeskOptions } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "app_id": null,
  "variant": null,
  "region": null,
  "compute_id": null,
  "size": null,
  "sleep_when_idle": null,
  "tailnet": null,
  "env": null,
  "secrets": null,
} satisfies DeskOptions

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as DeskOptions
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


