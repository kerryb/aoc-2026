defmodule AOC.Day5Test do
  use ExUnit.Case, async: true

  alias AOC.Day5
  alias AOC.Day5.Operations

  describe "AOC.Day5.part1/1" do
    test "returns the sum of all numbers reachable with up to three button presses" do
      assert Day5.part1("[9] [*9] [/2] [1->9] [oct] [bksp]") == 4268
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
      assert Operations.new("123").(42) == 42_123
    end
  end

  describe "AOC.Day5.Operations.new/1, with “*<a>”" do
    test "returns a function which multiplies the current value by <a>" do
      assert Operations.new("*12").(11) == 132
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
      assert Operations.new("oct").(123) == 173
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
