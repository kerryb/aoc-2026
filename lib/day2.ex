defmodule AOC.Day2 do
  def part1(input) do
    input
    |> String.codepoints()
    |> Enum.reduce({0, Stream.cycle(~w[o y g b v r])}, &distance/2)
    |> elem(0)
  end

  defp distance(target, {distance, waypoints}) do
    Enum.reduce_while(waypoints, {distance, waypoints}, fn
      ^target, {dist, wp} -> {:halt, {dist + 1, Stream.drop(wp, 1)}}
      _waypoint, {dist, wp} -> {:cont, {dist + 1, Stream.drop(wp, 1)}}
    end)
  end
end
