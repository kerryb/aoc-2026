defmodule AOC.Day5 do
  @moduledoc false
  alias AOC.Day5.Operations

  def part1_old(input) do
    input
    |> parse()
    |> possible_times_old()
    |> Enum.sum()
  end

  def part1_new(input) do
    input
    |> parse()
    |> possible_times(3)
    |> Enum.sum()
  end

  def part2(input) do
    input
    |> parse()
    |> possible_times()
    |> Enum.sum()
  end

  defp parse(input) do
    ~r/\[(.*?)\]/
    |> Regex.scan(input, capture: :all_but_first)
    |> List.flatten()
    |> Enum.map(&Operations.new/1)
  end

  defp possible_times_old(operations) do
    operations |> permutations(3) |> Stream.map(&apply_operations/1) |> Stream.uniq()
  end

  defp possible_times(operations, max_presses \\ :infinity) do
    {MapSet.new(), MapSet.new([0]), 0}
    |> Stream.iterate(&next_times(&1, operations))
    |> Stream.drop_while(fn {_all_times, new_times, presses} -> MapSet.size(new_times) > 0 and presses < max_presses end)
    |> Enum.take(1)
    |> hd()
    |> elem(0)
  end

  def permutations(list, n), do: add_permutations(list, n - 1, Enum.map(list, &[&1]))
  defp add_permutations(_list, 0, permutations), do: permutations

  defp add_permutations(list, n, permutations) do
    add_permutations(list, n - 1, Enum.flat_map(list, fn elem -> Enum.map(permutations, &[elem | &1]) end))
  end

  defp apply_operations(operations) do
    Enum.reduce(operations, 0, & &1.(&2))
  end

  defp next_times({all_times, new_times, presses}, operations) do
    new_times = new_times |> Enum.flat_map(fn time -> Enum.map(operations, & &1.(time)) end) |> MapSet.new()
    {MapSet.union(all_times, new_times), MapSet.difference(new_times, all_times), presses + 1}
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
