(* Independent checks for hashing.rhm. Every question is matched against the
   whole sentence of its form, the number of slots and the keys are read back
   from it as they are printed, and the answer is found again by really
   building the table the question speaks of and looking at it, never with
   the remainders, the nested conditions on the slots of the earlier keys or
   the sums of indicators that the grammar uses. A table here is an array
   with one list of keys for each slot. A key is put in by a walk: the slot
   where it belongs is looked at, then the next one, going on from the last
   slot to slot 0, until a free slot ends the walk. A search is the same
   walk, ended by the slot that holds the key or by an empty one. Every walk
   keeps the list of the slots it looked at.

   hash_slot        the number of slots is taken away from the key, again and
                    again, until what is left is smaller than it: that is the
                    slot. The times it was taken away, the slots and what is
                    left must give the key back.
   load_factor      a table of that many slots is built and that many keys
                    are put in it, each in a slot of its own; the full slots
                    are counted and set over all the slots, as a fraction
                    brought to lowest terms by trying every common divisor.
                    Times the slots it must give the keys back.
   slots_used       the five keys are chained: each goes into the list at the
                    slot where it belongs. The slots whose list is not empty
                    are counted.
   probe_slot       the five keys are put into an empty table one by one with
                    linear probing, and the array is then searched for the
                    slot that holds the last key.
   probes_needed    the same table: the slots that the walk of the last key
                    looked at are counted.
   longest_chain    the five keys are chained, and the longest list is
                    measured.
   total_probes     the table is built with linear probing, and each of the
                    five keys is then really searched for: from the slot
                    where it belongs, slot by slot, until the slot that holds
                    it. The slots looked at are counted over the five
                    searches. Each search must look at the very slots that
                    were looked at when the key was put in.
   miss_probes      the table is built with linear probing, and the key that
                    is not there is really searched for, from the slot where
                    it would belong until an empty slot. The slots looked at
                    are counted.

   At start-up the working is tried: the repeated subtraction against
   division, tables written by hand (a walk that goes round from the last
   slot to slot 0, a table that is full), and then the tables of five keys
   are written out by the slots where the keys belong: every one of 7 slots,
   and of 11 and of 13 slots those whose first key belongs to the first or
   to the last slot, 7^5 + 2 * 11^4 + 2 * 13^4 tables in all. On each, five
   slots hold one key each, every key is found again by the walk that placed
   it, a key that belongs to a slot wanted before looks at more than one
   slot, the collisions and the slots in use make five, and a search for a
   key that is not there, from every slot, ends at an empty slot after six
   slots at most and looks at a full slot first exactly when it starts where
   a key stands. The answers that can come up are collected there. Every
   load factor that can be asked (1107 pairs of numbers) is worked out too,
   with its two mistakes: each is either the right answer or more than 1%
   from it.

   The mistakes are found again by doing what their descriptions say.
   quotient_given gives the number of times the slots were taken away from
   the key. last_digit reads the last digit of the key as it is printed.
   ratio_inverted sets the slots over the full slots of the table built, and
   empty_share the empty slots of that table over all of them. keys_counted
   counts the keys in the lists of the chained table. collisions_given puts
   the keys in one by one and counts those that come to a list which is not
   empty. no_probing builds another table, in which every key is left in the
   slot where it belongs, full or not: the slot that then holds the last key,
   the one slot that is looked at for it, and the slots that the five
   searches look at in that table. one_step_only places the last key, in the
   table rightly built from the four keys before it, by a walk that may go
   one step past the first slot and no further, and puts it where the walk
   stops, free or not: that slot, and the slots that walk looked at.
   steps_only counts the steps of each walk past its first slot.
   empty_not_counted counts the full slots that the search looked at; the
   grammar's comments say that it is listed only where a full slot was looked
   at, and that is pinned. home_only is a search that may not leave its
   first slot, and whole_table a walk that nothing ends before it has been
   round the table. A mistake is listed exactly where its value is not the
   right answer, in the order of the declarations, described word for word
   as the grammar declares it; and each mistake that can come to the right
   answer must be seen to do so on some question, which is then not turned
   away.

   The promises of the comments are pinned. The slots are numbered from 0: a
   key can end up in slot 0, and every slot of every table comes up as an
   answer. The tables with five keys have 7, 11 or 13 slots; the keys are
   five different numbers from 10 to 99. In two cases out of three the last
   key is the first or the third key and once or twice the number of slots:
   the share of the tables whose last key can be read so must be between
   0.64 and 0.73 (the key drawn freely in the third case is sometimes such a
   number by chance), each of the four ways of making it must be the way of
   0.13 to 0.21 of the tables, one case in six, and such a key must find the
   slot where it belongs taken. In the same way the key that is searched for
   and not found is in two cases out of three the second or the fourth key
   and once or twice the number of slots, with the same shares, and its
   search must then look at a full slot first. That key is not one of the
   five keys. After the five keys the table has five full slots and two
   empty ones at least, so that a search for a key that is not there always
   comes to an empty slot.

   The answers are whole numbers, except the load factor, which is a
   fraction below 1 and never a whole number. The engine writes a whole
   number so that WeBWorK takes no other whole number for it; so there a
   mistaken answer need only be another number and, below 1000, more than
   0.2% away. A mistaken load factor must be more than 1% from the right
   one.

   For every question: there is one blank, the context is Numeric. Every
   kind must come up at its price and at no other, the budget must be spent,
   the grammar's own budget must give a question of price 2, and a budget
   outside 1 to 3 must give no question.

   What each form is asked with is pinned: every choice must come up, and
   nothing else. The slot of a key is asked with 7, 11 or 13 slots and a key
   from 20 to 199; the load factor with 10 to 50 slots and 3 to 49 keys,
   fewer keys than slots; the first four keys of a table are 10 to 70,
   the fifth 10 to 99 (the table is one rule of the grammar, shared by the
   six forms that use it, so its keys are pinned over all of them; its
   number of slots for each form); the key that is not found is 10 to 99.
   The answers that can come up must come up, but for the rarest: five keys
   that all belong to one slot (the one slot in use, the list of five keys),
   and the two greatest totals of the five searches, 14 and 15. The weights
   of the forms are not pinned. *)

let failures = ref 0

let fail message =
  incr failures;
  prerr_endline ("FAIL: " ^ message)

let load_file filename =
  match Rhema_load.parse_file filename with
  | Ok spec -> spec
  | Error errors ->
      List.iter (fun error -> fail (Rhema_load.string_of_failure error)) errors;
      exit 1

let with_initial spec name value =
  match Rhema_check.with_initial spec name value with Ok s -> s | Error m -> fail m; spec

let kind (q : Rhema_engine.question) =
  match Rhema_engine.attribute q.Rhema_engine.tree "kind" with Rhema_engine.Text t -> t | _ -> "?"

let range first last = List.init (max 0 (last - first + 1)) (fun i -> first + i)
let size = List.length
let count_if f list = size (List.filter f list)
let total = List.fold_left ( + ) 0
let largest = List.fold_left max min_int
let all_different list = size (List.sort_uniq compare list) = size list

let last_of list =
  match List.rev list with
  | last :: _ -> last
  | [] -> failwith "an empty list has no last item"

(* ---- Exact fractions ---- *)

(* A fraction that is not negative, in lowest terms. *)
type fraction = { top : int; bottom : int }

(* The largest number that divides two numbers: every number is tried, from
   the smaller of the two down. *)
let common a b =
  let rec attempt divisor = if divisor <= 1 then 1 else if a mod divisor = 0 && b mod divisor = 0 then divisor else attempt (divisor - 1) in
  attempt (min a b)

let fraction top bottom =
  if top < 0 || bottom <= 0 then failwith "not a fraction this file can keep";
  if top = 0 then { top = 0; bottom = 1 }
  else
    let divisor = common top bottom in
    { top = top / divisor; bottom = bottom / divisor }

let of_int n = fraction n 1
let times a b = fraction (a.top * b.top) (a.bottom * b.bottom)
let plus a b = fraction ((a.top * b.bottom) + (b.top * a.bottom)) (a.bottom * b.bottom)
let is_whole a = a.bottom = 1
let worth a = float_of_int a.top /. float_of_int a.bottom
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom

(* The fraction that a value of the engine is, as the engine keeps it: every
   answer of this grammar is a number. *)
let reading = function
  | Rhema_engine.Num n ->
      if n.Rhema_number.numerator < 0 || n.Rhema_number.denominator <= 0 then failwith "an answer below 0";
      { top = n.Rhema_number.numerator; bottom = n.Rhema_number.denominator }
  | other -> failwith ("an answer of an unexpected type: " ^ Rhema_engine.describe_value other)

(* Whether WeBWorK, which grades to one part in a thousand, tells a mistaken
   answer from the right one: it is more than 1% away. A right answer that
   is a whole number is written by the engine so that no other whole number
   passes for it, with a relative tolerance below 1000; so there the mistake
   need only be another number and, below 1000, more than 0.2% away. *)
let told_apart right slip =
  let r = worth right and s = worth slip in
  if is_whole right then slip <> right && (r >= 1000.0 || Float.abs (s -. r) > 0.002 *. r) else Float.abs (s -. r) > 0.01 *. r

(* ---- Hash tables ---- *)

(* A table: for each slot, the keys it holds, in the order they came. With
   linear probing rightly done no slot holds more than one key; the tables
   of chaining, and those that a mistaken student builds, may hold several
   in one slot. *)
let empty_table slots =
  if slots < 1 || slots > 1000 then failwith "a table out of reach";
  Array.make slots []

(* The number of slots is taken away from a key until what is left is smaller
   than it: what is left, which is the slot where the key belongs, and how
   many times it was taken away. *)
let rec taken_from key slots =
  if key < 0 || slots < 1 then failwith "no slot for such a key"
  else if key < slots then (key, 0)
  else
    let left, times = taken_from (key - slots) slots in
    (left, times + 1)

let home table key = fst (taken_from key (Array.length table))

(* The slot after a slot: after the last one comes slot 0. *)
let next table slot = if slot + 1 = Array.length table then 0 else slot + 1

(* The slots that a walk looks at, in their order. It starts at the slot
   where the key belongs and goes on slot by slot; it ends at the first slot
   whose keys end it, or when it has gone `further` steps past its first
   slot. A walk that has looked at every slot, and that nothing has ended,
   fails. *)
let walk ?(further = max_int) table key ~ends =
  let rec from slot looked steps =
    let looked = slot :: looked in
    if ends table.(slot) || steps >= further then List.rev looked
    else if steps + 1 >= Array.length table then failwith "every slot was looked at, and nothing ended the walk"
    else from (next table slot) looked (steps + 1)
  in
  from (home table key) [] 0

(* A key is put in: its walk ends at the first free slot, and the key goes
   into the slot where the walk stops. The slots looked at. *)
let put ?further table key =
  let looked = walk ?further table key ~ends:(fun held -> held = []) in
  let slot = last_of looked in
  table.(slot) <- table.(slot) @ [ key ];
  looked

(* The keys are put one by one into an empty table: the table, and for each
   key the slots that were looked at to place it. *)
let filled ?further slots keys =
  let table = empty_table slots in
  let looks = List.rev (List.fold_left (fun looks key -> (key, put ?further table key) :: looks) [] keys) in
  (table, looks)

(* With chaining no key is moved on: each goes into the list at the slot
   where it belongs. *)
let chained slots keys = fst (filled ~further:0 slots keys)

(* The slots looked at by a search: it ends at the slot that holds the key,
   or at an empty slot. *)
let search ?further table key = walk ?further table key ~ends:(fun held -> held = [] || List.mem key held)

(* The slot that holds a key, found by looking through the array. *)
let slot_of table key =
  match List.filter (fun slot -> List.mem key table.(slot)) (range 0 (Array.length table - 1)) with
  | [ slot ] -> slot
  | _ -> failwith "the key does not stand in one slot of the table"

let full_slots table = count_if (fun held -> held <> []) (Array.to_list table)
let empty_slots table = count_if (fun held -> held = []) (Array.to_list table)
let keys_held table = total (List.map size (Array.to_list table))
let longest_list table = largest (List.map size (Array.to_list table))

(* The keys that come to a slot which already has one, as they are chained
   one by one. *)
let collisions slots keys =
  let table = empty_table slots in
  List.fold_left
    (fun met key ->
      let slot = home table key in
      let taken = table.(slot) <> [] in
      table.(slot) <- table.(slot) @ [ key ];
      if taken then met + 1 else met)
    0 keys

(* The table that linear probing makes of five keys, with the slots looked
   at for each. It has five full slots of one key each, and an empty slot is
   left for any search to end at. *)
let probed slots keys =
  let table, looks = filled slots keys in
  if full_slots table <> size keys || keys_held table <> size keys || longest_list table <> 1 then
    failwith "the table built does not hold each key in a slot of its own";
  if empty_slots table < 2 then failwith "the table is left with fewer than two empty slots";
  List.iter (fun (key, looked) -> if slot_of table key <> last_of looked then failwith "a key is not where its walk ended") looks;
  (table, looks)

(* ---- Reading a question ---- *)

(* The pattern of a prompt is the whole sentence, with a group wherever a
   number stands. A number is written without a sign and without a leading
   zero; the zeros that the sentences print are part of their wording. *)
let words = Str.quote
let a_number = "\\([1-9][0-9]*\\)"
let listed count = String.concat (words ", ") (List.init count (fun _ -> a_number))

let fields count pattern text =
  if Str.string_match (Str.regexp pattern) text 0 && Str.match_end () = String.length text then
    List.init count (fun n -> Str.matched_group (n + 1) text)
  else failwith "the wording is not the expected one"

let numbers_of count pattern text = List.map int_of_string (fields count pattern text)

(* ---- What each form was asked with ---- *)

let asked : (string * string, unit) Hashtbl.t = Hashtbl.create 4096
let note label what = Hashtbl.replace asked (label, what) ()
let note_number label n = note label (string_of_int n)

(* The answers that came up: for the slot of a key, with the number of slots
   of its table. *)
let came_up : (string * string, unit) Hashtbl.t = Hashtbl.create 256
let answered label n = Hashtbl.replace came_up (label, string_of_int n) ()

(* How many times a thing happened. *)
let tally : (string, int) Hashtbl.t = Hashtbl.create 16
let times_of what = Option.value ~default:0 (Hashtbl.find_opt tally what)
let happened what = Hashtbl.replace tally what (1 + times_of what)

(* Every choice the grammar offers, form by form. *)
let table_kinds = [ "slots_used"; "probe_slot"; "probes_needed"; "longest_chain"; "total_probes"; "miss_probes" ]
let table_sizes = [ 7; 11; 13 ]

let offered =
  let alone values = List.map string_of_int values in
  [ ("hash_slot slots", alone table_sizes);
    ("hash_slot key", alone (range 20 199));
    ("load_factor slots", alone (range 10 50));
    ("load_factor keys", alone (range 3 49));
    ("table key 1", alone (range 10 70));
    ("table key 2", alone (range 10 70));
    ("table key 3", alone (range 10 70));
    ("table key 4", alone (range 10 70));
    ("table key 5", alone (range 10 99));
    ("miss_probes sought", alone (range 10 99)) ]
  @ List.map (fun k -> (k ^ " slots", alone table_sizes)) table_kinds

(* ---- The answer of each form, found again ---- *)

let probing_text =
  "A key [`k`] is put in slot [`k \\bmod m`] if that slot is free, and otherwise in the next free slot after it, going on from \
   the last slot to slot [`0`]. "

(* A table of some slots, where a key belongs to its remainder: the number
   of slots stands twice. *)
let belongs_text =
  words "A hash table has [`" ^ a_number ^ words "`] slots, numbered from [`0`], and a key [`k`] belongs to slot [`k \\bmod " ^ a_number ^ words "`]"

(* A table filled with linear probing: its slots and its five keys. *)
let probed_text =
  words "A hash table has [`m = " ^ a_number
  ^ words ("`] slots, numbered from [`0`]. " ^ probing_text ^ "The keys [`")
  ^ listed 5
  ^ words "`] are put into the empty table in this order. "

(* The earlier keys from which a key can be read as made, each with its
   place in the list: the key and once or twice the number of slots. *)
let made_from slots key earlier =
  List.concat_map
    (fun (place, other) -> List.filter_map (fun turns -> if key = other + (turns * slots) then Some (place, turns) else None) [ 1; 2 ])
    earlier

(* One way of making a key, in words. *)
let making (place, turns) = Printf.sprintf "key %d and %d times the slots" place turns

(* The five keys of a table as they are printed. *)
let table_of_five label slots keys =
  if size keys <> 5 then failwith "five keys were expected";
  if not (all_different keys) then failwith "the keys are not all different";
  note_number (label ^ " slots") slots;
  if not (List.mem slots table_sizes) then failwith "a table that has not 7, 11 or 13 slots";
  List.iteri (fun i key -> note_number (Printf.sprintf "table key %d" (i + 1)) key) keys;
  happened "tables";
  (* in two cases out of three the last key is made from the first or the
     third, and then the slot where it belongs is taken when it comes *)
  let at = List.nth keys in
  match made_from slots (at 4) [ (1, at 0); (3, at 2) ] with
  | [] -> ()
  | ways ->
      happened "tables whose last key is made from an earlier one";
      List.iter (fun way -> happened ("tables whose last key is " ^ making way)) ways;
      let _, looks = filled slots keys in
      if size (List.assoc (at 4) looks) < 2 then failwith "the last key is made from an earlier one, and yet finds its slot free"

(* The right answer of a question and what each mistake of its form comes
   to, in the order of the declarations, all found again from the prompt.
   Where a mistake has no place in a question by the grammar's comments,
   there is no value for it. A mistake whose value is the right answer is
   not to be listed. *)
let expected (q : Rhema_engine.question) =
  let p = q.Rhema_engine.prompt in
  let k = kind q in
  let whole n = Some (of_int n) in
  match k with
  | "hash_slot" -> (
      match
        fields 4
          (belongs_text ^ words ", the remainder of [`k`] on division by [`" ^ a_number ^ words "`]. To which slot does the key [`"
         ^ a_number ^ words "`] belong?")
          p
      with
      | [ slots; again; once_more; printed ] ->
          if again <> slots || once_more <> slots then failwith "the number of slots is not the same throughout";
          let slots = int_of_string slots and key = int_of_string printed in
          note_number "hash_slot slots" slots;
          note_number "hash_slot key" key;
          if slots > 1000 then failwith "a table out of reach";
          let left, taken = taken_from key slots in
          (* what was taken away and what is left give the key back *)
          if (taken * slots) + left <> key || left < 0 || left >= slots then failwith "the subtraction went wrong";
          (* the key alone in a table of that many slots stands there *)
          let table, _ = filled slots [ key ] in
          if slot_of table key <> left then failwith "the key alone in the table is not in that slot";
          let digit = int_of_string (String.sub printed (String.length printed - 1) 1) in
          answered (Printf.sprintf "hash_slot %d" slots) left;
          (of_int left, [ ("quotient_given", whole taken); ("last_digit", whole digit) ])
      | _ -> failwith "four numbers were expected")
  | "load_factor" -> (
      match
        numbers_of 2
          (words "A hash table of [`" ^ a_number ^ words "`] slots holds [`" ^ a_number
         ^ words "`] keys. Find its load factor: the number of keys for each slot.")
          p
      with
      | [ slots; keys ] ->
          note_number "load_factor slots" slots;
          note_number "load_factor keys" keys;
          if keys >= slots then failwith "as many keys as slots, or more";
          (* the keys 0, 1, 2 and so on each belong to a slot of their own *)
          let table, _ = filled slots (range 0 (keys - 1)) in
          let full = full_slots table and empty = empty_slots table in
          if keys_held table <> keys || longest_list table <> 1 then failwith "the table built does not hold the keys one to a slot";
          let load = fraction full slots in
          if times load (of_int slots) <> of_int keys then failwith "the load factor times the slots is not the number of keys";
          (load, [ ("ratio_inverted", Some (fraction slots full)); ("empty_share", Some (fraction empty slots)) ])
      | _ -> failwith "two numbers were expected")
  | "slots_used" -> (
      match numbers_of 7 (belongs_text ^ words ". To how many different slots do the keys [`" ^ listed 5 ^ words "`] belong?") p with
      | slots :: again :: keys ->
          if again <> slots then failwith "the number of slots is not the same throughout";
          table_of_five k slots keys;
          let table = chained slots keys in
          let met = collisions slots keys in
          if full_slots table + met <> keys_held table then failwith "the slots in use and the collisions are not the keys";
          answered k (full_slots table);
          (of_int (full_slots table), [ ("keys_counted", whole (keys_held table)); ("collisions_given", whole met) ])
      | _ -> failwith "seven numbers were expected")
  | "probe_slot" | "probes_needed" -> (
      let asks =
        if k = "probe_slot" then words "In which slot does the key [`" ^ a_number ^ words "`] end up?"
        else words "How many slots are looked at to place the key [`" ^ a_number ^ words "`], counting the slot it ends up in?"
      in
      match numbers_of 7 (probed_text ^ asks) p with
      | [ slots; a; b; c; d; e; again ] ->
          if again <> e then failwith "the key asked about is not the last key";
          let keys = [ a; b; c; d; e ] in
          table_of_five k slots keys;
          let table, looks = probed slots keys in
          let looked = List.assoc e looks in
          (* every key left where it belongs, full or not *)
          let crowded, crowded_looks = filled ~further:0 slots keys in
          (* the four keys before it rightly placed, and the last key moved
             on one step at most *)
          let before, _ = probed slots [ a; b; c; d ] in
          let one_step = put ~further:1 before e in
          if k = "probe_slot" then answered (Printf.sprintf "probe_slot %d" slots) (slot_of table e) else answered k (size looked);
          if k = "probe_slot" then
            (of_int (slot_of table e), [ ("no_probing", whole (slot_of crowded e)); ("one_step_only", whole (slot_of before e)) ])
          else
            ( of_int (size looked),
              [ ("no_probing", whole (size (List.assoc e crowded_looks))); ("one_step_only", whole (size one_step));
                ("steps_only", whole (size (List.tl looked))) ] )
      | _ -> failwith "seven numbers were expected")
  | "longest_chain" -> (
      match
        numbers_of 7
          (belongs_text ^ words ". The keys that belong to one slot are kept in a list at that slot. The keys [`" ^ listed 5
         ^ words "`] are put in. How many keys are in the longest list?")
          p
      with
      | slots :: again :: keys ->
          if again <> slots then failwith "the number of slots is not the same throughout";
          table_of_five k slots keys;
          let table = chained slots keys in
          if keys_held table <> 5 then failwith "the lists do not hold the five keys";
          answered k (longest_list table);
          (of_int (longest_list table), [ ("collisions_given", whole (collisions slots keys)) ])
      | _ -> failwith "seven numbers were expected")
  | "total_probes" -> (
      match
        numbers_of 6
          (probed_text
          ^ words
              "Then each of the five keys is searched for once, in the same way as it was placed. How many slots do the five searches \
               look at in all, each counting the slot where it finds its key?")
          p
      with
      | slots :: keys ->
          table_of_five k slots keys;
          let table, looks = probed slots keys in
          let searches =
            List.map
              (fun key ->
                let looked = search table key in
                if not (List.mem key table.(last_of looked)) then failwith "a search came to an empty slot before its key";
                if looked <> List.assoc key looks then failwith "a search did not look at the slots looked at to place the key";
                looked)
              keys
          in
          (* every key left where it belongs, and searched for there *)
          let crowded = chained slots keys in
          let at_home = List.map (fun key -> search crowded key) keys in
          answered k (total (List.map size searches));
          ( of_int (total (List.map size searches)),
            [ ("no_probing", whole (total (List.map size at_home))); ("steps_only", whole (total (List.map (fun looked -> size (List.tl looked)) searches))) ] )
      | _ -> failwith "six numbers were expected")
  | "miss_probes" -> (
      match
        numbers_of 9
          (probed_text ^ words "Then the key [`" ^ a_number
         ^ words "`], which is not in the table, is searched for: the search starts at slot [`"
         ^ a_number ^ words " \\bmod " ^ a_number
         ^ words "`] and goes on slot by slot until it comes to an empty slot. How many slots does it look at, the empty one included?")
          p
      with
      | [ slots; a; b; c; d; e; sought; again; slots_again ] ->
          if again <> sought || slots_again <> slots then failwith "the key or the number of slots is not the same throughout";
          let keys = [ a; b; c; d; e ] in
          table_of_five k slots keys;
          if List.mem sought keys then failwith "the key that is not in the table is one of its keys";
          note_number "miss_probes sought" sought;
          let table, _ = probed slots keys in
          let looked = search table sought in
          if table.(last_of looked) <> [] then failwith "the search did not end at an empty slot";
          let full = count_if (fun slot -> table.(slot) <> []) looked in
          if full + 1 <> size looked then failwith "the search looked at an empty slot and went on";
          happened "searches for a key that is not there";
          (* in two cases out of three the key is made from the second or
             the fourth key, and then its search starts at a full slot *)
          (match made_from slots sought [ (2, b); (4, d) ] with
           | [] -> ()
           | ways ->
               happened "searches for a key made from an earlier one";
               List.iter (fun way -> happened ("searches for a key that is " ^ making way)) ways;
               if full < 1 then failwith "the key is made from an earlier one, and yet its search starts at an empty slot");
          let round = walk ~further:(slots - 1) table sought ~ends:(fun _ -> false) in
          if List.sort compare round <> range 0 (slots - 1) then failwith "the walk round the table did not look at every slot once";
          answered k (size looked);
          ( of_int (size looked),
            [ (* listed only where a full slot was looked at *)
              ("empty_not_counted", if full >= 1 then whole full else None);
              ("home_only", whole (size (search ~further:0 table sought)));
              ("whole_table", whole (size round)) ] )
      | _ -> failwith "nine numbers were expected")
  | k -> failwith ("unknown kind " ^ k)

(* ---- The working of this file, tried on examples ---- *)

(* The answers that can come up, found on every table there is. *)
let possible : (string * string, unit) Hashtbl.t = Hashtbl.create 256

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  let every list condition = List.for_all condition list in
  (* the repeated subtraction, against division *)
  expect "what is left of a key"
    (every (range 1 20) (fun slots -> every (range 0 300) (fun key -> taken_from key slots = (key mod slots, key / slots))));
  expect "no slot for a key below 0, nor in a table without slots" (refused (fun () -> taken_from (-1) 7) && refused (fun () -> taken_from 5 0));
  (* fractions *)
  expect "the largest common divisor" (common 12 18 = 6 && common 7 13 = 1 && common 5 50 = 5 && common 9 9 = 9);
  expect "fractions in lowest terms"
    (fraction 8 48 = { top = 1; bottom = 6 } && fraction 6 2 = of_int 3 && fraction 0 5 = of_int 0 && show (fraction 10 4) = "5/2"
    && times (fraction 2 3) (fraction 3 4) = fraction 1 2
    && plus (fraction 1 6) (fraction 5 6) = of_int 1);
  expect "a fraction over 0 is refused" (refused (fun () -> fraction 1 0));
  expect "the engine's numbers"
    (reading (Rhema_engine.Num (Rhema_number.make 6 2)) = of_int 3
    && reading (Rhema_engine.Num (Rhema_number.make 8 48)) = fraction 1 6
    && refused (fun () -> reading (Rhema_engine.Text "3")));
  (* a table written by hand: 10, 17, 24 and 3 all belong to slot 3 of 7,
     and 4 then goes round from slot 6 to slot 0 *)
  let table, looks = filled 7 [ 10; 17; 24; 3; 4 ] in
  expect "a table filled by hand" (Array.to_list table = [ [ 4 ]; []; []; [ 10 ]; [ 17 ]; [ 24 ]; [ 3 ] ]);
  expect "the slots looked at, by hand"
    (List.map snd looks = [ [ 3 ]; [ 3; 4 ]; [ 3; 4; 5 ]; [ 3; 4; 5; 6 ]; [ 4; 5; 6; 0 ] ] && List.map fst looks = [ 10; 17; 24; 3; 4 ]);
  expect "the slot of a key" (slot_of table 4 = 0 && slot_of table 3 = 6 && refused (fun () -> slot_of table 5));
  expect "a table counted" (full_slots table = 5 && empty_slots table = 2 && keys_held table = 5 && longest_list table = 1);
  expect "searches by hand"
    (search table 4 = [ 4; 5; 6; 0 ] && search table 10 = [ 3 ] && search table 31 = [ 3; 4; 5; 6; 0; 1 ] && search table 8 = [ 1 ]
    && search table 14 = [ 0; 1 ] && search ~further:0 table 31 = [ 3 ]);
  expect "a walk round the table" (walk ~further:6 table 31 ~ends:(fun _ -> false) = [ 3; 4; 5; 6; 0; 1; 2 ]);
  expect "a walk that nothing ends is refused" (refused (fun () -> walk table 31 ~ends:(fun _ -> false)));
  (* the same keys with the mistakes *)
  let crowded, crowded_looks = filled ~further:0 7 [ 10; 17; 24; 3; 4 ] in
  expect "every key left where it belongs"
    (Array.to_list crowded = [ []; []; []; [ 10; 17; 24; 3 ]; [ 4 ]; []; [] ]
    && every crowded_looks (fun (_, looked) -> size looked = 1)
    && Array.to_list (chained 7 [ 10; 17; 24; 3; 4 ]) = Array.to_list crowded
    && longest_list crowded = 4 && full_slots crowded = 2 && collisions 7 [ 10; 17; 24; 3; 4 ] = 3
    && search crowded 3 = [ 3 ]);
  let before, _ = filled 7 [ 10; 17; 24; 3 ] in
  expect "one step and no further" (put ~further:1 before 4 = [ 4; 5 ] && slot_of before 4 = 5 && before.(5) = [ 24; 4 ]);
  (* a table that is full *)
  let table, _ = filled 5 [ 10; 11; 12; 13; 14 ] in
  expect "a full table takes no key, and no search for a key that is not there"
    (empty_slots table = 0 && refused (fun () -> put table 20) && refused (fun () -> search table 20) && search table 13 = [ 3 ]
    && refused (fun () -> probed 5 [ 10; 11; 12; 13; 14 ]) && refused (fun () -> probed 6 [ 10; 11; 12; 13; 14 ]));
  expect "a table out of reach is refused" (refused (fun () -> empty_table 0));
  (* how a key is read as made from an earlier one *)
  expect "a key made from an earlier one"
    (made_from 7 24 [ (1, 10); (3, 17) ] = [ (1, 2); (3, 1) ] && made_from 7 31 [ (1, 10) ] = [] && made_from 11 21 [ (2, 10) ] = [ (2, 1) ]);
  (* the tables of five keys, by the slots where the keys belong: the key
     that belongs to a slot is that slot and some more times the number of
     slots, another number of times for each place in the list. Every table
     of 7 slots is built; of 11 and of 13 slots, those whose first key
     belongs to the first or to the last slot *)
  let came k what = Hashtbl.replace possible (k, string_of_int what) () in
  let sound = ref true and built = ref 0 in
  let check condition = if not condition then sound := false in
  List.iter
    (fun slots ->
      let all = range 0 (slots - 1) in
      let rec tables homes left =
        if left = 0 then begin
          let homes = List.rev homes in
          let keys = List.mapi (fun place slot -> slot + ((place + 1) * slots)) homes in
          incr built;
          let table, looks = filled slots keys in
          (* five slots hold one key each, and two slots at least are empty *)
          check (full_slots table = 5 && keys_held table = 5 && longest_list table = 1 && empty_slots table = slots - 5);
          List.iteri
            (fun place (key, looked) ->
              (* the walk starts where the key belongs, never looks at a slot
                 twice, and the key is found again by the same walk *)
              check (List.hd looked = List.nth homes place && all_different looked && size looked <= place + 1);
              check (slot_of table key = last_of looked && search table key = looked);
              (* a key that belongs where an earlier key belongs is moved on,
                 and so is one whose slot an earlier key was moved to *)
              let earlier = List.filteri (fun other _ -> other < place) homes in
              if List.mem (List.hd looked) earlier then check (size looked >= 2))
            looks;
          let chains = chained slots keys in
          let met = collisions slots keys in
          check (keys_held chains = 5 && full_slots chains + met = 5 && longest_list chains <= met + 1 && met <= 4);
          check (every (range 0 4) (fun place -> List.mem (List.nth keys place) chains.(List.nth homes place)));
          (* a key that is not there, from every slot: an empty slot ends its
             search after six slots at most, and a full slot is looked at
             first exactly where a key stands *)
          List.iter
            (fun slot ->
              let sought = slot + (9 * slots) in
              let looked = search table sought in
              check (table.(last_of looked) = [] && size looked <= 6 && List.hd looked = slot);
              check (size looked >= 2 = (table.(slot) <> []));
              if List.mem slot homes then check (size looked >= 2);
              came "miss_probes" (size looked))
            all;
          let last = List.nth keys 4 in
          came (Printf.sprintf "probe_slot %d" slots) (slot_of table last);
          came "probes_needed" (size (List.assoc last looks));
          came "total_probes" (total (List.map (fun (_, looked) -> size looked) looks));
          came "slots_used" (full_slots chains);
          came "longest_chain" (longest_list chains)
        end
        else List.iter (fun slot -> tables (slot :: homes) (left - 1)) (if left = 5 && slots > 7 then [ 0; slots - 1 ] else all)
      in
      tables [] 5)
    table_sizes;
  (* the slots of the keys that can be asked about *)
  List.iter (fun slots -> List.iter (fun key -> came (Printf.sprintf "hash_slot %d" slots) (fst (taken_from key slots))) (range 20 199)) table_sizes;
  expect "the tables of five keys" !sound;
  expect "the number of tables" (!built = (7 * 7 * 7 * 7 * 7) + (2 * 11 * 11 * 11 * 11) + (2 * 13 * 13 * 13 * 13));
  let answers k = List.sort compare (Hashtbl.fold (fun (label, what) () found -> if label = k then int_of_string what :: found else found) possible []) in
  expect "the answers that can come up"
    (answers "probes_needed" = range 1 5
    && answers "miss_probes" = range 1 6
    && answers "total_probes" = range 5 15
    && answers "slots_used" = range 1 5
    && answers "longest_chain" = range 1 5
    && every table_sizes (fun slots ->
           answers (Printf.sprintf "probe_slot %d" slots) = range 0 (slots - 1) && answers (Printf.sprintf "hash_slot %d" slots) = range 0 (slots - 1)));
  (* every load factor that can be asked, with its two mistakes: each is the
     right answer itself or more than 1% from it *)
  let pairs = List.concat_map (fun slots -> List.map (fun keys -> (slots, keys)) (range 3 (min 49 (slots - 1)))) (range 10 50) in
  expect "the number of load factors" (size pairs = 1107);
  let halves = ref 0 in
  expect "the mistaken load factors are far from the right one"
    (every pairs (fun (slots, keys) ->
         let load = fraction keys slots in
         let inverted = fraction slots keys and empty = fraction (slots - keys) slots in
         if empty = load then incr halves;
         (not (is_whole load)) && plus load empty = of_int 1
         && times load inverted = of_int 1
         && told_apart load inverted
         && (empty = load || told_apart load empty)));
  expect "the tables that are half full" (!halves = 21);
  (* what WeBWorK tells apart *)
  expect "1% away is not enough" (not (told_apart (fraction 100 3) (fraction 101 3)));
  expect "more than 1% away is" (told_apart (fraction 100 3) (fraction 102 3) && told_apart (fraction 1 2) (fraction 2 1));
  expect "a whole answer and another number" (told_apart (of_int 5) (of_int 4) && told_apart (of_int 0) (of_int 3) && told_apart (of_int 1) (of_int 0));
  expect "a whole answer and itself" ((not (told_apart (of_int 5) (of_int 5))) && not (told_apart (of_int 0) (of_int 0)));
  expect "a whole answer and a number too near" (not (told_apart (of_int 600) (fraction 6001 10)))

(* ---- The questions ---- *)

type shape = Whole | Below_one

(* Each kind: its price, the mistakes its form is open to, in the order of
   their declarations, and what its answer is. *)
let kinds =
  [ ("hash_slot", 1, [ "quotient_given"; "last_digit" ], Whole);
    ("load_factor", 1, [ "ratio_inverted"; "empty_share" ], Below_one);
    ("slots_used", 1, [ "keys_counted"; "collisions_given" ], Whole);
    ("probe_slot", 2, [ "no_probing"; "one_step_only" ], Whole);
    ("probes_needed", 2, [ "no_probing"; "one_step_only"; "steps_only" ], Whole);
    ("longest_chain", 2, [ "collisions_given" ], Whole);
    ("total_probes", 3, [ "no_probing"; "steps_only" ], Whole);
    ("miss_probes", 3, [ "empty_not_counted"; "home_only"; "whole_table" ], Whole) ]

let lookup k = List.find_opt (fun (name, _, _, _) -> name = k) kinds

(* The description of each mistake, word for word, in the order of the
   declarations. *)
let described =
  [ ("quotient_given", "gives the quotient of the division, not the remainder");
    ("last_digit", "takes the last digit of the key");
    ("ratio_inverted", "divides the slots by the keys");
    ("empty_share", "gives the share of the slots that are empty");
    ("keys_counted", "counts the keys, as if each had a slot of its own");
    ("collisions_given", "counts the keys that come to a slot which already has one");
    ("no_probing", "leaves every key in the slot it belongs to, full or not");
    ("one_step_only", "looks one slot further and stops there, free or not");
    ("steps_only", "counts the steps past the first slot, and not the first slot itself");
    ("empty_not_counted", "does not count the empty slot that ends the search");
    ("home_only", "looks at the slot where the key belongs and nowhere else");
    ("whole_table", "looks through the whole table") ]

(* The members of a list that are in another, in the order of the first. *)
let those_of all some = List.filter (fun name -> List.mem name some) all

(* The mistakes that some question of a kind has listed, and those that some
   question of a kind has not. *)
let made : (string * string, unit) Hashtbl.t = Hashtbl.create 64
let spared : (string * string, unit) Hashtbl.t = Hashtbl.create 64

let examine k p (q : Rhema_engine.question) =
  let bearing, shape = match lookup k with Some (_, _, bearing, shape) -> (bearing, shape) | None -> ([], Whole) in
  if q.Rhema_engine.context <> "Numeric" then fail (Printf.sprintf "%s in context %s" k q.Rhema_engine.context);
  match q.Rhema_engine.answers with
  | [] | _ :: _ :: _ -> fail (Printf.sprintf "%s: one answer was expected for %S" k p)
  | [ answer ] -> (
      match reading answer with
      | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
      | got -> (
          if q.Rhema_engine.answer <> answer then fail (Printf.sprintf "%s: the first answer is not the answer, for %S" k p);
          (match shape with
           | Whole -> if not (is_whole got) then fail (Printf.sprintf "%s: the answer %s is not a whole number, for %S" k (show got) p)
           | Below_one ->
               if is_whole got || got.top >= got.bottom then fail (Printf.sprintf "%s: the answer %s is not a fraction below 1, for %S" k (show got) p));
          match expected q with
          | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
          | want, slips ->
              if got <> want then fail (Printf.sprintf "%s: answer %s, worked out %s, for %S" k (show got) (show want) p);
              if List.map fst slips <> bearing then fail (Printf.sprintf "%s: the mistakes worked out are not those of its form" k);
              (* a mistake that has no place in the question, or that comes
                 to the right answer, is not one here *)
              let slips = List.filter_map (fun (name, slip) -> match slip with Some slip when slip <> want -> Some (name, slip) | _ -> None) slips in
              List.iter
                (fun (name, slip) ->
                  (* a marker must not take the mistake for the answer *)
                  if not (told_apart want slip) then
                    fail (Printf.sprintf "%s: %s, worked out %s, is too near the answer %s, for %S" k name (show slip) (show want) p))
                slips;
              let due = List.map fst slips in
              let listed = q.Rhema_engine.mistakes in
              let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) listed in
              List.iter (fun name -> Hashtbl.replace (if List.mem name names then made else spared) (k, name) ()) bearing;
              if names <> due then
                fail
                  (Printf.sprintf "%s: the mistakes listed are [%s], not [%s], for %S" k (String.concat ", " names) (String.concat ", " due) p);
              List.iter
                (fun (m : Rhema_engine.mistaken) ->
                  (* each mistake is described as itself, not as another *)
                  (match List.assoc_opt m.mistake described with
                   | Some text -> if m.description <> text then fail (Printf.sprintf "%s is described as %S, not %S" m.mistake m.description text)
                   | None -> fail ("an unknown mistake is listed: " ^ m.mistake));
                  match m.mistaken_answers with
                  | Some [ value ] -> (
                      match reading value with
                      | exception Failure message -> fail (Printf.sprintf "%s: %s: %s, for %S" k m.mistake message p)
                      | given -> (
                          if given = got then fail (Printf.sprintf "%s: %s gives the right answer, for %S" k m.mistake p);
                          if not (told_apart got given) then
                            fail (Printf.sprintf "%s: %s gives %s, too near the answer %s, for %S" k m.mistake (show given) (show got) p);
                          match List.assoc_opt m.mistake slips with
                          | Some slip when given <> slip ->
                              fail (Printf.sprintf "%s: %s gives %s, worked out %s, for %S" k m.mistake (show given) (show slip) p)
                          | _ -> ()))
                  | _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                listed))

(* A number added to every seed, to try other questions. *)
let seed_offset = 0
(* Price 1 needs the most questions: the load factor is asked with 49 keys
   in one case in 1107 only, in a table of 50 slots. *)
let questions_at cost = if cost = 1 then 56000 else if cost = 2 then 9000 else 8000

let () =
  trials ();
  (* the mistakes of a kind are in the order of their declarations *)
  let declared_order = List.map fst described in
  List.iter
    (fun (k, _, bearing, _) -> if those_of declared_order bearing <> bearing then fail (k ^ ": its mistakes are not in the order of the header"))
    kinds;
  let base = load_file "hashing.rhm" in
  let price_of k = match lookup k with Some (_, price, _, _) -> Some price | None -> None in
  let seen = Hashtbl.create 32 in
  (* a budget below the lowest or above the highest is refused *)
  List.iter
    (fun cost ->
      match Rhema_check.with_initial base "cost" cost with
      | Error _ -> ()
      | Ok spec ->
          for seed = 0 to 19 do
            Random.init (seed + seed_offset);
            match Rhema_engine.generate spec with
            | exception Rhema_engine.Generation_error _ -> ()
            | q -> fail (Printf.sprintf "budget %d gave a question: %s" cost q.Rhema_engine.prompt)
          done)
    [ -1; 0; 4; 5; 6; 9 ];
  (* the grammar as it is written, with the budget it sets itself, gives a
     question of price 2 *)
  for seed = 0 to 199 do
    Random.init (seed + seed_offset);
    match Rhema_engine.generate base with
    | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "the grammar's own budget, seed %d: %s" seed m)
    | q ->
        if price_of (kind q) <> Some 2 || Rhema_engine.consumption q.Rhema_engine.tree "cost" <> 2 then
          fail (Printf.sprintf "the grammar's own budget gave %s, not a question of price 2" (kind q))
  done;
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at cost - 1 do
      Random.init (seed + seed_offset + (100000 * cost));
      match Rhema_engine.generate spec with
      | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "cost %d seed %d: %s" cost seed m)
      | q ->
          let k = kind q and p = q.Rhema_engine.prompt in
          Hashtbl.replace seen k ();
          if price_of k <> Some cost then fail (Printf.sprintf "%s at cost %d" k cost);
          if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
          examine k p q
    done
  done;
  List.iter (fun (k, _, _, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) kinds;
  Hashtbl.iter (fun k () -> if lookup k = None then fail ("a kind the header does not list: " ^ k)) seen;
  (* each mistake is listed on each of its forms; and each that can come to
     the right answer, or has no place in some questions, is seen to be left
     out of a question that is asked all the same *)
  List.iter
    (fun (k, _, bearing, _) ->
      List.iter
        (fun name ->
          if not (Hashtbl.mem made (k, name)) then fail (Printf.sprintf "%s never listed on %s" name k);
          let always =
            List.mem (k, name)
              [ ("load_factor", "ratio_inverted"); ("slots_used", "collisions_given"); ("probes_needed", "steps_only");
                ("total_probes", "steps_only"); ("miss_probes", "whole_table") ]
          in
          if always && Hashtbl.mem spared (k, name) then fail (Printf.sprintf "%s was left out of a question of %s" name k);
          if (not always) && not (Hashtbl.mem spared (k, name)) then
            fail (Printf.sprintf "%s: no question on which %s comes to the right answer was asked" k name))
        bearing)
    kinds;
  (* the answers that can come up came up, but for the rarest, and no other *)
  let rare = [ ("slots_used", "1"); ("longest_chain", "5"); ("total_probes", "14"); ("total_probes", "15") ] in
  Hashtbl.iter
    (fun (label, what) () ->
      if (not (Hashtbl.mem came_up (label, what))) && not (List.mem (label, what) rare) then fail (Printf.sprintf "%s: the answer was never %s" label what))
    possible;
  Hashtbl.iter
    (fun (label, what) () -> if not (Hashtbl.mem possible (label, what)) then fail (Printf.sprintf "%s: the answer %s cannot come up" label what))
    came_up;
  (* in two cases out of three the last key of a table is made from an
     earlier one, and so is the key that is not found; each of the four ways
     of making it is one case in six *)
  List.iter
    (fun (all, some, each, places) ->
      let all_times = times_of all in
      let share what low high =
        let times = times_of what in
        if 100 * times < low * all_times || 100 * times > high * all_times then fail (Printf.sprintf "%s: %d of %d %s" what times all_times all)
      in
      share some 64 73;
      List.iter (fun place -> List.iter (fun turns -> share (each ^ making (place, turns)) 13 21) [ 1; 2 ]) places)
    [ ("tables", "tables whose last key is made from an earlier one", "tables whose last key is ", [ 1; 3 ]);
      ("searches for a key that is not there", "searches for a key made from an earlier one", "searches for a key that is ", [ 2; 4 ]) ];
  (* every choice the grammar offers came up, and nothing else *)
  List.iter
    (fun (label, choices) ->
      List.iter (fun what -> if not (Hashtbl.mem asked (label, what)) then fail (label ^ ": never asked with " ^ what)) choices)
    offered;
  let offered_set = Hashtbl.create 2048 in
  List.iter (fun (label, choices) -> List.iter (fun what -> Hashtbl.replace offered_set (label, what) ()) choices) offered;
  Hashtbl.iter
    (fun (label, what) () ->
      if not (List.mem_assoc label offered) then fail ("nothing is known of what is offered for " ^ label)
      else if not (Hashtbl.mem offered_set (label, what)) then fail (label ^ ": asked with " ^ what))
    asked;
  if !failures = 0 then print_endline "Rhema hashing tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d hashing test(s) failed." !failures);
    exit 1
  end
