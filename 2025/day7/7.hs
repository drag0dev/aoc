module Main where

import qualified Data.Set as Set
import qualified Data.HashMap.Strict as HM

findOccurences :: Set.Set Int -> String -> Char -> Int -> Set.Set Int
findOccurences positions [] _ _ = positions
findOccurences positions (x:xs) symbol idx =
    findOccurences positions' xs symbol (idx+1)
    where
    isPresent = x == symbol
    positions' = if isPresent
        then Set.insert idx positions
        else positions

splitBeams :: Set.Set Int -> [Int] -> Int -> (Set.Set Int, Int)
splitBeams beams [] count = (beams, count)
splitBeams beams (x:xs) count =
    splitBeams beams''' xs (count + (if splitterHit then 1 else 0))
    where
    splitterHit = Set.member x beams
    (count', beams') = if splitterHit && not (Set.member (x-1) beams)
        then (count+1, Set.insert (x-1) beams)
        else (count, beams)

    (count'', beams'') = if splitterHit && not (Set.member (x+1) beams')
        then (count'+1, Set.insert (x+1) beams')
        else (count', beams')

    beams''' = if splitterHit
        then Set.delete x beams''
        else beams''

partOne :: Set.Set Int -> [String] -> Int -> Int
partOne _ [] count = count
partOne beams (splitters:xs) count =
    partOne beams' xs count'
    where
    splitters' = findOccurences (Set.fromList []) splitters '^' 0
    (beams', newCount) = splitBeams beams (Set.toList splitters') 0
    count' = count + newCount

splitBeamsTwo :: HM.HashMap Int Int -> [Int] -> HM.HashMap Int Int
splitBeamsTwo timelines [] = timelines
splitBeamsTwo timelines (x:xs) =
    splitBeamsTwo timelines''' xs
    where
    splitterHit = HM.member x timelines
    timelines' = if splitterHit
        then HM.insert (x-1) (HM.lookupDefault 0 (x-1) timelines + HM.lookupDefault 0 x timelines) timelines
        else timelines

    timelines'' = if splitterHit
        then HM.insert (x+1) (HM.lookupDefault 0 (x+1) timelines + HM.lookupDefault 0 x timelines) timelines'
        else timelines'

    timelines''' = if splitterHit
        then HM.delete x timelines''
        else timelines''

partTwo :: HM.HashMap Int Int -> [String] -> Int
partTwo timelines [] = sum (map snd (HM.toList timelines))
partTwo timelines (splitters:xs) =
    partTwo timelines' xs
    where
    splitters' = findOccurences (Set.fromList []) splitters '^' 0
    timelines' = splitBeamsTwo timelines (Set.toList splitters')

main :: IO ()
main = do
    input <- readFile "input"
    let (firstLine : splitters) = lines input
    let beams = findOccurences (Set.fromList []) firstLine 'S' 0
    let partOneRes = partOne beams splitters 0

    let timelines = HM.fromList (map (, 1) (Set.toList beams))
    let partTwoRes = partTwo timelines splitters
    putStrLn $ "Part one: " ++ show partOneRes
    putStrLn $ "Part two: " ++ show partTwoRes
