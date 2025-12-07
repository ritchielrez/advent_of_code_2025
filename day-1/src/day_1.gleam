import gleam/io
import gleam/string
import simplifile

pub fn main() -> Nil {
  let filepath = "./input.txt"
  let assert Ok(input) = simplifile.read(from: filepath)
  let input_lines = string.split(input, on: "\n")
  echo input_lines
  Nil
}
