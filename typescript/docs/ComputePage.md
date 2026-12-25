
# ComputePage

One page of machines.

## Properties

Name | Type
------------ | -------------
`items` | [Array&lt;Compute&gt;](Compute.md)
`next_cursor` | string

## Example

```typescript
import type { ComputePage } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "items": null,
  "next_cursor": null,
} satisfies ComputePage

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ComputePage
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


