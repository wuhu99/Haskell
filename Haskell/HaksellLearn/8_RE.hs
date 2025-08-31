
{--------------- Recursion 递归 ---------------}

-- 斐波那契数列练习

fi :: Integer -> Integer
fi 0 = 0;
fi 1 = 1;
fi n = fi(n-1)+fi(n-2)


-- 求列表最小值练习

getmin :: (Ord a) => [a] -> a
getmin [] = error "Empty List"
getmin [x] = x;
getmin (x:s)
    | x < maxtail = x
    | otherwise   = maxtail
    where maxtail = getmin s


-- 重写 replicate 函数练习

replicate' :: (Integral a) => a -> b -> [b]
replicate' n x
    | n == 0    = []
    | otherwise = x : replicate' (n-1) x


-- 重写 take 函数练习

take' :: (Integral a) => a -> [b] -> [b]
take' n _
    | n <= 0  = []
take' _ []    = []
take' n (x:s) = x : take' (n-1) s


-- 重写 reverse 函数练习

reverse' :: [a] -> [a]
reverse' [] = [];
reverse' (x:s) = reverse s ++ [x]


-- 重写 zip 函数练习

zip' :: [a] -> [b] -> [(a,b)]
zip' _ [] = []
zip' [] _ = []
zip' (x:xs) (y:ys) = (x,y) : zip' xs ys 


-- 重写 elem 函数练习

elem' :: (Eq a) => a -> [a] -> Bool
elem' _ [] = False
elem' a (x:s)
    | a == x    = True
    | otherwise = elem' a s


-- 快速排序练习

sort :: (Ord a) => [a] -> [a]
sort [] = []
sort [x] = [x]
sort (x:s) =
    let lt = sort [a | a <- s, a < x]
        eq = x : [a | a <- s, a == x]
        gt = sort [a | a <- s, a > x]
    in lt ++ eq ++ gt 


-- 重写 map 函数练习

map' :: (a -> b) -> [a] -> [b]
map' _ [] = []
map' f (x:s) = f x : map' f s


-- 重写 filter 函数练习

filter' :: (a -> Bool) -> [a] -> [a]
filter' _ [] = []
filter' p (x:s)
    | p x       = x : filter p s
    | otherwise = filter p s


-- 验证 冰雹猜想 练习

callatz :: (Integral a) => a -> [a]
callatz 1 = [1]
callatz n
    | odd n     = n : callatz (n*3+1)
    | otherwise = n : callatz (div n 2)