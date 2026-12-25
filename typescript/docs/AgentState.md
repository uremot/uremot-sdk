
# AgentState

What the agent is doing. `working`: it is on something. `idle`: it waits for a message. `blocked`: it cannot go on by itself, for example it needs a person to sign in, or its start is stuck. `starting`: its desk is on its way up. `unknown`: nothing is known right now, for example because its desk is off or cannot be reached, or because the agent is paused.

## Properties

Name | Type
------------ | -------------

## Example

```typescript
import type { AgentState } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
} satisfies AgentState

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as AgentState
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


