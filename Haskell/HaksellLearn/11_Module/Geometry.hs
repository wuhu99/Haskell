
{------------------ 模块自定义 ------------------}

module Geometry ( 
    sphereVolume,
    sphereArea,
    cuboidVolume,
    cuboidArea
) where

sphereVolume :: Float -> Float
sphereVolume r = (4.0 / 3.0) * pi * (r^3)

sphereArea :: Float -> Float
sphereArea r = 4 * pi * (r^2)

cuboidVolume :: Float -> Float -> Float -> Float
cuboidVolume a b h = a * b * h

cuboidArea :: Float -> Float -> Float -> Float
cuboidArea a b h  = 2 * (a * b + a * h + b * h)