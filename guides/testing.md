# Testing

The default offline gate is:

```bash
mix ci
mix docs --warnings-as-errors
```

`mix ci` runs formatting, warnings-as-errors compilation, tests, strict Credo,
and Dialyzer. Fake executable tests cover invocation rendering, typed
unsupported intents, tagged delivery, idle/total timeout separation, result
fidelity, early cleanup, and bounded child teardown.

Authenticated provider checks are opt-in:

```bash
mix test.live
```
