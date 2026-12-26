<p align="center">
  <img src="assets/antigravity_cli_sdk.svg" alt="AntigravityCliSdk" width="200" height="200">
</p>

<p align="center">
  <a href="https://github.com/nshkrdotcom/antigravity_cli_sdk"><img src="https://img.shields.io/badge/GitHub-nshkrdotcom%2Fantigravity__cli__sdk-24292e?logo=github" alt="GitHub"></a>
  <a href="https://github.com/nshkrdotcom/antigravity_cli_sdk/blob/main/LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="MIT License"></a>
</p>

# AntigravityCliSdk

Current release: **0.7.0**.

`AntigravityCliSdk` is the supported Google coding-agent SDK for the
Antigravity CLI (`agy`). It gives Elixir applications a typed streaming API,
a simple synchronous
`run/2`, governed launch checks, and the runtime module consumed by
`agent_session_manager` for the `:antigravity` SDK lane.

The retired `gemini_cli_sdk` is not supported or revived by this package.
`gemini_ex` is a distinct model API SDK and is not a coding-agent CLI runtime.

The SDK does not reimplement subprocess handling. It uses
`cli_subprocess_core`, the same core runtime that powers ASM's common
Antigravity lane.

## Antigravity model selection

Use `AntigravityCliSdk.Models.list_available/1` to load the signed-in account's exact model IDs in CLI order.
The bundled catalog also includes Gemini 4 Carbon for eligible Google AI Ultra
and Enterprise accounts. Select an advertised slug to pin a model. An omitted
model, `default`, or `auto` delegates selection to `agy`. Refresh discovery
after changing accounts. A failed discovery query returns an error, while a
successful empty list returns `{:ok, []}`. A rejected explicit selection
returns a `:model_rejected` error with the requested model in its context.
Refresh discovery and choose another advertised model if needed.

## Installation

AntigravityCliSdk 0.7.0 requires Elixir 1.19 or later and
`cli_subprocess_core ~> 0.13.0`.

Add the package to your dependencies.

```elixir
def deps do
  [
    {:antigravity_cli_sdk, "~> 0.7.0"}
  ]
end
```

## Quickstart

```elixir
{:ok, text} =
  AntigravityCliSdk.run("Reply with exactly: OK", %AntigravityCliSdk.Options{
    dangerously_skip_permissions: true
  })
```

For streaming:

```elixir
"Explain OTP in one sentence."
|> AntigravityCliSdk.execute(%AntigravityCliSdk.Options{})
|> Enum.each(fn
  %AntigravityCliSdk.Types.MessageEvent{content: text} -> IO.write(text)
  %AntigravityCliSdk.Types.ResultEvent{} -> :ok
  %AntigravityCliSdk.Types.ErrorEvent{} = error -> IO.inspect(error)
end)
```

## Configuration

Runtime configuration is explicit:

- `ANTIGRAVITY_CLI_PATH` is translated by `config/runtime.exs` into the app
  config key `:cli_path`.
- `ANTIGRAVITY_MODEL` becomes the app config key `:model`.
- `ANTIGRAVITY_LOG_FILE` becomes the app config key `:log_file`.
- `%AntigravityCliSdk.Options{api_key: value}` becomes
  `ANTIGRAVITY_API_KEY` in the child process environment.

Library modules read application config, not the parent OS environment.

Three independent timeout controls are available:

- `timeout_ms` is the idle wait between stream events;
- `run_deadline_ms` is a non-rearming total run ceiling;
- `transport_headless_timeout_ms` is the bounded orphan-reap window passed to
  the Core transport.

Pass a JSON Schema map as `output_schema` to request a structured result.
Read `ResultEvent.object` from `AntigravityCliSdk.execute/2`. Only a successful
terminal frame supplies the value. Run `mix run examples/structured_output.exs`
with a signed-in agy CLI. The SDK still rejects `completion_only: true` before launch.

## Live Example

```bash
mix run examples/simple_stream.exs
```

The example uses the real `agy` binary through `cli_subprocess_core`.
Run the full SDK-owned suite with:

```bash
bash examples/run_all.sh
```

See [Examples](examples/README.md) for the full inventory. ASM provider
examples live in `agent_session_manager/examples`.

## Documentation

- [Getting Started](guides/getting-started.md)
- [Options](guides/options.md)
- [Streaming](guides/streaming.md)
- [Sessions](guides/sessions.md)
- [Authentication](guides/authentication.md)
- [Error Handling](guides/error-handling.md)
- [Testing](guides/testing.md)
- [ASM Integration](guides/asm-integration.md)
- [Architecture](guides/architecture.md)
- [Examples](examples/README.md)

## Observing cleanup

Use `AntigravityCliSdk.Runtime.CLI.start_attempt/2` to receive a dedicated session and a cleanup handle. A cancellation acknowledgment records a decision. A clean receipt confirms closure of the dedicated transport only. It cannot certify descendant or remote provider termination. Await the handle within 30 seconds of settlement.

## License

Licensed under the [MIT License](LICENSE).
