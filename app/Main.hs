module Main where

import Control.Monad
import System.IO

import qualified Day01;

main :: IO ()
main = do
  handle <- openFile "puzzle-inputs/day-01" ReadMode
  contents <- hGetContents handle
  putStrLn $ Day01.solve contents
  hClose handle
