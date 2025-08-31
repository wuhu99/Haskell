
-- LC2560 ´ò¼Ò½ÙÉá IV

len :: (Integral a,Ord a) => [a] -> a
len [] = 0
len (x:xs) = 1 + (len xs)

dp :: (Integral a,Ord a) => a -> [a] -> a -> a -> Int -> a
dp mx x k t tt
    | t < 0        = 0
    | x !! tt > mx = dp mx x k (t - 1) (tt - 1)
    | otherwise    = (max (((dp mx x k) (t - 1)) (tt - 1))) ((((dp mx x k) (t - 2)) (tt - 2)) + 1)

check :: (Integral a,Ord a) => a -> [a] -> a -> Bool
check mx x k = ((dp mx x k (len x - 1)) (length x - 1) >= k)

bs :: (Integral a,Ord a) => (a -> [a] -> a -> Bool) -> [a] -> a -> a -> a -> a
bs check x k low high
    | low + 1 >= high = high
    | otherwise =
        let mid = low + (high - low) `div` 2
        in if check mid x k
           then bs check x k low mid
           else bs check x k mid high

robber :: (Integral a,Ord a) => [a] -> a -> a
robber x k = bs check x k 0 (maximum x + 1)