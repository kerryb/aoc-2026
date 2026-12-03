defmodule AOC.Day1 do
  @moduledoc false
  def part1(input) do
    first_three_by(input, :desc)
  end

  def part2(input) do
    first_three_by(input, :asc)
  end

  defp first_three_by(input, sorter) do
    input
    |> String.split("\n", trim: true)
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1), sorter)
    |> Enum.take(3)
    |> Enum.map(&String.to_integer(elem(&1, 0)))
    |> Enum.reduce(&*/2)
  end
end
