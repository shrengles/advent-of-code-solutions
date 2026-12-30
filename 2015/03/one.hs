import Data.List

charToVec :: Char -> (Int, Int)
charToVec '>' = (1, 0)
charToVec '<' = (-1, 0)
charToVec '^' = (0, 1)
charToVec 'v' = (0, -1)
charToVec x = (0, 0)

strToVecs :: String -> [(Int, Int)]
strToVecs xs = [charToVec x | x <- xs]

addTuple :: (Int, Int) -> (Int, Int) -> (Int, Int)
addTuple (x, y) (w, z) = (x + w, y + z)

uniqVisits :: [(Int, Int)] -> Int
uniqVisits xs = length $ nub $ scanl addTuple (0, 0) xs

main = do
    input <- readFile "input.txt"
    let result = uniqVisits $ strToVecs input
    putStrLn (show result)
