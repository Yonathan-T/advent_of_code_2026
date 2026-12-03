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
    for {row_idx, cols} <- rows_with_trees,
        c1 <- cols,
        c2 <- cols,
        c1 < c2,
        side = c2 - c1,
        target_row = row_idx + side,
        MapSet.member?(tree_set, {target_row, c1}),
        MapSet.member?(tree_set, {target_row, c2}) do
      1
    end
    |> Enum.count()

  IO.puts("total squares - #{square_count}")
