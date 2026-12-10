import std/[strutils, sequtils]
let lines = readFile("5_convert/task_1_nim/points.tsv").splitLines()
var points: seq[(float,float,string)] = @[]
for i,line in lines:
  if i==0 or line.len==0: continue
  let c=line.split('\t')
  if c.len>=3: points.add((parseFloat(c[0]),parseFloat(c[1]),c[2]))
let w=500.0; let h=400.0
let minX=points.mapIt(it[0]).min; let maxX=points.mapIt(it[0]).max
let minY=points.mapIt(it[1]).min; let maxY=points.mapIt(it[1]).max
var svg="<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"500\" height=\"400\">\n<rect width=\"100%\" height=\"100%\" fill=\"white\"/>\n"
for p in points:
  let x=40+(p[0]-minX)/(maxX-minX+0.001)*(w-80)
  let y=h-40-(p[1]-minY)/(maxY-minY+0.001)*(h-80)
  svg.add("<circle cx=\"" & $x & "\" cy=\"" & $y & "\" r=\"5\" fill=\"steelblue\"/><text x=\"" & $x & "\" y=\"" & $(y-8) & "\">" & p[2] & "</text>\n")
svg.add("</svg>")
writeFile("5_convert/task_1_nim/plot.svg",svg)
echo "График сохранён в plot.svg"
