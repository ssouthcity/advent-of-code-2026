module Day02 (solution) where

import Data.List (elemIndex, sortOn)
import Data.Maybe (fromMaybe)
import Data.Ord (Down (..))
import Data.Text (Text)
import Data.Text qualified as T
import Solution qualified as S

solution :: S.Solution
solution = S.Solution part1 part2

diffs :: (Num a) => [a] -> [a]
diffs xs = zipWith (-) (drop 1 xs) xs

roygbvIndex :: Char -> Int
roygbvIndex c = fromMaybe 0 (elemIndex c "roygbv")

loop :: Int -> Int
loop c = if c <= 0 then 6 + c else c

part1 :: Text -> Text
part1 =
  T.show
    . sum
    . map loop
    . diffs
    . map roygbvIndex
    . ('r' :)
    . init
    . T.unpack

part2 :: Text -> Text
part2 =
  T.show
    . sum
    . map loop
    . diffs
    . (0 :)
    . sortOn (/= 0)
    . sortOn Down
    . map roygbvIndex
    . init
    . T.unpack
