{:ok, contents} = File.read("input.txt")

f = contents 
    |> String.split(["\r\n", "\n"], trim: true)
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies
    |> Enum.sort_by(fn {_key, val} -> val end, :desc)

IO.inspect(f)

part2 = Enum.take(f, 3)
    |> Enum.reduce(1, fn {key, _val}, acc -> key * acc end)

IO.puts(day1)


part2 = Enum.take(f, -3)
    |> Enum.reduce(1, fn {key, _val}, acc -> key * acc end)

IO.puts(part2)
