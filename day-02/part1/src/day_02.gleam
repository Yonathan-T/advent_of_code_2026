import simplifile
import gleam/list
import gleam/string

pub fn main() {
  let inputs = case simplifile.read(from: "inputs/input1.txt"){
    Ok(contents) -> contents
    Error(_) -> " "
    }

    let input = string.trim(inputs) |> string.to_graphemes

    let #(_final_pos, total_distance) =
      list.fold(input, #(0,0), fn(state, item) {
        let #(position, total) = state
        let target_pos = target_index(item)
        let steps = case target_pos > position{
          True -> target_pos - position
          False -> 6 - position + target_pos
        }
        #(target_pos, total + steps)
      })
      echo total_distance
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
