defmodule AOC.Day4Test do
  use ExUnit.Case, async: true

  alias AOC.Day4

  describe "AOC.Day4.part1/1" do
    test "returns the minimum total number of instructions" do
      assert Day4.part1("""
             rgbrgbrgbr
             ?rv
             o??v???y
             ??bg?v??
             ??b?????
             ???
             """) == 16
    end
  end
end
