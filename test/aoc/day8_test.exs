defmodule AOC.Day8Test do
  use ExUnit.Case, async: true

  alias AOC.Day8

  describe "AOC.Day8.part1/1" do
    test "finds the password" do
      assert Day8.part1("""
             Seed: abcde
             Password start: 60
             Password length: 8
             """) == "dceacbed"
    end
  end
end
