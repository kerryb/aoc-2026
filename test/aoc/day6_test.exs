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
               {11, 20},
               {10, 22},
               {12, 20},
               "7"
             ) == {12, 22}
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
               "2" => {0, 0},
               "5" => {1, 0},
               "7" => {2, 0},
               "9" => {0, 1},
               "6" => {1, 1},
               "8" => {2, 1},
               "4" => {0, 2},
               "1" => {1, 2},
               "3" => {2, 2}
             }
    end
  end

  describe "AOC.Day6.align_grid/4" do
    setup do
      %{
        grid: %{
          "2" => {0, 0},
          "5" => {1, 0},
          "7" => {2, 0},
          "9" => {0, 1},
          "6" => {1, 1},
          "8" => {2, 1},
          "4" => {0, 2},
          "1" => {1, 2},
          "3" => {2, 2}
        }
      }
    end

    test "aligns the grid to light 1, 2, and 3 positions when it only needs translating", %{grid: grid} do
      assert Day6.align_grid(grid, {11, 22}, {10, 20}, {12, 22}) == %{
               "2" => {10, 20},
               "5" => {11, 20},
               "7" => {12, 20},
               "9" => {10, 21},
               "6" => {11, 21},
               "8" => {12, 21},
               "4" => {10, 22},
               "1" => {11, 22},
               "3" => {12, 22}
             }
    end

    test "aligns the grid to light 1, 2, and 3 positions when it needs translating and flipping vertically", %{grid: grid} do
      assert Day6.align_grid(grid, {11, 20}, {10, 22}, {12, 20}) == %{
               "2" => {10, 22},
               "5" => {11, 22},
               "7" => {12, 22},
               "9" => {10, 21},
               "6" => {11, 21},
               "8" => {12, 21},
               "4" => {10, 20},
               "1" => {11, 20},
               "3" => {12, 20}
             }
    end

    test "aligns the grid to light 1, 2, and 3 positions when it needs translating and flipping horizontally", %{
      grid: grid
    } do
      assert Day6.align_grid(grid, {11, 22}, {12, 20}, {10, 22}) == %{
               "7" => {10, 20},
               "5" => {11, 20},
               "2" => {12, 20},
               "8" => {10, 21},
               "6" => {11, 21},
               "9" => {12, 21},
               "3" => {10, 22},
               "1" => {11, 22},
               "4" => {12, 22}
             }
    end

    test "aligns the grid to light 1, 2, and 3 positions when it needs translating and flipping vertically and horizontally",
         %{
           grid: grid
         } do
      assert Day6.align_grid(grid, {11, 20}, {12, 22}, {10, 20}) == %{
               "7" => {10, 22},
               "5" => {11, 22},
               "2" => {12, 22},
               "8" => {10, 21},
               "6" => {11, 21},
               "9" => {12, 21},
               "3" => {10, 20},
               "1" => {11, 20},
               "4" => {12, 20}
             }
    end

    test "aligns the grid to light 1, 2, and 3 positions when it needs translating and rotating", %{grid: grid} do
      assert Day6.align_grid(grid, {10, 21}, {12, 20}, {10, 22}) == %{
               "2" => {12, 20},
               "5" => {12, 21},
               "7" => {12, 22},
               "9" => {11, 20},
               "6" => {11, 21},
               "8" => {11, 22},
               "4" => {10, 20},
               "1" => {10, 21},
               "3" => {10, 22}
             }
    end

    test "aligns the grid to light 1, 2, and 3 positions when it needs translating, rotating and flipping vertically", %{
      grid: grid
    } do
      assert Day6.align_grid(grid, {10, 21}, {12, 22}, {10, 20}) == %{
               "2" => {12, 22},
               "5" => {12, 21},
               "7" => {12, 20},
               "9" => {11, 22},
               "6" => {11, 21},
               "8" => {11, 20},
               "4" => {10, 22},
               "1" => {10, 21},
               "3" => {10, 20}
             }
    end

    test "aligns the grid to light 1, 2, and 3 positions when it needs translating, rotating and flipping horizontally",
         %{grid: grid} do
      assert Day6.align_grid(grid, {12, 21}, {10, 20}, {12, 22}) == %{
               "2" => {10, 20},
               "5" => {10, 21},
               "7" => {10, 22},
               "9" => {11, 20},
               "6" => {11, 21},
               "8" => {11, 22},
               "4" => {12, 20},
               "1" => {12, 21},
               "3" => {12, 22}
             }
    end

    test "aligns the grid to light 1, 2, and 3 positions when it needs translating, rotating and flipping vertically and horizontally",
         %{grid: grid} do
      assert Day6.align_grid(grid, {12, 21}, {10, 22}, {12, 20}) == %{
               "2" => {10, 22},
               "5" => {10, 21},
               "7" => {10, 20},
               "9" => {11, 22},
               "6" => {11, 21},
               "8" => {11, 20},
               "4" => {12, 22},
               "1" => {12, 21},
               "3" => {12, 20}
             }
    end
  end
end
