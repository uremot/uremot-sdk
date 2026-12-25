"""The Uremot API: ``Uremot().agents.hire(HireAgent(...))``."""

import os
from typing import Any, Optional

from urllib3.exceptions import MaxRetryError
from urllib3.util.retry import Retry

from uremot import api
from uremot.api_client import ApiClient
from uremot.configuration import Configuration


class Uremot:
    """Calls answered with 429 or 503 and lost connections are sent again, ``max_retries`` times.

    ``api_key`` is read from ``UREMOT_API_KEY`` when left out. ``timeout`` is in seconds, for one try.
    """

    def __init__(self, api_key: Optional[str] = None, base_url: Optional[str] = None, max_retries: int = 2, timeout: float = 60) -> None:
        key = api_key or os.environ.get("UREMOT_API_KEY")
        if not key:
            raise ValueError("Give an api_key, or set UREMOT_API_KEY.")
        retry = _Retry(max_retries, status_forcelist=(429, 503), allowed_methods=None, backoff_factor=0.5, raise_on_status=False)
        client = _Client(Configuration(host=base_url, access_token=key, retries=retry), timeout)
        # An act that got no answer may have happened, so it is not sent again.
        desks = _Client(Configuration(host=base_url, access_token=key, retries=retry.new(read=0, other=0)), timeout)
        self.agents = api.AgentsApi(client)
        self.apps = api.AppsApi(client)
        self.computes = api.ComputesApi(client)
        self.connections = api.ConnectionsApi(client)
        self.desks = api.DesksApi(desks)
        self.instances = api.InstancesApi(client)
        self.me = api.MeApi(client)
        self.messages = api.MessagesApi(client)
        self.models = api.ModelsApi(client)
        self.regions = api.RegionsApi(client)


class _Retry(Retry):
    def increment(self, method: Any = None, url: Any = None, response: Any = None, error: Any = None, *args: Any, **kwargs: Any) -> Any:
        # Asked to wait longer than a minute: the caller gets the answer now.
        if response is not None and (self.get_retry_after(response) or 0) > 60:
            raise MaxRetryError(kwargs.get("_pool"), url)
        return super().increment(method, url, response, error, *args, **kwargs)


class _Client(ApiClient):
    def __init__(self, configuration: Configuration, timeout: float) -> None:
        super().__init__(configuration)
        self._timeout = timeout

    def call_api(self, *args: Any, _request_timeout: Any = None, **kwargs: Any) -> Any:
        return super().call_api(*args, _request_timeout=_request_timeout or self._timeout, **kwargs)
