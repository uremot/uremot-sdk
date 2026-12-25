# \InstancesApi

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**archive**](InstancesApi.md#archive) | **POST** /v1/instances/{instance_id}/archive | Archive an Instance
[**get**](InstancesApi.md#get) | **GET** /v1/instances/{instance_id} | Read an Instance
[**launch**](InstancesApi.md#launch) | **POST** /v1/instances | Launch an Instance
[**list**](InstancesApi.md#list) | **GET** /v1/instances | List Instances
[**start**](InstancesApi.md#start) | **POST** /v1/instances/{instance_id}/start | Start an Instance
[**stop**](InstancesApi.md#stop) | **POST** /v1/instances/{instance_id}/stop | Stop an Instance



## archive

> models::Instance archive(instance_id)
Archive an Instance

Ends an Instance for good, with its files. This cannot be undone. Archiving an agent's desk also retires the agent, so that needs `agents:write` as well.  Archiving it again succeeds and changes nothing. You can still read it for 90 days.  Needs `instances:write`.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**instance_id** | **String** | The Instance's id. | [required] |

### Return type

[**models::Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## get

> models::Instance get(instance_id)
Read an Instance

Reads one Instance: whether it runs, where, and what is wrong if it does not.  Needs `instances:read`.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**instance_id** | **String** | The Instance's id. | [required] |

### Return type

[**models::Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## launch

> models::Instance launch(launch_instance)
Launch an Instance

Launches an App as an Instance without an agent: a database, a service or an empty desk. To get an agent with a desk, use `agents.hire`.  Without `compute_id` it runs on Uremot Cloud, which runs desks only. A service needs `compute_id`, one of your shared machines.  Send the same `idempotency_key` again if you did not get a response: you get the Instance you already launched, never a second one.  Needs `instances:write`.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**launch_instance** | [**LaunchInstance**](LaunchInstance.md) |  | [required] |

### Return type

[**models::Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## list

> models::InstancePage list(kind, status, cursor, limit)
List Instances

Lists your Instances, newest first, your agents' desks included. A computer someone shares with you is not an Instance here.  Needs `instances:read`.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**kind** | Option<[**InstanceKind**](InstanceKind.md)> | Only desks, or only services. |  |
**status** | Option<[**InstanceStatus**](InstanceStatus.md)> | Only Instances with this status. |  |
**cursor** | Option<**String**> | Where to continue: `next_cursor` of the page before. Leave it out for the first page. |  |
**limit** | Option<**i32**> | How many to return, 1 to 100. |  |[default to 50]

### Return type

[**models::InstancePage**](InstancePage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## start

> models::Instance start(instance_id)
Start an Instance

Starts a stopped or sleeping Instance and returns at once. Read `state` to see when it runs. You rarely need this for an agent: a message wakes a sleeping desk by itself.  Needs `instances:write`.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**instance_id** | **String** | The Instance's id. | [required] |

### Return type

[**models::Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## stop

> models::Instance stop(instance_id)
Stop an Instance

Stops an Instance and keeps its files. What runs in it ends. A stopped desk stays stopped until something starts it.  Needs `instances:write`.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**instance_id** | **String** | The Instance's id. | [required] |

### Return type

[**models::Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

