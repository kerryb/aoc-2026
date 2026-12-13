defmodule AOC.Day6 do
  @moduledoc false
  def part1(input) do
    input |> parse() |> find_centre()
  end

  def part2(input, coords_1, coords_2, coords_3, light) do
    input |> parse() |> build_grid() |> align_grid(coords_1, coords_2, coords_3) |> Map.fetch!(light)
  end

  defp parse(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.flat_map(&parse_line/1)
    |> Enum.reduce(%{}, &add_link/2)
  end

  defp parse_line(line) do
    [source, destinations] = String.split(line, "-")
    destinations |> String.split(",") |> Enum.map(&{source, &1})
  end

  defp add_link({source, destination}, links) do
    links
    |> Map.update(source, [destination], &[destination | &1])
    |> Map.update(destination, [source], &[source | &1])
  end

  defp find_centre(links) do
    case remove_edges(links) do
      new_links when map_size(new_links) == 1 -> hd(Map.keys(new_links))
      new_links -> find_centre(new_links)
    end
  end

  defp remove_edges(links) do
    links
    |> Enum.reject(fn {_k, v} -> length(v) == 4 end)
    |> Enum.reduce(links, fn {light, _}, links ->
      links
      |> Map.delete(light)
      |> Map.new(fn {source, destinations} -> {source, List.delete(destinations, light)} end)
    end)
  end

  def build_grid(links) do
    size = grid_size(links)
    coords = for y <- 0..(size - 1), x <- 0..(size - 1), do: {x, y}

    coords
    |> Enum.reduce({links, %{}}, &find_next_vertex/2)
    |> elem(1)
    |> Map.new(fn {coords, light} -> {light, coords} end)
  end

  defp find_next_vertex({0, 0}, {links, grid}), do: find_first_corner_light(links, grid)
  defp find_next_vertex({x, 0}, {links, grid}), do: find_first_row_light(x, links, grid)
  defp find_next_vertex({x, y}, {links, grid}), do: find_other_light(x, y, links, grid)

  defp find_first_corner_light(links, grid) do
    #  Only sorting to give a consistent result for tests (maps are unordered).
    {light, _neighbours} = links |> Enum.sort() |> Enum.find(fn {_source, destinations} -> length(destinations) == 2 end)
    {remove_links(links, light), Map.put(grid, {0, 0}, light)}
  end

  defp find_first_row_light(x, links, grid) do
    light_left = grid[{x - 1, 0}]
    light = Enum.min_by(links[light_left], &length(links[&1]))
    {remove_links(links, light), Map.put(grid, {x, 0}, light)}
  end

  defp find_other_light(x, y, links, grid) do
    light_above = grid[{x, y - 1}]
    [light] = links[light_above]
    {remove_links(links, light), Map.put(grid, {x, y}, light)}
  end

  defp remove_links(links, light) do
    Map.new(links, fn {source, destinations} -> {source, List.delete(destinations, light)} end)
  end

  def align_grid(grid, coords_1, coords_2, coords_3) do
    grid_size = grid_size(grid)
    triangle = Map.take(grid, ["1", "2", "3"])

    transform =
      Enum.reduce_while(
        [
          &identity/2,
          &flip_horizontal/2,
          &flip_vertical/2,
          &(&1 |> flip_horizontal(&2) |> flip_vertical(&2)),
          &rotate_right/2,
          &(&1 |> rotate_right(&2) |> flip_horizontal(&2)),
          &(&1 |> rotate_right(&2) |> flip_vertical(&2)),
          &(&1 |> rotate_right(&2) |> flip_horizontal(&2) |> flip_vertical(&2))
        ],
        nil,
        fn transform, _acc ->
          if congruent?(transform.(triangle, grid_size), coords_1, coords_2, coords_3) do
            {:halt, transform}
          else
            {:cont, nil}
          end
        end
      )

    transformed_grid = transform.(grid, grid_size)
    translate(transformed_grid, offset(coords_1, transformed_grid["1"]))
  end

  defp grid_size(map), do: map |> map_size() |> :math.sqrt() |> round()

  defp congruent?(%{"1" => {x1, y1}, "2" => {x2, y2}, "3" => {x3, y3}}, {xx1, yy1}, {xx2, yy2}, {xx3, yy3}) do
    x1 - xx1 == x2 - xx2 and x1 - xx1 == x3 - xx3 and y1 - yy1 == y2 - yy2 and y1 - yy1 == y3 - yy3
  end

  defp offset({x1, y1}, {x2, y2}), do: {x1 - x2, y1 - y2}

  defp identity(grid, _size), do: grid

  defp flip_horizontal(grid, size), do: Map.new(grid, fn {light, {x, y}} -> {light, {size - x, y}} end)

  defp flip_vertical(grid, size), do: Map.new(grid, fn {light, {x, y}} -> {light, {x, size - y}} end)

  defp rotate_right(grid, size), do: Map.new(grid, fn {light, {x, y}} -> {light, {size - y - 1, x}} end)

  defp translate(grid, {dx, dy}), do: Map.new(grid, fn {light, {x, y}} -> {light, {x + dx, y + dy}} end)
end
