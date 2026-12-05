defmodule AOC.Day4 do
  @moduledoc false
  def part1(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.sum_by(&min_instructions/1)
  end

  def part2(input) do
    input |> String.replace("\n", "") |> min_instructions()
  end

  defp min_instructions(barcode) do
    Enum.reduce_while(1..String.length(barcode), nil, fn length, _acc ->
      if repeats?(barcode, length) do
        {:halt, length}
      else
        {:cont, nil}
      end
    end)
  end

  defp repeats?(barcode, length) do
    barcode |> String.codepoints() |> Enum.chunk_every(length, length, Stream.cycle(["?"])) |> chunks_match?()
  end

  defp chunks_match?([[] | _]), do: true

  defp chunks_match?(chunks) do
    chunks |> Enum.map(&hd/1) |> instructions_match?() and chunks_match?(Enum.map(chunks, &tl/1))
  end

  defp instructions_match?(instructions) do
    instructions |> Enum.reject(&(&1 == "?")) |> Enum.uniq() |> length() <= 1
  end
end
