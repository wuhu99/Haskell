
{-------------- where 关键字 --------------}

-- BMI 练习优化版

bmiplus :: (RealFloat a) => a -> a -> String
bmiplus weight height
    | x < 18.5  = "Underweight" -- 较瘦
    | x < 24.0  = "Normal" -- 正常
    | x < 28.0  = "Slightly overweight" -- 较胖
    | x < 30.0  = "Obesity" -- 肥胖 
    | x < 40.0  = "Severe obesity" -- 重度肥胖
    | otherwise = "Extremely severe obesity" -- 极重度肥胖
    where x = weight/height^2


-- 计算多个人的 BMI 练习

bmiapp :: (RealFloat a) => [(a,a)] -> [a]
bmiapp x = [bmi w h | (w,h) <- x]
    where bmi w h = w/h^2