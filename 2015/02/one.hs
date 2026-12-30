cuboid :: (Int,Int,Int) -> Int
cuboid (w, h, l) = 2*w*h + 2*h*l + 2*w*l + minimum [w*h,h*l,w*l]

foldBreak :: String -> [String]
foldBreak x
  | x == "" = []
  | otherwise =
  let tup = break(=='x') x
      first = fst tup
      remainder = foldBreak $ drop 1 $ snd tup
  in first:remainder

tuplify :: [a] -> (a, a, a)
tuplify [x, y, z] = (x, y, z)

main = do
  input <- readFile "input.txt"
  let fileLines = lines input
      linesToList = map foldBreak fileLines
      intList = map (map read) linesToList :: [[Int]]
      intTuples = map tuplify intList
      listAreas = map cuboid intTuples
      result = show $ sum listAreas
  putStrLn result
