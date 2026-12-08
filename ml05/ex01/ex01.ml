module Hashing = struct
    type t = string
    let equal t1 t2 = (t1 = t2)
    let hash str =
        let rec aux acc i =
        if i < String.length str then
            aux ((acc * 33) + int_of_char (str.[i])) (i + 1)
        else
            acc
        in aux 5381 0
end

module StringHashtbl = Hashtbl.Make(Hashing)

let () =
    let ht = StringHashtbl.create 5 in
    let values = [ "Hello"; "world"; "42"; "Ocaml"; "H" ] in
    let pairs = List.map (fun s -> (s, String.length s)) values in
    List.iter (fun (k,v) -> StringHashtbl.add ht k v) pairs;
    StringHashtbl.iter (fun k v -> Printf.printf "k = \"%s\", v = %d\n" k v) ht
