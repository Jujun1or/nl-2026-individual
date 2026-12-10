open System
open System.IO
type Lot = { Item:string; Lot:string; Expiry:DateTime; mutable Qty:int }
let lines = File.ReadAllLines("3_io/task_4_fsharp/lots.csv") |> Array.skip 1
let lots = lines |> Array.map(fun l -> let p=l.Split(',') in {Item=p[0]; Lot=p[1]; Expiry=DateTime.Parse(p[2]); Qty=int p[3]})
let item = "tea"
let mutable needed = 9
let report = ResizeArray<string>()
for lot in lots |> Array.filter(fun x -> x.Item=item) |> Array.sortBy(fun x -> x.Expiry) do
    let take = min needed lot.Qty
    if take > 0 then
        lot.Qty <- lot.Qty - take
        needed <- needed - take
        report.Add(sprintf "%s,%s,%d,%d" lot.Item lot.Lot take lot.Qty)
let output = "item,lot,issued,remaining\n" + String.Join("\n", report)
File.WriteAllText("3_io/task_4_fsharp/writeoff.csv", output)
printfn "%s" output
if needed > 0 then printfn "Не хватает товара: %d" needed
