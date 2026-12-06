# AOC

Advent of Code 2026, in Elixir.

## Benchmark results

For the original Day5 part1 solution vs using the stream solution for part2:

```
$ mix run benchmark_day5.exs
Operating System: macOS
CPU Information: Apple M3
Number of Available Cores: 8
Available memory: 16 GB
Elixir 1.20.5
Erlang 29.1.2
JIT enabled: true

Benchmark suite executing with the following configuration:
warmup: 2 s
time: 5 s
memory time: 0 ns
reduction time: 0 ns
parallel: 1
inputs: none specified
Estimated total run time: 14 s
Excluding outliers: false

Benchmarking permutations ...
Benchmarking stream ...
Calculating statistics...
Formatting results...

Name                   ips        average  deviation         median         99th %
stream              4.58 K      218.14 μs     ±5.58%      214.58 μs      262.33 μs
permutations        4.57 K      218.71 μs     ±5.65%      215.21 μs      263.19 μs

Comparison:
stream              4.58 K
permutations        4.57 K - 1.00x slower +0.57 μs
```
