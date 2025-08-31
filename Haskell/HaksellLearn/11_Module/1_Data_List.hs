
{------------------ Data.List ------------------}

-- 必须先写下面这一行
import Data.List

{-
and & or & all & any
    and 返回列表是否全部为True
    and $ map (>1) [1,2,3,4]
        -> False
    or 返回列表是否含有True
    or $ map (==1) [1,2,3,4]
        -> True
    all 相当于 and $ map
    any 相当于 or $ map


find & elemIndices
    find 查询第一个符合条件x的值
    find (>3) [1,3,5,7,9]
        -> Just 5
    find (>3) [1,2,3,2,1]
        -> Nothing
    elemIndices 查询x的所有位置索引
    elemIndices 2 [1,2,3,2,1]
               -> [1,3]

isInfixOf & isPrefixOf & isSuffixOf
    isInfixOf 是否包含
    isInfixOf "rest" "interesting"
        -> True
    isPrefixOf 与 IsSuffixOf 查询是否在开头或结尾




splitAt & span & break & partition
    splitAt 将列表在x点分割为二元组
    splitAt 2 [1,2,3,4]
           -> ([1,2],[3,4])
    span 在第一个条件x不成立点分割
    span (/=3) [1,2,3,2,1]
            -> ([1,2],[3,2,1])
    break 在第一个条件x成立点分割
    break (==3) [1,2,3,2,1]
             -> ([1,2],[3,2,1])
    partition 将列表分割为条件x成立和不成立
    partition (<2) [1,2,3,2,1]
                -> ([1,1],[2,3,2])
      
                
sort
    sort 排序列表
    sort "cwm fjord bank glyphs vext quiz"
      -> "     abcdefghijklmnopqrstuvwxyz"


nub 
    nub 列表去重
    nub [1,1,2,2,3,3]
        -> [1,2,3]


group
    group 合并相邻且相等段
    map (\(x:s) -> (x,length s+1)) . group . sort $ "Hello world!"  统计字符出现次数
        -> [(' ',1),('!',1),('H',1),('d',1),('e',1),('l',3),('o',2),('r',1),('w',1)]


\\ & intersect & union
    \\ 求差集
    [1,2,3,4,5] \\ [1,3,5,7,9]
                -> [2,4]
    intersect 求交集
    intersect [1,2,3,4,5] [1,3,5,7,9]
           -> [1,3,5]
    union 求并集
    union [1,2,3,4,5] [1,3,5,7,9]
        -> [1,2,3,4,5,7,9]


insert
    insert 将一个元素插入到第一个比它大的元素前面
    insert 2 [1,3,5,3,1]
          -> [1,2,3,5,3,1]

intersperse
    intersperse 将一个元素放在每两个元素之间
    intersperse ',' "1234"
                 -> "1,2,3,4"


delete
    delete 删除列表中第一个出现的元素
    delete 2 . delete 2 $ [1,2,3,2,1]
                       -> [1,3,1]




iterate
    iterate 无限次重复函数操作
    take 10 $ iterate (*2) 2
        -> [2,4,8,16,32,64,128,256,512,1024]
-}