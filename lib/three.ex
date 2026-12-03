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
    set =
      input
      |> String.trim()
      |> String.split()
      |> Enum.map(
        &(String.graphemes(&1)
          |> Enum.with_index(fn el, idx -> {idx, el} end))
      )
      |> Enum.with_index(fn el, idx -> {idx, el} end)
      |> Enum.map(fn {x, y} ->
        Enum.map(y, fn {y, el} ->
          if el == "#" do
            {x, y}
          else
            nil
          end
        end)
      end)
      |> List.flatten()
      |> Enum.filter(& &1)
      |> Enum.into(MapSet.new())

    Enum.map(set, fn {x1, y1} = p1 ->
      Enum.map(set, fn {x2, y2} = p2 ->
        dx = x2 - x1
        dy = y2 - y1

        p1 != p2 and
          MapSet.member?(set, {x1 - dy, y1 + dx}) and
          MapSet.member?(set, {x2 - dy, y2 + dx})
      end)
    end)
    |> List.flatten()
    |> Enum.filter(& &1)
    |> Enum.count()
    |> div(4)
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

  def check2(x, y, map) do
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
end
