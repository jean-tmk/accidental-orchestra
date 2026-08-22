module Harmony (scale, harmonize, nearest, inversion) where

scale :: [Int]
scale = [60, 62, 64, 67, 69, 72, 74, 76]

nearest :: Int -> Int
nearest midi = snd $ minimum [(abs (midi - note), note) | note <- scale]

harmonize :: Int -> [Int]
harmonize root = map nearest [root, root + 4, root + 7, root + 12]

inversion :: Int -> [Int] -> [Int]
inversion count chord = iterate turn chord !! (count `mod` length chord)
  where
    turn [] = []
    turn (x:xs) = xs ++ [x + 12]
