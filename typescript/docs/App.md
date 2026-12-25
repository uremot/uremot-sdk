
# App

Something you can launch.

## Properties

Name | Type
------------ | -------------
`id` | string
`name` | string
`kind` | [InstanceKind](InstanceKind.md)
`publisher` | string
`version` | string
`description` | string
`runs_on_cloud` | boolean
`variants` | [Array&lt;AppVariantsInner&gt;](AppVariantsInner.md)

## Example

```typescript
import type { App } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "name": null,
  "kind": null,
  "publisher": null,
  "version": null,
  "description": null,
  "runs_on_cloud": null,
  "variants": null,
} satisfies App

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as App
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


