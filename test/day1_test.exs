# test/day1_test.exs
defmodule AOC.Day1Test do
  use ExUnit.Case, async: true

  alias AOC.Day1

  describe "AOC.Day1.part1/1" do
    test "returns the product of the three most common values" do
      assert Day1.part1(input()) == 186_276
    end
  end

  describe "AOC.Day1.part2/1" do
    test "returns the product of the three least common values" do
      assert Day1.part2(input()) == 193_050
    end
  end

  defp input do
    """
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76
    """
  end
end
