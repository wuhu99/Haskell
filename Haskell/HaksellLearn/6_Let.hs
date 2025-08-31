
{-------------- let in --------------}

-- 计算多个人的 BMI 练习优化版

bmiapp' :: (RealFloat a) => [(a,a)] -> [a]
bmiapp' x = [bmi | (w,h) <- x,let bmi = w/h^2]


-- 计算圆柱体表面积练习

cylinder :: (RealFloat a) => a -> a -> a
cylinder r h =
    let side = pi*r*h*2
        base = pi*r^2
    in side+base*2