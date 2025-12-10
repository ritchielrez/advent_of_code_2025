import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/string
import simplifile as file

pub fn main() -> Nil {
  let filepath = "./input.txt"
  let assert Ok(input) = file.read(from: filepath)
  let input_tuples =
    input
    |> string.trim
    |> string.split("\n")
    |> list.map(fn(line) {
      #(
        string.slice(from: line, at_index: 0, length: 1),
        string.slice(from: line, at_index: 1, length: string.length(line))
          |> int.parse()
          |> result.unwrap(0),
      )
    })
  list.fold(over: input_tuples, from: #(50, 0), with: fn(acc, tuple) {
    let #(dir, num) = tuple
    let #(dial, count) = acc
    let dial = case dir {
      "R" -> dial + num
      "L" -> dial - num
      _ -> dial
    }
    let dial = dial % 100
    let count = case dial == 0 {
      True -> count + 1
      False -> count
    }
    io.println(int.to_string(dial) <> " " <> int.to_string(count))
    #(dial, count)
  })
  Nil
}
