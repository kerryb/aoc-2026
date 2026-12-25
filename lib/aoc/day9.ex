defmodule AOC.Day9 do
  @moduledoc false
  def part1(input) do
    input |> parse() |> find_traces() |> calculate_time()
  end

  def parse(input) do
    input |> String.split("\n", trim: true) |> Enum.with_index() |> Enum.map(&parse_line/1) |> Enum.reduce(&Map.merge/2)
  end

  defp parse_line({line, y}) do
    line |> String.codepoints() |> Enum.with_index() |> Map.new(fn {tile, x} -> {{x, y}, tile} end)
  end

  def find_traces(grid) do
    case find_next_traces(grid) do
      ^grid -> grid
      grid -> find_traces(grid)
    end
  end

  defp find_next_traces(grid) do
    Map.new(grid, &find_trace(&1, grid))
  end

  defp find_trace({coords, "."}, grid) do
    {coords,
     case connections(coords, grid) do
       [:down, :up] -> "|"
       [:left, :right] -> "-"
       [:down, :right] -> "F"
       [:down, :left] -> "7"
       [:right, :up] -> "L"
       [:left, :up] -> "J"
       _ -> nil
     end ||
       case possible_connections(coords, grid) do
         [:down, :up] -> "|"
         [:left, :right] -> "-"
         [:down, :right] -> "F"
         [:down, :left] -> "7"
         [:right, :up] -> "L"
         [:left, :up] -> "J"
         _ -> "."
       end}
  end

  defp find_trace({coords, tile}, _grid), do: {coords, tile}

  defp connections({x, y}, grid) do
    Enum.reject(
      [
        if(grid[{x, y + 1}] in ~w[| L J], do: :down),
        if(grid[{x - 1, y}] in ~w[- L F], do: :left),
        if(grid[{x + 1, y}] in ~w[- 7 J], do: :right),
        if(grid[{x, y - 1}] in ~w[| F 7], do: :up)
      ],
      &is_nil/1
    )
  end

  defp possible_connections({x, y}, grid) do
    Enum.reject(
      [
        if(grid[{x, y + 1}] in ~w[. | L J], do: :down),
        if(grid[{x - 1, y}] in ~w[. - L F], do: :left),
        if(grid[{x + 1, y}] in ~w[. - 7 J], do: :right),
        if(grid[{x, y - 1}] in ~w[. | F 7], do: :up)
      ],
      &is_nil/1
    )
  end

  defp calculate_time(grid) do
    Enum.sum_by(grid, fn {{x, y}, tile} -> base_time(tile) * position_factor(x, y) end)
  end

  defp base_time("|"), do: 2
  defp base_time("-"), do: 3
  defp base_time("F"), do: 5
  defp base_time("7"), do: 7
  defp base_time("L"), do: 11
  defp base_time("J"), do: 13
  defp base_time(_), do: 0

  defp position_factor(x, y), do: 1 + y + x * 1000
end
