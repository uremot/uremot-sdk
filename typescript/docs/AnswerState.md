
# AnswerState

How far the answer is. `open`: no answer yet. `working`: the agent is on it. `done`: finished. `declined`: the agent will not do it; `note` says why. `unanswered`: no answer will come; `reason` says why.

## Properties

Name | Type
------------ | -------------

## Example

```typescript
import type { AnswerState } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
} satisfies AnswerState

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as AnswerState
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


