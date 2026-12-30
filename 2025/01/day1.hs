parseLine :: String -> Int
parseLine x
  | head x == 'L' = -(read (tail x)) 
  | head x == 'R' = read (tail x)
  | otherwise = 0

moveDial :: Int -> Int -> Int
moveDial x y = (x + y) `mod` 100

isZero :: Int -> Int
isZero 0 = 1
isZero x = 0

getDials :: [String] -> [Int]
getDials xs = scanl moveDial 50 (map parseLine xs)

getZeroDials :: [String] -> [Int]
getZeroDials xs = scanl moveDial 50 (map parseLine xs)

findZeroes :: [Int] -> Int
findZeroes xs = sum (map isZero xs)

findPass :: [String] -> Int
findPass xs = findZeroes (getDials xs)

main = do
  content <- readFile "input.txt"
  let fileLines = lines content
  putStrLn $ "Password: " ++ (show (findPass fileLines))
