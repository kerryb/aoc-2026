defmodule AOC.Day2 do
  @indexes ~w[r o y g b v] |> Enum.with_index() |> Map.new()
  @cycle_length map_size(@indexes)

  def part1(input) do
    input |> String.codepoints() |> Enum.reduce({0, "r"}, &move/2) |> elem(0)
  end

  defp move(target, {distance, current}) do
    delta =
      case @indexes[target] - @indexes[current] do
        n when n > 0 -> n
        n -> n + @cycle_length
      end

    {distance + delta, target}
  end
end
