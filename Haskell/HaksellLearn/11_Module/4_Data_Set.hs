
{------------------ Data.Set ------------------}

-- 必须先写下面这一行
import qualified Data.Set as S

{-
fromList
    fromList 列表 转 Set
    S.fromList "quick brown fox jumps over the lazy dog"
        -> fromList " abcdefghijklmnopqrstuvwxyz"

intersection & difference & union
    intersection 求交集
    S.intersection (S.fromList [1,2,3,4,5]) (S.fromList [3,4,5,6,7])
                   -> fromList [3,4,5]
    difference 求差集
    S.difference (S.fromList [1,2,3,4,5]) (S.fromList [3,4,5,6,7])
                 -> fromList [1,2]
    union 求并集
    S.union (S.fromList [1,2,3,4,5]) (S.fromList [3,4,5,6,7])
            -> fromList [1,2,3,4,5,6,7]

insert
    insert 插入一个数
    S.insert 6 $ S.fromList [1,2,3,4,5]
                -> fromList [1,2,3,4,5,6]

delete
    delete 删除一个数
    S.delete 5 $ S.fromList [1,2,3,4,5]
                -> fromList [1,2,3,4]


size
    size 求集合长度
    S.size $ S.fromList [1,2,3,4,5]
        -> 5

isSubsetOf
    isSubsetOf 是否包含
    S.isSubsetOf (S.fromList [1,2,3,4,5]) (S.fromList [3,4,5,6,7])
        -> False
-}