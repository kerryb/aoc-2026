defmodule AOC.Day8 do
  @moduledoc false
  def part1(input) do
    {seed, start, length} = parse(input)
    seed |> extend_until_long_enough(start + length) |> String.slice(start - 1, length)
  end

  defp parse(input) do
    [seed, start, length] =
      Regex.run(~r/Seed: (\w+).*Password start: (\d+).*Password length: (\d+)/s, input, capture: :all_but_first)

    {seed, String.to_integer(start), String.to_integer(length)}
  end

  defp extend_until_long_enough(string, length, n \\ 1) do
    if String.length(string) >= length do
      string
    else
      string |> extend(n) |> extend_until_long_enough(length, n + 1)
    end
  end

  defp extend(string, n), do: string <> (string |> String.slice(n - 1, n) |> String.reverse())
end
