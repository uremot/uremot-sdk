
# Connection

A saved sign-in or value your agents can use.

## Properties

Name | Type
------------ | -------------
`name` | string
`kind` | [ConnectionKind](ConnectionKind.md)
`provider` | string

## Example

```typescript
import type { Connection } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "name": null,
  "kind": null,
  "provider": null,
} satisfies Connection

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as Connection
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


