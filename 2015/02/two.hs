import Data.List

tuplify :: [a] -> (a, a, a)
tuplify [x, y, z] = (x, y, z)

cuboidRibbon :: (Int,Int,Int) -> Int
cuboidRibbon (w, h, l) =
  let ribbon = 2*(sum $ take 2 $ sort [w, h, l])
      bow = w*h*l
  in ribbon + bow

foldBreak :: String -> [String]
foldBreak x
  | x == "" = []
  | otherwise =
  let tup = break(=='x') x
      first = fst tup
      remainder = foldBreak $ drop 1 $ snd tup
  in first:remainder

main = do
  input <- readFile "input.txt"
  let fileLines = lines input
      linesToList = map foldBreak fileLines
      intList = map (map read) linesToList :: [[Int]]
      intTuples = map tuplify intList
      listAreas = map cuboidRibbon intTuples
      result = show $ sum listAreas
  putStrLn result
