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
end
