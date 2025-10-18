defmodule PolicyRepro.Domain.Resource1 do
  use Ash.Resource,
    otp_app: :policy_repro,
    domain: PolicyRepro.Domain,
    authorizers: [Ash.Policy.Authorizer]

  actions do
    defaults [
      :read,
      :destroy,
      create: [:name],
      update: [:name]
    ]
  end

  policies do
    # This throws `Ash.Error.Forbidden` when no actor is provided
    policy action_type([:create, :read, :update, :destroy]) do
      authorize_if actor_present()
    end
  end

  attributes do
    uuid_v7_primary_key :id

    attribute :name, :string do
      allow_nil? false
      public? true
    end
  end
end
