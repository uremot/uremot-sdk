package com.uremot;

import com.uremot.api.*;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.time.Duration;
import okhttp3.Interceptor;
import okhttp3.Response;

/** The Uremot API: {@code new Uremot().agents().hire(new HireAgent()...)}. */
public class Uremot {
  private final ApiClient client;

  /** Takes the key from the {@code UREMOT_API_KEY} environment variable. */
  public Uremot() {
    this(System.getenv("UREMOT_API_KEY"));
  }

  public Uremot(String apiKey) {
    if (apiKey == null || apiKey.isEmpty()) throw new IllegalArgumentException("Give an API key, or set UREMOT_API_KEY.");
    client = new ApiClient();
    client.setBearerToken(apiKey);
    client.setHttpClient(client.getHttpClient().newBuilder().retryOnConnectionFailure(false).readTimeout(Duration.ofSeconds(60)).addInterceptor(Uremot::retry).build());
  }

  public Uremot baseUrl(String url) {
    client.setBasePath(url);
    return this;
  }

  public AgentsApi agents() { return new AgentsApi(client); }
  public AppsApi apps() { return new AppsApi(client); }
  public ComputesApi computes() { return new ComputesApi(client); }
  public ConnectionsApi connections() { return new ConnectionsApi(client); }
  public DesksApi desks() { return new DesksApi(client); }
  public InstancesApi instances() { return new InstancesApi(client); }
  public MeApi me() { return new MeApi(client); }
  public MessagesApi messages() { return new MessagesApi(client); }
  public ModelsApi models() { return new ModelsApi(client); }
  public RegionsApi regions() { return new RegionsApi(client); }

  /** Sends a call again, twice at most, after a 429, a 503 or a lost connection. */
  private static Response retry(Interceptor.Chain chain) throws IOException {
    for (int attempt = 0; ; attempt++) {
      long wait = 500L << attempt;
      try {
        Response response = chain.proceed(chain.request());
        if (attempt >= 2 || response.code() != 429 && response.code() != 503) return response;
        String after = response.header("Retry-After");
        if (after != null && after.matches("[0-9]{1,9}")) wait = Long.parseLong(after) * 1000;
        if (wait > 60_000) return response;
        response.close();
      } catch (IOException e) {
        // An act that got no answer may have happened, so it is not sent again.
        if (attempt >= 2 || chain.call().isCanceled() || chain.request().url().encodedPath().endsWith("/act")) throw e;
      }
      try {
        for (long end = System.nanoTime() + wait * 1_000_000; System.nanoTime() < end; Thread.sleep(50)) {
          if (chain.call().isCanceled()) throw new IOException("Canceled");
        }
      } catch (InterruptedException e) {
        Thread.currentThread().interrupt();
        throw new InterruptedIOException();
      }
    }
  }
}
