
{------------------ Data.Map ------------------}

-- 必须先写下面这一行
import qualified Data.Map as M

{-
fromList & empty & singleton
    fromList 二元组列表 转 Map
    M.fromList [("c",1),("b",2),("a",3),("a",4)]
        -> fromList [("a",4),("b",2),("c",1)]
    empty 相当于 fromList []
    singleton 相当与 fromList [(a,b)]

toList
    fromList Map 转 二元组列表
    M.toList $ M.fromList [("a",4),("b",2),("c",1)]
        -> fromList [("a",4),("b",2),("c",1)]

insert
    insert 插入一个新的二元组
    M.insert "d" 0 $ M.fromList [("a",4),("b",2),("c",1)]
                    -> fromList [("a",4),("b",2),("c",1),("d",0)]



lookup
    lookup 查询x的对应值
    M.lookup "a" $ M.fromList [("a",1),("b",2),("c",3)]
        -> Just 1
    M.lookup "d" $ M.fromList [("a",1),("b",2),("c",3)]
        -> Nothing
-}