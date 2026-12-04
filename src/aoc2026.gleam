import d01
import d02
import d03
import gleam/io
import simplifile

// template
// fn dxy_pz(input: String) -> String {
//   todo
// }

fn get_input(filepath: String) -> String {
  let assert Ok(result) = simplifile.read(filepath)
  result
}

pub fn main() {
  let d01_input = get_input("inputs/01.txt")
  io.println("Day 1")
  io.println("  Part 1: " <> d01.d01_p1(d01_input))
  io.println("  Part 2: " <> d01.d01_p2(d01_input))

  let d02_input = get_input("inputs/02.txt")
  io.println("Day 2")
  io.println("  Part 1: " <> d02.d02_p1(d02_input))
  io.println("  Part 2: " <> d02.d02_p2(d02_input))

  let d03_input = get_input("inputs/03.txt")
  io.println("Day 3")
  io.println("  Part 1: " <> d03.d03_p1(d03_input))
  // io.println("  Part 2: " <> d03.d03_p2(d03_input))
}
