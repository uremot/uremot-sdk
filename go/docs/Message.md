# Message

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | The message&#39;s id. | 
**AgentId** | **string** | The agent it was sent to, or that sent it. | 
**Sender** | [**Party**](Party.md) | Who wrote it. | 
**Text** | **string** | The text, as Markdown. | 
**ReplyTo** | **NullableString** | The message this one replies to: always the first one of its thread. | 
**CreatedAt** | **time.Time** | When it was sent. | 
**Answer** | [**NullableAnswer**](Answer.md) | The answer of the agent. &#x60;null&#x60; on a message the agent wrote itself. | 
**Error** | [**NullableProblem**](Problem.md) | Why the agent has not started on it, for example because Uremot Cloud has no room. &#x60;null&#x60; when nothing is wrong. | 

## Methods

### NewMessage

`func NewMessage(id string, agentId string, sender Party, text string, replyTo NullableString, createdAt time.Time, answer NullableAnswer, error_ NullableProblem, ) *Message`

NewMessage instantiates a new Message object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewMessageWithDefaults

`func NewMessageWithDefaults() *Message`

NewMessageWithDefaults instantiates a new Message object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *Message) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *Message) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *Message) SetId(v string)`

SetId sets Id field to given value.


### GetAgentId

`func (o *Message) GetAgentId() string`

GetAgentId returns the AgentId field if non-nil, zero value otherwise.

### GetAgentIdOk

`func (o *Message) GetAgentIdOk() (*string, bool)`

GetAgentIdOk returns a tuple with the AgentId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAgentId

`func (o *Message) SetAgentId(v string)`

SetAgentId sets AgentId field to given value.


### GetSender

`func (o *Message) GetSender() Party`

GetSender returns the Sender field if non-nil, zero value otherwise.

### GetSenderOk

`func (o *Message) GetSenderOk() (*Party, bool)`

GetSenderOk returns a tuple with the Sender field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSender

`func (o *Message) SetSender(v Party)`

SetSender sets Sender field to given value.


### GetText

`func (o *Message) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *Message) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *Message) SetText(v string)`

SetText sets Text field to given value.


### GetReplyTo

`func (o *Message) GetReplyTo() string`

GetReplyTo returns the ReplyTo field if non-nil, zero value otherwise.

### GetReplyToOk

`func (o *Message) GetReplyToOk() (*string, bool)`

GetReplyToOk returns a tuple with the ReplyTo field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReplyTo

`func (o *Message) SetReplyTo(v string)`

SetReplyTo sets ReplyTo field to given value.


### SetReplyToNil

`func (o *Message) SetReplyToNil(b bool)`

 SetReplyToNil sets the value for ReplyTo to be an explicit nil

### UnsetReplyTo
`func (o *Message) UnsetReplyTo()`

UnsetReplyTo ensures that no value is present for ReplyTo, not even an explicit nil
### GetCreatedAt

`func (o *Message) GetCreatedAt() time.Time`

GetCreatedAt returns the CreatedAt field if non-nil, zero value otherwise.

### GetCreatedAtOk

`func (o *Message) GetCreatedAtOk() (*time.Time, bool)`

GetCreatedAtOk returns a tuple with the CreatedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCreatedAt

`func (o *Message) SetCreatedAt(v time.Time)`

SetCreatedAt sets CreatedAt field to given value.


### GetAnswer

`func (o *Message) GetAnswer() Answer`

GetAnswer returns the Answer field if non-nil, zero value otherwise.

### GetAnswerOk

`func (o *Message) GetAnswerOk() (*Answer, bool)`

GetAnswerOk returns a tuple with the Answer field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAnswer

`func (o *Message) SetAnswer(v Answer)`

SetAnswer sets Answer field to given value.


### SetAnswerNil

`func (o *Message) SetAnswerNil(b bool)`

 SetAnswerNil sets the value for Answer to be an explicit nil

### UnsetAnswer
`func (o *Message) UnsetAnswer()`

UnsetAnswer ensures that no value is present for Answer, not even an explicit nil
### GetError

`func (o *Message) GetError() Problem`

GetError returns the Error field if non-nil, zero value otherwise.

### GetErrorOk

`func (o *Message) GetErrorOk() (*Problem, bool)`

GetErrorOk returns a tuple with the Error field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetError

`func (o *Message) SetError(v Problem)`

SetError sets Error field to given value.


### SetErrorNil

`func (o *Message) SetErrorNil(b bool)`

 SetErrorNil sets the value for Error to be an explicit nil

### UnsetError
`func (o *Message) UnsetError()`

UnsetError ensures that no value is present for Error, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


