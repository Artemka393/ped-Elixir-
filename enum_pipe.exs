# Enum, Stream и оператор pipe |>

words = ["hello", "world", "elixir", "is", "great", "fun"]

# Pipe operator — цепочка преобразований
result =
  words
  |> Enum.filter(&(String.length(&1) > 3))
  |> Enum.map(&String.upcase/1)
  |> Enum.sort()

IO.inspect(result)

# Работа с числами
1..20
|> Enum.filter(&(rem(&1, 3) == 0))
|> Enum.map(&(&1 * &1))
|> IO.inspect()

# Enum.group_by
people = [
  %{name: "Alice", dept: :backend},
  %{name: "Bob",   dept: :frontend},
  %{name: "Carol", dept: :backend},
  %{name: "Dave",  dept: :frontend},
  %{name: "Eve",   dept: :backend},
]

by_dept = Enum.group_by(people, & &1.dept, & &1.name)
IO.inspect(by_dept)

# Enum.chunk_every
IO.inspect(Enum.chunk_every(1..10, 3))

# Stream — ленивые вычисления (не грузит всё в память)
result =
  Stream.iterate(1, &(&1 + 1))
  |> Stream.filter(&(rem(&1, 2) == 0))
  |> Stream.map(&(&1 * &1))
  |> Enum.take(5)

IO.inspect(result)
