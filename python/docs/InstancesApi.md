# uremot.InstancesApi

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**archive**](InstancesApi.md#archive) | **POST** /v1/instances/{instance_id}/archive | Archive an Instance
[**get**](InstancesApi.md#get) | **GET** /v1/instances/{instance_id} | Read an Instance
[**launch**](InstancesApi.md#launch) | **POST** /v1/instances | Launch an Instance
[**list**](InstancesApi.md#list) | **GET** /v1/instances | List Instances
[**start**](InstancesApi.md#start) | **POST** /v1/instances/{instance_id}/start | Start an Instance
[**stop**](InstancesApi.md#stop) | **POST** /v1/instances/{instance_id}/stop | Stop an Instance


# **archive**
> Instance archive(instance_id)

Archive an Instance

Ends an Instance for good, with its files. This cannot be undone. Archiving an agent's desk also retires the agent, so that needs `agents:write` as well.

Archiving it again succeeds and changes nothing. You can still read it for 90 days.

Needs `instances:write`.

### Example

* Bearer Authentication (api_key):
```python
from uremot.client import Uremot
from uremot.models.instance import Instance

uremot = Uremot()  # reads UREMOT_API_KEY
instance_id = 'instance_id_example'  # str: The Instance's id.
response = uremot.instances.archive(instance_id)
print(response)
```


### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **instance_id** | **str**| The Instance&#39;s id. | 

### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The archived Instance. |  -  |
**401** | The key is missing, wrong or revoked. |  -  |
**403** | The key may not do this. |  -  |
**404** | There is nothing with this id or name that the key can see. |  -  |
**429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
**503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get**
> Instance get(instance_id)

Read an Instance

Reads one Instance: whether it runs, where, and what is wrong if it does not.

Needs `instances:read`.

### Example

* Bearer Authentication (api_key):
```python
from uremot.client import Uremot
from uremot.models.instance import Instance

uremot = Uremot()  # reads UREMOT_API_KEY
instance_id = 'instance_id_example'  # str: The Instance's id.
response = uremot.instances.get(instance_id)
print(response)
```


### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **instance_id** | **str**| The Instance&#39;s id. | 

### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The Instance. |  -  |
**401** | The key is missing, wrong or revoked. |  -  |
**403** | The key may not do this. |  -  |
**404** | There is nothing with this id or name that the key can see. |  -  |
**429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
**503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **launch**
> Instance launch(launch_instance)

Launch an Instance

Launches an App as an Instance without an agent: a database, a service or an empty desk. To get an agent with a desk, use `agents.hire`.

Without `compute_id` it runs on Uremot Cloud, which runs desks only. A service needs `compute_id`, one of your shared machines.

Send the same `idempotency_key` again if you did not get a response: you get the Instance you already launched, never a second one.

Needs `instances:write`.

### Example

* Bearer Authentication (api_key):
```python
from uremot.client import Uremot
from uremot.models.instance import Instance
from uremot.models.launch_instance import LaunchInstance

uremot = Uremot()  # reads UREMOT_API_KEY
launch_instance = LaunchInstance.from_dict({"app_id":"9a8b7c6d-5e4f-4a3b-8c2d-1e0f9a8b7c6d","compute_id":"6f5e4d3c-2b1a-4098-8776-554433221100","idempotency_key":"pr-318-db","name":"pr-318-db","secrets":{"POSTGRES_PASSWORD":"ci-db-password"},"slug":"pr-318-db"})  # LaunchInstance
response = uremot.instances.launch(launch_instance)
print(response)
```


### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **launch_instance** | [**LaunchInstance**](LaunchInstance.md)|  | 

### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**201** | The Instance, starting in the background. |  -  |
**400** | Something in the call is wrong. The message names the field. |  -  |
**401** | The key is missing, wrong or revoked. |  -  |
**403** | The key may not do this. |  -  |
**404** | There is nothing with this id or name that the key can see. |  -  |
**409** | It does not fit the state things are in. |  -  |
**429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
**503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list**
> InstancePage list(kind=kind, status=status, cursor=cursor, limit=limit)

List Instances

Lists your Instances, newest first, your agents' desks included. A computer someone shares with you is not an Instance here.

Needs `instances:read`.

### Example

* Bearer Authentication (api_key):
```python
from uremot.client import Uremot
from uremot.models.instance_kind import InstanceKind
from uremot.models.instance_page import InstancePage
from uremot.models.instance_status import InstanceStatus

uremot = Uremot()  # reads UREMOT_API_KEY
response = uremot.instances.list()
print(response)
```


### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **kind** | [**InstanceKind**](.md)| Only desks, or only services. | [optional] 
 **status** | [**InstanceStatus**](.md)| Only Instances with this status. | [optional] 
 **cursor** | **str**| Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | [optional] 
 **limit** | **int**| How many to return, 1 to 100. | [optional] [default to 50]

### Return type

[**InstancePage**](InstancePage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | One page of Instances. |  -  |
**400** | Something in the call is wrong. The message names the field. |  -  |
**401** | The key is missing, wrong or revoked. |  -  |
**403** | The key may not do this. |  -  |
**429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
**503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **start**
> Instance start(instance_id)

Start an Instance

Starts a stopped or sleeping Instance and returns at once. Read `state` to see when it runs. You rarely need this for an agent: a message wakes a sleeping desk by itself.

Needs `instances:write`.

### Example

* Bearer Authentication (api_key):
```python
from uremot.client import Uremot
from uremot.models.instance import Instance

uremot = Uremot()  # reads UREMOT_API_KEY
instance_id = 'instance_id_example'  # str: The Instance's id.
response = uremot.instances.start(instance_id)
print(response)
```


### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **instance_id** | **str**| The Instance&#39;s id. | 

### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The Instance, starting. |  -  |
**401** | The key is missing, wrong or revoked. |  -  |
**403** | The key may not do this. |  -  |
**404** | There is nothing with this id or name that the key can see. |  -  |
**409** | It does not fit the state things are in. |  -  |
**429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
**503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **stop**
> Instance stop(instance_id)

Stop an Instance

Stops an Instance and keeps its files. What runs in it ends. A stopped desk stays stopped until something starts it.

Needs `instances:write`.

### Example

* Bearer Authentication (api_key):
```python
from uremot.client import Uremot
from uremot.models.instance import Instance

uremot = Uremot()  # reads UREMOT_API_KEY
instance_id = 'instance_id_example'  # str: The Instance's id.
response = uremot.instances.stop(instance_id)
print(response)
```


### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **instance_id** | **str**| The Instance&#39;s id. | 

### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The Instance, stopping. |  -  |
**401** | The key is missing, wrong or revoked. |  -  |
**403** | The key may not do this. |  -  |
**404** | There is nothing with this id or name that the key can see. |  -  |
**409** | It does not fit the state things are in. |  -  |
**429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
**503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

