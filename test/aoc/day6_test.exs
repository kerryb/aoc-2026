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
      assert Day6.build_grid(%{
               "1" => ["3", "4", "6"],
               "2" => ["5", "9"],
               "3" => ["1", "8"],
               "4" => ["1", "9"],
               "5" => ["2", "6", "7"],
               "6" => ["1", "5", "8", "9"],
               "7" => ["5", "8"],
               "8" => ["3", "6", "7"],
               "9" => ["2", "4", "6"]
             }) == %{
               {0, 0} => "2",
               {1, 0} => "5",
               {2, 0} => "7",
               {0, 1} => "9",
               {1, 1} => "6",
               {2, 1} => "8",
               {0, 2} => "4",
               {1, 2} => "1",
               {2, 2} => "3"
             }
    end
  end
end
