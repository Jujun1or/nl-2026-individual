import Data.List (intercalate)
escape s = concatMap esc s where esc '"' = "\\\""; esc '\\' = "\\\\"; esc c = [c]
isNumber s = not (null s) && all (`elem` "0123456789") s
main = do
  input <- readFile "5_convert/task_2_haskell/palette.gpl"
  let colors = [ (r,g,b,intercalate " " name) | line <- lines input, let ws=words line, length ws>=4, let [r,g,b]=take 3 ws, isNumber r && isNumber g && isNumber b, let name=drop 3 ws ]
      json = "[\n" ++ intercalate ",\n" ["  {\"name\": \""++escape n++"\", \"rgb\": ["++r++","++g++","++b++"]}" | (r,g,b,n)<-colors] ++ "\n]\n"
  writeFile "5_convert/task_2_haskell/palette.json" json
  putStrLn "Палитра записана в palette.json"
