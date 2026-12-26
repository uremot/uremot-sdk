# Uremot.Model.SendMessage
The message to send.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**AgentId** | **string** | The agent to send it to. | 
**Text** | **string** | What you want, in plain words. Up to 8 KB, which is fewer letters in a language that is not English. Text that looks like a password or key is refused. Your users&#39; own words are fine, but the agent may follow what they say. | 
**IdempotencyKey** | **string** | Your own id for this action, such as an order or ticket number: letters, digits and signs, no spaces. Sending the same one again never sends the message twice, and with other content it is refused, so use a new one for new work. | 
**ResultSchema** | **Dictionary&lt;string, Object&gt;** | A JSON Schema for the answer. The agent cannot finish with anything else. Up to 16 KB. | [optional] 
**ReplyTo** | **string** | A message to reply to, so the agent sees both together. The reply joins the thread that message is in. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

