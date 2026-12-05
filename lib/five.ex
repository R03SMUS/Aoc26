defmodule Five do
  def part1(input) do
    input
    |> create_operations()
    |> all_permutations(3)
    |> Enum.reduce(MapSet.new(), fn permutation, set ->
      MapSet.put(set, Enum.reduce(permutation, 0, fn operation, acc -> operation.(acc) end))
    end)
    |> Enum.to_list()
    |> Enum.sum()
  end

  def part2(input) do
    setup_part2()

    create_operations(input)
    |> all(0)

    :ets.tab2list(:memo)
    |> Enum.sum_by(fn {n} -> n end)
    |> tap(fn _ -> :ets.delete(:memo) end)
  end

  def all(operations, current_number) do
    Enum.map(operations, fn op -> op.(current_number) end)
    |> Enum.each(fn new_number ->
      if new_number <= 9999 do
        if :ets.insert_new(:memo, {new_number}), do: all(operations, new_number)
      end
    end)
  end

  def setup_part2() do
    case :ets.whereis(:memo) do
      :undefined ->
        :ets.new(:memo, [:named_table, :public, read_concurrency: true])

      _ ->
        :ets.delete_all_objects(:memo)
    end
  end

  def create_operations(input) do
    input
    |> String.split()
    |> Enum.map(fn line ->
      line
      |> String.replace("[", "")
      |> String.replace("]", "")
      |> op()
    end)
  end

  def op(operation) do
    case operation do
      "/" <> op ->
        amount = String.to_integer(op)
        fn current -> div(current, amount) end

      "*" <> amount ->
        amount = String.to_integer(amount)
        fn current -> current * amount end

      "oct" ->
        fn current -> current |> Integer.digits(8) |> Integer.undigits() end

      "bksp" ->
        fn current -> current |> Integer.digits() |> Enum.drop(-1) |> Integer.undigits() end

      new_operation ->
        case String.split(new_operation, "->") do
          [first, second] ->
            [first, second] = Enum.map([first, second], fn x -> String.to_integer(x) end)

            fn current ->
              current
              |> Integer.digits()
              |> Enum.map(fn x ->
                if x == first do
                  second
                else
                  x
                end
              end)
              |> Integer.undigits()
            end

          [amount] ->
            amount = String.to_integer(amount)
            fn current -> current * 10 + amount end
        end
    end
  end

  def all_permutations(list, max_k) do
    Enum.flat_map(1..max_k, &permutations(list, &1))
  end

  def permutations(_list, 0), do: [[]]

  def permutations(list, k) when k > 0 do
    for elem <- list, rest <- permutations(list, k - 1) do
      [elem | rest]
    end
  end
end
