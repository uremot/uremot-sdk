
# Party

Who did something.

## Properties

Name | Type
------------ | -------------
`kind` | [PartyKind](PartyKind.md)
`id` | string
`name` | string

## Example

```typescript
import type { Party } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "kind": null,
  "id": null,
  "name": null,
} satisfies Party

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as Party
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


