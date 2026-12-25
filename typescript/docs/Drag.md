
# Drag

Presses the left button, moves along a path and lets go.

## Properties

Name | Type
------------ | -------------
`kind` | string
`path` | [Array&lt;DragPathInner&gt;](DragPathInner.md)
`modifiers` | string

## Example

```typescript
import type { Drag } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "kind": null,
  "path": null,
  "modifiers": null,
} satisfies Drag

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as Drag
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


