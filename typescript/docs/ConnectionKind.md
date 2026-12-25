
# ConnectionKind

What a connection is for. `model_provider`: signs an agent in to its model. `service`: signs an agent in to something else, such as GitHub. `variable`: a value you saved.

## Properties

Name | Type
------------ | -------------

## Example

```typescript
import type { ConnectionKind } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
} satisfies ConnectionKind

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ConnectionKind
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


