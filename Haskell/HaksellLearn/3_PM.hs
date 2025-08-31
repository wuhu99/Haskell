
{------- Pattern matching 模式匹配 -------}

-- 普通练习

day :: (Integral a) => a -> String
day 1 = "Monday"
day 2 = "Tuesday"
day 3 = "Wednesday"
day 4 = "Thursday"
day 5 = "Friday"
day 6 = "Saturday"
day 7 = "Sunday"
day a = "Error"


-- 递归练习

fac :: (Integral a) => a -> a
fac 1 = 1
fac a = a*fac(a-1)


-- 元组匹配练习

mi :: (Num a) => (a,a) -> (a,a) -> (a,a)
mi (x1,y1) (x2,y2) = (x1-x2,y1-y2) 


-- 三元组扩展

first :: (a,a,a) -> a
first (a,b,c) = a

second :: (a,a,a) -> a
second (a,b,c) = b

third :: (a,a,a) -> a
third (a,b,c) = c


-- 输出前 3 个元素_

say :: (Show a) => [a] -> String
say [] = "Empty List"
say [x] = "One element: " ++ show x
say [x,y] = "Two elements: " ++ show x ++ " and " ++ show y
say [x,y,z] = "Three elements: " ++ show x ++ ", " ++ show y ++ " and " ++ show z
say (x:y:z:_) = "First three elements: " ++ show x ++ ", " ++ show y ++ " and " ++ show z


-- 重写 head 函数

head' :: [a] -> a
head' [] = error "Empty List"
head' (x:_) = x


-- 重写 length 函数

len :: (Integral b) => [a] -> b
len [] = 0
len (_:x) = len x + 1