module Solution (Solution (..), solution) where

import Data.Text (Text)
import Data.Text qualified as T

data Solution = Solution
  { part1 :: Text -> Text,
    part2 :: Text -> Text
  }

solution :: (Show a, Show b) => (Text -> a) -> (Text -> b) -> Solution
solution p1 p2 = Solution (T.show . p1) (T.show . p2)
