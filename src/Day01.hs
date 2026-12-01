module Day01 (solution) where

import Data.List (group, sort, sortOn)
import Data.Maybe (listToMaybe, mapMaybe)
import Data.Ord (Down (..))
import Data.Text (Text)
import Data.Text qualified as T
import Solution qualified as S

solution :: S.Solution
solution = S.Solution part1 part2

part1 :: Text -> Text
part1 =
  T.show
    . product
    . take 3
    . mapMaybe listToMaybe
    . sortOn (Down . length)
    . group
    . sort
    . map ((read :: String -> Integer) . T.unpack)
    . T.lines

part2 :: Text -> Text
part2 =
  T.show
    . product
    . take 3
    . mapMaybe listToMaybe
    . sortOn length
    . group
    . sort
    . map ((read :: String -> Integer) . T.unpack)
    . T.lines
