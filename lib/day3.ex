defmodule AOC.Day3 do
  @moduledoc false
  def part1(input) do
    input |> find_trees() |> count_squares()
  end

  defp find_trees(input) do
    {y, _x, trees} =
      input
      |> String.split("\n")
      |> Enum.reduce({0, 0, MapSet.new()}, &find_trees_in_row/2)

    {trees, y - 1}
  end

  defp find_trees_in_row("", {y, _x, trees}), do: {y + 1, 0, trees}

  defp find_trees_in_row(<<"#", tail::binary>>, {y, x, trees}) do
    find_trees_in_row(tail, {y, x + 1, MapSet.put(trees, {x, y})})
  end

  defp find_trees_in_row(<<".", tail::binary>>, {y, x, trees}) do
    find_trees_in_row(tail, {y, x + 1, trees})
  end

  defp count_squares({trees, grid_size}) do
    Enum.sum_by(trees, &count_squares_with_origin(&1, trees, grid_size))
  end

  defp count_squares_with_origin({x, y}, trees, grid_size) do
    Enum.count(
      1..(grid_size - max(x, y)),
      &(tree?(trees, x, y + &1) and tree?(trees, x + &1, y) and tree?(trees, x + &1, y + &1))
    )
  end

  defp tree?(trees, x, y), do: MapSet.member?(trees, {x, y})
end
