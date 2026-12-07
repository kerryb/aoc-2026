defmodule AOC.Day6 do
  @moduledoc false
  def part1(input) do
    input |> parse() |> find_centre()
  end

  def part2(_input, _light) do
  end

  def build_grid(links) do
    size = links |> map_size() |> :math.sqrt() |> round()
    first_corner = Enum.find_value(links, fn {k, v} -> if MapSet.size(v) == 2, do: k end)

    coords = for x <- 0..(size - 1), y <- 0..(size - 1), do: {x, y}

    Enum.reduce(coords, {links, %{}}, fn {x, y}, acc ->
      Map.put(acc, {x, y}, "X")
    end)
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
    |> Map.update(source, MapSet.new([destination]), &MapSet.put(&1, destination))
    |> Map.update(destination, MapSet.new([source]), &MapSet.put(&1, source))
  end

  defp find_centre(links) do
    case remove_edges(links) do
      new_links when map_size(new_links) == 1 -> hd(Map.keys(new_links))
      new_links -> find_centre(new_links)
    end
  end

  defp remove_edges(links) do
    links
    |> Enum.reject(fn {_k, v} -> MapSet.size(v) == 4 end)
    |> Enum.reduce(links, fn {light, _}, links ->
      links
      |> Map.delete(light)
      |> Map.new(fn {source, destinations} -> {source, MapSet.delete(destinations, light)} end)
    end)
  end
end
