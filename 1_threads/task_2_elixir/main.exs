defmodule Integral do
  def part(a, b, h) do
    Enum.reduce(a..b, 0.0, fn i, sum ->
      x = (i + 0.5) * h
      sum + :math.sin(x) * h
    end)
  end
  def parallel(n, workers) do
    h = :math.pi()/n
    0..(workers-1)
    |> Task.async_stream(fn i ->
      part(div(i*n,workers), div((i+1)*n,workers)-1,h)
    end, max_concurrency: workers, timeout: :infinity)
    |> Enum.reduce(0.0, fn {:ok, v}, acc -> acc+v end)
  end
end
n = 1_000_000
{t1, a} = :timer.tc(fn -> Integral.part(0,n-1,:math.pi()/n) end)
{t2, b} = :timer.tc(fn -> Integral.parallel(n,4) end)
true = abs(a-b) < 1.0e-9
true = abs(a-2.0) < 1.0e-8
IO.puts("serial=#{a} parallel=#{b}")
IO.puts("serial_us=#{t1} parallel_us=#{t2}")
