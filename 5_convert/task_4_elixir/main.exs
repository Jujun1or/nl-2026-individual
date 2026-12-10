defmodule PgmToTga do
  def convert(input, output) do
    tokens =
      input
      |> String.split("\n")
      |> Enum.reject(&(String.starts_with?(String.trim_leading(&1), "#")))
      |> Enum.flat_map(&String.split(&1, ~r/\s+/, trim: true))
    ["P2", w, h, maxv | values] = tokens
    width = String.to_integer(w); height = String.to_integer(h); maximum = String.to_integer(maxv)
    pixels = values |> Enum.take(width * height) |> Enum.map(fn s -> round(String.to_integer(s) * 255 / maximum) end)
    header = <<0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, width::little-16, height::little-16, 8, 0x20>>
    File.write!(output, header <> :erlang.list_to_binary(pixels))
    IO.puts("Конвертировано #{width}x#{height} пикселей из #{maximum} уровней в #{output}")
  end
end
infile = List.first(System.argv()) || "5_convert/task_4_elixir/image.pgm"
outfile = Enum.at(System.argv(), 1) || "5_convert/task_4_elixir/image.tga"
PgmToTga.convert(File.read!(infile), outfile)
