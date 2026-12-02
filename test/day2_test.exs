defmodule AOC.Day2Test do
  use ExUnit.Case, async: true

  alias AOC.Day2

  describe "AOC.Day1.part1/1" do
    test "returns the total distance travelled" do
      assert Day2.part1("obbvb") == 16
      assert Day2.part1("roygbv") == 11
      assert Day2.part1("vbgyor") == 30
      assert Day2.part1("vvvvvv") == 35
    end
  end
end
