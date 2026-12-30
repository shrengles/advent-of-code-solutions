import Data.List

charToVec :: Char -> (Int, Int)
charToVec '>' = (1, 0)
charToVec '<' = (-1, 0)
charToVec '^' = (0, 1)
charToVec 'v' = (0, -1)
charToVec x = (0, 0)

evenStrToVec :: String -> [(Int, Int)]
evenStrToVec xs = [charToVec x | (x, y) <- (zip xs [1..]), y `mod` 2 == 0]

oddStrToVec :: String -> [(Int, Int)]
oddStrToVec xs = [charToVec x | (x, y) <- (zip xs [1..]), y `mod` 2 == 1]

addTuple :: (Int, Int) -> (Int, Int) -> (Int, Int)
addTuple (x, y) (w, z) = (x + w, y + z)

allVisits :: [(Int, Int)] -> [(Int, Int)]
allVisits xs = scanl addTuple (0, 0) xs

main = do
    input <- readFile "input.txt"
    let santa = allVisits $ oddStrToVec input
        robotSanta = allVisits $ evenStrToVec input
        result = length $ nub $ (santa ++ robotSanta)
    putStrLn (show result)
