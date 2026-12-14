{:ok, contents} = File.read("./input.txt")

waypoints = %{
    r: 0,
    o: 1,
    y: 2,
    g: 3,
    b: 4,
    v: 5
}

defmodule Day2 do
    def distance(waypoints, next, current) do
        d1 = Map.fetch!(waypoints, String.to_existing_atom(elem(current, 0)))
        d2 = Map.fetch!(waypoints, String.to_existing_atom(next))

        distance = d2 - d1
        distance = if distance <= 0 do
            distance + 6
        else
            distance
        end
        
        distance
    end

    def travel(waypoints, next, current) do
        {next, elem(current, 1) + distance(waypoints, next, current)}
    end
end

start = {"r", 0} # current waypoint and distance traveled

part1 = contents
    |> String.graphemes
    |> Enum.reduce(start, fn item, acc ->
        v = Day2.travel(waypoints, item, acc)
        # IO.inspect(v)
        v
    end)

IO.inspect(part1)

part2 = contents
    |> String.graphemes
    |> Enum.sort_by(fn i -> -Day2.distance(waypoints, i, start) end)
    |> Enum.reduce(start, fn item, acc ->
        v = Day2.travel(waypoints, item, acc)
        # IO.inspect(v)
        v
    end)

IO.inspect(part2)
