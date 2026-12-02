import gleam/int
import gleam/io
import gleam/list
import gleam/string
import simplifile

fn to_ints(a: List(String)) -> List(Int) {
  let assert Ok(res) = list.try_map(a, fn(b) { int.parse(b) })
  res
}

fn d01_p1(input: String) -> String {
  let ids = input |> string.trim_end() |> string.split("\n") |> to_ints()
  let uniques = ids |> list.unique()
  let counts =
    uniques
    |> list.map(with: fn(a) { list.count(ids, where: fn(b) { b == a }) })

  let solution =
    list.zip(uniques, counts)
    |> list.sort(by: fn(a, b) { int.compare(a.1, b.1) })
    |> list.reverse()
    |> list.take(3)
    |> list.fold(from: 1, with: fn(a, b) { a * b.0 })

  int.to_string(solution)
}

fn d01_p2(input: String) -> String {
  let ids = input |> string.trim_end() |> string.split("\n") |> to_ints()
  let uniques = ids |> list.unique()
  let counts =
    uniques
    |> list.map(with: fn(a) { list.count(ids, where: fn(b) { b == a }) })

  let solution =
    list.zip(uniques, counts)
    |> list.sort(by: fn(a, b) { int.compare(a.1, b.1) })
    |> list.take(3)
    |> list.fold(from: 1, with: fn(a, b) { a * b.0 })

  int.to_string(solution)
}

fn get_input(filepath: String) -> String {
  let assert Ok(result) = simplifile.read(filepath)
  result
}

pub fn main() {
  let d01_input = get_input("inputs/01.txt")
  io.println("Day 1")
  io.println("  Part 1: " <> d01_p1(d01_input))
  io.println("  Part 2: " <> d01_p2(d01_input))
}
