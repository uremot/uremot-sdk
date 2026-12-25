
# Answer

What the agent answered. This is the agent\'s own word: check what matters before you act on it.

## Properties

Name | Type
------------ | -------------
`state` | [AnswerState](AnswerState.md)
`result` | any
`note` | string
`ref` | string
`reason` | string
`updated_at` | Date

## Example

```typescript
import type { Answer } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "state": null,
  "result": null,
  "note": null,
  "ref": null,
  "reason": null,
  "updated_at": null,
} satisfies Answer

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as Answer
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


