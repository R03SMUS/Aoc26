defmodule Aoc26 do
  def read_input(day) do
    {:ok, file} = File.read("lib/data/weeks/#{day |> String.downcase()}.txt")
    file
  end

  def read_test_input(day) do
    {:ok, file} = File.read("lib/data/weeks/#{day |> String.downcase()}_test.txt")
    file
  end
end
