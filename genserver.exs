# GenServer — сервер с состоянием

defmodule TodoList do
  use GenServer

  # --- Client API ---

  def start_link(_opts \\ []) do
    GenServer.start_link(__MODULE__, [], name: __MODULE__)
  end

  def add(item) do
    GenServer.cast(__MODULE__, {:add, item})
  end

  def remove(item) do
    GenServer.cast(__MODULE__, {:remove, item})
  end

  def all do
    GenServer.call(__MODULE__, :all)
  end

  def count do
    GenServer.call(__MODULE__, :count)
  end

  # --- Server Callbacks ---

  @impl true
  def init(_), do: {:ok, []}

  @impl true
  def handle_cast({:add, item}, state) do
    {:noreply, [item | state]}
  end

  @impl true
  def handle_cast({:remove, item}, state) do
    {:noreply, List.delete(state, item)}
  end

  @impl true
  def handle_call(:all, _from, state) do
    {:reply, Enum.reverse(state), state}
  end

  @impl true
  def handle_call(:count, _from, state) do
    {:reply, length(state), state}
  end
end

{:ok, _pid} = TodoList.start_link()

TodoList.add("Выучить Elixir")
TodoList.add("Сделать pet-project")
TodoList.add("Пройти собес")
TodoList.add("Получить оффер")

IO.inspect(TodoList.all())
IO.puts("Задач: #{TodoList.count()}")

TodoList.remove("Пройти собес")
IO.inspect(TodoList.all())
