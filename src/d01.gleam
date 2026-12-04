import gleam/int
import gleam/list
import gleam/string

fn to_ints(a: List(String)) -> List(Int) {
  let assert Ok(res) = list.try_map(a, fn(b) { int.parse(b) })
  res
}

pub fn d01_p1(input: String) -> String {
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

pub fn d01_p2(input: String) -> String {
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
