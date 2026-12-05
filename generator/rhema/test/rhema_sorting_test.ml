(* Independent checks for sorting.rhm. Every question is matched against the
   whole sentence of its form, the list and the numbers are read back from it
   as they are printed, and the answer is found again by really running the
   method that the sentence describes on that list, never with the counts of
   larger numbers in front, the ranks, the carried maxima, the table of
   compared pairs or the chain of middles that the grammar uses:

   insertion_shifts the list is put in an array and insertion sort is run on
                    it, number by number; every time a number in front is
                    copied one place to the right, a move is counted for the
                    number that is being put in its place. The answer is the
                    count kept for the number named, which is looked for in
                    the list.
   pivot_position   the array is really split about its first number: the
                    smaller numbers are exchanged to the front one by one and
                    the pivot is exchanged into the gap; the array is then
                    searched for it. A second split, which keeps the order of
                    the two groups, must put it at the same position.
   after_one_pass, after_two_passes
                    one pass, or two, of bubble sort is run on the array from
                    its first place to its last, two neighbours being
                    exchanged where the left one is the larger; the answer is
                    read off the array.
   bubble_exchanges bubble sort is run pass after pass until a pass makes no
                    exchange, and the exchanges are counted as they are made.
   insertion_state  insertion sort is run and stopped when it has dealt with
                    four numbers; the answer is read off the array.
   merge_comparisons
                    the two printed lists are really merged: the first
                    numbers left are compared, the smaller is taken, and a
                    comparison is counted each time, until one list is used
                    up.
   probe_count      a sorted array of that many different numbers is written
                    out, and binary search looks in it for the number at the
                    position named: lo and hi bound the part that is left,
                    the middle is half of lo + hi rounded down, and the
                    search goes left or right by comparing the number there
                    with the one looked for. The positions looked at are
                    listed and counted.
   selection_state  selection sort is run for two steps on the array, each
                    step looking for the smallest number from its place on
                    and exchanging it with the number there.
   bubble_passes    bubble sort is run as above, and its passes are counted,
                    the one that makes no exchange with them.
   quicksort_comparisons
                    quicksort is run on the list by a recursive function: the
                    first number of a part is compared with each of the
                    others, one comparison written down each time, the
                    smaller and the larger go to two lists in the order they
                    had, and both are sorted in the same way. The comparisons
                    written down are counted.

   At start-up the working is tried: on examples worked by hand, and on every
   one of the 720 orders of six numbers. There bubble sort, insertion sort,
   selection sort and quicksort must all give the same sorted list; the
   exchanges of bubble sort and the moves of insertion sort must both be the
   pairs that stand out of order, counted pair by pair; the moves for one
   number must be the larger numbers in front of it; the passes of bubble
   sort that make an exchange must be the most larger numbers that any number
   has in front; the two ways of splitting must agree, on the rank of the
   first number; the list after one, two, ... passes must end with its
   largest numbers in order, and the list after some steps of selection sort
   must begin with its smallest; the comparisons of quicksort must be the
   pairs of which no number in front of the earlier one lies between the two
   (the promise of the grammar's comment), and as many as the steps down that
   the numbers take when they are put one by one into a binary search tree.
   Two sorted lists of four and of three numbers are merged in each of the 35
   ways there are to deal seven numbers to them: the comparisons must be 7
   less the numbers that are larger than the largest number of the other
   list. Binary search is run for every position of every list of 1 to 70
   numbers: it finds each, never looks at a position twice, takes the left
   one of two middles, and needs at most four positions for 8 to 15 numbers
   and five for 16 to 31, both of which some position does need.

   The mistakes are found again by doing what their descriptions say.
   smaller_counted counts the numbers in front that are still in front when
   the number named has been put in its place. all_moved counts every number
   in front of the number named in the list. larger_counted splits the list
   the other way round, the larger numbers in front, and gives the place of
   the first number; one_not_added counts the numbers in front of it after
   the right split. not_carried compares each pair of neighbours as they
   stand in the printed list and writes the smaller at the left place.
   whole_sort sorts the whole list and reads the position off it.
   neighbours_only counts the neighbours of the printed list that are out of
   order; out_of_place_counted lays the list beside the sorted one and counts
   the places where they differ. untouched reads the position off the printed
   list. all_pairs counts the pairs of a number of one list and a number of
   the other; lengths_added counts the numbers of both lists; most_assumed
   merges four and three numbers in all 35 ways and takes the most
   comparisons. worst_case_given searches for every position of the list and
   takes the most positions looked at; linear_search looks along the array
   from position 1 until it meets the number. one_step_only runs selection
   sort for one step, one_pass_only bubble sort for one pass.
   last_pass_forgotten counts the passes that make an exchange; all_passes
   counts the numbers but one. always_worst runs quicksort on the sorted
   list, where every pair is compared; first_split_only counts the
   comparisons that are written down when the first split is done. A mistake
   is listed exactly where its value is not the right answer, in the order of
   the declarations, described word for word as the grammar declares it.

   The promises of the comments are pinned: the six numbers of a list are all
   different; the two lists that are merged are sorted, of four and three
   numbers, seven different numbers in all; a list for binary search has 8 to
   31 numbers and the position looked for is one of its own; positions are
   counted from 1 and lists are sorted from the smallest number up; twenty
   mistakes are declared.

   Every answer is a whole number, and the engine writes a whole number so
   that WeBWorK takes no other whole number for it; so a mistaken answer need
   only be another number and, below 1000, more than 0.2% away. Every answer
   and every mistaken answer here lies between 0 and 99 (which is checked
   for each question), and any two different whole numbers of that range are
   told apart (which is tried for every pair at start-up): no question can
   break the rule.

   For every question: there is one blank, the context is Numeric, the answer
   is one whole number. Every kind must come up at its price and at no other,
   the budget must be spent, the grammar's own budget must give a question of
   price 2, and a budget outside 1 to 3 must give no question.

   What each form is asked with is pinned: every choice must come up, and
   nothing else. Each of the six numbers of a list is 10 to 99, at each of
   the six places, in each of the nine forms that have a list, and no place
   is drawn from another: for every two places, every pair of tens (1 to 9
   and 1 to 9) must come up. Insertion sort is asked about the fourth, fifth
   or sixth number; the list after one pass is asked at positions 1 to 5,
   after two passes at 1 to 4, after four numbers of insertion sort at 1 to
   4, and after two steps of selection sort at 3 to 6. The first list of a
   merge begins with 10 to 30 and goes up by steps of 2 to 15; the second
   begins with 10 to 40 and goes up by steps of 2 to 20; no step is drawn
   from another, so every pair of steps of a list must come up. A list for
   binary search has 8 to 31 numbers, and every position of every such list
   must be looked for.
   The answers that can come up must come up, and no other: for the forms
   with a list, every answer (or, where a number of the list is the answer,
   every rank of it among the six, at every position asked) that the 720
   orders give, wherever the share of the orders that give it lets twelve
   questions or more of those generated be expected to (so not the sorted
   list where a form is asked fewer than 8640 times); for a merge, 3 to 6
   comparisons; for binary search, 1 to 5 positions. The weights of the forms
   are not pinned. *)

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

let whole = function
  | Rhema_engine.Num n when Rhema_number.is_integer n -> Some n.Rhema_number.numerator
  | _ -> None

let range first last = List.init (max 0 (last - first + 1)) (fun i -> first + i)
let size = List.length
let count_if f list = size (List.filter f list)
let total = List.fold_left ( + ) 0
let largest = List.fold_left max min_int
let all_different list = size (List.sort_uniq compare list) = size list

(* A piece of work is done once for each thing it is asked of, and kept. *)
let remembered work =
  let known = Hashtbl.create 64 in
  fun key ->
    match Hashtbl.find_opt known key with
    | Some result -> result
    | None ->
        let result = work key in
        Hashtbl.replace known key result;
        result

(* Whether WeBWorK tells a mistaken answer from a right answer that is a
   whole number: the engine writes such an answer so that no other whole
   number passes for it, with a relative tolerance below 1000; so the mistake
   is another number and, below 1000, more than 0.2% away. *)
let told_apart right slip =
  slip <> right && (abs right >= 1000 || float_of_int (abs (slip - right)) > 0.002 *. float_of_int (abs right))

(* ---- Reading a question ---- *)

(* The pattern of a prompt is the whole sentence, with a group wherever a
   number stands. A number is written without a sign and without a leading
   zero; no form prints a zero. *)
let words = Str.quote
let a_number = "\\([1-9][0-9]*\\)"
let listed count = String.concat (words ", ") (List.init count (fun _ -> a_number))

(* The pattern of each form is made into a machine once. *)
let machine = remembered Str.regexp

let numbers_of count pattern text =
  if Str.string_match (machine pattern) text 0 && Str.match_end () = String.length text then
    List.init count (fun n -> int_of_string (Str.matched_group (n + 1) text))
  else failwith "the wording is not the expected one"

(* ---- Lists of numbers ---- *)

(* Positions are counted from 1. *)
let at place numbers =
  if place < 1 || place > size numbers then failwith "no such position in the list";
  List.nth numbers (place - 1)

let place_of number numbers =
  match List.filter (fun place -> at place numbers = number) (range 1 (size numbers)) with
  | [ place ] -> place
  | _ -> failwith "the number does not stand once in the list"

(* The numbers that stand in front of a number of the list. *)
let in_front number numbers = List.filteri (fun i _ -> i + 1 < place_of number numbers) numbers

(* Whether a list goes up from each number to the next. *)
let rec in_order = function a :: (b :: _ as rest) -> a < b && in_order rest | _ -> true

(* The place that a number would have in the sorted list: one more than the
   numbers below it. *)
let rank number numbers = 1 + count_if (fun other -> other < number) numbers

(* The pairs that stand out of order, the larger number in front, counted
   pair by pair. *)
let pairs_out_of_order numbers =
  let row = Array.of_list numbers and found = ref 0 in
  for i = 0 to Array.length row - 1 do
    for j = i + 1 to Array.length row - 1 do
      if row.(i) > row.(j) then incr found
    done
  done;
  !found

(* The neighbours that stand out of order. *)
let rec neighbours_out_of_order = function
  | a :: (b :: _ as rest) -> (if a > b then 1 else 0) + neighbours_out_of_order rest
  | _ -> 0

(* The places at which two lists of one length differ. *)
let places_that_differ one other =
  if size one <> size other then failwith "two lists of different lengths";
  total (List.map2 (fun a b -> if a = b then 0 else 1) one other)

let exchange row a b =
  let kept = row.(a) in
  row.(a) <- row.(b);
  row.(b) <- kept

(* ---- Bubble sort ---- *)

(* One pass over the array from left to right: two neighbours are exchanged
   where the left one is the larger. The exchanges made are counted. *)
let one_pass row =
  let made = ref 0 in
  for i = 0 to Array.length row - 2 do
    if row.(i) > row.(i + 1) then begin
      exchange row i (i + 1);
      incr made
    end
  done;
  !made

(* The list after a number of passes. *)
let after_passes count numbers =
  let row = Array.of_list numbers in
  for _ = 1 to count do
    ignore (one_pass row)
  done;
  Array.to_list row

(* Bubble sort run until a pass makes no exchange: the list it leaves, the
   exchanges it made, the passes it made (the last one with them), and those
   of them that made an exchange. *)
type bubbled = { sorted : int list; exchanges : int; passes : int; busy : int }

let bubble_sort numbers =
  let row = Array.of_list numbers in
  let rec go exchanges busy =
    if busy > 1000 then failwith "bubble sort does not stop";
    let made = one_pass row in
    if made = 0 then { sorted = Array.to_list row; exchanges; passes = busy + 1; busy } else go (exchanges + made) (busy + 1)
  in
  go 0 0

(* The whole list sorted, for the mistake that sorts it all. *)
let sorted_list numbers =
  let sorted = (bubble_sort numbers).sorted in
  if (not (in_order sorted)) || List.sort compare sorted <> List.sort compare numbers then failwith "bubble sort did not sort the list";
  sorted

(* Each pair of neighbours compared as it stands in the list, nothing being
   carried along: the smaller of the two is written at the left place and the
   larger at the right one, where the next pair writes over it. *)
let pairs_as_they_stood numbers =
  let from = Array.of_list numbers in
  let row = Array.copy from in
  for i = 0 to Array.length from - 2 do
    row.(i) <- min from.(i) from.(i + 1);
    row.(i + 1) <- max from.(i) from.(i + 1)
  done;
  Array.to_list row

(* ---- Insertion sort ---- *)

(* Insertion sort run on an array until it has dealt with a number of its
   numbers: the list as it then is and, for each number in the order of the
   list, the numbers that moved one place to the right to make room for it
   and the numbers in front of it that stayed where they were. *)
type inserted = { state : int list; moved : int list; stayed : int list }

let insertion_sort ?(dealt = max_int) numbers =
  let row = Array.of_list numbers in
  let count = Array.length row in
  let moved = Array.make count 0 and stayed = Array.make count 0 in
  for i = 1 to min dealt count - 1 do
    let held = row.(i) and place = ref i in
    while !place > 0 && row.(!place - 1) > held do
      row.(!place) <- row.(!place - 1);
      decr place;
      moved.(i) <- moved.(i) + 1
    done;
    row.(!place) <- held;
    stayed.(i) <- !place
  done;
  { state = Array.to_list row; moved = Array.to_list moved; stayed = Array.to_list stayed }

(* ---- Selection sort ---- *)

(* Selection sort run for a number of steps: each step looks for the smallest
   number from its place on and exchanges it with the number at that place. *)
let selection_sort ?(steps = max_int) numbers =
  let row = Array.of_list numbers in
  let count = Array.length row in
  for first = 0 to min steps (count - 1) - 1 do
    let least = ref first in
    for i = first + 1 to count - 1 do
      if row.(i) < row.(!least) then least := i
    done;
    exchange row first !least
  done;
  Array.to_list row

(* ---- Splitting about the first number ---- *)

(* The array split in place about its first number: a smaller number (with
   `larger_first`, a larger one) is exchanged to the front part as it is met,
   and the pivot is exchanged into the gap behind that part. The array after
   it, and the position of the pivot. *)
let split_in_place ?(larger_first = false) numbers =
  let row = Array.of_list numbers in
  if Array.length row = 0 then failwith "nothing to split";
  let pivot = row.(0) and last_in_front = ref 0 in
  for i = 1 to Array.length row - 1 do
    if (if larger_first then row.(i) > pivot else row.(i) < pivot) then begin
      incr last_in_front;
      exchange row !last_in_front i
    end
  done;
  exchange row 0 !last_in_front;
  let after = Array.to_list row in
  (after, place_of pivot after)

(* A list split about its first number, each group in the order it had. Every
   other number is compared with the pivot once, and each comparison is
   written down: the pivot and the number compared with it. *)
let split written = function
  | [] -> failwith "nothing to split"
  | pivot :: others ->
      let smaller, larger =
        List.fold_left
          (fun (smaller, larger) other ->
            written := (pivot, other) :: !written;
            if other < pivot then (other :: smaller, larger) else (smaller, other :: larger))
          ([], []) others
      in
      (List.rev smaller, pivot, List.rev larger)

(* ---- Quicksort ---- *)

(* Quicksort as the question describes it: the list sorted, the comparisons
   made, each written as the pivot and the other number, and how many of them
   the first split made. *)
type quicksorted = { in_the_end : int list; compared : (int * int) list; first_split : int }

let quicksort numbers =
  let written = ref [] and first_split = ref (-1) in
  let rec sort part =
    match part with
    | [] | [ _ ] -> part
    | _ ->
        let smaller, pivot, larger = split written part in
        if !first_split < 0 then first_split := size !written;
        let front = sort smaller in
        front @ (pivot :: sort larger)
  in
  let in_the_end = sort numbers in
  { in_the_end; compared = List.rev !written; first_split = max 0 !first_split }

(* The steps down that the numbers take when they are put one by one, in
   their order, into a binary search tree. *)
type tree = Empty | Node of tree * int * tree

let steps_into_search_tree numbers =
  let steps = ref 0 in
  let rec planted number = function
    | Empty -> Node (Empty, number, Empty)
    | Node (l, other, r) ->
        incr steps;
        if number < other then Node (planted number l, other, r) else Node (l, other, planted number r)
  in
  ignore (List.fold_left (fun tree number -> planted number tree) Empty numbers);
  !steps

(* ---- Merging ---- *)

(* Two sorted lists merged: the first numbers left are compared and the
   smaller is taken, until one list is used up; what is left of the other is
   taken as it is. The merged list, and the comparisons made. *)
let merge left right =
  let rec go left right taken made =
    match (left, right) with
    | [], rest | rest, [] -> (List.rev_append taken rest, made)
    | a :: left', b :: right' -> if a < b then go left' right (a :: taken) (made + 1) else go left right' (b :: taken) (made + 1)
  in
  go left right [] 0

(* Every way of dealing the numbers of a list to two lists, the first getting
   a number of them, each list keeping the order. *)
let rec dealt count = function
  | [] -> if count = 0 then [ ([], []) ] else []
  | first :: rest ->
      (if count > 0 then List.map (fun (one, other) -> (first :: one, other)) (dealt (count - 1) rest) else [])
      @ List.map (fun (one, other) -> (one, first :: other)) (dealt count rest)

(* The most comparisons that the merge of two lists of these lengths can
   need: every way of dealing that many numbers to them is merged. *)
let most_comparisons =
  remembered (fun (one, other) ->
      if one < 1 || other < 1 || one + other > 12 then failwith "lists out of reach";
      largest (List.map (fun (left, right) -> snd (merge left right)) (dealt one (range 1 (one + other)))))

(* ---- Searching ---- *)

(* A sorted array of a number of different numbers at the positions from 1;
   place 0 is not used. *)
let sorted_row =
  remembered (fun count ->
      if count < 1 || count > 200 then failwith "a list out of reach";
      Array.init (count + 1) (fun place -> if place = 0 then min_int else 7 + (3 * place) + (place * place mod 3)))

(* Binary search for a number in a sorted array: lo and hi bound the part
   that is left, and the middle position, the left one of two middles, is
   looked at. The positions looked at, in their order. *)
let binary_search row sought =
  let rec look lo hi seen =
    if lo > hi then failwith "the number is not in the list"
    else begin
      let middle = (lo + hi) / 2 in
      if row.(middle) = sought then List.rev (middle :: seen)
      else if row.(middle) < sought then look (middle + 1) hi (middle :: seen)
      else look lo (middle - 1) (middle :: seen)
    end
  in
  look 1 (Array.length row - 1) []

(* The positions looked at one after another from the left. *)
let linear_search row sought =
  let rec look place =
    if place >= Array.length row then failwith "the number is not in the list"
    else if row.(place) = sought then range 1 place
    else look (place + 1)
  in
  look 1

(* The most positions that binary search looks at in a list of a length. *)
let most_positions =
  remembered (fun count ->
      let row = sorted_row count in
      largest (List.map (fun place -> size (binary_search row row.(place))) (range 1 count)))

(* ---- What each form was asked with ---- *)

let asked : (string * string, unit) Hashtbl.t = Hashtbl.create 8192
let note label what = Hashtbl.replace asked (label, what) ()
let pair a b = Printf.sprintf "%d %d" a b

(* The answers that came up: for a form whose answer is a count, the answer
   (after the position asked about, or 0); for a form whose answer is a
   number of the list, the position asked and the rank of the answer. *)
let came_up : (string * string, unit) Hashtbl.t = Hashtbl.create 256

(* The positions that each form with a list asks about; 0 where it asks about
   the whole list. *)
let positions_asked =
  [ ("insertion_shifts", range 4 6); ("pivot_position", [ 0 ]); ("after_one_pass", range 1 5); ("bubble_exchanges", [ 0 ]);
    ("insertion_state", range 1 4); ("selection_state", range 3 6); ("bubble_passes", [ 0 ]); ("quicksort_comparisons", [ 0 ]);
    ("after_two_passes", range 1 4) ]

(* The tens of the numbers at two places of a list that came up together, for
   each form with a list and each of the fifteen pairs of places. *)
let forms_with_list = List.map fst positions_asked
let tens_together = Array.make (size forms_with_list * 15 * 81) false

let form_index k =
  let rec at place = function [] -> failwith ("not a form with a list: " ^ k) | other :: rest -> if other = k then place else at (place + 1) rest in
  at 0 forms_with_list

let note_tens k numbers =
  let row = Array.of_list numbers and form = form_index k and pair_of_places = ref 0 in
  for i = 0 to Array.length row - 2 do
    for j = i + 1 to Array.length row - 1 do
      if !pair_of_places < 15 && min row.(i) row.(j) >= 10 && max row.(i) row.(j) <= 99 then
        tens_together.((((form * 15) + !pair_of_places) * 81) + (((row.(i) / 10) - 1) * 9) + (row.(j) / 10) - 1) <- true;
      incr pair_of_places
    done
  done

(* Every choice the grammar offers, form by form. *)
let offered =
  let pairs firsts seconds = List.concat_map (fun a -> List.map (pair a) seconds) firsts in
  let with_list (k, positions) =
    (k, pairs (range 1 6) (range 10 99) @ List.concat_map (fun place -> if place = 0 then [] else [ Printf.sprintf "at %d" place ]) positions)
  in
  let named name values = List.map (fun value -> Printf.sprintf "%s %d" name value) values in
  List.map with_list positions_asked
  @ [ ( "merge_comparisons",
        named "first" (range 10 30)
        @ List.concat_map (fun step -> named step (range 2 15)) [ "second by"; "third by"; "fourth by" ]
        @ named "other first" (range 10 40)
        @ List.concat_map (fun step -> named step (range 2 20)) [ "other second by"; "other third by" ]
        @ List.concat_map (fun steps -> List.map (fun both -> steps ^ " " ^ both) (pairs (range 2 15) (range 2 15))) [ "steps 1 2"; "steps 1 3"; "steps 2 3" ]
        @ List.map (fun both -> "other steps " ^ both) (pairs (range 2 20) (range 2 20)) );
      ("probe_count", List.concat_map (fun count -> pairs [ count ] (range 1 count)) (range 8 31)) ]

(* ---- The answer of each form, found again ---- *)

let list_text = words "[`" ^ listed 6 ^ words "`]"
let bubble_text = "exchanging two neighbours whenever the left one is the larger"
let insertion_text = " from left to right and puts each number in its place among those in front of it. "

(* The right answer of a form that has a list of six numbers, and the answers
   of the mistakes it is open to, from the list and the position asked about
   (0 where the whole list is asked about); and what is kept of the answer to
   see that every answer comes up. *)
let of_list k numbers place =
  let ranked answer = pair place (rank answer numbers) and counted answer = pair place answer in
  match k with
  | "insertion_shifts" ->
      let number = at place numbers in
      let run = insertion_sort numbers in
      let moved = at place run.moved in
      (moved, [ ("smaller_counted", at place run.stayed); ("all_moved", size (in_front number numbers)) ], counted moved)
  | "pivot_position" ->
      let pivot = at 1 numbers in
      let after, stands = split_in_place numbers in
      (* the smaller numbers stand in front of it and the larger ones behind *)
      List.iteri
        (fun i other -> if (i + 1 < stands && other >= pivot) || (i + 1 > stands && other <= pivot) then failwith "the list is not split about its first number")
        after;
      let smaller, _, larger = split (ref []) numbers in
      if place_of pivot (smaller @ (pivot :: larger)) <> stands then failwith "two ways of splitting put the first number at different positions";
      let _, the_other_way = split_in_place ~larger_first:true numbers in
      (stands, [ ("larger_counted", the_other_way); ("one_not_added", size (in_front pivot after)) ], counted stands)
  | "after_one_pass" ->
      let answer = at place (after_passes 1 numbers) in
      (answer, [ ("not_carried", at place (pairs_as_they_stood numbers)); ("whole_sort", at place (sorted_list numbers)) ], ranked answer)
  | "bubble_exchanges" ->
      let run = bubble_sort numbers in
      if not (in_order run.sorted) then failwith "bubble sort did not sort the list";
      ( run.exchanges,
        [ ("neighbours_only", neighbours_out_of_order numbers); ("out_of_place_counted", places_that_differ numbers run.sorted) ],
        counted run.exchanges )
  | "insertion_state" ->
      let answer = at place (insertion_sort ~dealt:4 numbers).state in
      (answer, [ ("whole_sort", at place (sorted_list numbers)); ("untouched", at place numbers) ], ranked answer)
  | "selection_state" ->
      let answer = at place (selection_sort ~steps:2 numbers) in
      (answer, [ ("whole_sort", at place (sorted_list numbers)); ("one_step_only", at place (selection_sort ~steps:1 numbers)) ], ranked answer)
  | "bubble_passes" ->
      let run = bubble_sort numbers in
      (run.passes, [ ("last_pass_forgotten", run.busy); ("all_passes", size numbers - 1) ], counted run.passes)
  | "quicksort_comparisons" ->
      let run = quicksort numbers in
      if not (in_order run.in_the_end) then failwith "quicksort did not sort the list";
      let made = size run.compared in
      (made, [ ("always_worst", size (quicksort (sorted_list numbers)).compared); ("first_split_only", run.first_split) ], counted made)
  | "after_two_passes" ->
      let answer = at place (after_passes 2 numbers) in
      (answer, [ ("whole_sort", at place (sorted_list numbers)); ("one_pass_only", at place (after_passes 1 numbers)) ], ranked answer)
  | k -> failwith ("not a form with a list: " ^ k)

(* The six numbers of a list as they are printed. *)
let six k numbers =
  if size numbers <> 6 then failwith "six numbers were expected";
  if not (all_different numbers) then failwith "the six numbers are not all different";
  List.iteri (fun i number -> note k (pair (i + 1) number)) numbers;
  note_tens k numbers

(* The first six of the numbers read, and the others. *)
let rec cut count list =
  if count = 0 then ([], list)
  else match list with [] -> failwith "too few numbers" | first :: rest -> let front, back = cut (count - 1) rest in (first :: front, back)

(* The right answer of a question and the answers of the mistakes its form
   is open to, in the order of their declarations, all found again from the
   prompt. A mistake whose answer is the right one is not to be listed. *)
let expected (q : Rhema_engine.question) =
  let p = q.Rhema_engine.prompt in
  let k = kind q in
  (* a form with a list: what stands before the list, what stands after it,
     and how many numbers follow the six *)
  let with_list before after others =
    let numbers, rest = cut 6 (numbers_of (6 + others) (words before ^ list_text ^ after) p) in
    six k numbers;
    (numbers, rest)
  in
  let answered numbers place =
    if place <> 0 then note k (Printf.sprintf "at %d" place);
    let answer, slips, kept = of_list k numbers place in
    Hashtbl.replace came_up (k, kept) ();
    (answer, slips)
  in
  let asked_at numbers = function [ place ] -> answered numbers place | _ -> failwith "a position was expected" in
  match k with
  | "insertion_shifts" -> (
      match
        with_list "Insertion sort works through the list "
          (words (insertion_text ^ "When it comes to [`") ^ a_number ^ words "`], how many numbers move one place to the right to make room for it?")
          1
      with
      | numbers, [ number ] -> answered numbers (place_of number numbers)
      | _ -> failwith "a number of the list was expected")
  | "pivot_position" -> (
      match
        with_list "The list "
          (words " is split about its first number, [`" ^ a_number
          ^ words "`]: the smaller numbers are put in front of it and the larger ones behind it. At which position of the list, counted from [`1`], does [`"
          ^ a_number ^ words "`] then stand?")
          2
      with
      | numbers, [ first; again ] ->
          if first <> at 1 numbers || again <> first then failwith "the number named is not the first of the list";
          answered numbers 0
      | _ -> failwith "the first number was expected twice")
  | "after_one_pass" ->
      let numbers, rest =
        with_list "One pass of bubble sort goes through the list "
          (words (" from left to right, " ^ bubble_text ^ ". Which number stands at position [`") ^ a_number ^ words "`] after this one pass?")
          1
      in
      asked_at numbers rest
  | "bubble_exchanges" ->
      let numbers, _ =
        with_list "Bubble sort sorts the list " (words (" by " ^ bubble_text ^ ", until none is left. How many exchanges does it make in all?")) 0
      in
      answered numbers 0
  | "insertion_state" ->
      let numbers, rest =
        with_list "Insertion sort works through the list "
          (words (insertion_text ^ "Which number stands at position [`")
          ^ a_number
          ^ words "`] when it has dealt with the first four numbers and not yet with the last two?")
          1
      in
      asked_at numbers rest
  | "merge_comparisons" -> (
      match
        numbers_of 7
          (words "The sorted lists [`" ^ listed 4 ^ words "`] and [`" ^ listed 3
          ^ words
              "`] are merged into one sorted list: the first numbers that are left of the two lists are compared and the smaller is \
               taken, until one list is used up, and what is left of the other is taken as it is. How many comparisons are made?")
          p
      with
      | [ a; b; c; d; e; f; g ] ->
          let left = [ a; b; c; d ] and right = [ e; f; g ] in
          if not (in_order left && in_order right) then failwith "the lists to merge are not sorted";
          if not (all_different (left @ right)) then failwith "the seven numbers are not all different";
          note k (Printf.sprintf "first %d" a);
          note k (Printf.sprintf "second by %d" (b - a));
          note k (Printf.sprintf "third by %d" (c - b));
          note k (Printf.sprintf "fourth by %d" (d - c));
          note k (Printf.sprintf "other first %d" e);
          note k (Printf.sprintf "other second by %d" (f - e));
          note k (Printf.sprintf "other third by %d" (g - f));
          note k ("steps 1 2 " ^ pair (b - a) (c - b));
          note k ("steps 1 3 " ^ pair (b - a) (d - c));
          note k ("steps 2 3 " ^ pair (c - b) (d - c));
          note k ("other steps " ^ pair (f - e) (g - f));
          let merged, made = merge left right in
          if (not (in_order merged)) || size merged <> 7 then failwith "the merged list is not the seven numbers in order";
          Hashtbl.replace came_up (k, pair 0 made) ();
          let pairs = List.concat_map (fun one -> List.map (fun other -> (one, other)) right) left in
          (made, [ ("all_pairs", size pairs); ("lengths_added", size left + size right); ("most_assumed", most_comparisons (size left, size right)) ])
      | _ -> failwith "seven numbers were expected")
  | "probe_count" -> (
      match
        numbers_of 3
          (words "A sorted list holds [`" ^ a_number ^ words "`] different numbers at the positions [`1`] to [`" ^ a_number
          ^ words
              "`]. Binary search looks at the middle position of the part that is left, the left one of two middles, and goes on with \
               the half that can hold the number it looks for. How many positions does it look at to find the number that stands at \
               position [`"
          ^ a_number ^ words "`], counting that position?")
          p
      with
      | [ count; last; place ] ->
          if last <> count then failwith "the last position is not the length of the list";
          if count < 8 || count > 31 then failwith "the list has not 8 to 31 numbers";
          if place > count then failwith "the position is not one of the list";
          note k (pair count place);
          let row = sorted_row count in
          let looked_at = binary_search row row.(place) in
          if at (size looked_at) looked_at <> place then failwith "binary search did not end at the position";
          Hashtbl.replace came_up (k, pair 0 (size looked_at)) ();
          (size looked_at, [ ("worst_case_given", most_positions count); ("linear_search", size (linear_search row row.(place))) ])
      | _ -> failwith "three numbers were expected")
  | "selection_state" ->
      let numbers, rest =
        with_list "Selection sort sorts the list "
          (words
             ": it exchanges the smallest number with the first, then the smallest of the others with the second, and so on. Which \
              number stands at position [`"
          ^ a_number ^ words "`] after its first two steps?")
          1
      in
      asked_at numbers rest
  | "bubble_passes" ->
      let numbers, _ =
        with_list "Bubble sort passes over the list "
          (words
             (" again and again, each time from left to right, " ^ bubble_text
            ^ ". It stops after the first pass that makes no exchange. How many passes does it make?"))
          0
      in
      answered numbers 0
  | "quicksort_comparisons" ->
      let numbers, _ =
        with_list "Quicksort sorts the list "
          (words
             ". The pivot of a part is always its first number: every other number of the part is compared with it once, the smaller \
              numbers go in front of it and the larger ones behind it, each group in the order it had, and the two groups are sorted \
              in the same way. A part of one number needs no comparison. How many comparisons are made in all?")
          0
      in
      answered numbers 0
  | "after_two_passes" ->
      let numbers, rest =
        with_list "Bubble sort passes over the list "
          (words (" from left to right, " ^ bubble_text ^ ". Which number stands at position [`") ^ a_number ^ words "`] after two such passes?")
          1
      in
      asked_at numbers rest
  | k -> failwith ("unknown kind " ^ k)

(* ---- The working of this file, tried on examples ---- *)

(* Every order of the items of a list, which are all different. *)
let rec orders = function
  | [] -> [ [] ]
  | list ->
      List.concat_map (fun first -> List.map (fun rest -> first :: rest) (orders (List.filter (fun x -> x <> first) list))) list

let six_numbers = [ 14; 27; 35; 52; 68; 91 ]

(* What the 720 orders of six numbers give in the forms that have a list, at
   each position that the form asks about: the answers that can come up, each
   with the share of the orders and positions that give it. *)
let answers_of_six =
  let all = orders six_numbers in
  List.concat_map
    (fun (k, positions) ->
      let given = List.concat_map (fun numbers -> List.map (fun place -> let _, _, kept = of_list k numbers place in kept) positions) all in
      List.map
        (fun kept -> (k, kept, float_of_int (count_if (fun other -> other = kept) given) /. float_of_int (size given)))
        (List.sort_uniq compare given))
    positions_asked

let can_come_up k kept = List.exists (fun (form, answer, _) -> form = k && answer = kept) answers_of_six

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  let every list condition = List.for_all condition list in
  (* lists written by hand *)
  let example = [ 5; 2; 4; 6; 1; 3 ] in
  expect "positions" (at 1 example = 5 && at 6 example = 3 && place_of 6 example = 4 && in_front 6 example = [ 5; 2; 4 ] && in_front 5 example = []);
  expect "a position that is not there is refused"
    (refused (fun () -> at 0 example) && refused (fun () -> at 7 example) && refused (fun () -> place_of 7 example) && refused (fun () -> place_of 1 [ 1; 2; 1 ]));
  expect "order" (in_order [ 1; 2; 5 ] && (not (in_order [ 1; 5; 2 ])) && (not (in_order [ 1; 1 ])) && in_order [] && in_order [ 3 ]);
  expect "ranks" (List.map (fun number -> rank number example) example = [ 5; 2; 4; 6; 1; 3 ]);
  expect "pairs out of order" (pairs_out_of_order example = 9 && pairs_out_of_order [ 1; 2; 3 ] = 0 && pairs_out_of_order [ 3; 2; 1 ] = 3);
  expect "neighbours out of order" (neighbours_out_of_order example = 2 && neighbours_out_of_order [ 3; 2; 1 ] = 2 && neighbours_out_of_order [ 7 ] = 0);
  expect "places that differ" (places_that_differ example [ 1; 2; 3; 4; 5; 6 ] = 5 && places_that_differ [ 1; 2 ] [ 1; 2 ] = 0 && refused (fun () -> places_that_differ [ 1 ] []));
  (* bubble sort, pass by pass *)
  expect "one pass" (after_passes 1 example = [ 2; 4; 5; 1; 3; 6 ] && after_passes 0 example = example);
  expect "two and more passes"
    (after_passes 2 example = [ 2; 4; 1; 3; 5; 6 ] && after_passes 3 example = [ 2; 1; 3; 4; 5; 6 ] && after_passes 4 example = [ 1; 2; 3; 4; 5; 6 ]);
  expect "bubble sort" (bubble_sort example = { sorted = [ 1; 2; 3; 4; 5; 6 ]; exchanges = 9; passes = 5; busy = 4 });
  expect "bubble sort of a sorted list" (bubble_sort [ 1; 2; 3 ] = { sorted = [ 1; 2; 3 ]; exchanges = 0; passes = 1; busy = 0 });
  expect "bubble sort with the smallest number last" (bubble_sort [ 2; 3; 4; 1 ] = { sorted = [ 1; 2; 3; 4 ]; exchanges = 3; passes = 4; busy = 3 });
  expect "pairs as they stood" (pairs_as_they_stood example = [ 2; 2; 4; 1; 1; 3 ] && pairs_as_they_stood [ 9; 8; 7 ] = [ 8; 7; 8 ]);
  (* insertion sort *)
  expect "insertion sort"
    (insertion_sort example = { state = [ 1; 2; 3; 4; 5; 6 ]; moved = [ 0; 1; 1; 0; 4; 3 ]; stayed = [ 0; 0; 1; 3; 0; 2 ] });
  expect "insertion sort stopped"
    ((insertion_sort ~dealt:4 example).state = [ 2; 4; 5; 6; 1; 3 ]
    && (insertion_sort ~dealt:1 example).state = example
    && (insertion_sort ~dealt:5 example).state = [ 1; 2; 4; 5; 6; 3 ]);
  (* selection sort *)
  expect "selection sort, step by step"
    (selection_sort ~steps:1 example = [ 1; 2; 4; 6; 5; 3 ]
    && selection_sort ~steps:2 example = [ 1; 2; 4; 6; 5; 3 ]
    && selection_sort ~steps:3 example = [ 1; 2; 3; 6; 5; 4 ]
    && selection_sort ~steps:0 example = example
    && selection_sort example = [ 1; 2; 3; 4; 5; 6 ]);
  expect "selection sort, both steps exchanging"
    (selection_sort ~steps:1 [ 4; 6; 1; 3; 5; 2 ] = [ 1; 6; 4; 3; 5; 2 ] && selection_sort ~steps:2 [ 4; 6; 1; 3; 5; 2 ] = [ 1; 2; 4; 3; 5; 6 ]);
  (* splitting *)
  expect "a split in place" (split_in_place example = ([ 3; 2; 4; 1; 5; 6 ], 5) && split_in_place [ 1; 3; 2 ] = ([ 1; 3; 2 ], 1));
  expect "a split the other way round" (snd (split_in_place ~larger_first:true example) = 2 && snd (split_in_place ~larger_first:true [ 1; 3; 2 ]) = 3);
  expect "a split that keeps the order"
    (let written = ref [] in
     split written example = ([ 2; 4; 1; 3 ], 5, [ 6 ]) && List.rev !written = [ (5, 2); (5, 4); (5, 6); (5, 1); (5, 3) ]);
  expect "nothing to split is refused" (refused (fun () -> split (ref []) []) && refused (fun () -> split_in_place []));
  (* quicksort *)
  expect "quicksort"
    (quicksort example
    = { in_the_end = [ 1; 2; 3; 4; 5; 6 ];
        compared = [ (5, 2); (5, 4); (5, 6); (5, 1); (5, 3); (2, 4); (2, 1); (2, 3); (4, 3) ];
        first_split = 5 });
  expect "quicksort of short lists"
    (size (quicksort [ 3; 1; 2 ]).compared = 3
    && size (quicksort [ 2; 1; 3 ]).compared = 2
    && size (quicksort [ 7 ]).compared = 0
    && (quicksort [ 7 ]).first_split = 0
    && (quicksort []).in_the_end = []
    && size (quicksort [ 1; 2; 3; 4; 5; 6 ]).compared = 15
    && size (quicksort [ 6; 5; 4; 3; 2; 1 ]).compared = 15);
  expect "the steps into a search tree" (steps_into_search_tree example = 9 && steps_into_search_tree [ 2; 1; 3 ] = 2 && steps_into_search_tree [ 1; 2; 3; 4 ] = 6);
  (* every order of six numbers *)
  let in_the_end = List.sort compare six_numbers in
  let all = orders six_numbers in
  expect "the orders of six numbers" (size all = 720 && all_different all);
  let on_every name condition = expect (name ^ ", on every order of six numbers") (every all condition) in
  on_every "bubble sort sorts" (fun numbers -> (bubble_sort numbers).sorted = in_the_end && sorted_list numbers = in_the_end);
  on_every "the exchanges of bubble sort are the pairs out of order" (fun numbers -> (bubble_sort numbers).exchanges = pairs_out_of_order numbers);
  on_every "the passes of bubble sort" (fun numbers ->
      let run = bubble_sort numbers in
      (* a pass moves a number one place to the left past one of the larger
         numbers in front of it *)
      let most_in_front = largest (List.map (fun number -> count_if (fun other -> other > number) (in_front number numbers)) numbers) in
      run.busy = most_in_front && run.passes = run.busy + 1 && run.passes >= 1 && run.passes <= 6);
  on_every "the list after some passes of bubble sort" (fun numbers ->
      every (range 0 6) (fun count ->
          let row = after_passes count numbers in
          (* the largest numbers stand at the end, in order *)
          List.sort compare row = in_the_end
          && every (range (7 - min count 6) 6) (fun place -> at place row = at place in_the_end)
          && (count < (bubble_sort numbers).busy || row = in_the_end)
          && (count >= (bubble_sort numbers).busy || row <> in_the_end)));
  on_every "insertion sort sorts" (fun numbers -> (insertion_sort numbers).state = in_the_end);
  on_every "the moves of insertion sort" (fun numbers ->
      let run = insertion_sort numbers in
      total run.moved = pairs_out_of_order numbers
      && every numbers (fun number ->
             let place = place_of number numbers in
             let front = in_front number numbers in
             at place run.moved = count_if (fun other -> other > number) front
             && at place run.stayed = count_if (fun other -> other < number) front
             && at place run.moved + at place run.stayed = place - 1));
  on_every "insertion sort stopped" (fun numbers ->
      every (range 0 6) (fun count ->
          let row = (insertion_sort ~dealt:count numbers).state in
          let front = List.filteri (fun i _ -> i < count) row and back = List.filteri (fun i _ -> i >= count) row in
          in_order front
          && List.sort compare front = List.sort compare (List.filteri (fun i _ -> i < count) numbers)
          && back = List.filteri (fun i _ -> i >= count) numbers));
  on_every "selection sort, step by step" (fun numbers ->
      selection_sort numbers = in_the_end
      && every (range 0 6) (fun steps ->
             let row = selection_sort ~steps numbers in
             List.sort compare row = in_the_end
             && every (range 1 (min steps 6)) (fun place -> at place row = at place in_the_end)
             (* a step exchanges two numbers at most *)
             && (steps = 0 || places_that_differ row (selection_sort ~steps:(steps - 1) numbers) <= 2)));
  on_every "the two ways of splitting" (fun numbers ->
      let pivot = at 1 numbers in
      let after, stands = split_in_place numbers in
      let smaller, middle, larger = split (ref []) numbers in
      let _, the_other_way = split_in_place ~larger_first:true numbers in
      middle = pivot
      && stands = rank pivot numbers
      && place_of pivot (smaller @ (pivot :: larger)) = stands
      && List.sort compare after = in_the_end
      && every smaller (fun other -> other < pivot)
      && every larger (fun other -> other > pivot)
      && smaller = List.filter (fun other -> other < pivot) numbers
      && larger = List.filter (fun other -> other > pivot) numbers
      && the_other_way = 7 - stands);
  on_every "quicksort sorts" (fun numbers -> (quicksort numbers).in_the_end = in_the_end);
  on_every "the comparisons of quicksort" (fun numbers ->
      let run = quicksort numbers in
      let made = size run.compared in
      (* the promise of the grammar's comment: two numbers are compared
         exactly when no number in front of the earlier one lies between
         the two *)
      let by_the_rule =
        List.concat_map
          (fun earlier ->
            List.filter_map
              (fun later ->
                if place_of later numbers <= place_of earlier numbers then None
                else if List.exists (fun other -> (other - earlier) * (other - later) < 0) (in_front earlier numbers) then None
                else Some (earlier, later))
              numbers)
          numbers
      in
      List.sort compare run.compared = List.sort compare by_the_rule
      && all_different (List.map (fun (a, b) -> (min a b, max a b)) run.compared)
      && made = steps_into_search_tree numbers
      && run.first_split = 5 && made >= 8 && made <= 15);
  expect "the comparisons of quicksort that can come up"
    (List.sort_uniq compare (List.map (fun numbers -> size (quicksort numbers).compared) all) = range 8 15);
  expect "the orders that quicksort compares every pair of" (count_if (fun numbers -> size (quicksort numbers).compared = 15) all = 32);
  expect "the answers of the 720 orders"
    (every (range 0 15) (fun made -> can_come_up "bubble_exchanges" (pair 0 made))
    && every (range 1 6) (fun made -> can_come_up "bubble_passes" (pair 0 made) && can_come_up "pivot_position" (pair 0 made))
    && every (range 4 6) (fun place -> every (range 0 (place - 1)) (fun moved -> can_come_up "insertion_shifts" (pair place moved)))
    && (not (can_come_up "after_one_pass" (pair 5 6)))
    && (not (can_come_up "after_two_passes" (pair 4 5)))
    && count_if (fun (k, _, _) -> k = "selection_state") answers_of_six = 16
    && count_if (fun (k, _, _) -> k = "insertion_state") answers_of_six = 12);
  expect "the shares of the answers of the 720 orders"
    (every (List.map fst positions_asked) (fun k ->
         abs_float (List.fold_left (fun sum (form, _, share) -> if form = k then sum +. share else sum) 0. answers_of_six -. 1.) < 1e-9)
    && every answers_of_six (fun (k, kept, share) ->
           (* one order in 720 is sorted, one in six begins with its smallest
              number *)
           (k <> "bubble_passes" || kept <> pair 0 1 || abs_float (share -. (1. /. 720.)) < 1e-9)
           && (k <> "pivot_position" || abs_float (share -. (1. /. 6.)) < 1e-9)));
  (* merging *)
  expect "a merge" (merge [ 1; 3; 5; 7 ] [ 2; 4; 6 ] = ([ 1; 2; 3; 4; 5; 6; 7 ], 6) && merge [ 1; 2; 3; 9 ] [ 4; 5; 6 ] = ([ 1; 2; 3; 4; 5; 6; 9 ], 6));
  expect "a merge with one list in front of the other" (snd (merge [ 1; 2; 3; 4 ] [ 5; 6; 7 ]) = 4 && snd (merge [ 5; 6; 7; 8 ] [ 1; 2; 3 ]) = 3);
  expect "a merge with nothing" (merge [] [ 1; 2 ] = ([ 1; 2 ], 0) && merge [ 4 ] [] = ([ 4 ], 0));
  let deals = dealt 4 (range 1 7) in
  expect "the ways of dealing seven numbers to four and three" (size deals = 35 && all_different deals);
  expect "every merge of four and three numbers"
    (every deals (fun (left, right) ->
         let merged, made = merge left right in
         (* the promise of the grammar's comment: each comparison takes one
            number off, and the numbers larger than the largest number of
            the other list are taken without comparing *)
         let last_of list = at (size list) list in
         let left_over = count_if (fun x -> x > last_of right) left + count_if (fun x -> x > last_of left) right in
         size left = 4 && size right = 3 && in_order left && in_order right && merged = range 1 7 && made = 7 - left_over));
  expect "the comparisons of a merge that can come up"
    (List.sort_uniq compare (List.map (fun (left, right) -> snd (merge left right)) deals) = range 3 6);
  expect "the most comparisons of a merge"
    (most_comparisons (4, 3) = 6 && most_comparisons (1, 1) = 1 && most_comparisons (3, 1) = 3 && most_comparisons (5, 5) = 9
    && refused (fun () -> most_comparisons (0, 3)));
  (* searching *)
  let row8 = sorted_row 8 in
  expect "a sorted row" (every (range 1 70) (fun count -> in_order (List.tl (Array.to_list (sorted_row count))) && Array.length (sorted_row count) = count + 1));
  expect "binary search in eight numbers"
    (List.map (fun place -> binary_search row8 row8.(place)) (range 1 8)
    = [ [ 4; 2; 1 ]; [ 4; 2 ]; [ 4; 2; 3 ]; [ 4 ]; [ 4; 6; 5 ]; [ 4; 6 ]; [ 4; 6; 7 ]; [ 4; 6; 7; 8 ] ]);
  expect "binary search in nineteen numbers" (binary_search (sorted_row 19) (sorted_row 19).(3) = [ 10; 5; 2; 3 ]);
  expect "a number that is not there is refused" (refused (fun () -> binary_search row8 9) && refused (fun () -> linear_search row8 9));
  expect "a search from the left" (linear_search row8 row8.(3) = [ 1; 2; 3 ] && linear_search row8 row8.(1) = [ 1 ]);
  List.iter
    (fun count ->
      let row = sorted_row count in
      let searches = List.map (fun place -> (place, binary_search row row.(place))) (range 1 count) in
      expect (Printf.sprintf "binary search finds every number of %d" count)
        (every searches (fun (place, looked_at) ->
             at (size looked_at) looked_at = place && all_different looked_at && every looked_at (fun middle -> middle >= 1 && middle <= count)));
      (* the first middle is the left one of two middles *)
      expect (Printf.sprintf "the first middle of %d numbers" count)
        (every searches (fun (_, looked_at) ->
             let middle = at 1 looked_at in
             let on_the_right = count - middle and on_the_left = middle - 1 in
             on_the_right - on_the_left = (if count mod 2 = 0 then 1 else 0)));
      (* one position is found at once, two more with two looks, four more
         with three, as long as there are positions *)
      let with_looks looks = count_if (fun (_, looked_at) -> size looked_at = looks) searches in
      let rec levels looks room left = left <= 0 || (with_looks looks = min room left && levels (looks + 1) (2 * room) (left - room)) in
      expect (Printf.sprintf "the looks of binary search in %d numbers" count) (levels 1 1 count);
      expect (Printf.sprintf "a search from the left in %d numbers" count)
        (every (range 1 count) (fun place -> size (linear_search row row.(place)) = place)))
    (range 1 70);
  (* the promise of the grammar's comment: fewer than 32 numbers need at
     most five positions, and fewer than 16 at most four *)
  expect "the most positions of binary search"
    (every (range 8 15) (fun count -> most_positions count = 4)
    && every (range 16 31) (fun count -> most_positions count = 5)
    && most_positions 7 = 3 && most_positions 32 = 6 && most_positions 1 = 1);
  (* what WeBWorK tells apart: any two different whole numbers from 0 to 99 *)
  expect "a whole answer and itself" (not (told_apart 20 20));
  expect "whole answers up to 99"
    (every (range 0 99) (fun right -> every (range 0 99) (fun slip -> told_apart right slip = (slip <> right))));
  expect "a whole answer and a neighbour too near" ((not (told_apart 511 512)) && told_apart 1023 1024)

(* A number added to every seed, to try other questions. *)
let seed_offset = 0
let questions_at cost = if cost = 1 then 6000 else if cost = 2 then 40000 else 28000

let () =
  trials ();
  let base = load_file "sorting.rhm" in
  let prices =
    [ ("insertion_shifts", 1); ("pivot_position", 1); ("after_one_pass", 1); ("bubble_exchanges", 2); ("insertion_state", 2);
      ("merge_comparisons", 2); ("probe_count", 2); ("selection_state", 3); ("bubble_passes", 3); ("quicksort_comparisons", 3);
      ("after_two_passes", 3) ]
  in
  (* the description of each mistake, word for word, in the order of the
     declarations *)
  let described =
    [ ("smaller_counted", "counts the numbers in front that are smaller, which stay where they are");
      ("all_moved", "moves every number in front");
      ("larger_counted", "counts the larger numbers, not the smaller ones");
      ("one_not_added", "counts the smaller numbers and does not add 1 for the place itself");
      ("not_carried", "compares each pair as it stood in the list, without carrying the larger number along");
      ("whole_sort", "sorts the whole list");
      ("neighbours_only", "counts only the neighbours that are out of order at the start");
      ("out_of_place_counted", "counts the numbers that are not in their final place");
      ("untouched", "leaves the list as it was");
      ("all_pairs", "compares every number of one list with every number of the other");
      ("lengths_added", "counts one comparison for every number");
      ("most_assumed", "gives the most comparisons that two such lists can need");
      ("worst_case_given", "gives the most positions that a list of this length can need");
      ("linear_search", "looks at the positions one after another from the left");
      ("one_step_only", "stops after the first step");
      ("last_pass_forgotten", "leaves out the last pass, which makes no exchange");
      ("all_passes", "makes one pass for every number but one, whatever the list");
      ("always_worst", "compares every pair of numbers, as for a sorted list");
      ("first_split_only", "counts the comparisons of the first split alone");
      ("one_pass_only", "makes one pass only") ]
  in
  (* twenty mistakes are looked for *)
  if size described <> 20 || not (all_different (List.map fst described)) then fail "twenty mistakes were expected";
  let declared_at name =
    let rec at place = function [] -> max_int | (other, _) :: rest -> if other = name then place else at (place + 1) rest in
    at 0 described
  in
  let seen = Hashtbl.create 32 and made = Hashtbl.create 64 and counted = Hashtbl.create 32 in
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
        if List.assoc_opt (kind q) prices <> Some 2 || Rhema_engine.consumption q.Rhema_engine.tree "cost" <> 2 then
          fail (Printf.sprintf "the grammar's own budget gave %s, not a question of price 2" (kind q))
  done;
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at cost - 1 do
      Random.init (seed + seed_offset + (100000 * cost));
      match Rhema_engine.generate spec with
      | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "cost %d seed %d: %s" cost seed m)
      | q -> (
          let k = kind q and p = q.Rhema_engine.prompt in
          Hashtbl.replace seen k ();
          Hashtbl.replace counted k (1 + Option.value ~default:0 (Hashtbl.find_opt counted k));
          if List.assoc_opt k prices <> Some cost then fail (Printf.sprintf "%s at cost %d" k cost);
          if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
          if q.Rhema_engine.context <> "Numeric" then fail (Printf.sprintf "%s in context %s" k q.Rhema_engine.context);
          match (whole q.Rhema_engine.answer, q.Rhema_engine.answers) with
          | None, _ | _, ([] | _ :: _ :: _) ->
              fail (Printf.sprintf "%s: one whole number was expected as the answer of %S" k p)
          | Some got, [ only ] -> (
              if whole only <> Some got then fail (Printf.sprintf "%s: the answer is not the one blank's, for %S" k p);
              match expected q with
              | exception e -> fail (Printf.sprintf "%s: %s for %S" k (Printexc.to_string e) p)
              | want, slips ->
                  if got <> want then fail (Printf.sprintf "%s: answer %d, recomputed %d, for %S" k got want p);
                  (* every answer, right or mistaken, is a whole number from
                     0 to 99, where WeBWorK tells any two apart *)
                  List.iter
                    (fun (name, value) ->
                      if value < 0 || value > 99 then fail (Printf.sprintf "%s: %s is %d, outside 0 to 99, for %S" k name value p))
                    (("the answer", want) :: slips);
                  (* a mistake whose working leaves the answer as it is
                     concerns no question; the others are listed in the order
                     of their declarations *)
                  let slips =
                    List.sort
                      (fun (a, _) (b, _) -> compare (declared_at a) (declared_at b))
                      (List.filter (fun (_, slip) -> slip <> want) slips)
                  in
                  List.iter
                    (fun (name, slip) ->
                      (* a marker must not take the mistake for the answer *)
                      if not (told_apart want slip) then
                        fail (Printf.sprintf "%s: %s gives %d, too close to the answer %d, for %S" k name slip want p))
                    slips;
                  let listed = q.Rhema_engine.mistakes in
                  let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) listed in
                  if names <> List.map fst slips then
                    fail
                      (Printf.sprintf "%s: the mistakes listed are [%s], not [%s], for %S" k (String.concat ", " names)
                         (String.concat ", " (List.map fst slips))
                         p);
                  List.iter
                    (fun (m : Rhema_engine.mistaken) ->
                      Hashtbl.replace made (m.mistake, k) ();
                      (* each mistake is described as itself, not as another *)
                      (match List.assoc_opt m.mistake described with
                      | Some text ->
                          if m.description <> text then fail (Printf.sprintf "%s is described as %S" m.mistake m.description)
                      | None -> fail ("an unknown mistake is listed: " ^ m.mistake));
                      match (m.mistaken_answers, List.assoc_opt m.mistake slips) with
                      | Some [ value ], Some slip -> (
                          match whole value with
                          | Some wrong ->
                              if wrong <> slip then
                                fail (Printf.sprintf "%s: %s gives %d, recomputed %d, for %S" k m.mistake wrong slip p);
                              if wrong = got then fail (Printf.sprintf "%s: %s gives the right answer, for %S" k m.mistake p)
                          | None -> fail (Printf.sprintf "%s: %s does not give a whole number, for %S" k m.mistake p))
                      | _, None -> ()
                      | _, Some _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                    listed))
    done
  done;
  List.iter (fun (k, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) prices;
  Hashtbl.iter (fun k () -> if not (List.mem_assoc k prices) then fail ("a kind the header does not list: " ^ k)) seen;
  (* each mistake is listed on each of its forms *)
  List.iter
    (fun (mistake, kinds) ->
      List.iter (fun k -> if not (Hashtbl.mem made (mistake, k)) then fail (Printf.sprintf "%s never listed on %s" mistake k)) kinds)
    [ ("smaller_counted", [ "insertion_shifts" ]);
      ("all_moved", [ "insertion_shifts" ]);
      ("larger_counted", [ "pivot_position" ]);
      ("one_not_added", [ "pivot_position" ]);
      ("not_carried", [ "after_one_pass" ]);
      ("whole_sort", [ "after_one_pass"; "insertion_state"; "selection_state"; "after_two_passes" ]);
      ("neighbours_only", [ "bubble_exchanges" ]);
      ("out_of_place_counted", [ "bubble_exchanges" ]);
      ("untouched", [ "insertion_state" ]);
      ("all_pairs", [ "merge_comparisons" ]);
      ("lengths_added", [ "merge_comparisons" ]);
      ("most_assumed", [ "merge_comparisons" ]);
      ("worst_case_given", [ "probe_count" ]);
      ("linear_search", [ "probe_count" ]);
      ("one_step_only", [ "selection_state" ]);
      ("last_pass_forgotten", [ "bubble_passes" ]);
      ("all_passes", [ "bubble_passes" ]);
      ("always_worst", [ "quicksort_comparisons" ]);
      ("first_split_only", [ "quicksort_comparisons" ]);
      ("one_pass_only", [ "after_two_passes" ]) ];
  (* the answers that can come up came up, wherever twelve questions or more
     can be expected to give them, and no other *)
  let answers =
    answers_of_six
    @ List.map (fun made -> ("merge_comparisons", pair 0 made, 1.)) (range 3 6)
    @ List.map (fun looks -> ("probe_count", pair 0 looks, 1.)) (range 1 5)
  in
  List.iter
    (fun (k, kept, share) ->
      let questions = float_of_int (Option.value ~default:0 (Hashtbl.find_opt counted k)) in
      if share *. questions >= 12. && not (Hashtbl.mem came_up (k, kept)) then fail (Printf.sprintf "%s: the answer was never %s" k kept))
    answers;
  Hashtbl.iter
    (fun (k, kept) () ->
      if not (List.exists (fun (form, answer, _) -> form = k && answer = kept) answers) then fail (Printf.sprintf "%s: the answer was %s" k kept))
    came_up;
  (* every choice the grammar offers came up, and nothing else *)
  List.iter
    (fun (label, choices) ->
      List.iter (fun what -> if not (Hashtbl.mem asked (label, what)) then fail (label ^ ": never asked with " ^ what)) choices)
    offered;
  let offered_set = Hashtbl.create 8192 in
  List.iter (fun (label, choices) -> List.iter (fun what -> Hashtbl.replace offered_set (label, what) ()) choices) offered;
  Hashtbl.iter
    (fun (label, what) () ->
      if not (List.mem_assoc label offered) then fail ("nothing is known of what is offered for " ^ label)
      else if not (Hashtbl.mem offered_set (label, what)) then fail (label ^ ": asked with " ^ what))
    asked;
  (* no place of a list is drawn from another: every pair of tens came up at
     every two places *)
  List.iteri
    (fun form k ->
      let pair_of_places = ref 0 in
      for i = 1 to 5 do
        for j = i + 1 to 6 do
          for tens = 0 to 80 do
            if not tens_together.((((form * 15) + !pair_of_places) * 81) + tens) then
              fail (Printf.sprintf "%s: the numbers at places %d and %d never had the tens %d and %d" k i j ((tens / 9) + 1) ((tens mod 9) + 1))
          done;
          incr pair_of_places
        done
      done)
    forms_with_list;
  if !failures = 0 then print_endline "Rhema sorting tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d sorting test(s) failed." !failures);
    exit 1
  end
