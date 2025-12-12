module Day01 where

type Position = Int

solve :: String -> String
solve input = show $ countZeroes $ lines input

countZeroes :: [String] -> Int
countZeroes input_lines =
  snd $
    foldl
      ( \(pos, num_zeroes) input_line ->
          let
            new_pos = advance pos input_line
            new_num_zeroes = if new_pos == 0 then num_zeroes + 1 else num_zeroes
          in
            (new_pos, new_num_zeroes)
      )
      (50, 0)
      input_lines

advance :: Position -> String -> Position
advance current (dir : amount) =
  let
    new = case dir of
      'L' -> current - parsed_amount
      'R' -> current + parsed_amount
    mod_new = new `mod` 100
  in
    if mod_new < 0 then mod_new + 100 else mod_new
  where
    parsed_amount = read amount
