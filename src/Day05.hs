module Day05 (solution) where

import Control.Monad (replicateM)
import Data.Char (digitToInt, intToDigit)
import Data.List (nub)
import Data.Set (Set)
import Data.Set qualified as Set
import Data.Text (Text)
import Data.Text qualified as T
import Numeric (showOct)
import Solution qualified as S

solution :: S.Solution
solution = S.Solution part1 part2

data Button
  = Bksp
  | Oct
  | Replace Int Int
  | Div Int
  | Mul Int
  | Append Int

parse :: String -> Button
parse "[bksp]" = Bksp
parse "[oct]" = Oct
parse ['[', a, '-', '>', b, ']'] = Replace (digitToInt a) (digitToInt b)
parse ['[', '/', a, ']'] = Div (digitToInt a)
parse ['[', '*', a, ']'] = Mul (digitToInt a)
parse ['[', a, ']'] = Append (digitToInt a)
parse s = error ("parse: bad input: " ++ s)

replaceDigits :: Int -> Int -> Int -> Int
replaceDigits a b n = read (map swap (show n))
  where
    swap c
      | c == intToDigit a = intToDigit b
      | otherwise = c

apply :: Button -> Int -> Int
apply Bksp n = n `div` 10
apply Oct n = read (showOct n "")
apply (Replace a b) n = replaceDigits a b n
apply (Div a) n = n `div` a
apply (Mul a) n = n * a
apply (Append a) n = n * 10 + a

combos :: Int -> [a] -> [[a]]
combos n xs = concatMap (`replicateM` xs) [1 .. n]

bfs :: [Button] -> Set Int
bfs ops = go Set.empty [0]
  where
    go seen [] = seen
    go seen frontier = go (Set.union seen new) (Set.toList new)
      where
        cands = Set.fromList [m | n <- frontier, op <- ops, let m = apply op n, m < 10000]
        new = cands `Set.difference` seen

part1 :: Text -> Text
part1 = T.show . sum . nub . map (foldl (flip apply) 0) . combos 3 . map parse . words . T.unpack

part2 :: Text -> Text
part2 = T.show . sum . bfs . map parse . words . T.unpack
