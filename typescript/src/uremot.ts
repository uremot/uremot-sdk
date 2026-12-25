import * as api from "./apis/index";
import type { ErrorError } from "./models/index";
import { Configuration, ResponseError, type FetchAPI, type ResponseContext } from "./runtime";

export * from "./index";

export interface UremotOptions {
  /** Your API key. Default: the `UREMOT_API_KEY` environment variable. */
  apiKey?: string;
  baseUrl?: string;
  /** How often to send a call again after a 429, a 503 or a lost connection. Default: 2. */
  maxRetries?: number;
  /** Milliseconds one try may take. Default: 60,000. */
  timeout?: number;
  fetch?: FetchAPI;
}

/** A refused call. Decide on `reason.code` in your code; `message` is for people. */
export class UremotError extends ResponseError {
  constructor(response: Response, readonly reason?: ErrorError) {
    super(response, reason ? `${response.status} ${reason.code}: ${reason.message}` : `${response.status} ${response.statusText}`);
  }
}

/** The Uremot API. `await new Uremot().agents.hire({ ... })` */
export class Uremot {
  readonly agents: api.AgentsApi;
  readonly apps: api.AppsApi;
  readonly computes: api.ComputesApi;
  readonly connections: api.ConnectionsApi;
  readonly desks: api.DesksApi;
  readonly instances: api.InstancesApi;
  readonly me: api.MeApi;
  readonly messages: api.MessagesApi;
  readonly models: api.ModelsApi;
  readonly regions: api.RegionsApi;

  constructor(options: UremotOptions = {}) {
    const key = options.apiKey ?? globalThis.process?.env.UREMOT_API_KEY;
    if (!key) throw new Error("Give an apiKey, or set UREMOT_API_KEY.");
    const config = new Configuration({ accessToken: key, basePath: options.baseUrl, fetchApi: retrying(options), middleware: [{ post: refuse }] });
    this.agents = new api.AgentsApi(config);
    this.apps = new api.AppsApi(config);
    this.computes = new api.ComputesApi(config);
    this.connections = new api.ConnectionsApi(config);
    this.desks = new api.DesksApi(config);
    this.instances = new api.InstancesApi(config);
    this.me = new api.MeApi(config);
    this.messages = new api.MessagesApi(config);
    this.models = new api.ModelsApi(config);
    this.regions = new api.RegionsApi(config);
  }
}

async function refuse({ response }: ResponseContext): Promise<void> {
  if (response.ok) return;
  const body = await response.clone().json().catch(() => undefined);
  throw new UremotError(response, body?.error);
}

// `desks.act` is the one call that must not be sent twice when its outcome is unknown.
function retrying({ maxRetries = 2, timeout = 60_000, fetch: send = fetch }: UremotOptions): FetchAPI {
  return async (input, init) => {
    for (let attempt = 0; ; attempt++) {
      const limit = AbortSignal.timeout(timeout);
      const signal = init?.signal ? AbortSignal.any([init.signal, limit]) : limit;
      let wait = 0.5 * 2 ** attempt;
      try {
        const response = await send(input, { ...init, signal });
        if ((response.status !== 429 && response.status !== 503) || attempt >= maxRetries) return response;
        wait = Number(response.headers.get("retry-after")) || wait;
        if (wait > 60) return response;
        await response.body?.cancel();
      } catch (error) {
        if (init?.signal?.aborted || attempt >= maxRetries || String(input).endsWith("/act")) throw error;
      }
      await pause(wait, init?.signal);
    }
  };
}

function pause(seconds: number, signal?: AbortSignal | null): Promise<void> {
  return new Promise((resolve, reject) => {
    const stop = () => {
      clearTimeout(timer);
      reject(signal!.reason);
    };
    const timer = setTimeout(() => {
      signal?.removeEventListener("abort", stop);
      resolve();
    }, seconds * 1000);
    if (signal?.aborted) stop();
    else signal?.addEventListener("abort", stop, { once: true });
  });
}
