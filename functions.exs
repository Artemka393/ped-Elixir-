# Функции, рекурсия и модули

defmodule MathUtils do
  # Факториал через рекурсию
  def factorial(0), do: 1
  def factorial(n) when n > 0, do: n * factorial(n - 1)

  # Фибоначчи
  def fib(0), do: 0
  def fib(1), do: 1
  def fib(n), do: fib(n - 1) + fib(n - 2)

  # Сумма списка
  def sum([]), do: 0
  def sum([head | tail]), do: head + sum(tail)

  # Максимум в списке
  def max_val([x]), do: x
  def max_val([head | tail]) do
    rest_max = max_val(tail)
    if head > rest_max, do: head, else: rest_max
  end
end

IO.puts("5! = #{MathUtils.factorial(5)}")
IO.puts("fib(8) = #{MathUtils.fib(8)}")
IO.puts("sum([1,2,3,4,5]) = #{MathUtils.sum([1, 2, 3, 4, 5])}")
IO.puts("max([3,1,4,1,5,9]) = #{MathUtils.max_val([3, 1, 4, 1, 5, 9])}")

# Анонимные функции
square = fn x -> x * x end
IO.puts("square(7) = #{square.(7)}")

double = &(&1 * 2)
IO.puts("double(6) = #{double.(6)}")

# Функции высшего порядка
nums = [1, 2, 3, 4, 5, 6]
IO.inspect(Enum.map(nums, &(&1 * &1)))
IO.inspect(Enum.filter(nums, &rem(&1, 2) == 0))
IO.inspect(Enum.reduce(nums, 0, &(&1 + &2)))
