# SendMessage

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**AgentId** | **string** | The agent to send it to. | 
**Text** | **string** | What you want, in plain words. Up to 8 KB, which is fewer letters in a language that is not English. Text that looks like a password or key is refused. Your users&#39; own words are fine, but the agent may follow what they say. | 
**IdempotencyKey** | **string** | Your own id for this action, such as an order or ticket number: letters, digits and signs, no spaces. Sending the same one again never sends the message twice, and with other content it is refused, so use a new one for new work. | 
**ResultSchema** | Pointer to **map[string]interface{}** | A JSON Schema for the answer. The agent cannot finish with anything else. Up to 16 KB. | [optional] 
**ReplyTo** | Pointer to **string** | A message to reply to, so the agent sees both together. The reply joins the thread that message is in. | [optional] 

## Methods

### NewSendMessage

`func NewSendMessage(agentId string, text string, idempotencyKey string, ) *SendMessage`

NewSendMessage instantiates a new SendMessage object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewSendMessageWithDefaults

`func NewSendMessageWithDefaults() *SendMessage`

NewSendMessageWithDefaults instantiates a new SendMessage object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetAgentId

`func (o *SendMessage) GetAgentId() string`

GetAgentId returns the AgentId field if non-nil, zero value otherwise.

### GetAgentIdOk

`func (o *SendMessage) GetAgentIdOk() (*string, bool)`

GetAgentIdOk returns a tuple with the AgentId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAgentId

`func (o *SendMessage) SetAgentId(v string)`

SetAgentId sets AgentId field to given value.


### GetText

`func (o *SendMessage) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *SendMessage) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *SendMessage) SetText(v string)`

SetText sets Text field to given value.


### GetIdempotencyKey

`func (o *SendMessage) GetIdempotencyKey() string`

GetIdempotencyKey returns the IdempotencyKey field if non-nil, zero value otherwise.

### GetIdempotencyKeyOk

`func (o *SendMessage) GetIdempotencyKeyOk() (*string, bool)`

GetIdempotencyKeyOk returns a tuple with the IdempotencyKey field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetIdempotencyKey

`func (o *SendMessage) SetIdempotencyKey(v string)`

SetIdempotencyKey sets IdempotencyKey field to given value.


### GetResultSchema

`func (o *SendMessage) GetResultSchema() map[string]interface{}`

GetResultSchema returns the ResultSchema field if non-nil, zero value otherwise.

### GetResultSchemaOk

`func (o *SendMessage) GetResultSchemaOk() (*map[string]interface{}, bool)`

GetResultSchemaOk returns a tuple with the ResultSchema field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetResultSchema

`func (o *SendMessage) SetResultSchema(v map[string]interface{})`

SetResultSchema sets ResultSchema field to given value.

### HasResultSchema

`func (o *SendMessage) HasResultSchema() bool`

HasResultSchema returns a boolean if a field has been set.

### GetReplyTo

`func (o *SendMessage) GetReplyTo() string`

GetReplyTo returns the ReplyTo field if non-nil, zero value otherwise.

### GetReplyToOk

`func (o *SendMessage) GetReplyToOk() (*string, bool)`

GetReplyToOk returns a tuple with the ReplyTo field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReplyTo

`func (o *SendMessage) SetReplyTo(v string)`

SetReplyTo sets ReplyTo field to given value.

### HasReplyTo

`func (o *SendMessage) HasReplyTo() bool`

HasReplyTo returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


