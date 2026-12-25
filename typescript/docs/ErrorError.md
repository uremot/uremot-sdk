
# ErrorError

What went wrong.

## Properties

Name | Type
------------ | -------------
`code` | string
`message` | string
`retryable` | boolean
`trace_id` | string

## Example

```typescript
import type { ErrorError } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "code": null,
  "message": null,
  "retryable": null,
  "trace_id": null,
} satisfies ErrorError

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as ErrorError
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


