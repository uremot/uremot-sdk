# SendMessage

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**agent_id** | **String** | The agent to send it to. | 
**text** | **String** | What you want, in plain words. Up to 8 KB, which is fewer letters in a language that is not English. Text that looks like a password or key is refused. Your users' own words are fine, but the agent may follow what they say. | 
**idempotency_key** | **String** | Your own id for this action, such as an order or ticket number: letters, digits and signs, no spaces. Sending the same one again never sends the message twice, and with other content it is refused, so use a new one for new work. | 
**result_schema** | Option<**std::collections::HashMap<String, serde_json::Value>**> | A JSON Schema for the answer. The agent cannot finish with anything else. Up to 16 KB. | [optional]
**reply_to** | Option<**String**> | A message to reply to, so the agent sees both together. The reply joins the thread that message is in. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


