
-- List 练习

getUppercase str=[a | a <- str,a `elem` ['A'..'Z']]

len' xs=sum [1 | a <- xs]

pingPong xs=[if a > 10 then "Ping" else "Pong" | a <- xs,odd a]


-- Turple 练习

gettriangle x=[(a,b,c) | a <- [1..x],b <- [a+1..x],c <- [b+1..x],a^2+b^2==c^2]