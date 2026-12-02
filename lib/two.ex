defmodule Two do
  def part1(input) do
    dist(input)
  end

  def part2(input) do
    sort_map = %{114 => 1, 118 => 2, 98 => 3, 103 => 4, 121 => 5, 111 => 6}

    input
    |> String.trim()
    |> String.to_charlist()
    |> Enum.frequencies()
    |> Enum.sort(fn {el1, _}, {el2, _} -> sort_map[el1] <= sort_map[el2] end)
    |> Enum.map_join(fn {el, amount} -> String.duplicate(<<el>>, amount) end)
    |> part1()
  end

  def dist(input) do
    dist = %{
      # r
      114 => %{114 => 6, 111 => 1, 121 => 2, 103 => 3, 98 => 4, 118 => 5},
      # o
      111 => %{114 => 5, 111 => 6, 121 => 1, 103 => 2, 98 => 3, 118 => 4},
      # y
      121 => %{114 => 4, 111 => 5, 121 => 6, 103 => 1, 98 => 2, 118 => 3},
      # g
      103 => %{114 => 3, 111 => 4, 121 => 5, 103 => 6, 98 => 1, 118 => 2},
      # b
      98 => %{114 => 2, 111 => 3, 121 => 4, 103 => 5, 98 => 6, 118 => 1},
      # v
      118 => %{114 => 1, 111 => 2, 121 => 3, 103 => 4, 98 => 5, 118 => 6}
    }

    String.trim(input)
    |> String.to_charlist()
    |> Enum.reduce({114, 0}, fn el, {curr, acc} ->
      {el, dist[curr][el] + acc}
    end)
    |> then(&elem(&1, 1))
  end
end
