alias AntigravityCliSdk.{Options, Types.ResultEvent}

schema = %{
  "type" => "object",
  "properties" => %{"answer" => %{"type" => "integer"}},
  "required" => ["answer"],
  "additionalProperties" => false
}

events =
  AntigravityCliSdk.execute("Calculate 6 times 7. Return the answer. Do not use tools.", %Options{
    output_schema: schema
  })

case Enum.find(events, &match?(%ResultEvent{}, &1)) do
  %ResultEvent{status: :completed, object: %{"answer" => 42}} ->
    IO.puts("Structured answer verified: 42")

  _ ->
    raise "Expected a successful agy structured result"
end
