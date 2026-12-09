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
          [ testGroup
              "part1"
              [ testCase "example" $ check 1 part1 "examples/day01.txt" "186276",
                testCase "solution" $ check 1 part1 "inputs/day01.txt" "206750750"
              ],
            testGroup
              "part2"
              [ testCase "example" $ check 1 part2 "examples/day01.txt" "193050",
                testCase "solution" $ check 1 part2 "inputs/day01.txt" "25145320"
              ]
          ],
        testGroup
          "day02"
          [ testGroup
              "part1"
              [ testCase "example 1" $ check 2 part1 "examples/day02-part1-1.txt" "16",
                testCase "example 2" $ check 2 part1 "examples/day02-part1-2.txt" "11",
                testCase "example 3" $ check 2 part1 "examples/day02-part1-3.txt" "30",
                testCase "example 4" $ check 2 part1 "examples/day02-part1-4.txt" "35",
                testCase "solution" $ check 2 part1 "inputs/day02.txt" "3600"
              ],
            testGroup
              "part2"
              [ testCase "example 1" $ check 2 part2 "examples/day02-part2-1.txt" "32",
                testCase "example 2" $ check 2 part2 "examples/day02-part2-2.txt" "33",
                testCase "example 3" $ check 2 part2 "examples/day02-part2-3.txt" "55",
                testCase "example 4" $ check 2 part2 "examples/day02-part2-4.txt" "103",
                testCase "solution" $ check 2 part2 "inputs/day02.txt" "5911"
              ]
          ],
        testGroup
          "day03"
          [ testGroup
              "part1"
              [ testCase "example 1" $ check 3 part1 "examples/day03-part1-1.txt" "5",
                testCase "example 2" $ check 3 part1 "examples/day03-part1-2.txt" "30",
                testCase "solution" $ check 3 part1 "inputs/day03.txt" "418"
              ],
            testGroup
              "part2"
              [ testCase "example 1" $ check 3 part2 "examples/day03-part2-1.txt" "6",
                testCase "example 2" $ check 3 part2 "examples/day03-part2-2.txt" "6",
                testCase "example 3" $ check 3 part2 "examples/day03-part2-3.txt" "5",
                testCase "example 4" $ check 3 part2 "examples/day03-part2-4.txt" "196",
                testCase "solution" $ check 3 part2 "inputs/day03.txt" "2544"
              ]
          ],
        testGroup
          "day04"
          [ testGroup
              "part1"
              [ testCase "example" $ check 4 part1 "examples/day04-part1.txt" "16",
                testCase "solution" $ check 4 part1 "inputs/day04.txt" "7897"
              ],
            testGroup
              "part2"
              [ testCase "example" $ check 4 part2 "examples/day04-part2.txt" "16",
                testCase "solution" $ check 4 part2 "inputs/day04.txt" "1589"
              ]
          ],
        testGroup
          "day05"
          [ testGroup
              "part1"
              [ testCase "example" $ check 5 part1 "examples/day05.txt" "4268",
                testCase "solution" $ check 5 part1 "inputs/day05.txt" "25445"
              ],
            testGroup
              "part2"
              [ testCase "example" $ check 5 part2 "examples/day05.txt" "35332647",
                testCase "solution" $ check 5 part2 "inputs/day05.txt" "38265882"
              ]
          ],
        testGroup
          "day08"
          [ testGroup
              "part1"
              [ testCase "example" $ check 8 part1 "examples/day08.txt" "dceacbed",
                testCase "solution" $ check 8 part1 "inputs/day08.txt" "jgbgqwfjgqnkfwbg"
              ],
            testGroup
              "part2"
              [ testCase "example" $ check 8 part2 "examples/day08.txt" "edebcaac",
                testCase "solution" $ check 8 part2 "inputs/day08.txt" "kfjqgbwnkffwqgbw"
              ]
          ]
      ]

check :: Int -> (Solution -> Text -> Text) -> FilePath -> Text -> Assertion
check day part file want = do
  input <- T.readFile file
  part (days ! day) input @?= want
