# Pattern Matching и Guards — сердце Elixir

# Деструктуризация
[first, second | rest] = [1, 2, 3, 4, 5]
IO.puts("first=#{first}, second=#{second}")
IO.inspect(rest)

# Nested pattern matching
users = [
  %{name: "Alice", role: :admin},
  %{name: "Bob",   role: :user},
  %{name: "Carol", role: :admin},
]

Enum.each(users, fn
  %{name: name, role: :admin} -> IO.puts("#{name} — администратор")
  %{name: name, role: :user}  -> IO.puts("#{name} — пользователь")
end)

# Guards
defmodule Classify do
  def number(n) when n < 0,  do: "отрицательное"
  def number(0),             do: "ноль"
  def number(n) when n > 0,  do: "положительное"

  def grade(score) when score >= 90, do: "A"
  def grade(score) when score >= 75, do: "B"
  def grade(score) when score >= 60, do: "C"
  def grade(_),                      do: "F"
end

IO.puts(Classify.number(-5))
IO.puts(Classify.number(0))
IO.puts(Classify.number(42))

IO.puts(Classify.grade(95))
IO.puts(Classify.grade(80))
IO.puts(Classify.grade(55))

# With — цепочка с обработкой ошибок
defmodule Auth do
  def login(username, password) do
    with {:ok, user}  <- find_user(username),
         {:ok, _}     <- check_password(user, password),
         {:ok, token} <- generate_token(user) do
      {:ok, token}
    end
  end

  defp find_user("artem"), do: {:ok, %{name: "artem", role: :admin}}
  defp find_user(_),       do: {:error, :user_not_found}

  defp check_password(%{name: "artem"}, "secret"), do: {:ok, :valid}
  defp check_password(_, _),                       do: {:error, :wrong_password}

  defp generate_token(user), do: {:ok, "token_#{user.name}_#{System.os_time()}"}
end

IO.inspect(Auth.login("artem", "secret"))
IO.inspect(Auth.login("artem", "wrong"))
IO.inspect(Auth.login("unknown", "secret"))
