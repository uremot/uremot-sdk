
# Action

One thing to do on a desk. `kind` says which.

## Properties

Name | Type
------------ | -------------
`kind` | string
`x` | number
`y` | number
`modifiers` | string
`path` | [Array&lt;DragPathInner&gt;](DragPathInner.md)
`direction` | string
`amount` | number
`text` | string
`chord` | string
`repeat` | number

## Example

```typescript
import type { Action } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "kind": null,
  "x": null,
  "y": null,
  "modifiers": null,
  "path": null,
  "direction": null,
  "amount": null,
  "text": null,
  "chord": null,
  "repeat": null,
} satisfies Action

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as Action
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


