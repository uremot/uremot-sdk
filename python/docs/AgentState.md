# AgentState

What the agent is doing. `working`: it is on something. `idle`: it waits for a message. `blocked`: it cannot go on by itself, for example it needs a person to sign in, or its start is stuck. `starting`: its desk is on its way up. `unknown`: nothing is known right now, for example because its desk is off or cannot be reached, or because the agent is paused.

## Enum

* `WORKING` (value: `'working'`)

* `IDLE` (value: `'idle'`)

* `BLOCKED` (value: `'blocked'`)

* `STARTING` (value: `'starting'`)

* `UNKNOWN` (value: `'unknown'`)

* `UNRECOGNIZED` (value: `'unrecognized'`)

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


