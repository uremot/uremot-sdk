
# RegionSizesInner

A size.

## Properties

Name | Type
------------ | -------------
`name` | string
`vcpus` | number
`memory_gb` | number
`disk_gb` | number

## Example

```typescript
import type { RegionSizesInner } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "name": null,
  "vcpus": null,
  "memory_gb": null,
  "disk_gb": null,
} satisfies RegionSizesInner

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as RegionSizesInner
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


