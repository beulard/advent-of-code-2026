import gleam/int
import gleam/list
import gleam/order
import gleam/string

pub fn d02_p1(input: String) -> String {
  let value = fn(x: String) -> Int {
    case x {
      "r" -> 0
      "o" -> 1
      "y" -> 2
      "g" -> 3
      "b" -> 4
      "v" -> 5
      _ -> panic
    }
  }

  let dist = fn(from: String, to: String) {
    case string.compare(from, to) {
      order.Eq -> 6
      _ -> { value(to) + 6 - value(from) } % 6
    }
  }

  let total =
    input
    |> string.split("")
    |> list.fold(from: #(0, "r"), with: fn(a, x) { #(a.0 + dist(a.1, x), x) })

  int.to_string(total.0)
}

pub fn d02_p2(input: String) -> String {
  let value = fn(x: String) -> Int {
    case x {
      "r" -> 6
      "o" -> 1
      "y" -> 2
      "g" -> 3
      "b" -> 4
      "v" -> 5
      _ -> panic
    }
  }
  let dist = fn(from: String, to: String) {
    case string.compare(from, to) {
      order.Eq -> 6
      _ -> { value(to) + 6 - value(from) } % 6
    }
  }

  // Starting on red -> the best move is r, then v, then b, then g, then y, then o

  let counts =
    ["r", "v", "b", "g", "y", "o"]
    |> list.map(fn(x) {
      #(x, list.count(input |> string.split(""), where: fn(y) { y == x }))
    })

  let res =
    counts
    |> list.fold(#("r", 0), fn(acc, v) {
      case v.1 {
        0 -> #(acc.0, acc.1)
        n -> #(v.0, acc.1 + dist(acc.0, v.0) + 6 * { n - 1 })
      }
    })

  int.to_string(res.1)
}
