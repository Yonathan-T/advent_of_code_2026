import gleam/dict.{type Dict}
import gleam/list
import gleam/option.{None, Some}
import gleam/string
import simplifile

pub fn main() {
  let inputs = case simplifile.read(from: "inputs/input1.txt") {
    Ok(contents) -> contents
    Error(_) -> ""
  }

  let input = string.trim(inputs) |> string.to_graphemes

  let bag =
    list.fold(input, dict.new(), fn(acc, c) {
      dict.upsert(acc, c, fn(existing) {
        case existing {
          Some(n) -> n + 1
          None -> 1
        }
      })
    })

  let total_distance = solve(0, bag, 0)
  echo total_distance
}

fn solve(pos: Int, bag: Dict(String, Int), total: Int) -> Int {
  case dict.is_empty(bag) {
    True -> total
    False -> {
      let #(best_color, best_dist) =
        list.fold(dict.keys(bag), #("", -1), fn(best, c) {
          let d = distance(pos, target_index(c))
          case d > best.1 {
            True -> #(c, d)
            False -> best
          }
        })

      let new_bag = case dict.get(bag, best_color) {
        Ok(1) -> dict.delete(bag, best_color)
        Ok(n) -> dict.insert(bag, best_color, n - 1)
        Error(_) -> bag
      }

      solve(target_index(best_color), new_bag, total + best_dist)
    }
  }
}

fn distance(from: Int, to: Int) -> Int {
  case to > from {
    True -> to - from
    False -> 6 - from + to
  }
}

fn target_index(c: String) -> Int {
  case c {
    "r" -> 0
    "o" -> 1
    "y" -> 2
    "g" -> 3
    "b" -> 4
    "v" -> 5
    _ -> 0
  }
}
