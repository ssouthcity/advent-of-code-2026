module Main (main) where

import Data.Map.Strict qualified as Map
import Data.Text.IO qualified as T
import Days (days)
import Solution qualified as S
import System.Environment (getArgs)
import System.Exit (die)

main :: IO ()
main =
  getArgs >>= \case
    [d] | Just s <- Map.lookup (read d) days -> do
      input <- T.getContents
      T.putStrLn ("part 1: " <> S.part1 s input)
      T.putStrLn ("part 2: " <> S.part2 s input)
    _ -> die "usage aoc2026 DAY < input"
