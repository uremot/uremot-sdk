
# UpdateAgent

The fields to change.

## Properties

Name | Type
------------ | -------------
`name` | string
`instructions` | string
`connection` | string
`model` | string
`effort` | string

## Example

```typescript
import type { UpdateAgent } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "name": null,
  "instructions": null,
  "connection": null,
  "model": null,
  "effort": null,
} satisfies UpdateAgent

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as UpdateAgent
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


