defmodule Aoc26 do
  def read_input(day) do
    {:ok, file} = File.read("lib/data/weeks/#{day |> String.downcase()}.txt")
    file |> String.trim()
  end

  def read_test_input(day) do
    {:ok, file} = File.read("lib/data/weeks/#{day |> String.downcase()}_test.txt")
    file |> String.trim()
  end

  def time_current() do
    ["one", "two", "three", "four", "five"]
    |> Enum.map(fn day -> timer(day) end)
    |> tap(fn _ ->
      IO.puts("| Part 1 | Part 2 |")
      IO.puts("| --- | --- |")
    end)
    |> Enum.map(fn {part1, part2} -> IO.puts("| #{part1} ms | #{part2} ms |") end)

    :ok
  end

  def timer(day) do
    {microseconds_part1, _} =
      :timer.tc(fn ->
        input = read_input(day)

        apply(
          String.to_existing_atom("Elixir." <> (day |> String.capitalize())),
          :part1,
          [input]
        )
      end)

    {microseconds_part2, _} =
      :timer.tc(fn ->
        input = read_input(day)

        apply(
          String.to_existing_atom("Elixir." <> (day |> String.capitalize())),
          :part2,
          [input]
        )
      end)

    {microseconds_part1 / 1000, microseconds_part2 / 1000}
  end
end
