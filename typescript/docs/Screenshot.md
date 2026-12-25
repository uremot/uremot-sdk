
# Screenshot

A picture of a desk.

## Properties

Name | Type
------------ | -------------
`image` | string
`format` | [ImageFormat](ImageFormat.md)
`width` | number
`height` | number
`captured_at` | Date

## Example

```typescript
import type { Screenshot } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "image": null,
  "format": null,
  "width": null,
  "height": null,
  "captured_at": null,
} satisfies Screenshot

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as Screenshot
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


