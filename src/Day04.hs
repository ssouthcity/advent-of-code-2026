module Day04 (solution) where

import Data.List (nub, transpose)
import Data.Maybe (catMaybes, fromMaybe, listToMaybe)
import Data.Text (Text)
import Data.Text qualified as T
import GHC.Base (maxInt)
import Solution qualified as S

solution :: S.Solution
solution = S.Solution part1 part2

type Line = Maybe Char

parseLine :: Char -> Line
parseLine '?' = Nothing
parseLine x = Just x

parseBarcode :: String -> [Line]
parseBarcode = map parseLine

chunksOf :: Int -> [a] -> [[a]]
chunksOf _ [] = []
chunksOf n xs = let (a, b) = splitAt n xs in a : chunksOf n b

columns :: Int -> [Line] -> [[Line]]
columns p = transpose . chunksOf p

consistent :: Int -> [Line] -> Bool
consistent p xs = all ok (columns p xs)
  where
    ok col = length (nub (catMaybes col)) <= 1

shortestSequence :: [Line] -> Int
shortestSequence xs = fromMaybe maxInt $ listToMaybe [p | p <- [1 .. length xs], consistent p xs]

part1 :: Text -> Text
part1 = T.show . sum . map (shortestSequence . parseBarcode) . lines . T.unpack

part2 :: Text -> Text
part2 = T.show . shortestSequence . parseBarcode . T.unpack . T.filter (/= '\n')
