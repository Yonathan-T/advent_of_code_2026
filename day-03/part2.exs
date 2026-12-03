lines =
  File.read!("inputs/input1.txt")
  |> String.trim()
  |> String.split(~r/\r?\n/)

rows_with_trees =
  lines
  |> Enum.with_index()
  |> Enum.map(fn {row, row_idx} ->
    hash_indices =
      row
      |> String.graphemes()
      |> Enum.with_index()
      |> Enum.filter(fn {c, _col} -> c == "#" end)
      |> Enum.map(fn {_c, col} -> col end)
    {row_idx, hash_indices}
  end)

#IO.inspect(rows_with_trees)
tree_set =
  for {row_idx, cols} <- rows_with_trees,
      col <- cols,
      into: MapSet.new() do
    {row_idx, col}
  end

square_count =
  for {r1, c1} <- tree_set,
      {r2, c2} <- tree_set,
      c2 > c1,
      r2 >= r1,
      dr = r2 - r1,
      dc = c2 - c1,
      MapSet.member?(tree_set, {r1 + dc, c1 - dr}),
      MapSet.member?(tree_set, {r2 + dc, c2 - dr}) do
    1
  end
  |> Enum.count()

  IO.puts("total squares - #{square_count}")
