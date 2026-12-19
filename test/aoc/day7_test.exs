defmodule AOC.Day7Test do
  use ExUnit.Case, async: true

  alias AOC.Day7

  describe "AOC.Day7.find_item/2" do
    test "returns the coordinates of the requested item" do
      assert Day7.find_item(
               """
               A is at 10606,13707
               B is +17,-161 from A
               C is -91,+60 from D
               E is at 10379,13888
               G is +0,-0 from H
               SHOVEL is between F and C
               F is at 9960,13817
               D is between E and B
               """,
               "SHOVEL"
             ) == "10185,13797"
    end

    test "reasons backwards from rules too" do
      assert Day7.find_item(
               """
               A is at 10,20
               B is +10,-10 from A
               B is -100,50 from C
               A is between C and D
               """,
               "D"
             ) == "-100,80"
    end
  end
end
