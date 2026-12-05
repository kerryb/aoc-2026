defmodule AOC.Day5 do
  @moduledoc false
  def part1(input) do
    ~r/\[(.*?)\]/ |> Regex.scan(input, capture: :all_but_first) |> List.flatten()
  end

  defmodule Operations do
    @moduledoc false
    def new(<<"*", label::binary>>) do
      number = String.to_integer(label)
      &(&1 * number)
    end

    def new(<<"/", label::binary>>) do
      number = String.to_integer(label)
      &div(&1, number)
    end

    def new(<<from::binary-size(1), "->", to::binary>>) do
      &(&1 |> to_string() |> String.replace(from, to) |> String.to_integer())
    end

    def new("oct") do
      &(&1 |> Integer.to_string(8) |> String.to_integer())
    end

    def new("bksp") do
      &div(&1, 10)
    end

    def new(label) do
      number = String.to_integer(label)
      digits = String.length(label)

      fn
        0 -> number
        value -> value * 10 ** digits + number
      end
    end
  end
end
