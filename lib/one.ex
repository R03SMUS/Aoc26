defmodule One do
  def part1(input) do
    freq(input)
    |> Enum.sort(fn {_, x1}, {_, x2} -> x1 >= x2 end)
    |> product()
  end

  def part2(input) do
    freq(input)
    |> Enum.sort(fn {_, x1}, {_, x2} -> x1 <= x2 end)
    |> product()
  end

  def freq(input) do
    input
    |> String.trim()
    |> String.split("\n")
    |> Enum.frequencies()
    |> Enum.to_list()
  end

  def product(input) do
    input
    |> Enum.take(3)
    |> Enum.product_by(fn {x, _} -> x |> String.to_integer() end)
    |> IO.puts()
  end
end
