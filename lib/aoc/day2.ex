defmodule AOC.Day2 do
  @moduledoc false
  @indexes ~w[r o y g b v] |> Enum.with_index() |> Map.new()

  def part1(input) do
    input |> String.codepoints() |> Enum.reduce({0, "r"}, &move/2) |> elem(0)
  end

  def part2(input) do
    input |> String.codepoints() |> Enum.frequencies() |> max_distance("r")
  end

  defp move(target, {distance, current}) do
    delta = distance(target, current)
    {distance + delta, target}
  end

  defp max_distance(frequencies, _current) when frequencies == %{}, do: 0

  defp max_distance(frequencies, current) do
    {next, delta} =
      @indexes
      |> Map.filter(fn {wp, _i} -> Map.has_key?(frequencies, wp) end)
      |> Enum.map(fn {wp, _i} -> {wp, distance(wp, current)} end)
      |> Enum.max_by(&elem(&1, 1))

    delta + map_size(@indexes) * (frequencies[next] - 1) +
      (frequencies
       |> Map.delete(next)
       |> max_distance(next))
  end

  defp distance(target, current) do
    case @indexes[target] - @indexes[current] do
      n when n > 0 -> n
      n -> n + map_size(@indexes)
    end
  end
end
