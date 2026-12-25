
# InstanceState

What it is doing. `starting`: on its way up. `running`: up. `stopping`: on its way down. `asleep`: paused to save cost, wakes by itself. `stopped`: off until started. `error`: it could not start or run; see `error`. `unavailable`: its machine is offline. `unknown`: nothing heard yet.

## Properties

Name | Type
------------ | -------------

## Example

```typescript
import type { InstanceState } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
} satisfies InstanceState

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as InstanceState
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


