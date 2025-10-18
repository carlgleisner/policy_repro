defmodule PolicyReproTest do
  use ExUnit.Case
  doctest PolicyRepro

  alias PolicyRepro.Domain.{Resource1, Resource2}

  describe "Resource1" do
    def setup_data1 do
      Resource1
      |> Ash.Changeset.for_create(:create, %{name: "Joe"}, actor: :bob)
      |> Ash.create!()
      |> List.wrap()
    end

    test "when an actor is provided, the data is returned" do
      data = setup_data1()

      PolicyRepro.Domain.Resource1
      |> Ash.DataLayer.Simple.set_data(data)
      |> Ash.read!(actor: :bob)
    end

    test "when no actor is provided, filtering is applied as expected" do
      data = setup_data1()

      assert PolicyRepro.Domain.Resource1
             |> Ash.DataLayer.Simple.set_data(data)
             |> Ash.read!() == []

      ## A passing test
      # assert_raise Ash.Error.Forbidden, fn ->
      #   PolicyRepro.Domain.Resource1
      #   |> Ash.DataLayer.Simple.set_data(data)
      #   |> Ash.read!()
      # end
    end
  end

  describe "Resource2" do
    def setup_data2 do
      Resource2
      |> Ash.Changeset.for_create(:create, %{name: "Joe"}, actor: :bob)
      |> Ash.create!()
      |> List.wrap()
    end

    test "when an actor is provided, the data is returned" do
      data = setup_data2()

      PolicyRepro.Domain.Resource2
      |> Ash.DataLayer.Simple.set_data(data)
      |> Ash.read!(actor: :bob)
    end

    test "when no actor is provided, filtering is applied as expected" do
      data = setup_data2()

      assert PolicyRepro.Domain.Resource2
             |> Ash.DataLayer.Simple.set_data(data)
             |> Ash.read!() == []
    end
  end
end
