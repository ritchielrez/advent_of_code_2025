import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/string
import simplifile as file

pub fn main() -> Nil {
  let _dial = 50
  let filepath = "./input.txt"
  let assert Ok(input) = file.read(from: filepath)
  let _input_list =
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
    |> list.each(fn(tuple) {
        let #(dir, num) = tuple
        io.println(dir <> " " <> int.to_string(num))
      })
  Nil
}
