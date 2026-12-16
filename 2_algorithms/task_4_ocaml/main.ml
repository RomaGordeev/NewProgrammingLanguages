let graph = [| [(1,4);(2,1)]; [(3,1)]; [(1,2);(3,5)]; [(4,3)]; []; [] |]
let dijkstra g start =
  let n = Array.length g in
  let dist = Array.make n max_int and visited = Array.make n false in
  dist.(start) <- 0;
  for _step = 1 to n do
    let u = ref (-1) in
    for v = 0 to n-1 do
      if not visited.(v) && dist.(v) <> max_int && (!u = -1 || dist.(v) < dist.(!u)) then u := v
    done;
    if !u <> -1 then begin
      visited.(!u) <- true;
      List.iter (fun (v,w) ->
        if w < 0 then invalid_arg "negative weight";
        if dist.(!u) <= max_int - w && dist.(!u) + w < dist.(v) then dist.(v) <- dist.(!u) + w
      ) g.(!u)
    end
  done;
  dist
let () =
  let result = dijkstra graph 0 in
  Array.iteri (fun i d -> if d = max_int then Printf.printf "%d: unreachable\n" i else Printf.printf "%d: %d\n" i d) result;
  assert (result = [|0;3;1;4;7;max_int|])
