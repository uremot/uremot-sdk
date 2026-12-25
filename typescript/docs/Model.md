
# Model

A model an agent can run, and how hard it can think.

## Properties

Name | Type
------------ | -------------
`id` | string
`name` | string
`harness` | string
`efforts` | Array&lt;string&gt;
`exact_id` | string

## Example

```typescript
import type { Model } from '@uremot/sdk'

// TODO: Update the object below with actual values
const example = {
  "id": null,
  "name": null,
  "harness": null,
  "efforts": null,
  "exact_id": null,
} satisfies Model

console.log(example)

// Convert the instance to a JSON string
const exampleJSON: string = JSON.stringify(example)
console.log(exampleJSON)

// Parse the JSON string back to an object
const exampleParsed = JSON.parse(exampleJSON) as Model
console.log(exampleParsed)
```

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


