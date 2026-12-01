defmodule AOC.Day1 do
  def part1(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1), :desc)
    |> Enum.take(3)
    |> Enum.map(&String.to_integer(elem(&1, 0)))
    |> Enum.reduce(&*/2)
  end

  def part2(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1))
    |> Enum.take(3)
    |> Enum.map(&String.to_integer(elem(&1, 0)))
    |> Enum.reduce(&*/2)
  end
end
