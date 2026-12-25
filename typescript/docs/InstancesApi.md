# InstancesApi

All URIs are relative to *https://api.uremot.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**archive**](InstancesApi.md#archive) | **POST** /v1/instances/{instance_id}/archive | Archive an Instance |
| [**get**](InstancesApi.md#get) | **GET** /v1/instances/{instance_id} | Read an Instance |
| [**launch**](InstancesApi.md#launch) | **POST** /v1/instances | Launch an Instance |
| [**list**](InstancesApi.md#list) | **GET** /v1/instances | List Instances |
| [**start**](InstancesApi.md#start) | **POST** /v1/instances/{instance_id}/start | Start an Instance |
| [**stop**](InstancesApi.md#stop) | **POST** /v1/instances/{instance_id}/stop | Stop an Instance |



## archive

> Instance archive(instanceId)

Archive an Instance

Ends an Instance for good, with its files. This cannot be undone. Archiving an agent\&#39;s desk also retires the agent, so that needs &#x60;agents:write&#x60; as well.  Archiving it again succeeds and changes nothing. You can still read it for 90 days.  Needs &#x60;instances:write&#x60;.

### Example

```ts
import { Uremot } from '@uremot/sdk';

const uremot = new Uremot(); // reads UREMOT_API_KEY
// string: The Instance's id.
const instanceId = "instanceId_example";
const data = await uremot.instances.archive(instanceId);
console.log(data);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **instanceId** | `string` | The Instance\&#39;s id. | [Defaults to `undefined`] |

### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The archived Instance. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## get

> Instance get(instanceId)

Read an Instance

Reads one Instance: whether it runs, where, and what is wrong if it does not.  Needs &#x60;instances:read&#x60;.

### Example

```ts
import { Uremot } from '@uremot/sdk';

const uremot = new Uremot(); // reads UREMOT_API_KEY
// string: The Instance's id.
const instanceId = "instanceId_example";
const data = await uremot.instances.get(instanceId);
console.log(data);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **instanceId** | `string` | The Instance\&#39;s id. | [Defaults to `undefined`] |

### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The Instance. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## launch

> Instance launch(launchInstance)

Launch an Instance

Launches an App as an Instance without an agent: a database, a service or an empty desk. To get an agent with a desk, use &#x60;agents.hire&#x60;.  Without &#x60;compute_id&#x60; it runs on Uremot Cloud, which runs desks only. A service needs &#x60;compute_id&#x60;, one of your shared machines.  Send the same &#x60;idempotency_key&#x60; again if you did not get a response: you get the Instance you already launched, never a second one.  Needs &#x60;instances:write&#x60;.

### Example

```ts
import { Uremot, type LaunchInstance } from '@uremot/sdk';

const uremot = new Uremot(); // reads UREMOT_API_KEY
// LaunchInstance
const launchInstance: LaunchInstance = {"app_id":"9a8b7c6d-5e4f-4a3b-8c2d-1e0f9a8b7c6d","compute_id":"6f5e4d3c-2b1a-4098-8776-554433221100","idempotency_key":"pr-318-db","name":"pr-318-db","secrets":{"POSTGRES_PASSWORD":"ci-db-password"},"slug":"pr-318-db"};
const data = await uremot.instances.launch(launchInstance);
console.log(data);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **launchInstance** | [LaunchInstance](LaunchInstance.md) |  | |

### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | The Instance, starting in the background. |  -  |
| **400** | Something in the call is wrong. The message names the field. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **409** | It does not fit the state things are in. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## list

> InstancePage list(kind, status, cursor, limit)

List Instances

Lists your Instances, newest first, your agents\&#39; desks included. A computer someone shares with you is not an Instance here.  Needs &#x60;instances:read&#x60;.

### Example

```ts
import { Uremot } from '@uremot/sdk';

const uremot = new Uremot(); // reads UREMOT_API_KEY
const data = await uremot.instances.list();
console.log(data);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **kind** | `InstanceKind` | Only desks, or only services. | [Optional] [Defaults to `undefined`] [Enum: desk, service] |
| **status** | `InstanceStatus` | Only Instances with this status. | [Optional] [Defaults to `undefined`] [Enum: active, archived] |
| **cursor** | `string` | Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | [Optional] [Defaults to `undefined`] |
| **limit** | `number` | How many to return, 1 to 100. | [Optional] [Defaults to `50`] |

### Return type

[**InstancePage**](InstancePage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | One page of Instances. |  -  |
| **400** | Something in the call is wrong. The message names the field. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## start

> Instance start(instanceId)

Start an Instance

Starts a stopped or sleeping Instance and returns at once. Read &#x60;state&#x60; to see when it runs. You rarely need this for an agent: a message wakes a sleeping desk by itself.  Needs &#x60;instances:write&#x60;.

### Example

```ts
import { Uremot } from '@uremot/sdk';

const uremot = new Uremot(); // reads UREMOT_API_KEY
// string: The Instance's id.
const instanceId = "instanceId_example";
const data = await uremot.instances.start(instanceId);
console.log(data);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **instanceId** | `string` | The Instance\&#39;s id. | [Defaults to `undefined`] |

### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The Instance, starting. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **409** | It does not fit the state things are in. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## stop

> Instance stop(instanceId)

Stop an Instance

Stops an Instance and keeps its files. What runs in it ends. A stopped desk stays stopped until something starts it.  Needs &#x60;instances:write&#x60;.

### Example

```ts
import { Uremot } from '@uremot/sdk';

const uremot = new Uremot(); // reads UREMOT_API_KEY
// string: The Instance's id.
const instanceId = "instanceId_example";
const data = await uremot.instances.stop(instanceId);
console.log(data);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **instanceId** | `string` | The Instance\&#39;s id. | [Defaults to `undefined`] |

### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The Instance, stopping. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **409** | It does not fit the state things are in. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)

