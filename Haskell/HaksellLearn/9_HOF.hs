
{----- Higher order functions 高阶函数 -----}

-- 部分应用的函数练习

product' :: (Num a) => a -> a -> a -> a
product' x y z = x*y*z

with2 :: (Num a) => a -> a -> a
with2 = product' 2

with23 :: (Num a) => a -> a
with23 = product' 2 3


-- 除法部分应用练习

divbyten :: (Fractional a) => a -> a
divbyten = (/10) -- 可简写


-- 大写字母判断

isupper :: Char -> Bool
isupper = (`elem` ['A'..'Z']) -- 可简写


-- 双倍操作

apllytwice :: (a -> a) -> a -> a
apllytwice f x = f (f x)


-- 重写 zipWith 函数练习

zipWith' :: (a -> b -> c) -> [a] -> [b] -> [c]
zipWith' _ [] _ = []
zipWith' _ _ [] = []
zipWith' f (x:xs) (y:ys) = f x y : zipWith' f xs ys


-- 重写 flip 函数练习

flip' :: (a -> b -> c) -> (b -> a -> c)
flip' g x y = g y x