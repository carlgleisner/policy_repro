defmodule PolicyRepro.Domain.Resource2 do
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
    # This filters and warns on :debug, rather than throwing an error
    policy action_type([:read]) do
      authorize_if actor_present()
    end

    policy action_type([:create, :update, :destroy]) do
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
