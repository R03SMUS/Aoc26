defmodule Eight do
  def part1(input) do
    [seed, start, len] =
      String.split(input, "\n")
      |> Enum.map(fn string ->
        String.split(string, ":") |> Enum.at(1) |> String.trim()
      end)

    start = String.to_integer(start)
    len = String.to_integer(len)

    Enum.reduce_while(1..start, seed, fn x, acc ->
      if String.length(acc) > start + len do
        {:halt, String.byte_slice(acc, start - 1, len)}
      else
        {:cont, acc <> (String.byte_slice(acc, x - 1, x) |> String.reverse())}
      end
    end)
  end

  def part2(input) do
    [seed, start, len] =
      String.split(input, "\n")
      |> Enum.map(fn string ->
        String.split(string, ":") |> Enum.at(1) |> String.trim()
      end)

    start = String.to_integer(start) + 100_000_000_000_000
    len = String.to_integer(len)

    Enum.reduce_while(1..start, seed, fn x, acc ->
      if String.length(acc) > start + len do
        {:halt, String.byte_slice(acc, start - 1, len)}
      else
        {:cont, acc <> (String.byte_slice(acc, x - 1, x) |> String.reverse())}
      end
    end)
  end
end
