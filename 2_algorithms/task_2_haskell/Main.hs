module Main where

quickSort :: Ord a => [a] -> [a]
quickSort [] = []
quickSort (p:xs) = quickSort [x | x <- xs, x < p]
                   ++ (p : [x | x <- xs, x == p])
                   ++ quickSort [x | x <- xs, x > p]

main :: IO ()
main = do
  let values = [8,3,5,3,-2,9,0,8] :: [Int]
      result = quickSort values
  print values
  print result
  if result == [-2,0,3,3,5,8,8,9] && quickSort ([] :: [Int]) == []
    then putStrLn "OK" else error "sort failed"
