
# InstanceApp

The App it runs.

## Properties

Name | Type
------------ | -------------
`id` | string
`name` | string
`version` | string

## Example

```typescript
import type { InstanceApp } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "name": null,
  "version": null,
} satisfies InstanceApp

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as InstanceApp
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


