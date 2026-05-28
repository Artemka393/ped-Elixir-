# Процессы и передача сообщений

# Простой spawn
pid = spawn(fn ->
  receive do
    {:hello, from} ->
      send(from, {:reply, "Hi! I'm process #{inspect(self())}"})
  end
end)

send(pid, {:hello, self()})

receive do
  {:reply, msg} -> IO.puts(msg)
after
  1000 -> IO.puts("Timeout")
end

# Task — удобная обёртка над spawn
task = Task.async(fn ->
  Process.sleep(100)
  {:ok, 42}
end)

result = Task.await(task)
IO.inspect(result)

# Параллельные вычисления через Task
inputs = [1, 2, 3, 4, 5]

results =
  inputs
  |> Enum.map(&Task.async(fn -> &1 * &1 end))
  |> Enum.map(&Task.await/1)

IO.inspect(results)

# Agent — простое хранилище состояния
{:ok, counter} = Agent.start_link(fn -> 0 end)

Agent.update(counter, &(&1 + 1))
Agent.update(counter, &(&1 + 1))
Agent.update(counter, &(&1 + 1))

value = Agent.get(counter, & &1)
IO.puts("Counter: #{value}")

Agent.stop(counter)
