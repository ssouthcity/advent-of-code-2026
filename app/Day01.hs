module Main (main) where

import Data.List (group, sort, sortOn)
import Data.Maybe (listToMaybe, mapMaybe)
import Data.Ord (Down (Down))

main :: IO ()
main = do
  input <- getContents
  print (part1 input)
  print (part2 input)

part1 :: String -> String
part1 =
  show
    . product
    . take 3
    . mapMaybe listToMaybe
    . sortOn (Down . length)
    . group
    . sort
    . map (read :: String -> Integer)
    . lines

part2 :: String -> String
part2 =
  show
    . product
    . take 3
    . mapMaybe listToMaybe
    . sortOn length
    . group
    . sort
    . map (read :: String -> Integer)
    . lines
