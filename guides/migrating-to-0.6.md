# Migrating to 0.6

Use `antigravity_cli_sdk ~> 0.6.1` with `cli_subprocess_core ~> 0.12.0`. If you pin
Core directly, update both dependencies together. For applications using
Agent Session Manager, use `agent_session_manager ~> 0.18.0`.

```elixir
{:antigravity_cli_sdk, "~> 0.6.1"}
```

## Model Selection and Reasoning Effort

You can now explicitly select models such as `gemini-3.8-flash` via
`%AntigravityCliSdk.Options{model: "gemini-3.8-flash"}` or the `:model`
option in `AntigravityCliSdk.run/2`. The CLI argument builder will forward
`--model gemini-3.8-flash` to `agy`. Omitting the model or passing `"default"`
continues to allow `agy` to select its own native default. Explicitly selecting
`gemini-3.8-flash` adds its catalog default of medium effort.

Reasoning effort can be specified with `effort: "low"` | `"medium"` | `"high"`
(or atoms `:low`, `:medium`, `:high`). When a model defines a default reasoning
effort in the catalog (e.g. `"medium"` for `gemini-3.8-flash`), it is automatically
forwarded via `--effort` unless overridden.
