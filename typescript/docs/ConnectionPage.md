
# ConnectionPage

One page of connections.

## Properties

Name | Type
------------ | -------------
`items` | [Array&lt;Connection&gt;](Connection.md)
`next_cursor` | string

## Example

```typescript
import type { ConnectionPage } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "items": null,
  "next_cursor": null,
} satisfies ConnectionPage

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ConnectionPage
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


