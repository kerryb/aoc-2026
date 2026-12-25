defmodule AOC.Day9Test do
  use ExUnit.Case, async: true

  alias AOC.Day9

  describe "AOC.Day9.parse/1" do
    test "generates a grid" do
      assert Day9.parse("""
             ...#..
             ......
             F...F.
             L..7..
             ......
             ...#..
             """) == %{
               {0, 0} => ".",
               {0, 1} => ".",
               {0, 2} => "F",
               {0, 3} => "L",
               {0, 4} => ".",
               {0, 5} => ".",
               {1, 0} => ".",
               {1, 1} => ".",
               {1, 2} => ".",
               {1, 3} => ".",
               {1, 4} => ".",
               {1, 5} => ".",
               {2, 0} => ".",
               {2, 1} => ".",
               {2, 2} => ".",
               {2, 3} => ".",
               {2, 4} => ".",
               {2, 5} => ".",
               {3, 0} => "#",
               {3, 1} => ".",
               {3, 2} => ".",
               {3, 3} => "7",
               {3, 4} => ".",
               {3, 5} => "#",
               {4, 0} => ".",
               {4, 1} => ".",
               {4, 2} => "F",
               {4, 3} => ".",
               {4, 4} => ".",
               {4, 5} => ".",
               {5, 0} => ".",
               {5, 1} => ".",
               {5, 2} => ".",
               {5, 3} => ".",
               {5, 4} => ".",
               {5, 5} => "."
             }
    end
  end

  describe "AOC.Day9.find_traces/1" do
    test "finds as many traces as possible" do
      assert """
             ...#..
             ......
             F...F.
             L..7..
             ......
             ...#..
             """
             |> Day9.parse()
             |> Day9.find_traces() ==
               Day9.parse("""
               F-7#F7
               L.....
               F..JF.
               L..7..
               F.....
               L-J#LJ
               """)
    end
  end

  describe "AOC.Day9.part1/1" do
    test "returns the total time" do
      assert Day9.part1("""
             ...#..
             ......
             F...F.
             L..7..
             ......
             ...#..
             """) == 290_521
    end
  end
end
