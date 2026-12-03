module Main (main) where

import Data.Map.Strict ((!))
import Data.Text (Text)
import Data.Text.IO qualified as T
import Days (days)
import Solution (Solution (..))
import Test.Tasty
import Test.Tasty.HUnit

main :: IO ()
main =
  defaultMain $
    testGroup
      "aoc2026"
      [ testGroup
          "day01"
          [ testCase "example part 1" $ check 1 part1 "examples/day01.txt" "186276",
            testCase "example part 2" $ check 1 part2 "examples/day01.txt" "193050",
            testCase "input part 1" $ check 1 part1 "inputs/day01.txt" "206750750",
            testCase "input part 2" $ check 1 part2 "inputs/day01.txt" "25145320"
          ],
        testGroup
          "day02"
          [ testCase "example part 1" $ check 2 part1 "examples/day02-part1.txt" "16",
            testCase "example part 2" $ check 2 part2 "examples/day02-part2.txt" "32",
            testCase "input part 1" $ check 2 part1 "inputs/day02.txt" "3600",
            testCase "input part 2" $ check 2 part2 "inputs/day02.txt" "5911"
          ],
        testGroup
          "day03"
          [ testGroup
              "part1"
              [ testCase "example 1" $ check 3 part1 "examples/day03-part1-1.txt" "5",
                testCase "example 2" $ check 3 part1 "examples/day03-part1-2.txt" "30",
                testCase "regression" $ check 3 part1 "inputs/day03.txt" "418"
              ],
            testGroup
              "part2"
              [ testCase "example 1" $ check 3 part2 "examples/day03-part2-1.txt" "6",
                testCase "example 2" $ check 3 part2 "examples/day03-part2-2.txt" "6",
                testCase "example 3" $ check 3 part2 "examples/day03-part2-3.txt" "5",
                testCase "example 4" $ check 3 part2 "examples/day03-part2-4.txt" "196",
                testCase "regression" $ check 3 part2 "inputs/day03.txt" "2544"
              ]
          ]
      ]

check :: Int -> (Solution -> Text -> Text) -> FilePath -> Text -> Assertion
check day part file want = do
  input <- T.readFile file
  part (days ! day) input @?= want
