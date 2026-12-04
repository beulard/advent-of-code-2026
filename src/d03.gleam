import gleam/dict
import gleam/int
import gleam/list
import gleam/string

pub fn d03_p1(input: String) -> String {
  // In each row, find pairs of trees and store their column index.
  // Then for each tree pair spaced by n, look for a matching tree pair n rows lower.

  // Let's map out all the trees
  let trees =
    input
    |> string.trim()
    |> string.split("\n")
    |> list.map(fn(row) {
      row
      |> string.split("")
      |> list.index_map(fn(char, i) { #(char, i) })
      |> list.filter_map(fn(x) {
        case x.0 {
          "#" -> Ok(x.1)
          _ -> Error(Nil)
        }
      })
    })

  // OK now for each row, pairs of trees
  let pairs =
    trees
    |> list.map(fn(is) { is |> list.combination_pairs() })

  let pairs_dict =
    dict.from_list(pairs |> list.index_map(fn(pair, idx) { #(idx, pair) }))

  // And now take pairs of rows and try to find matching tree pairs lower down
  // For each match, add 1 to the tally
  let squares =
    pairs
    |> list.index_fold(0, fn(acc, x, j) {
      acc
      + {
        x
        |> list.fold(0, fn(acc2, pair) {
          let spacing = pair.1 - pair.0
          // If there's a match, it's 'spacing' rows lower
          let other_row = pairs_dict |> dict.get(j + spacing)
          case other_row {
            Ok(row) -> {
              // We have a row: now do we see our tree pair ?
              case row |> list.find(fn(pair2) { pair2 == pair }) {
                Ok(_) -> {
                  acc2 + 1
                }
                Error(_) -> acc2
              }
            }
            Error(_) -> {
              // too low
              acc2
            }
          }
        })
      }
    })

  int.to_string(squares)
}
