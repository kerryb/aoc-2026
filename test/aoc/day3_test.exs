defmodule AOC.Day3Test do
  use ExUnit.Case, async: true

  alias AOC.Day3

  describe "AOC.Day3.part1/1" do
    test "counts a single full-size square" do
      assert Day3.part1("""
             #...#
             .....
             .....
             .....
             #...#
             """) == 1
    end

    test "counts non-overlapping squares" do
      assert Day3.part1("""
             ##...
             ##...
             ..#.#
             .....
             ..#.#
             """) == 2
    end

    test "counts overlapping squares" do
      assert Day3.part1("""
             #..#.
             .....
             ..#.#
             #..#.
             ..#.#
             """) == 2
    end

    test "counts nested squares" do
      assert Day3.part1("""
             #...#
             .#.#.
             .....
             .#.#.
             #...#
             """) == 2
    end

    test "counts squares that share vertices" do
      assert Day3.part1("""
             #.#.#
             .....
             #.#.#
             .....
             #.#.#
             """) == 5
    end

    test "counts the maximum possible number of squares" do
      assert Day3.part1("""
             #####
             #####
             #####
             #####
             #####
             """) == 30
    end
  end

  describe "AOC.Day3.part2/1" do
    test "counts a square rotated clockwise" do
      assert Day3.part2("""
             .#...
             ....#
             .....
             #....
             ...#.
             """) == 1
    end

    test "counts a square rotated anticlockwise" do
      assert Day3.part2("""
             ...#.
             #....
             .....
             ....#
             .#...
             """) == 1
    end
  end
end
