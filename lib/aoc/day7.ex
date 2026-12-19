defmodule AOC.Day7 do
  @moduledoc false
  def find_item(input, item) do
    input |> parse() |> find(item)
  end

  defp parse(input) do
    input |> String.split("\n", trim: true) |> Enum.flat_map(&parse_line/1) |> Map.new()
  end

  defp parse_line(line) do
    Enum.reduce_while([&parse_location/1, &parse_relative/1, &parse_between/1], [], fn strategy, acc ->
      case strategy.(line) do
        {:ok, asts} -> {:halt, asts}
        :error -> {:cont, acc}
      end
    end)
  end

  defp parse_location(line) do
    case Regex.run(~r/(\w+) is at (\d+),(\d+)/, line, capture: :all_but_first) do
      [name, x, y] -> {:ok, [{name, {:at, String.to_integer(x), String.to_integer(y)}}]}
      _ -> :error
    end
  end

  defp parse_relative(line) do
    case Regex.run(~r/(\w+) is ([+-]\d+),([+-]\d+) from (\w+)/, line, capture: :all_but_first) do
      [name, x, y, target] ->
        {:ok,
         [
           {name, {:relative, String.to_integer(x), String.to_integer(y), target}},
           {target, {:relative, -String.to_integer(x), -String.to_integer(y), name}}
         ]}

      _ ->
        :error
    end
  end

  defp parse_between(line) do
    case Regex.run(~r/(\w+) is between (\w+) and (\w+)/, line, capture: :all_but_first) do
      [name, a, b] ->
        {:ok,
         [
           {name, {:between, a, b}},
           {a, {:extends, b, name}},
           {b, {:extends, a, name}}
         ]}

      _ ->
        :error
    end
  end

  defp find(locations, name) do
    {x, y} = resolve(locations[name], locations)
    "#{x},#{y}"
  end

  defp resolve({:at, x, y}, _locations), do: {x, y}

  defp resolve({:relative, x, y, target}, locations) do
    {target_x, target_y} = resolve(locations[target], locations)
    {target_x + x, target_y + y}
  end

  defp resolve({:between, a, b}, locations) do
    {ax, ay} = resolve(locations[a], locations)
    {bx, by} = resolve(locations[b], locations)
    {div(ax + bx, 2), div(ay + by, 2)}
  end

  defp resolve({:extends, a, b}, locations) do
    {ax, ay} = resolve(locations[a], locations)
    {bx, by} = resolve(locations[b], locations)
    {2 * bx - ax, 2 * by - ay}
  end
end
