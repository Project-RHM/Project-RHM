(* Independent checks for ip_networks.rhm. Nothing here uses the grammar's
   formulas. The numbers are read back from the printed question, the sentence
   is written again from them and must be the very one printed, and the answer
   is found again with real addresses of 32 bits:

   - a mask is put together bit by bit, and an address lies in a network when
     the two agree wherever the mask has a 1;
   - the addresses of a network are walked through one by one, to count them,
     to find its two ends, or to see which are in none of three others;
   - a prefix is found by trying them all, from the longest down;
   - every route of a table is held against the address.

   Every network printed has to start where a network of its size can. Each
   mistake is found again by doing what its description says. The mistakes
   listed are those due and no other, each far enough from the answer for
   WeBWorK and no two of one value. *)

let failures = ref 0

let fail message =
  incr failures;
  if !failures <= 40 then prerr_endline ("FAIL: " ^ message)

let load_file filename =
  match Rhema_load.parse_file filename with
  | Ok spec -> spec
  | Error errors ->
      List.iter (fun error -> fail (Rhema_load.string_of_failure error)) errors;
      exit 1

let with_initial spec name value =
  match Rhema_check.with_initial spec name value with Ok s -> s | Error m -> fail m; spec

let range first last = List.init (last - first + 1) (fun n -> first + n)
let close a b = abs_float (a -. b) <= 1e-7 *. Float.max 1.0 (abs_float a)
let within what low high n = if n < low || n > high then failwith (Printf.sprintf "%s out of range: %d" what n)

(* ---- Reading the question ------------------------------------------------------ *)

(* Every whole number printed, in the order of the sentence. A minus sign or
   a point is not part of one. *)
let numbers text =
  let found = ref [] and current = ref "" in
  let close_one () = if !current <> "" then found := int_of_string !current :: !found; current := "" in
  String.iter (fun c -> if c >= '0' && c <= '9' then current := !current ^ String.make 1 c else close_one ()) text;
  close_one ();
  List.rev !found

let has part text =
  let n = String.length part in
  let rec from i = i + n <= String.length text && (String.sub text i n = part || from (i + 1)) in
  from 0

let say = Printf.sprintf
let fl = float_of_int
let strange kind = failwith ("the numbers of a " ^ kind ^ " question are not as expected")

(* ---- Addresses ----------------------------------------------------------------- *)

let address a b c d = (a lsl 24) lor (b lsl 16) lor (c lsl 8) lor d

(* The four numbers of an address, the first one being number 1. *)
let number_of n x = (x lsr (8 * (4 - n))) land 255

let masks = Array.init 33 (fun prefix -> List.fold_left (fun m bit -> if bit < prefix then m lor (1 lsl (31 - bit)) else m) 0 (range 0 31))
let mask prefix = masks.(prefix)
let inside (start, prefix) x = x land mask prefix = start land mask prefix

(* A network as it is printed has nothing but zeros after its prefix. *)
let proper (start, prefix) =
  if start land lnot (mask prefix) <> 0 then failwith (say "no network of /%d starts there" prefix);
  (start, prefix)

(* The ends of a network, walking from one address of it. *)
let rec first_of net x = if inside net (x - 1) then first_of net (x - 1) else x
let rec last_of net x = if inside net (x + 1) then last_of net (x + 1) else x

(* How many addresses a network has, counted one by one from its start. *)
let count_all (start, prefix) =
  let rec go x n = if inside (start, prefix) x then go (x + 1) (n + 1) else n in
  go start 0

let sizes = Array.init 33 (fun prefix -> if prefix < 12 then 0 else count_all (address 10 0 0 0, prefix))
let size prefix = if prefix < 12 then failwith "a network that is too large" else sizes.(prefix)

(* The longest prefix whose networks do. *)
let longest does =
  let rec go prefix = if does prefix then prefix else go (prefix - 1) in
  go 32

let some n = Some (fl n)

let expected kind p =
  match (kind, numbers p) with
  | "computers", [ 10; b; 0; 0; prefix ] ->
      within "prefix" 20 29 prefix;
      let all = count_all (proper (address 10 b 0 0, prefix)) in
      ( say "The first and the last address of a network cannot be given to a computer. How many computers can have an address in the network [`10.%d.0.0/%d`]?" b prefix,
        fl (all - 2),
        [ ("kept_counted", some all); ("prefix_for_rest", some ((1 lsl prefix) - 2)) ] )
  | ("third_of_mask" | "fourth_of_mask"), [ 1; 0; 10; b; 0; 0; prefix ] ->
      let which = if kind = "third_of_mask" then 3 else 4 in
      within "prefix" ((8 * which) - 6) ((8 * which) - 1) prefix;
      ignore (proper (address 10 b 0 0, prefix));
      let found = number_of which (mask prefix) in
      if found = b then failwith "the answer is a number printed";
      ( say
          "The mask of a network is an address with a [`1`] for every bit of the prefix and a [`0`] for every other bit. The mask of the network [`10.%d.0.0/%d`] is written as four numbers with dots between them. What is the %s number?"
          b prefix
          (if which = 3 then "third" else "fourth"),
        fl found,
        [ ("mask_reversed", some (number_of which (lnot (mask prefix) land 0xffffffff)));
          (* from the start of one network to that of the next, in that number *)
          ("block_size_given", some (List.length (List.filter (fun n -> n land found = 0) (range 0 255)))) ] )
  | "networks_in_network", [ small; 10; b; 0; 0; large ] ->
      within "prefix" 16 24 large;
      within "prefix" (large + 3) (large + 8) small;
      let whole = proper (address 10 b 0 0, large) in
      let rec starts x n = if inside whole x then starts (x + size small) (n + 1) else n in
      ( say "Into how many networks with the prefix [`/%d`] can the network [`10.%d.0.0/%d`] be cut?" small b large,
        fl (starts (fst whole) 0),
        [ ("difference_given", some (small - large)); ("doubled", some (2 * (small - large))) ] )
  | ("first_address" | "last_address"), [ 10; b; c; d; prefix ] ->
      let which = if has "What is the third number" p then 3 else 4 in
      within "prefix" ((8 * which) - 6) ((8 * which) - 3) prefix;
      let own = address 10 b c d in
      let net = (own, prefix) in
      let first = first_of net own and last = last_of net own in
      let at = number_of which in
      let asked = if kind = "first_address" then "first" else "last" in
      if at first = 0 || at last = 255 || at own = at first || at own = at last then failwith "an end that is not asked for";
      ( say "A computer has the address [`10.%d.%d.%d/%d`]. What is the %s number of the %s address of its network?" b c d prefix (if which = 3 then "third" else "fourth") asked,
        fl (at (if asked = "first" then first else last)),
        if asked = "first" then [ ("starts_at_zero", Some 0.0); ("place_given", some (at (own - first))); ("other_end", some (at last)) ]
        else [ ("ends_at_255", Some 255.0); ("next_network", some (at (last + 1))); ("other_end", some (at first)) ] )
  | "prefix_for_computers", [ many ] ->
      within "computers" 7 2046 many;
      let found = longest (fun prefix -> size prefix - 2 >= many) in
      if found = many then failwith "the answer is the number printed";
      ( say
          "The first and the last address of a network cannot be given to a computer. A network is to have room for [`%d`] computers and to be no larger than it must. What is the number [`n`] in its prefix [`/n`]?"
          many,
        fl found,
        [ ("rest_given", some (32 - found)); ("one_bit_short", some (found + 1)) ] )
  | "prefix_after_cut", [ 10; b; 0; 0; large; many ] ->
      within "prefix" 16 24 large;
      within "networks" 3 32 many;
      let whole = proper (address 10 b 0 0, large) in
      let all = count_all whole in
      let pieces prefix = all / size prefix in
      let rec shortest prefix = if pieces prefix >= many then prefix else shortest (prefix + 1) in
      let found = shortest large in
      if found = many then failwith "the answer is the number printed";
      ( say "The network [`10.%d.0.0/%d`] is to be cut into at least [`%d`] networks of one size, each as large as it can be. What is the number [`n`] in their prefix [`/n`]?" b large many,
        fl found,
        [ ("one_bit_short", some (found - 1)); ("bits_taken_off", some (large - (found - large))) ] )
  | "addresses_left", [ 10; b; 0; 0; large; p; q; r ] ->
      within "prefix" 20 24 large;
      List.iter2 (fun a b -> within "step" 1 2 (b - a)) [ large; p; q ] [ p; q; r ];
      let start, _ = proper (address 10 b 0 0, large) in
      let one = proper (start, p) in
      let two = proper (start + size p, q) in
      let three = proper (start + size p + size q, r) in
      let outside nets = List.length (List.filter (fun x -> not (List.exists (fun net -> inside net x) nets)) (range start (start + size large - 1))) in
      ( say
          "Out of the network [`10.%d.0.0/%d`] three networks are cut that do not overlap, with the prefixes [`/%d`], [`/%d`] and [`/%d`]. How many addresses of the large network are in none of the three?"
          b large p q r,
        fl (outside [ one; two; three ]),
        [ ("last_forgotten", some (outside [ one; two ])) ] )
  | "number_of_network", [ 10; b; c; 0; large; small; 0; 10; b'; c'; d ] when b = b' ->
      within "prefix" 20 23 large;
      within "prefix" 25 28 small;
      let whole = proper (address 10 b c 0, large) in
      let own = address 10 b c' d in
      if not (inside whole own) then failwith "the address is not in the network";
      let rec search start n = if inside (start, small) own then n else search (start + size small) (n + 1) in
      if c = c' then failwith "the address is among the first 256";
      ( say
          "The network [`10.%d.%d.0/%d`] is cut into networks with the prefix [`/%d`], which are numbered from [`0`] in the order of their addresses. What is the number of the one that holds the address [`10.%d.%d.%d`]?"
          b c large small b c' d,
        fl (search (fst whole) 0),
        [ ("third_number_forgotten", some (search (address 10 b c' 0) 0)); ("counted_from_one", some (search (fst whole) 1)) ] )
  | "route", [ 10; b1; c1; 0; p1; 1; 10; b2; c2; 0; p2; 2; 10; b3; c3; 0; p3; 3; 10; b; c; d ] when b1 = b && b2 = b && b3 = b ->
      let own = address 10 b c d in
      let table = List.mapi (fun i (c, prefix) -> (i + 1, proper (address 10 b c 0, prefix))) [ (c1, p1); (c2, p2); (c3, p3) ] in
      (match List.sort compare [ p1; p2; p3 ] with
       | [ 16; middle; long ] -> within "prefix" 17 21 middle; within "prefix" 22 24 long
       | _ -> failwith "a table that is not expected");
      let fitting = List.filter (fun (_, net) -> inside net own) table in
      let by order = match List.sort order fitting with (link, _) :: _ -> link | [] -> failwith "no route fits" in
      let found = by (fun (_, (_, p)) (_, (_, q)) -> compare q p) and widest = by (fun (_, (_, p)) (_, (_, q)) -> compare p q) in
      let first = fst (List.hd fitting) in
      ( say
          "A router sends a packet by the route that fits its address with the longest prefix. Its table has three routes: [`10.%d.%d.0/%d`] to link [`1`], [`10.%d.%d.0/%d`] to link [`2`] and [`10.%d.%d.0/%d`] to link [`3`]. To which link does a packet for [`10.%d.%d.%d`] go?"
          b c1 p1 b c2 p2 b c3 p3 b c d,
        fl found,
        [ ("widest_taken", some widest); ("first_that_fits", if first = found || first = widest then None else some first) ] )
  | _ -> strange kind

let declared =
  [ ("kept_counted", "counts the two addresses that no computer can have");
    ("prefix_for_rest", "uses the length of the prefix, not the number of the bits after it");
    ("mask_reversed", "gives the bits after the prefix, not those of the prefix");
    ("block_size_given", "gives the size of the block of addresses");
    ("difference_given", "gives the difference of the two prefixes");
    ("doubled", "multiplies the difference by 2, where 2 is to be raised to it");
    ("starts_at_zero", "takes every network to start at 0");
    ("ends_at_255", "takes every network to end at 255");
    ("next_network", "gives the start of the next network");
    ("place_given", "gives the place of the address within the network");
    ("other_end", "gives the first address for the last one, or the last for the first");
    ("rest_given", "gives the number of the bits after the prefix");
    ("one_bit_short", "takes one bit too few");
    ("bits_taken_off", "takes the bits off the prefix, where they are to be added");
    ("last_forgotten", "leaves out the last of the three networks");
    ("third_number_forgotten", "looks at the last number of the address only");
    ("counted_from_one", "counts the networks from 1, not from 0");
    ("first_that_fits", "takes the first route in the table that fits");
    ("widest_taken", "takes the route with the shortest prefix that fits") ]

(* Each kind, its price and the mistakes that bear on it. *)
let kinds =
  [ ("computers", 1, [ "kept_counted"; "prefix_for_rest" ]);
    ("third_of_mask", 1, [ "mask_reversed"; "block_size_given" ]);
    ("fourth_of_mask", 1, [ "mask_reversed"; "block_size_given" ]);
    ("networks_in_network", 1, [ "difference_given"; "doubled" ]);
    ("first_address", 2, [ "starts_at_zero"; "place_given"; "other_end" ]);
    ("last_address", 2, [ "ends_at_255"; "next_network"; "other_end" ]);
    ("prefix_for_computers", 2, [ "rest_given"; "one_bit_short" ]);
    ("prefix_after_cut", 2, [ "one_bit_short"; "bits_taken_off" ]);
    ("addresses_left", 3, [ "last_forgotten" ]);
    ("number_of_network", 3, [ "third_number_forgotten"; "counted_from_one" ]);
    ("route", 3, [ "widest_taken"; "first_that_fits" ]) ]

(* ---- The questions generated -------------------------------------------------- *)

let number = function
  | Rhema_engine.Num n -> Rhema_number.to_float n
  | other -> failwith ("an answer of an unexpected type: " ^ Rhema_engine.describe_value other)

(* A mistake that the grammar says is not listed is not due. *)
let due slips = List.filter_map (fun (name, slip) -> match slip with Some s -> Some (name, s) | None -> None) slips

(* Far enough apart for WeBWorK: a whole answer is graded to 0.2% below 1000
   and any other to 1%. *)
let told_apart right slip =
  let gap = abs_float (slip -. right) and size = abs_float right in
  if close right (Float.round right) then size >= 1000.0 || gap > 0.002 *. size else gap > 0.01 *. size

let questions_at_each_budget = 6000
let met = Hashtbl.create 64

let show list = String.concat "; " (List.map (fun (n, v) -> Printf.sprintf "%s %g" n v) list)
let in_order list = List.sort compare (List.map fst list)

let examine cost (q : Rhema_engine.question) =
  let p = q.prompt in
  let kind = match Rhema_engine.attribute q.tree "kind" with Rhema_engine.Text t -> t | _ -> "?" in
  let wrong message = fail (Printf.sprintf "%s: %s, for %S" kind message p) in
  Hashtbl.replace met (kind, "") ();
  if Rhema_engine.consumption q.tree "cost" <> cost then wrong "the budget is not spent";
  match List.find_opt (fun (k, _, _) -> k = kind) kinds with
  | None -> wrong "an unknown kind"
  | Some (_, price, bearing) -> (
      if price <> cost then wrong (Printf.sprintf "asked at cost %d" cost);
      match (expected kind p, List.map number q.answers) with
      | exception Failure m -> wrong m
      | (sentence, right, slips), answers ->
          if sentence <> p then wrong (Printf.sprintf "the wording is not %S" sentence);
          (match answers with [ a ] when close a right -> () | _ -> wrong (Printf.sprintf "the answer is not %g" right));
          if abs_float right < 1e-6 then wrong "the answer is 0";
          if in_order slips <> List.sort compare bearing then wrong "the mistakes worked out are not those that bear on it";
          List.iter (fun (name, slip) -> if slip <> None && close (Option.get slip) right then wrong (name ^ " gives the right answer")) slips;
          let due = due slips in
          List.iter (fun (name, slip) -> if not (told_apart right slip) then wrong (name ^ " is too near the answer")) due;
          List.iteri (fun i (_, a) -> List.iteri (fun j (_, b) -> if i < j && close a b then wrong "two mistakes give one value") due) due;
          let listed =
            List.map
              (fun (m : Rhema_engine.mistaken) ->
                Hashtbl.replace met (kind, m.mistake) ();
                if List.assoc_opt m.mistake declared <> Some m.description then wrong (m.mistake ^ " is described in other words");
                match m.mistaken_answers with Some [ v ] -> (m.mistake, number v) | _ -> (m.mistake, nan))
              q.mistakes
          in
          let same = in_order listed = in_order due && List.for_all (fun (n, v) -> close v (List.assoc n due)) listed in
          if not same then wrong (Printf.sprintf "the mistakes listed are [%s], not [%s]" (show listed) (show due)))

let () =
  (* the workings of this file, on cases known beforehand *)
  let known what condition = if not condition then fail ("this file's own working: " ^ what) in
  known "a mask" (mask 20 = address 255 255 240 0);
  known "an address in a network" (inside (address 10 1 16 0, 20) (address 10 1 31 255) && not (inside (address 10 1 16 0, 20) (address 10 1 32 0)));
  known "the addresses of a small network" (size 29 = 8 && size 20 = 4096);
  known "the ends of a network" (first_of (address 10 0 0 77, 26) (address 10 0 0 77) = address 10 0 0 64 && last_of (address 10 0 0 77, 26) (address 10 0 0 77) = address 10 0 0 127);
  let base = load_file "ip_networks.rhm" in
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at_each_budget - 1 do
      Random.init (seed + (100000 * cost));
      match Rhema_engine.generate spec with
      | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "cost %d seed %d: %s" cost seed m)
      | q -> examine cost q
    done
  done;
  List.iter
    (fun (kind, _, bearing) -> List.iter (fun m -> if not (Hashtbl.mem met (kind, m)) then fail (Printf.sprintf "never met: %s %s" kind m)) ("" :: bearing))
    kinds;
  (* the budget the grammar sets itself is the middle price, and a budget that
     no form has gives no question *)
  for seed = 0 to 19 do
    Random.init seed;
    (match Rhema_engine.generate base with
     | exception Rhema_engine.Generation_error m -> fail ("the grammar's own budget: " ^ m)
     | q -> if Rhema_engine.consumption q.tree "cost" <> 2 then fail "the grammar's own budget is not 2");
    List.iter
      (fun cost ->
        match Rhema_engine.generate (with_initial base "cost" cost) with
        | exception Rhema_engine.Generation_error _ -> ()
        | q -> fail (Printf.sprintf "budget %d gave a question: %s" cost q.prompt))
      [ 0; 4; 5 ]
  done;
  if !failures = 0 then print_endline "Rhema IP-network tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d IP-network test(s) failed." !failures);
    exit 1
  end
