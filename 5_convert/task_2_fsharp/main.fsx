open System
open System.IO
open System.Text
open System.Text.Json
open System.Collections.Generic

let parseLine (line: string) =
    let fields = ResizeArray<string>()
    let buffer = StringBuilder()
    // 0: start, 1: plain, 2: quoted, 3: closing quote
    let mutable state = 0
    let finish () =
        fields.Add(buffer.ToString())
        buffer.Clear() |> ignore
        state <- 0
    for c in line do
        match state, c with
        | 2, '"' -> state <- 3
        | 2, ch -> buffer.Append(ch) |> ignore
        | 3, '"' -> buffer.Append('"') |> ignore; state <- 2
        | _, ',' -> finish ()
        | 0, '"' -> state <- 2
        | 3, _ | _, '"' -> failwith "Malformed CSV field"
        | _, ch -> buffer.Append(ch) |> ignore; state <- 1
    if state = 2 then failwith "Unclosed quote (multiline fields unsupported)"
    finish ()
    fields.ToArray()

let args = fsi.CommandLineArgs |> Array.skip 1
let src = if args.Length > 0 then args.[0] else "input.csv"
let dst = if args.Length > 1 then args.[1] else "output.json"
let rows = File.ReadAllLines(src) |> Array.map parseLine
if rows.Length = 0 then failwith "Empty CSV"
let headers = rows.[0]
if (headers |> Array.exists String.IsNullOrWhiteSpace) || (headers |> Array.distinct |> Array.length) <> headers.Length then
    failwith "Invalid headers"
let result =
    rows |> Array.skip 1 |> Array.map (fun row ->
        if row.Length <> headers.Length then failwith "Wrong column count"
        let obj = Dictionary<string,string>()
        Array.iter2 (fun key value -> obj.Add(key,value)) headers row
        obj)
let options = JsonSerializerOptions(WriteIndented = true)
File.WriteAllText(dst, JsonSerializer.Serialize(result,options))
printfn "Converted %d records to %s" result.Length dst
