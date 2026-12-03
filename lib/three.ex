defmodule Three do
  # In a hurry, this works, is very very very very uglt to look at, will refactor maybe, when i have time.
  def part1(input) do
    map =
      input
      |> String.trim()
      |> String.split()
      |> Enum.map(
        &(String.graphemes(&1)
          |> Enum.with_index(fn el, idx -> {idx, el} end)
          |> Map.new())
      )
      |> Enum.with_index(fn el, idx -> {idx, el} end)
      |> Map.new()

    Enum.map(map |> Map.keys(), fn x ->
      Enum.map(map[x] |> Map.keys(), fn y ->
        if map[x][y] == "#" do
          check(x, y, map)
        else
          0
        end
      end)
    end)
    |> List.flatten()
    |> Enum.sum()
  end

  def part2(input) do
    map =
      input
      |> String.trim()
      |> String.split()
      |> Enum.map(
        &(String.graphemes(&1)
          |> Enum.with_index(fn el, idx -> {idx, el} end)
          |> Map.new())
      )
      |> Enum.with_index(fn el, idx -> {idx, el} end)
      |> Map.new()

    map |> build_new()
  end

  def check(x, y, map) do
    remaining_x = (Map.keys(map) |> length()) - x - 1
    remaining_y = (Map.keys(map[x]) |> length()) - y - 1
    min = min(remaining_x, remaining_y)

    if min != 0 do
      Enum.map(1..min, fn delta ->
        map[x][y] == "#" and
          map[x + delta][y] == "#" and
          map[x][y + delta] == "#" and
          map[x + delta][y + delta] == "#"
      end)
      |> Enum.filter(& &1)
      |> Enum.count()
    else
      0
    end
  end

  def build_new(map) do
    #  |
    length_vertical = (Map.keys(map) |> length()) - 1

    # ---
    length_horizontal = (Map.keys(map[0]) |> length()) - 1

    x0 =
      Enum.map(map, fn {n, keys} ->
        keys
        |> Enum.reject(fn
          {_, "."} -> true
          {_, "#"} -> false
        end)
        |> Map.new(fn x -> {n, x} end)
        |> dbg()
      end)

    x1 =
      Enum.map(map, fn {n, keys} ->
        keys
        |> Enum.reject(fn
          {_, "."} -> true
          {_, "#"} -> false
        end)
        |> Enum.map(fn {idx, _} -> {n, "#"} end)
        |> Map.new()
      end)

    x2 =
      Enum.map(map, fn {n, keys} ->
        keys
        |> Enum.reject(fn
          {_, "."} -> true
          {_, "#"} -> false
        end)
        |> Enum.map(fn {idx, _} -> {length_vertical - n, "#"} end)
        |> Map.new()
      end)

    x3 =
      Enum.map(map |> Map.keys(), fn key ->
        map[key]
        |> Enum.reject(fn
          {_, "."} -> true
          {_, "#"} -> false
        end)
        |> Enum.map(fn {idx, _} -> {length_horizontal - idx, "#"} end)
        |> Map.new()
      end)

    # {, x1, x2, x3}
    x0
  end
end
