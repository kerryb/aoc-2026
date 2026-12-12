defmodule AOC.Day6 do
  @moduledoc false
  def part1(input) do
    input |> parse() |> find_centre()
  end

  def part2(_input, _light) do
    ""
  end

  def build_grid(links) do
    size = links |> map_size() |> :math.sqrt() |> round()
    coords = for y <- 0..(size - 1), x <- 0..(size - 1), do: {x, y}
    coords |> Enum.reduce({links, %{}}, &find_next_vertex/2) |> elem(1)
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
end
