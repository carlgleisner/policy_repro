# Ash policy reproduction

After upgrading to Ash `3.7.0` policies checking for `actor_present()` with policy conditions using `action_type/1` including `:read` as well as other action types, started throwing `Ash.Error.Forbidden` instead of filtering and warning on `:debug` when calling the `:read` action without passing `actor` as required by the policy.

When calling the read action without passing `actor` on a resource with:

```elixir
policies do
  policy action_type([:create, :read, :update, :destroy]) do
    authorize_if actor_present()
  end
end
```

results in:

```elixir
** (Ash.Error.Forbidden) 
Bread Crumbs:
  > Error returned from: PolicyRepro.Domain.Resource1.read

Forbidden Error

* forbidden:

PolicyRepro.Domain.Resource1.read


Policy Breakdown
unknown actor

  Policy | ?:
    condition: action.type in [:create, :read, :update, :destroy]
  (ash 3.7.1) lib/ash/error/forbidden/policy.ex:12: Ash.Error.Forbidden.Policy."exception (overridable 2)"/1
  (ash 3.7.1) lib/ash/error/forbidden/policy.ex:34: Ash.Error.Forbidden.Policy.exception/1
  (ash 3.7.1) lib/ash/policy/authorizer/authorizer.ex:1774: Ash.Policy.Authorizer.handle_strict_check_result/2
  (ash 3.7.1) lib/ash/policy/authorizer/authorizer.ex:697: Ash.Policy.Authorizer.strict_check/2
  (ash 3.7.1) lib/ash/can.ex:598: anonymous fn/5 in Ash.Can.run_check/4
  (elixir 1.18.4) lib/enum.ex:4968: Enumerable.List.reduce/3
  (elixir 1.18.4) lib/enum.ex:2600: Enum.reduce_while/3
    (ash 3.7.1) lib/ash/error/forbidden.ex:7: Ash.Error.Forbidden.exception/1
    (ash 3.7.1) /Users/carlgleisner/src/policy_repro/deps/splode/lib/splode.ex:264: Ash.Error.to_class/2
    (ash 3.7.1) lib/ash/error/error.ex:112: Ash.Error.to_error_class/2
    (ash 3.7.1) lib/ash/actions/read/read.ex:527: anonymous fn/3 in Ash.Actions.Read.do_run/3
    (ash 3.7.1) lib/ash/actions/read/read.ex:460: Ash.Actions.Read.do_run/3
    (ash 3.7.1) lib/ash/actions/read/read.ex:90: anonymous fn/3 in Ash.Actions.Read.run/3
    iex:12: (file)
```

However, if the policy is modified so that the policy condition for `:create` is not mixed with other action types:

```elixir
policies do
  policy action_type([:read]) do
    authorize_if actor_present()
  end

  policy action_type([:create, :update, :destroy]) do
    authorize_if actor_present()
  end
end
```

then the expected filtering and warning on `:debug` occurs.

```elixir
Resource2 |> Ash.DataLayer.Simple.set_data(data) |> Ash.read!()

06:45:41.438 [debug] PolicyRepro.Domain.Resource2.read: skipped query run due to filter being false"

[]
```

## Failing tests

Run the failing tests to reproduce:

```
mix deps.get
mix test
```