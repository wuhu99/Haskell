
-- LC213 ´ò¼Ò½ÙÉá II

len :: (Integral a,Ord a) => [a] -> a
len [] = 0
len (x:xs) = 1 + (len xs)

dp :: (Integral a,Ord a) => [a] -> a -> Int -> a 
dp x 0 _ = x !! 0
dp x 1 _ = (max (x !! 0)) (x !! 1)
dp x y z = (max (((dp x) (y - 1)) (z - 1))) ((((dp x) (y - 2)) (z - 2)) + (x !! z))

inrob :: (Integral a,Ord a) => [a] -> a
inrob x = ((dp x) (len x - 1)) ((length x - 1))

robber :: (Integral a,Ord a) => [a] -> a
robber x = (max (inrob ((take (length x - 1)) x))) (inrob (drop 1 x))