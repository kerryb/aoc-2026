defmodule AOC.Day5Test do
  use ExUnit.Case, async: true

  alias AOC.Day5
  alias AOC.Day5.Operations

  describe "AOC.Day5.part1_old/1" do
    test "returns the sum of all numbers reachable with up to three button presses" do
      assert Day5.part1_old("[9] [*9] [/2] [1->9] [oct] [bksp]") == 4268
    end
  end

  describe "AOC.Day5.part1_new/1" do
    test "returns the sum of all numbers reachable with up to three button presses" do
      assert Day5.part1_new("[9] [*9] [/2] [1->9] [oct] [bksp]") == 4268
    end
  end

  describe "AOC.Day5.part2/1" do
    test "returns the sum of all numbers reachable with any number of button presses" do
      assert Day5.part2("[9] [*9] [/2] [1->9] [oct] [bksp]") == 35_332_647
    end
  end

  describe "AOC.Day5.permutations/2" do
    test "returns all permutations of n elements of a list" do
      assert Day5.permutations([1, 2, 3], 2) == [[1, 1], [1, 2], [1, 3], [2, 1], [2, 2], [2, 3], [3, 1], [3, 2], [3, 3]]
    end
  end

  describe "AOC.Day5.Operations.new/1, with “<a>”" do
    test "returns a function which replaces zero with <a>" do
      assert Operations.new("4").(0) == 4
    end

    test "returns a function which appends <a> to an existing value" do
      assert Operations.new("34").(12) == 1234
    end

    test "returns a function which does not change a four-diigit value" do
      assert Operations.new("5").(1234) == 1234
    end
  end

  describe "AOC.Day5.Operations.new/1, with “*<a>”" do
    test "returns a function which multiplies the current value by <a>" do
      assert Operations.new("*3").(3333) == 9999
    end

    test "returns a function which does nothing if multiplying would exceed 9999" do
      assert Operations.new("*2").(5000) == 5000
    end
  end

  describe "AOC.Day5.Operations.new/1, with “/<a>”" do
    test "returns a function which divides the current value by <a> (rounding down)" do
      assert Operations.new("/5").(42) == 8
    end
  end

  describe "AOC.Day5.Operations.new/1, with “<a>-><b>”" do
    test "returns a function which replaces all instances of <a> with <b>" do
      assert Operations.new("2->9").(2_123_492_462) == 9_193_499_469
    end
  end

  describe "AOC.Day5.Operations.new/1, with “oct”" do
    test "returns a function which replaces a number with its octal representation" do
      assert Operations.new("oct").(4095) == 7777
    end

    test "returns a function which does nothing if the octal number would exceed 9999" do
      assert Operations.new("oct").(4096) == 4096
    end
  end

  describe "AOC.Day5.Operations.new/1, with “bksp”" do
    test "returns a function which leaves zero untouched" do
      assert Operations.new("bksp").(0) == 0
    end

    test "returns a function which replaces a single-digit number with zero" do
      assert Operations.new("bksp").(5) == 0
    end

    test "returns a function which removes the least-significant digit from a multi-digit number" do
      assert Operations.new("bksp").(123) == 12
    end
  end
end
