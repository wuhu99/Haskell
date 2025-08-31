
{--------------------------- Fold 折叠 ---------------------------}

-- 重写 elem 函数练习

elem' :: (Eq a) => a -> [a] -> Bool
elem' y = foldl (\i x -> (x == y) || i) False
