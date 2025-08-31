
{-------------- Pipe 管道判断 --------------}

-- BMI 练习

bmi :: (RealFloat a) => a -> a -> String
bmi weight height
    | weight/height^2 < 18.5 = "Underweight" -- 较瘦
    | weight/height^2 < 24.0 = "Normal" -- 正常
    | weight/height^2 < 28.0 = "Slightly overweight" -- 较胖
    | weight/height^2 < 30.0 = "Obesity" -- 肥胖 
    | weight/height^2 < 40.0 = "Severe obesity" -- 重度肥胖
    | otherwise              = "Extremely severe obesity" -- 极重度肥胖


-- 重写 min 练习

min' :: (Ord a) => a -> a -> a
min' a b
    | a < b     = a
    | otherwise = b


-- 重写 compare 练习

mycompare :: (Ord a) => a -> a -> Ordering
a `mycompare` b
    | a < b     = LT
    | a > b     = GT
    | otherwise = EQ