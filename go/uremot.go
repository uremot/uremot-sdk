package uremot

import (
	"net"
	"net/http"
	"strconv"
	"strings"
	"time"
)

// New returns a client for the Uremot API that uses this key.
// A call answered with 429 or 503, or whose connection was lost, is sent again twice.
func New(apiKey string) *APIClient {
	config := NewConfiguration()
	config.AddDefaultHeader("Authorization", "Bearer "+apiKey)
	config.HTTPClient = &http.Client{
		Transport: retrying{&http.Transport{
			Proxy:                 http.ProxyFromEnvironment,
			DialContext:           (&net.Dialer{Timeout: 10 * time.Second}).DialContext,
			TLSHandshakeTimeout:   10 * time.Second,
			ResponseHeaderTimeout: time.Minute,
			IdleConnTimeout:       90 * time.Second,
			ForceAttemptHTTP2:     true,
		}, 2},
		// The API never redirects, and Go would send the key along.
		CheckRedirect: func(*http.Request, []*http.Request) error { return http.ErrUseLastResponse },
		Timeout:       6 * time.Minute,
	}
	return NewAPIClient(config)
}

// reason is what a failed call says: the API's own code and message when it gave them.
func reason(e GenericOpenAPIError) string {
	if refused, ok := e.model.(Error); ok {
		return e.error + ", " + refused.Error.Code + ": " + refused.Error.Message
	}
	return e.error
}

type retrying struct {
	next http.RoundTripper
	max  int
}

func (r retrying) RoundTrip(request *http.Request) (*http.Response, error) {
	for attempt := 0; ; attempt++ {
		if attempt > 0 && request.GetBody != nil {
			body, err := request.GetBody()
			if err != nil {
				return nil, err
			}
			request = request.Clone(request.Context())
			request.Body = body
		}
		response, err := r.next.RoundTrip(request)
		wait := 500 * time.Millisecond << attempt
		switch {
		// An act that got no answer may have happened, so it is not sent again.
		case err != nil && (attempt >= r.max || strings.HasSuffix(request.URL.Path, "/act")):
			return nil, err
		case err == nil && (attempt >= r.max || response.StatusCode != 429 && response.StatusCode != 503):
			return response, nil
		case err == nil:
			if seconds, err := strconv.Atoi(response.Header.Get("Retry-After")); err == nil {
				wait = time.Duration(seconds) * time.Second
			}
			if wait > time.Minute {
				return response, nil
			}
			response.Body.Close()
		}
		select {
		case <-request.Context().Done():
			return nil, request.Context().Err()
		case <-time.After(wait):
		}
	}
}
