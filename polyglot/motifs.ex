defmodule AccidentalOrchestra.Motifs do
  @scale ~w(C4 D4 E4 G4 A4 C5 D5 E5)

  def cursor(x, y, speed) do
    offset = rem(round(x * 7 + y * 3), length(@scale))
    count = if speed > 0.7, do: 4, else: 2
    @scale |> Stream.cycle() |> Stream.drop(offset) |> Enum.take(count)
  end

  def collision(left, right) do
    (Enum.reverse(left) ++ right)
    |> Enum.uniq()
    |> Enum.take(6)
  end

  def instruction(notes, :glass), do: {notes, "leave more air than sound"}
  def instruction(notes, :strings), do: {notes, "draw one warm line"}
  def instruction(notes, :brass), do: {notes, "arrive without sharp corners"}
  def instruction(notes, :percussion), do: {notes, "ask the furniture for time"}
end
