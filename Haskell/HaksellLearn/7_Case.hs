
{--------------- Case 匹配 ---------------}

-- 输出前 3 个元素_

sayplus :: (Show a) => [a] -> String
sayplus s = case s of [] -> "Empty List"
                      [x] -> "One element: " ++ show x
                      [x,y] -> "Two elements: " ++ show x ++ " and " ++ show y
                      [x,y,z] -> "Three elements: " ++ show x ++ ", " ++ show y ++ " and " ++ show z
                      (x:y:z:_) -> "First three elements: " ++ show x ++ ", " ++ show y ++ " and " ++ show z