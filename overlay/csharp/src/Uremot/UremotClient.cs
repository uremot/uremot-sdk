#nullable enable
using System;
using System.Net.Http;
using System.Threading;
using System.Threading.Tasks;
using Uremot.Api;
using Uremot.Client;

namespace Uremot
{
    /// <summary>The Uremot API: <c>await new UremotClient().Agents.HireAsync(new HireAgent(...))</c>.</summary>
    public class UremotClient
    {
        public AgentsApi Agents { get; }
        public AppsApi Apps { get; }
        public ComputesApi Computes { get; }
        public ConnectionsApi Connections { get; }
        public DesksApi Desks { get; }
        public InstancesApi Instances { get; }
        public MeApi Me { get; }
        public MessagesApi Messages { get; }
        public ModelsApi Models { get; }
        public RegionsApi Regions { get; }

        /// <param name="apiKey">Default: the <c>UREMOT_API_KEY</c> environment variable.</param>
        /// <param name="baseUrl">Where the API is.</param>
        /// <param name="maxRetries">How often to send a call again after a 429, a 503 or a lost connection.</param>
        public UremotClient(string? apiKey = null, string baseUrl = "https://api.uremot.com", int maxRetries = 2)
        {
            apiKey ??= Environment.GetEnvironmentVariable("UREMOT_API_KEY");
            if (string.IsNullOrEmpty(apiKey)) throw new ArgumentException("Give an API key, or set UREMOT_API_KEY.");
            var handler = new HttpClientHandler();
            var http = new HttpClient(new Retrying(handler, maxRetries)) { Timeout = TimeSpan.FromMinutes(6) };
            var config = new Configuration { BasePath = baseUrl, AccessToken = apiKey, Timeout = TimeSpan.FromMinutes(6) };
            Agents = new AgentsApi(http, config, handler);
            Apps = new AppsApi(http, config, handler);
            Computes = new ComputesApi(http, config, handler);
            Connections = new ConnectionsApi(http, config, handler);
            Desks = new DesksApi(http, config, handler);
            Instances = new InstancesApi(http, config, handler);
            Me = new MeApi(http, config, handler);
            Messages = new MessagesApi(http, config, handler);
            Models = new ModelsApi(http, config, handler);
            Regions = new RegionsApi(http, config, handler);
        }

        private sealed class Retrying(HttpMessageHandler next, int max) : DelegatingHandler(next)
        {
            protected override async Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, CancellationToken cancel)
            {
                if (request.Content != null) await request.Content.LoadIntoBufferAsync();
                for (var attempt = 0; ; attempt++)
                {
                    var wait = TimeSpan.FromMilliseconds(500 << attempt);
                    using var one = CancellationTokenSource.CreateLinkedTokenSource(cancel);
                    one.CancelAfter(TimeSpan.FromMinutes(1));
                    try
                    {
                        var response = await base.SendAsync(request, one.Token);
                        if (attempt >= max || (int)response.StatusCode is not (429 or 503)) return response;
                        wait = response.Headers.RetryAfter?.Delta ?? wait;
                        if (wait > TimeSpan.FromMinutes(1)) return response;
                        response.Dispose();
                    }
                    // An act that got no answer may have happened, so it is not sent again.
                    catch (Exception e) when (e is HttpRequestException or OperationCanceledException && !cancel.IsCancellationRequested
                        && attempt < max && !request.RequestUri!.AbsolutePath.EndsWith("/act")) { }
                    await Task.Delay(wait, cancel);
                }
            }
        }
    }
}
