defmodule AOC.Day6Test do
  use ExUnit.Case, async: true

  alias AOC.Day6

  describe "AOC.Day6.part1/1" do
    test "returns the ID of the light in the middle of the grid" do
      assert Day6.part1("""
             7-8
             6-9,8
             1-4,6
             5-7,6,2
             9-2,4
             3-1
             8-3
             """) == "6"
    end
  end

  describe "AOC.Day6.part2/2" do
    @tag :skip
    test "returns the co-ordinates of the specified light" do
      assert Day6.part2(
               """
               7-8
               6-9,8
               1-4,6
               5-7,6,2
               9-2,4
               3-1
               8-3
               """,
               7
             ) == "12,22"
    end
  end

  describe "AOC.Day6.build_grid/1" do
    test "lays out a possible grid" do
      # This could potentially be unreliable, as maps are unordered
      assert Day6.build_grid(%{
               "1" => MapSet.new(["3", "4", "6"]),
               "2" => MapSet.new(["5", "9"]),
               "3" => MapSet.new(["1", "8"]),
               "4" => MapSet.new(["1", "9"]),
               "5" => MapSet.new(["2", "6", "7"]),
               "6" => MapSet.new(["1", "5", "8", "9"]),
               "7" => MapSet.new(["5", "8"]),
               "8" => MapSet.new(["3", "6", "7"]),
               "9" => MapSet.new(["2", "4", "6"])
             }) == %{
               {0, 0} => "2",
               {0, 1} => "5",
               {0, 2} => "7",
               {1, 0} => "9",
               {1, 1} => "6",
               {1, 2} => "8",
               {2, 0} => "4",
               {2, 1} => "1",
               {2, 2} => "3"
             }
    end
  end
end
