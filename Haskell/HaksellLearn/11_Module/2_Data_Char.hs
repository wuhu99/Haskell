
{------------------ Data.Char ------------------}

-- 必须先写下面这一行
import Data.Char

{-
generalCategory
    generalCategory 判断字符类型
    generalCategory 'a'
        -> LowercaseLetter
    具体见 :i GeneralCategory


ord
    ord 字母转数字 (ASCII码)
    ord 'd'
        -> 100

chr
    chr 数字 (ASCII码) 转字母
    chr 100
        -> 'd'
-}


-- 凯撒密码练习

encode :: Int -> String -> String
encode shift str = 
    let ords = map ord str
        shifted = map (+ shift) ords
    in map chr shifted

decode :: Int -> String -> String
decode shift = encode (negate shift)