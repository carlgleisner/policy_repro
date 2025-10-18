defmodule PolicyRepro.Domain do
  use Ash.Domain,
    otp_app: :policy_repro

  resources do
    resource PolicyRepro.Domain.Resource1
    resource PolicyRepro.Domain.Resource2
  end
end
