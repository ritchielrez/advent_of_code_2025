import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/string
import simplifile as file

const output_file = "output.txt"
const input_file = "sample.txt"

pub fn debug_println(output: String) {
  let assert Ok(_) = { output <> "\n" } |> file.append(to: output_file)
  Nil
}

pub fn part1() {
  let assert Ok(input) = file.read(from: input_file)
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
  |> list.fold(from: #(50, 0), with: fn(acc, tuple) {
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
    #(dial, count)
  })
}

pub fn part2() {
  let assert Ok(input) = file.read(from: input_file)
pub fn main() -> Nil {
  let assert Ok(_) = "" |> file.write(to: output_file)
  debug_println("Part 1: " <> int.to_string(part1().1))
  debug_println("Part 2: " <> int.to_string(part2().1))

}
