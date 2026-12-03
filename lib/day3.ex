defmodule AOC.Day3 do
  @moduledoc false
  def part1(input) do
    input |> find_trees() |> count_squares()
  end

  def part2(input) do
    input |> find_trees() |> count_rotated_squares()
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
      &(tree?(trees, x, y + &1) and
          tree?(trees, x + &1, y) and
          tree?(trees, x + &1, y + &1))
    )
  end

  defp count_rotated_squares({trees, grid_size}) do
    Enum.sum_by(trees, &count_rotated_squares_with_origin(&1, trees, grid_size))
  end

  defp count_rotated_squares_with_origin({x, y}, trees, grid_size) do
    Enum.sum_by(1..grid_size, &count_rotated_squares_with_origin_and_size({x, y}, trees, &1))
  end

  defp count_rotated_squares_with_origin_and_size({x, y}, trees, size) do
    Enum.count(
      0..(size - 1),
      &(tree?(trees, x - &1, y + size - &1) and
          tree?(trees, x + size - &1, y + &1) and
          tree?(trees, x + size - 2 * &1, y + size))
    )
  end

  defp tree?(trees, x, y), do: MapSet.member?(trees, {x, y})
end
