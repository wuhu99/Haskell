
{----- Higher order functions ¸ß½×º¯Êı -----}

-- ²¿·ÖÓ¦ÓÃµÄº¯ÊıÁ·Ï°

product' :: (Num a) => a -> a -> a -> a
product' x y z = x*y*z

with2 :: (Num a) => a -> a -> a
with2 = product' 2

with23 :: (Num a) => a -> a
with23 = product' 2 3


-- ³ı·¨²¿·ÖÓ¦ÓÃÁ·Ï°

divbyten :: (Fractional a) => a -> a
divbyten = (/10) -- ¿É¼òĞ´


-- ´óĞ´×ÖÄ¸ÅĞ¶Ï

isupper :: Char -> Bool
isupper = (`elem` ['A'..'Z']) -- ¿É¼òĞ´


-- Ë«±¶²Ù×÷

apllytwice :: (a -> a) -> a -> a
apllytwice f x = f (f x)


-- ÖØĞ´ zipWith º¯ÊıÁ·Ï°

zipWith' :: (a -> b -> c) -> [a] -> [b] -> [c]
zipWith' _ [] _ = []
zipWith' _ _ [] = []
zipWith' f (x:xs) (y:ys) = f x y : zipWith' f xs ys


-- ÖØĞ´ flip º¯ÊıÁ·Ï°

flip' :: (a -> b -> c) -> (b -> a -> c)
flip' g x y = g y x