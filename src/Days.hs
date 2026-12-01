module Days (days) where

import Data.Map qualified as Map
import Day01 qualified
import Day02 qualified
import Day03 qualified
import Day04 qualified
import Day05 qualified
import Day06 qualified
import Day07 qualified
import Day08 qualified
import Day09 qualified
import Day10 qualified
import Day11 qualified
import Day12 qualified
import Solution qualified as S

days :: Map.Map Int S.Solution
days =
  Map.fromList
    [ (1, Day01.solution),
      (2, Day02.solution),
      (3, Day03.solution),
      (4, Day04.solution),
      (5, Day05.solution),
      (6, Day06.solution),
      (7, Day07.solution),
      (8, Day08.solution),
      (9, Day09.solution),
      (10, Day10.solution),
      (11, Day11.solution),
      (12, Day12.solution)
    ]
