# Базовые типы данных и операции в Elixir

# Атомы
status = :ok
_error = :error
IO.inspect(status)

# Строки
name = "Artem"
greeting = "Hello, #{name}!"
IO.puts(greeting)

# Списки
numbers = [1, 2, 3, 4, 5]
IO.inspect(numbers)
IO.inspect(hd(numbers))       # первый элемент
IO.inspect(tl(numbers))       # остаток

# Кортежи
point = {10, 20}
{x, y} = point
IO.puts("x=#{x}, y=#{y}")

# Map
user = %{name: "Artem", age: 22, role: :developer}
IO.inspect(user.name)
IO.inspect(user[:age])

# Обновление map
updated_user = %{user | age: 23}
IO.inspect(updated_user)

# Pattern matching
{:ok, value} = {:ok, 42}
IO.puts("Value: #{value}")

case status do
  :ok    -> IO.puts("Всё хорошо")
  :error -> IO.puts("Ошибка")
end
