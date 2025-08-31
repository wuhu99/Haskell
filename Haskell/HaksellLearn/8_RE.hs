
{--------------- Recursion µÝ¹é ---------------}

-- ì³²¨ÄÇÆõÊýÁÐÁ·Ï°

fi :: Integer -> Integer
fi 0 = 0;
fi 1 = 1;
fi n = fi(n-1)+fi(n-2)


-- ÇóÁÐ±í×îÐ¡ÖµÁ·Ï°

getmin :: (Ord a) => [a] -> a
getmin [] = error "Empty List"
getmin [x] = x;
getmin (x:s)
    | x < maxtail = x
    | otherwise   = maxtail
    where maxtail = getmin s


-- ÖØÐ´ replicate º¯ÊýÁ·Ï°

replicate' :: (Integral a) => a -> b -> [b]
replicate' n x
    | n == 0    = []
    | otherwise = x : replicate' (n-1) x


-- ÖØÐ´ take º¯ÊýÁ·Ï°

take' :: (Integral a) => a -> [b] -> [b]
take' n _
    | n <= 0  = []
take' _ []    = []
take' n (x:s) = x : take' (n-1) s


-- ÖØÐ´ reverse º¯ÊýÁ·Ï°

reverse' :: [a] -> [a]
reverse' [] = [];
reverse' (x:s) = reverse s ++ [x]


-- ÖØÐ´ zip º¯ÊýÁ·Ï°

zip' :: [a] -> [b] -> [(a,b)]
zip' _ [] = []
zip' [] _ = []
zip' (x:xs) (y:ys) = (x,y) : zip' xs ys 


-- ÖØÐ´ elem º¯ÊýÁ·Ï°

elem' :: (Eq a) => a -> [a] -> Bool
elem' _ [] = False
elem' a (x:s)
    | a == x    = True
    | otherwise = elem' a s


-- ¿ìËÙÅÅÐòÁ·Ï°

sort :: (Ord a) => [a] -> [a]
sort [] = []
sort [x] = [x]
sort (x:s) =
    let lt = sort [a | a <- s, a < x]
        eq = x : [a | a <- s, a == x]
        gt = sort [a | a <- s, a > x]
    in lt ++ eq ++ gt 


-- ÖØÐ´ map º¯ÊýÁ·Ï°

map' :: (a -> b) -> [a] -> [b]
map' _ [] = []
map' f (x:s) = f x : map' f s


-- ÖØÐ´ filter º¯ÊýÁ·Ï°

filter' :: (a -> Bool) -> [a] -> [a]
filter' _ [] = []
filter' p (x:s)
    | p x       = x : filter p s
    | otherwise = filter p s


-- ÑéÖ¤ ±ù±¢²ÂÏë Á·Ï°

callatz :: (Integral a) => a -> [a]
callatz 1 = [1]
callatz n
    | odd n     = n : callatz (n*3+1)
    | otherwise = n : callatz (div n 2)