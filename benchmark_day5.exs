input = "[/3] [7] [*9] [0->1] [9] [*6] [bksp] [1->9] [oct]"

Benchee.run(%{
  "permutations" => fn -> AOC.Day5.part1_old(input) end,
  "stream" => fn -> AOC.Day5.part1_old(input) end
})
