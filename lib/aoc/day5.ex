defmodule AOC.Day5 do
  @moduledoc false
  alias AOC.Day5.Operations

  def part1(input) do
    ~r/\[(.*?)\]/
    |> Regex.scan(input, capture: :all_but_first)
    |> List.flatten()
    |> Enum.map(&Operations.new/1)
    |> possible_times(3)
    |> Enum.sum()
  end

  def part2(input) do
    ~r/\[(.*?)\]/
    |> Regex.scan(input, capture: :all_but_first)
    |> List.flatten()
    |> Enum.map(&Operations.new/1)
    |> possible_times()
    |> Enum.sum()
  end

  defp possible_times(operations, max_presses) do
    operations |> permutations(max_presses) |> Stream.map(&apply_operations/1) |> Stream.uniq()
  end

  defp possible_times(_operations) do
    []
  end

  defp apply_operations(operations) do
    Enum.reduce(operations, 0, & &1.(&2))
  end

  def permutations(list, n), do: add_permutations(list, n - 1, Enum.map(list, &[&1]))
  defp add_permutations(_list, 0, permutations), do: permutations

  defp add_permutations(list, n, permutations) do
    add_permutations(list, n - 1, Enum.flat_map(list, fn elem -> Enum.map(permutations, &[elem | &1]) end))
  end

  defmodule Operations do
    @moduledoc false
    def new(<<"*", label::binary>>) do
      number = String.to_integer(label)

      &case &1 * number do
        n when n < 10_000 -> n
        _ -> &1
      end
    end

    def new(<<"/", label::binary>>) do
      number = String.to_integer(label)
      &div(&1, number)
    end

    def new(<<from::binary-size(1), "->", to::binary>>) do
      &(&1 |> to_string() |> String.replace(from, to) |> String.to_integer())
    end

    def new("oct") do
      &case &1 |> Integer.to_string(8) |> String.to_integer() do
        n when n < 10_000 -> n
        _ -> &1
      end
    end

    def new("bksp") do
      &div(&1, 10)
    end

    def new(label) do
      &case String.to_integer("#{&1}#{label}") do
        n when n < 10_000 -> n
        _ -> &1
      end
    end
  end
end
