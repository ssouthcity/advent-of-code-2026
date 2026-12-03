module Day03 (solution) where

import Data.Set qualified as Set
import Data.Text (Text)
import Data.Text qualified as T
import Solution qualified as S

solution :: S.Solution
solution = S.Solution part1 part2

parse :: String -> [(Int, Int)]
parse s = [(x, y) | (y, row) <- zip [0 ..] (lines s), (x, '#') <- zip [0 ..] row]

countStraightSquares :: [(Int, Int)] -> Int
countStraightSquares ps = length found `div` 2
  where
    set = Set.fromList ps
    pts = Set.toList set
    found =
      [ ()
      | (x1, y1) <- pts,
        (x2, y2) <- pts,
        (x1, y1) /= (x2, y2),
        x1 /= x2,
        y1 /= y2,
        let dx = x2 - x1
            dy = y2 - y1,
        dx == dy,
        Set.member (x2 - dx, y2) set,
        Set.member (x2, y2 - dy) set
      ]

countRotatedSquares :: [(Int, Int)] -> Int
countRotatedSquares ps = length found `div` 4
  where
    set = Set.fromList ps
    pts = Set.toList set
    found =
      [ ()
      | (x1, y1) <- pts,
        (x2, y2) <- pts,
        (x1, y1) /= (x2, y2),
        let dx = x2 - x1
            dy = y2 - y1,
        Set.member (x2 - dy, y2 + dx) set,
        Set.member (x1 - dy, y1 + dx) set
      ]

part1 :: Text -> Text
part1 = T.show . countStraightSquares . parse . T.unpack

part2 :: Text -> Text
part2 = T.show . countRotatedSquares . parse . T.unpack
