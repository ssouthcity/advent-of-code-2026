module Day08 (solution) where

import Data.Char (isAlphaNum)
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Void (Void)
import Solution qualified as S
import Text.Megaparsec
import Text.Megaparsec.Char (newline, string)
import Text.Megaparsec.Char.Lexer qualified as Lexer

solution :: S.Solution
solution = S.Solution part1 part2

data Password = Password Text Int Int
  deriving (Show)

type Parser = Parsec Void Text

field :: Text -> Parser a -> Parser a
field l p = string l *> p <* newline

password :: Parser Password
password =
  Password
    <$> field "Seed: " (takeWhile1P Nothing isAlphaNum)
    <*> field "Password start: " Lexer.decimal
    <*> field "Password length: " Lexer.decimal

findPassword :: Int -> Password -> Text
findPassword i (Password xs s l)
  | Text.length xs >= s + l = Text.take l (Text.drop (s - 1) xs)
  | otherwise = findPassword (i + 1) (Password xs' s l)
  where
    copyPart = Text.take (i + 1) (Text.drop i xs)
    xs' = Text.append xs (Text.reverse copyPart)

fixPassword :: Password -> Password
fixPassword (Password xs s l) = Password xs (100000000000000 + s) l

stepFor :: Int -> Int
stepFor m = adjust (ceiling ((sqrt (1 + 8 * fromIntegral (m + 1)) - 1) / 2 :: Double))
  where
    triangular k = (k * (k + 1)) `div` 2
    adjust k
      | triangular (k - 1) > m = adjust (k - 1)
      | triangular k <= m = adjust (k + 1)
      | otherwise = k

charAt :: Text -> Int -> Char
charAt base = go
  where
    n = Text.length base
    go p
      | p < n = Text.index base p
      | otherwise =
          let m = p - n
              k = stepFor m
              j = m - (k * (k - 1)) `div` 2
           in go (2 * k - 2 - j)

findPasswordMem :: Password -> Text
findPasswordMem (Password xs s l) =
  Text.pack [charAt xs i | i <- [(s - 1) .. s + l - 2]]

mustParse :: Parser a -> Text -> a
mustParse p = either (error . errorBundlePretty) id . parse (p <* eof) "input"

part1 :: Text -> Text
part1 = findPassword 0 . mustParse password

part2 :: Text -> Text
part2 = findPasswordMem . fixPassword . mustParse password
