
# ActionResult

What became of one action.

## Properties

Name | Type
------------ | -------------
`outcome` | [ActionOutcome](ActionOutcome.md)
`error` | [Problem](Problem.md)

## Example

```typescript
import type { ActionResult } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "outcome": null,
  "error": null,
} satisfies ActionResult

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ActionResult
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


