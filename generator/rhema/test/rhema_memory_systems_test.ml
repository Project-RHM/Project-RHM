(* Independent checks for memory_systems.rhm. Nothing here uses the grammar's
   formulas. The numbers are read back from the printed question, the sentence
   is written again from them and must be the very one printed, and the answer
   is found again by running the memory that the question speaks of:

   - a cache is an array of blocks that is really read and filled; frames are
     kept with the time of their last use and the time of their loading, and
     the page to go is looked for among them;
   - an average time is the mean over 10,000 accesses, one by one;
   - bits are counted by doubling until every byte or block has its number;
   - an address is walked to through the blocks or the pages before it.

   Each mistake is found again by doing what its description says. The
   mistakes listed are those due and no other, each far enough from the answer
   for WeBWorK and no two of one value. *)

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
let total list = List.fold_left ( +. ) 0.0 list
let close a b = abs_float (a -. b) <= 1e-7 *. Float.max 1.0 (abs_float a)
let scan = Scanf.sscanf
let within what low high n = if n < low || n > high then failwith (Printf.sprintf "%s out of range: %d" what n)

(* ---- Caches and frames ------------------------------------------------------------ *)

let fl = float_of_int

(* The reads that miss in a direct-mapped cache. *)
let misses_in blocks reads =
  let cache = Array.make blocks None in
  List.length
    (List.filter
       (fun block ->
         let place = block mod blocks in
         let missed = cache.(place) <> Some block in
         cache.(place) <- Some block;
         missed)
       reads)

let different list = List.length (List.sort_uniq compare list)

type frame = { page : int; loaded : int; used : int }

(* The page faults with three frames; `age` says which page is to go: the
   one with the smallest. *)
let faults_by age pages =
  let step (frames, time, faults) page =
    if List.exists (fun f -> f.page = page) frames then (List.map (fun f -> if f.page = page then { f with used = time } else f) frames, time + 1, faults)
    else
      let kept =
        if List.length frames < 3 then frames
        else
          let oldest = List.fold_left (fun best f -> if age f < age best then f else best) (List.hd frames) frames in
          List.filter (fun f -> f.page <> oldest.page) frames
      in
      ({ page; loaded = time; used = time } :: kept, time + 1, faults + 1)
  in
  let _, _, faults = List.fold_left step ([], 0, 0) pages in
  faults

let least_recently_used = faults_by (fun f -> f.used)
let loaded_first = faults_by (fun f -> f.loaded)

(* The mean time of 10,000 accesses, of which the first so many per cent go
   on to the next memory, and of those again the first so many per cent. *)
let mean_time quick first next =
  let accesses = 10000 in
  let going = first * accesses / 100 in
  total (List.map (fun n -> fl quick +. if n <= going then next n going else 0.0) (range 1 accesses)) /. fl accesses

(* The bits that give each of so many things a number of its own. *)
let bits_for things =
  let rec go bits reach = if reach >= things then bits else go (bits + 1) (2 * reach) in
  go 0 1

let unit_size = function "KiB" -> 1024 | "MiB" -> 1024 * 1024 | "GiB" -> 1024 * 1024 * 1024 | other -> failwith ("an unknown unit: " ^ other)
let unit_power = function "KiB" -> 10 | "MiB" -> 20 | "GiB" -> 30 | other -> failwith ("an unknown unit: " ^ other)

(* The block of an address and the place in it, block after block from 0. *)
let walked_to address size =
  let rec go block left = if left < size then (block, left) else go (block + 1) (left - size) in
  go 0 address

let power_of_two what low high n = if not (List.exists (fun k -> 1 lsl k = n) (range low high)) then failwith (what ^ " is not a power of 2 in its range")
let nanoseconds = function 1 -> "nanosecond" | _ -> "nanoseconds"

(* The numbers of a printed list, up to the closing sign. *)
let list_after start p =
  let n = String.length start in
  if String.length p <= n || String.sub p 0 n <> start then failwith "another beginning";
  let rest = String.sub p n (String.length p - n) in
  List.map (fun s -> int_of_string (String.trim s)) (String.split_on_char ',' (String.sub rest 0 (String.index rest '`')))

let printed_list list = String.concat ", " (List.map string_of_int list)
let rec none_twice_running = function a :: (b :: _ as rest) -> a <> b && none_twice_running rest | _ -> true

let expected kind p =
  match kind with
  | "average_from_misses" | "average_from_hits" ->
      let told_misses = kind = "average_from_misses" in
      scan p "Every access to a memory first looks in a cache, which takes [`%u`] %s@. Of all accesses [`%u`]" (fun quick _ rate ->
          let words = if told_misses then "per cent are misses, and a miss" else "per cent are hits, and each of the others" in
          let start = Printf.sprintf "Every access to a memory first looks in a cache, which takes [`%d`] %s. Of all accesses [`%d`] %s takes [`" quick (nanoseconds quick) rate words in
          let slow = List.hd (list_after start p) in
          within "time" 1 9 quick;
          within "time" 40 250 slow;
          let missing = if told_misses then rate else 100 - rate in
          within "misses" 2 25 missing;
          let found = mean_time quick missing (fun _ _ -> fl slow) in
          if close found (fl slow) then failwith "the answer is a time printed";
          ( Printf.sprintf "%s%d`] nanoseconds more. Find the average time of an access, in nanoseconds." start slow,
            found,
            [ ("hits_and_misses", Some (mean_time quick (100 - missing) (fun _ _ -> fl slow))); ("cache_time_forgotten", Some (mean_time 0 missing (fun _ _ -> fl slow))) ] ))
  | "address_bits" ->
      scan p "A memory holds [`%u`] %3s, where" (fun size name ->
          power_of_two "the size" 1 9 size;
          ( Printf.sprintf "A memory holds [`%d`] %s, where [`1`] %s is [`2^{%d}`] bytes. Every byte has an address of its own. How many bits must an address have at least?" size name name (unit_power name),
            fl (bits_for (size * unit_size name)),
            [ ("prefix_forgotten", Some (fl (bits_for size))); ("bits_addressed", Some (fl (bits_for (8 * size * unit_size name)))) ] ))
  | "cache_blocks" ->
      scan p "A cache holds [`%u`] KiB of data in blocks of [`%u`] bytes" (fun size block ->
          power_of_two "the size" 2 9 size;
          power_of_two "the block" 4 8 block;
          ( Printf.sprintf "A cache holds [`%d`] KiB of data in blocks of [`%d`] bytes. How many blocks has it? ([`1`] KiB is [`2^{10}`] bytes.)" size block,
            fl (fst (walked_to (size * 1024) block)),
            [ ("thousand_bytes", Some (fl (size * 1000) /. fl block)) ] ))
  | "tag_bits" | "index_bits" ->
      let tag = kind = "tag_bits" in
      scan p "Addresses have [`%u`] bits, and a direct-mapped cache holds [`%u`] KiB of data in blocks of [`%u`] bytes" (fun wide size block ->
          within "bits" 24 48 wide;
          if wide mod 2 = 1 then failwith "an odd number of bits";
          power_of_two "the size" 2 9 size;
          power_of_two "the block" 4 8 block;
          let offset = bits_for block and index = bits_for (fst (walked_to (size * 1024) block)) in
          let rest = wide - index - offset in
          if rest <= 0 then failwith "no bits are left for the tag";
          ( Printf.sprintf
              "Addresses have [`%d`] bits, and a direct-mapped cache holds [`%d`] KiB of data in blocks of [`%d`] bytes. An address is split into a tag, the index of a block of the cache and the offset of a byte in its block. How many bits has the %s? ([`1`] KiB is [`2^{10}`] bytes.)"
              wide size block
              (if tag then "tag" else "index"),
            fl (if tag then rest else index),
            if tag then
              [ ("offset_forgotten", Some (fl (wide - index)));
                (* a cache of so many bytes: what is left of the address *)
                ("prefix_forgotten", Some (fl (wide - bits_for size)));
                ("tag_and_index", Some (fl index)) ]
            else [ ("bytes_indexed", Some (fl (bits_for (size * 1024)))); ("tag_and_index", Some (fl rest)) ] ))
  | "cache_block_of_address" ->
      scan p
        "A direct-mapped cache has [`%u`] blocks of [`%u`] bytes each, numbered from [`0`]. The memory is cut into blocks of the same size, numbered from [`0`], and memory block [`m`] goes to cache block [`m \\bmod %u`]. To which cache block does the byte at address [`%u`]"
        (fun blocks size again address ->
          if blocks <> again then failwith "two numbers of blocks";
          power_of_two "the blocks" 3 6 blocks;
          power_of_two "the block" 4 6 size;
          within "address" 200 9999 address;
          let block, place = walked_to address size in
          let _, found = walked_to block blocks in
          if block < blocks then failwith "the number of the memory block is the answer";
          ( Printf.sprintf
              "A direct-mapped cache has [`%d`] blocks of [`%d`] bytes each, numbered from [`0`]. The memory is cut into blocks of the same size, numbered from [`0`], and memory block [`m`] goes to cache block [`m \\bmod %d`]. To which cache block does the byte at address [`%d`] go?"
              blocks size blocks address,
            fl found,
            [ ("address_for_block", Some (fl (snd (walked_to address blocks)))); ("memory_block_given", Some (fl block)); ("offset_given", Some (fl place)) ] ))
  | "physical_address" ->
      scan p
        "A computer has pages and frames of [`%u`] bytes, both numbered from [`0`]. The page that holds the virtual address [`%u`] is kept in frame [`%u`]"
        (fun size virtual_address frame ->
          power_of_two "the page" 8 12 size;
          within "frame" 1 31 frame;
          let page, place = walked_to virtual_address size in
          within "page" 1 15 page;
          if page = frame then failwith "the frame is the page";
          let start = total (List.map (fun _ -> fl size) (range 1 frame)) in
          ( Printf.sprintf
              "A computer has pages and frames of [`%d`] bytes, both numbered from [`0`]. The page that holds the virtual address [`%d`] is kept in frame [`%d`]. Find the physical address." size
              virtual_address frame,
            start +. fl place,
            [ ("offset_forgotten", Some start); ("whole_address_added", Some (start +. fl virtual_address)); ("offset_given", Some (fl place)) ] ))
  | "direct_mapped_misses" | "direct_mapped_hits" ->
      let asked_misses = kind = "direct_mapped_misses" in
      let blocks = scan p "A direct-mapped cache has [`%u`]" (fun n -> n) in
      let start =
        Printf.sprintf
          "A direct-mapped cache has [`%d`] blocks and is empty at first. Memory block [`m`] goes to cache block [`m \\bmod %d`], in place of the one that was there. The memory blocks [`" blocks blocks
      in
      let reads = list_after start p in
      if blocks <> 4 && blocks <> 8 then failwith "a cache of another size";
      List.iter (within "block" 0 ((4 * blocks) - 1)) reads;
      if List.length reads <> 9 || different reads <> 3 || not (none_twice_running reads) then failwith "reads that are not asked about";
      let misses = misses_in blocks reads in
      let hits = 9 - misses and stay = misses_in 1000 reads in
      let own, other, stay = if asked_misses then (misses, hits, stay) else (hits, misses, 9 - stay) in
      if misses = different reads then failwith "no block is pushed out";
      ( Printf.sprintf "%s%s`] are read in this order. How many of the nine reads are %s?" start (printed_list reads) (if asked_misses then "misses" else "hits"),
        fl own,
        [ ("hits_and_misses", if other = stay then None else Some (fl other)); ("blocks_stay", Some (fl stay)) ] )
  | "lru_faults" | "fifo_faults" ->
      let by_use = kind = "lru_faults" in
      let start = "A program has three frames of memory, which are empty at first, and asks for the pages [`" in
      let pages = list_after start p in
      List.iter (within "page" 1 5) pages;
      if List.length pages <> 8 || not (none_twice_running pages) then failwith "pages that are not asked for";
      (match pages with a :: b :: c :: _ when different [ a; b; c ] = 3 -> () | _ -> failwith "the first three pages do not fill the frames");
      let own, other = if by_use then (least_recently_used pages, loaded_first pages) else (loaded_first pages, least_recently_used pages) in
      if own = other then failwith "both rules give one number";
      ( Printf.sprintf
          "%s%s`] in this order. When a page is not in a frame there is a page fault and the page is loaded. If no frame is free, it takes the place of the page that %s. How many page faults are there?" start
          (printed_list pages)
          (if by_use then "was used least recently" else "was loaded first"),
        fl own,
        [ ("other_replacement", Some (fl other)); ("first_loads_not_counted", Some (fl (own - 3))) ] )
  | "average_of_two_caches" ->
      scan p
        "Every access to a memory first looks in a small cache, which takes [`%u`] %s@. On a miss there, [`%u`] per cent of all accesses, it looks in a larger cache, which takes [`%u`] nanoseconds more. Of the accesses that come to the larger cache [`%u`] per cent miss there too, and go on to the main memory, which takes another [`%u`]"
        (fun quick _ first middle second slow ->
          within "time" 1 4 quick;
          within "misses" 5 25 first;
          within "time" 5 20 middle;
          within "misses" 5 50 second;
          within "time" 50 200 slow;
          let found = mean_time quick first (fun n going -> fl middle +. if 100 * n <= second * going then fl slow else 0.0) in
          if close found (fl middle) then failwith "the answer is a time printed";
          (* the second share of all accesses and not of those that missed *)
          let apart = mean_time quick first (fun _ _ -> fl middle) +. mean_time 0 second (fun _ _ -> fl slow) in
          ( Printf.sprintf
              "Every access to a memory first looks in a small cache, which takes [`%d`] %s. On a miss there, [`%d`] per cent of all accesses, it looks in a larger cache, which takes [`%d`] nanoseconds more. Of the accesses that come to the larger cache [`%d`] per cent miss there too, and go on to the main memory, which takes another [`%d`] nanoseconds. Find the average time of an access, in nanoseconds."
              quick (nanoseconds quick) first middle second slow,
            found,
            [ ("rates_not_multiplied", Some apart); ("second_cache_forgotten", Some (mean_time quick first (fun _ _ -> fl slow))) ] ))
  | other -> failwith ("a kind this file does not know: " ^ other)

let declared =
  [ ("hits_and_misses", "takes the hits for the misses, or the misses for the hits");
    ("cache_time_forgotten", "leaves out the time of the cache itself");
    ("prefix_forgotten", "leaves out the prefix of the size, as if it were a number of bytes");
    ("bits_addressed", "gives every bit an address of its own, not every byte");
    ("thousand_bytes", "takes 1 KiB for 1000 bytes");
    ("offset_forgotten", "leaves out the offset");
    ("bytes_indexed", "gives every byte of the cache an index, not every block");
    ("tag_and_index", "gives the bits of the index for those of the tag, or the other way round");
    ("address_for_block", "uses the address itself, not the number of its memory block");
    ("memory_block_given", "gives the number of the memory block");
    ("offset_given", "gives the place within the block or the page");
    ("whole_address_added", "adds the whole virtual address, not the offset alone");
    ("blocks_stay", "takes a block that was read once to stay in the cache");
    ("other_replacement", "uses the other rule: oldest for least recently used, or the other way round");
    ("first_loads_not_counted", "does not count the first three page faults, which fill the empty frames");
    ("rates_not_multiplied", "takes the second rate as a share of all accesses");
    ("second_cache_forgotten", "goes to the memory after every miss of the first cache") ]

(* Each kind, its price and the mistakes that bear on it. *)
let kinds =
  [ ("average_from_misses", 1, [ "hits_and_misses"; "cache_time_forgotten" ]);
    ("average_from_hits", 1, [ "hits_and_misses"; "cache_time_forgotten" ]);
    ("address_bits", 1, [ "prefix_forgotten"; "bits_addressed" ]);
    ("cache_blocks", 1, [ "thousand_bytes" ]);
    ("tag_bits", 2, [ "offset_forgotten"; "prefix_forgotten"; "tag_and_index" ]);
    ("index_bits", 2, [ "bytes_indexed"; "tag_and_index" ]);
    ("cache_block_of_address", 2, [ "address_for_block"; "memory_block_given"; "offset_given" ]);
    ("physical_address", 2, [ "offset_forgotten"; "whole_address_added"; "offset_given" ]);
    ("direct_mapped_misses", 3, [ "hits_and_misses"; "blocks_stay" ]);
    ("direct_mapped_hits", 3, [ "hits_and_misses"; "blocks_stay" ]);
    ("lru_faults", 3, [ "other_replacement"; "first_loads_not_counted" ]);
    ("fifo_faults", 3, [ "other_replacement"; "first_loads_not_counted" ]);
    ("average_of_two_caches", 3, [ "rates_not_multiplied"; "second_cache_forgotten" ]) ]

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
      | exception (Failure m | Scanf.Scan_failure m) -> wrong m
      | exception End_of_file -> wrong "the question ends too soon"
      | (sentence, right, slips), answers ->
          if sentence <> p then wrong (Printf.sprintf "the wording is not %S" sentence);
          (match answers with [ a ] when close a right -> () | _ -> wrong (Printf.sprintf "the answer is not %g" right));
          if right = 0.0 then wrong "the answer is 0";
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
  known "two blocks that push each other out" (misses_in 4 [ 1; 5; 1; 5 ] = 4 && misses_in 8 [ 1; 5; 1; 5 ] = 2);
  known "the two rules" (least_recently_used [ 1; 2; 3; 1; 4; 1 ] = 4 && loaded_first [ 1; 2; 3; 1; 4; 1 ] = 5);
  known "bits" (bits_for 1024 = 10 && bits_for 1025 = 11);
  known "a mean time" (close (mean_time 2 10 (fun _ _ -> 50.0)) 7.0);
  let base = load_file "memory_systems.rhm" in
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
  if !failures = 0 then print_endline "Rhema computer memory tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d computer memory test(s) failed." !failures);
    exit 1
  end
