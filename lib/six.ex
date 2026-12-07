defmodule Six do
  def part2(input) do
    grid = build_grid(input)

    known = [
      {1, {47, 30}},
      {2, {29, 59}},
      {3, {56, 35}}
    ]

    solve_randomly(grid, known, 2026)
  end

  def solve_randomly(adj, known, target) do
    case valid_candidates(adj, known, target) do
      [one] ->
        one

      _ ->
        known_ids = MapSet.new(known, fn {id, _} -> id end)
        id = adj |> Map.keys() |> Enum.reject(&MapSet.member?(known_ids, &1)) |> Enum.random()

        new_known =
          case valid_candidates(adj, known, id) do
            [certain_coord] -> [{id, certain_coord} | known]
            _ -> known
          end

        solve_randomly(adj, new_known, target)
    end
  end

  defp bfs(q, dists, adj) do
    case :queue.out(q) do
      {{:value, u}, rest} ->
        {q2, d2} =
          Enum.reduce(adj[u], {rest, dists}, fn v, {acc_q, acc_d} ->
            if Map.has_key?(acc_d, v),
              do: {acc_q, acc_d},
              else: {:queue.in(v, acc_q), Map.put(acc_d, v, acc_d[u] + 1)}
          end)

        bfs(q2, d2, adj)

      {:empty, _} ->
        dists
    end
  end

  #
  #
  # AI:R
  # This was both solved with hints/idea from the subreddit, and the function below was made with ai.
  #
  #
  defp valid_candidates(adj, known, target) do
    dists = bfs(:queue.from_list([target]), %{target => 0}, adj)

    {umin, umax, vmin, vmax} =
      Enum.reduce(known, {-100, 100, -100, 100}, fn {id, {x, y}}, {u0, u1, v0, v1} ->
        d = dists[id]
        {u, v} = {x + y, x - y}
        {max(u0, u - d), min(u1, u + d), max(v0, v - d), min(v1, v + d)}
      end)

    for u <- umin..umax,
        v <- vmin..vmax,
        rem(u + v, 2) == 0,
        x = div(u + v, 2),
        y = div(u - v, 2),
        x in 23..63 and y in 23..63,
        Enum.all?(known, fn {id, {ax, ay}} -> abs(x - ax) + abs(y - ay) == dists[id] end),
        do: {x, y}
  end

  #
  #
  # -----------------------------------------------------------------------------------
  #
  #
  def part1(input) do
    build_grid(input)
    |> remove_outer_layer()
    |> Map.keys()
  end

  def remove_outer_layer(grid) do
    to_remove =
      grid
      |> Enum.filter(fn {_x, set} -> MapSet.size(set) <= 3 end)

    Enum.reduce(to_remove, grid, fn {el_to_remove, egdes}, grid ->
      Enum.reduce(egdes, grid, fn egde, grid ->
        Map.replace(grid, egde, MapSet.delete(Map.get(grid, egde, MapSet.new()), el_to_remove))
      end)
      |> Map.delete(el_to_remove)
    end)
    |> then(fn grid ->
      if map_size(grid) == 1 do
        grid
      else
        remove_outer_layer(grid)
      end
    end)
  end

  def build_grid(input) do
    grid = %{}

    input
    |> String.split()
    |> Enum.reduce(grid, fn line, acc ->
      [from, to] = String.split(line, "-")
      from = String.to_integer(from)
      list = String.split(to, ",") |> Enum.map(&String.to_integer/1)

      Enum.reduce(list, acc, fn id, acc ->
        acc
        |> Map.update(from, MapSet.new([id]), fn set -> MapSet.put(set, id) end)
        |> Map.update(id, MapSet.new([from]), fn set -> MapSet.put(set, from) end)
      end)
    end)
  end
end
