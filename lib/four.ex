defmodule Four do
  def part1(input) do
    input
    |> String.trim()
    |> String.split()
    |> Enum.map(fn code ->
      min_string(code |> String.graphemes(), 1)
    end)
    |> Enum.sum()
  end

  def part2(input) do
    input
    |> String.trim()
    |> String.split()
    |> Enum.join()
    |> String.graphemes()
    |> min_string(1)
  end

  def min_string(code, size) do
    init = for(_ <- 1..size, do: "?")

    Enum.chunk_every(code, size)
    |> Enum.reduce_while(init, fn list, acc ->
      new = matches?(list, acc)

      cond do
        false in new -> {:halt, false}
        true -> {:cont, new}
      end
    end)
    |> then(fn
      false -> min_string(code, size + 1)
      _correct -> size
    end)
  end

  def matches?(list_color, current) do
    Enum.zip(list_color, current)
    |> Enum.map(fn
      {"?", o} ->
        o

      {c, "?"} ->
        c

      {c, o} ->
        if c == o do
          c
        else
          false
        end
    end)
  end
end
