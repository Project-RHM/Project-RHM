(* Independent checks for dynamic_programming.rhm. Nothing here uses the
   grammar's formulas: no binomial coefficient, no table of the ways to climb
   a staircase, no best run built up from the run before it, no count of
   coins by division, and no table filled in from the bottom row or from the
   corner. Every question is matched against the whole sentence of its form,
   and what it is about is read back from it: the blocks of a town and the
   crossing, the stairs and the steps, the numbers of a list, the coins and
   the sum, the triangle from the cells of its array, the items of the bag
   from the three rows of their table, and the square from its matrix. The
   answer is then found again by trying every possibility. Form by form:

   grid_routes         every shortest route is walked, a block east or a
                       block north at a time, and the routes are counted.
   stairs              every way to climb is written out as its steps, each
                       of a size the sentence allows, and the ways are
                       counted. The tables of the grammar's comment are
                       confirmed entry by entry, in the same way.
   routes_through      every route is walked, and the crossing is looked for
                       on the way: the routes that come to it are counted.
   routes_avoiding     the same walk: the routes that never come to the
                       closed crossing are counted.
   best_run            every pair of ends is tried, and the numbers from one
                       end to the other are added. The promise: the list has
                       a positive and a negative number.
   fewest_coins        every way to make up the sum is written out, as how
                       many of each coin it takes, and the fewest coins of
                       all the ways are taken. The promise: the coins are 1,
                       a middle coin and a large coin, in one of five pairs,
                       and the sum is none of the coins.
   triangle_path       the triangle is read from the cells of its array, and
                       the two numbers just below a number are found from
                       where they stand. Every path is written out from the
                       top, and the greatest sum is taken.
   longest_increasing  every one of the 128 sets of the seven numbers is
                       tried, in the order of the list, and the largest of
                       those that increase is taken. The promise: the seven
                       numbers are all different.
   best_load           every one of the 16 loads of the four items is tried,
                       and the most valuable of those that the bag can carry
                       is taken. The promises: the values decrease from A to
                       D, the bag holds any one item and not all four, less
                       than twice the heaviest, and some two items together.
   cheapest_path       the square is read from its matrix. Every path is
                       walked from the top left corner, a place to the right
                       or a place down at a time, and the cheapest is taken.

   The mistakes are found again from what their descriptions say, by really
   doing what the student does:

   blocks_multiplied       the two numbers of blocks multiplied.
   crossings_counted       a side of m blocks has m + 1 crossings: every
                           route is walked across the town that has as many
                           blocks on each side as this one has crossings.
   order_ignored           the ways to climb with their steps sorted: those
                           that are then alike are counted once.
   largest_step_forgotten  every way to climb is written out without the
                           largest step. Looked for with three sizes of step
                           only: with two sizes it leaves the one way by
                           single stairs, which must be all that is left.
   first_leg_only          every route from the start to the crossing.
   legs_added              those, and every route from the crossing to the
                           far corner, added.
   block_ignored           every route, the crossing closed or not.
   through_given           the routes that come to the crossing.
   positives_added         the positive numbers of the list added.
   whole_sum               the whole list added; it may be 0 or below.
   largest_single          the largest number.
   greedy_coins            the largest coin that goes into what is left is
                           taken, again and again, until nothing is left.
   largest_avoided         the fewest coins of all the ways that take none of
                           the largest coin.
   greedy_path             down the triangle: from the top, the larger of the
                           two numbers just below is stepped to, the left one
                           where they are equal. Across the square: from the
                           top left corner, the cheaper of the place to the
                           right and the place below is stepped to, the one
                           to the right where they are equal.
   row_maxima              the largest number of each row, added.
   run_only                every pair of ends is tried, and the longest run
                           of neighbours that increases is taken.
   greedy_from_first       the first number is taken, and then every later
                           number that is larger than the last one taken.
   greedy_by_value         of the items that still fit, the most valuable is
                           put into the bag, again and again, until none
                           fits.
   bag_filled              of the loads the bag can carry, the heaviest, and
                           among the heaviest the most valuable.
   start_not_counted       the cheapest that a path can cost without its
                           first place.

   A mistake that comes to the right answer is not one there: it must be
   absent exactly there. That happens for through_given (as many routes pass
   the crossing as keep away from it), all three mistakes of the best run,
   both mistakes of the coins, of the triangle, of the subsequence and of the
   bag, and the short-sighted path across the square. Every other mistake is
   listed on every question of its form. How often the short-sighted ways
   miss the right answer is pinned loosely: down the triangle and across the
   square, which the comments say is often, in more than a fifth of the
   questions.

   Every answer is a whole number of 1 or more. The engine writes a whole
   number so that WeBWorK takes no other whole number for it; so a mistaken
   answer need only be another number and, below 1000, more than 0.2% away.

   For every question: there is one blank, the context is Numeric, the
   prompt is the text of the question. Every kind must come up at its price
   and at no other, the budget must be spent, the grammar's own budget must
   give a question of price 2, and a budget outside 1 to 3 must give no
   question. What each form is asked with is pinned: every choice must come
   up, and nothing else. The ranges and the descriptions are the only things
   taken from the grammar. The weights of the forms are not pinned.

   The working of this file is itself tried first, on examples whose answers
   are known. *)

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

let ints first last = List.init (max 0 (last - first + 1)) (fun n -> first + n)
let sum = List.fold_left ( + ) 0

let least = function
  | [] -> failwith "the least of nothing"
  | first :: rest -> List.fold_left min first rest

let greatest = function
  | [] -> failwith "the greatest of nothing"
  | first :: rest -> List.fold_left max first rest

let rec no_two_alike = function [] -> true | first :: rest -> (not (List.mem first rest)) && no_two_alike rest

(* Whether each number of a list is larger than the one before it. *)
let rec increases = function first :: (second :: _ as rest) -> first < second && increases rest | _ -> true

(* Every set that can be made of the things of a list, each in the order of
   the list. *)
let subsets list = List.fold_right (fun x rest -> rest @ List.map (fun set -> x :: set) rest) list [ [] ]

(* Every run of neighbours of a list: for every pair of ends, the things from
   the one to the other. *)
let every_run list =
  let final = List.length list - 1 in
  List.concat_map
    (fun first -> List.map (fun last -> List.filteri (fun place _ -> place >= first && place <= last) list) (ints first final))
    (ints 0 final)

(* ---- Routes across a town ---------------------------------------------------- *)

(* What a route has to do with a crossing: nothing, come to it, or keep away
   from it. *)
type crossing = Any | Passing of int * int | Avoiding of int * int

(* The walks already made, so that none is made twice. *)
let walked : (int * int * crossing, int) Hashtbl.t = Hashtbl.create 256

(* The shortest routes from the south-west corner of a town to its north-east
   corner, the town being so many blocks from west to east and from south to
   north. A shortest route never turns back: from each crossing it goes one
   block east or one block north. Every route is walked to its end, the
   crossing is looked for on the way, and the routes that do what is asked
   are counted one by one. *)
let routes ~east ~north rule =
  if east < 0 || north < 0 then failwith "a town of less than no blocks";
  (match rule with
   | Passing (x, y) | Avoiding (x, y) -> if x < 0 || x > east || y < 0 || y > north then failwith "the crossing is not in the town"
   | Any -> ());
  match Hashtbl.find_opt walked (east, north, rule) with
  | Some count -> count
  | None ->
      let rec walk x y met =
        let met = met || match rule with Passing (cx, cy) | Avoiding (cx, cy) -> cx = x && cy = y | Any -> false in
        if x = east && y = north then (match rule with Any -> 1 | Passing _ -> if met then 1 else 0 | Avoiding _ -> if met then 0 else 1)
        else (if x < east then walk (x + 1) y met else 0) + if y < north then walk x (y + 1) met else 0
      in
      let count = walk 0 0 false in
      Hashtbl.replace walked (east, north, rule) count;
      count

(* ---- Stairs ---------------------------------------------------------------- *)

let climbed : (int list * int, int list list) Hashtbl.t = Hashtbl.create 64

(* Every way to climb so many stairs by steps of the given sizes, each way
   written out as its steps in their order. *)
let climbs steps stairs =
  if List.exists (fun step -> step < 1) steps || not (no_two_alike steps) then failwith "the steps are not sizes of steps";
  match Hashtbl.find_opt climbed (steps, stairs) with
  | Some ways -> ways
  | None ->
      let rec from left =
        if left = 0 then [ [] ]
        else List.concat_map (fun step -> if step <= left then List.map (fun rest -> step :: rest) (from (left - step)) else []) steps
      in
      let ways = from stairs in
      (* what was written out are ways to climb these stairs, and no way
         twice *)
      if not (List.for_all (fun way -> sum way = stairs && List.for_all (fun step -> List.mem step steps) way) ways) then
        failwith "a way that does not climb the stairs";
      if List.length (List.sort_uniq compare ways) <> List.length ways then failwith "a way to climb is written out twice";
      Hashtbl.replace climbed (steps, stairs) ways;
      ways

(* The ways to climb when the order of the steps is not looked at: the ways
   whose steps, sorted, are the same count once. *)
let without_order ways = List.length (List.sort_uniq compare (List.map (List.sort compare) ways))

(* ---- Coins ------------------------------------------------------------------ *)

(* Every way to make up a sum with the given coins, each way as how many it
   takes of each coin, in the order of the coins. *)
let every_payment coins amount =
  if List.exists (fun coin -> coin < 1) coins || not (no_two_alike coins) then failwith "the coins are not coins";
  let rec pay coins left =
    match coins with
    | [] -> if left = 0 then [ [] ] else []
    | coin :: others -> List.concat_map (fun count -> List.map (fun rest -> count :: rest) (pay others (left - (count * coin)))) (ints 0 (left / coin))
  in
  pay coins amount

(* The fewest coins that make up a sum, all the ways being tried. *)
let fewest_coins coins amount =
  match every_payment coins amount with [] -> failwith "the coins do not make up the sum" | ways -> least (List.map sum ways)

(* The coins of the student who takes the largest coin that goes into what is
   left, again and again. *)
let largest_first coins amount =
  let rec take coins left taken =
    match coins with
    | [] -> if left = 0 then taken else failwith "the coins do not make up the sum"
    | coin :: smaller -> if coin <= left then take coins (left - coin) (taken + 1) else take smaller left taken
  in
  take (List.sort (fun a b -> compare b a) coins) amount 0

(* ---- The triangle ------------------------------------------------------------ *)

(* A triangle of numbers as it stands in its array: its rows from the top,
   each as its numbers with the column each stands in. The two numbers just
   below a number are those of the next row that stand one column to its left
   and one column to its right. *)
let just_below (column, _) next = List.filter (fun (c, _) -> abs (c - column) = 1) next

(* A triangle has one number at the top, two numbers just below every number
   that is not in the bottom row, and no number that is not just below
   another. *)
let triangle rows =
  (match rows with [ _ ] :: _ -> () | _ -> failwith "the triangle does not start with one number");
  let rec check = function
    | upper :: (lower :: _ as rest) ->
        List.iter (fun cell -> if List.length (just_below cell lower) <> 2 then failwith "a number without two numbers just below it") upper;
        List.iter
          (fun cell -> if not (List.exists (fun above -> List.mem cell (just_below above lower)) upper) then failwith "a number that is just below no number")
          lower;
        check rest
    | _ -> ()
  in
  check rows;
  rows

(* Every path down a triangle, as the numbers it passes. *)
let every_path_down rows =
  let rec down (_, number as cell) = function
    | [] -> [ [ number ] ]
    | next :: lower -> List.concat_map (fun below -> List.map (fun rest -> number :: rest) (down below lower)) (just_below cell next)
  in
  match rows with [ top ] :: lower -> down top lower | _ -> failwith "the triangle does not start with one number"

(* The path of the student who steps to the larger of the two numbers just
   below each time, to the left one where they are equal. *)
let nearest_path_down rows =
  let rec down (_, number as cell) = function
    | [] -> [ number ]
    | next :: lower -> (
        match List.sort compare (just_below cell next) with
        | [ (_, on_left) as left; (_, on_right) as right ] -> number :: down (if on_right > on_left then right else left) lower
        | _ -> failwith "a number without two numbers just below it")
  in
  match rows with [ top ] :: lower -> down top lower | _ -> failwith "the triangle does not start with one number"

(* ---- The bag ----------------------------------------------------------------- *)

type item = { name : string; weight : int; value : int }

let weight_of load = sum (List.map (fun item -> item.weight) load)
let value_of load = sum (List.map (fun item -> item.value) load)

(* Every load of the items that a bag with so much room can carry. *)
let loads_carried items ~room = List.filter (fun load -> weight_of load <= room) (subsets items)

(* The load of the student who puts in the most valuable item that still
   fits, again and again, until none fits. *)
let most_valuable_first items ~room =
  let rec fill load left =
    match List.filter (fun item -> (not (List.mem item load)) && item.weight <= left) items with
    | [] -> load
    | fitting ->
        let best = greatest (List.map (fun item -> item.value) fitting) in
        (match List.filter (fun item -> item.value = best) fitting with
         | [ item ] -> fill (item :: load) (left - item.weight)
         | _ -> failwith "two items that fit are worth the same")
  in
  fill [] room

(* ---- The square -------------------------------------------------------------- *)

(* Every path across a square of costs from the top left corner to the bottom
   right corner, one place to the right or one place down at a time, as the
   costs it pays. *)
let every_path_across square =
  let rows = Array.length square in
  if rows = 0 || Array.exists (fun row -> Array.length row <> Array.length square.(0) || Array.length row = 0) square then
    failwith "the costs do not stand in a rectangle";
  let columns = Array.length square.(0) in
  let rec from r c =
    if r = rows - 1 && c = columns - 1 then [ [ square.(r).(c) ] ]
    else
      List.map
        (fun rest -> square.(r).(c) :: rest)
        ((if c < columns - 1 then from r (c + 1) else []) @ if r < rows - 1 then from (r + 1) c else [])
  in
  from 0 0

(* The path of the student who steps to the cheaper of the place to the right
   and the place below each time, to the right where they are equal. *)
let nearest_path_across square =
  let rows = Array.length square and columns = Array.length square.(0) in
  let rec from r c =
    square.(r).(c)
    ::
    (if r = rows - 1 && c = columns - 1 then []
     else if r = rows - 1 then from r (c + 1)
     else if c = columns - 1 then from (r + 1) c
     else if square.(r).(c + 1) <= square.(r + 1).(c) then from r (c + 1)
     else from (r + 1) c)
  in
  from 0 0

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

let words = Str.quote

(* The groups of a sentence that is matched from end to end. *)
let read count pattern prompt =
  if Str.string_match (Str.regexp pattern) prompt 0 && Str.match_end () = String.length prompt then
    List.init count (fun n -> Str.matched_group (n + 1) prompt)
  else failwith "the wording is not the expected one"

let a_number = "\\([0-9]+\\)"
let anything = "\\(.*\\)"
let split_at separator text = Str.split_delim (Str.regexp_string separator) text

let begins_with prefix text =
  String.length text >= String.length prefix && String.sub text 0 (String.length prefix) = prefix

let ends_with suffix text =
  String.length text >= String.length suffix
  && String.sub text (String.length text - String.length suffix) (String.length suffix) = suffix

(* A list as the sentences write one: [`a`], or [`a`] and [`b`], or [`a`],
   [`b`] and [`c`], and so on, with the word that stands before the last. *)
let written ~joiner items =
  match List.rev_map (fun item -> "[`" ^ item ^ "`]") items with
  | [] -> failwith "a list of nothing"
  | [ only ] -> only
  | final :: before -> String.concat ", " (List.rev before) ^ joiner ^ final

let items ~joiner text =
  let pieces =
    match List.rev (split_at ", " text) with
    | [] -> failwith "a list of nothing"
    | final :: before -> List.rev before @ split_at joiner final
  in
  let inside piece =
    if String.length piece > 4 && begins_with "[`" piece && ends_with "`]" piece then String.sub piece 2 (String.length piece - 4)
    else failwith ("not a list: " ^ text)
  in
  let found = List.map inside pieces in
  if written ~joiner found <> text then failwith ("not a list: " ^ text);
  List.map integer found

(* The numbers of a list that is written in one piece of mathematics, with
   commas between them. *)
let numbers_of text = List.map integer (split_at ", " text)

(* The rows of a triangle from the body of its array: a row is its cells with
   an ampersand between each two, and a cell is empty or holds one number.
   Every row has the same number of cells, which is given. *)
let triangle_of ~columns body =
  triangle
    (List.map
       (fun row ->
         let cells, column =
           List.fold_left
             (fun (cells, column) token ->
               if token = "&" then (cells, column + 1)
               else if List.mem_assoc column cells then failwith "two numbers in one cell"
               else ((column, integer token) :: cells, column))
             ([], 0)
             (String.split_on_char ' ' row)
         in
         if column + 1 <> columns then failwith "a row does not have as many cells as the array has columns";
         List.rev cells)
       (split_at " \\\\ " body))

(* A table of the prompt: its columns after the first, and what stands
   between its first and its last line. *)
let a_table = words "\\begin{array}{c|" ^ "\\(c+\\)" ^ words "} " ^ anything ^ words " \\end{array}"

(* The rows of a table, each as its label and its cells. There are as many
   cells in each row as the table has columns after the first, the label is
   upright text, and the one rule of the table stands under its first row. *)
let rows_of ~columns body =
  List.mapi
    (fun n row ->
      let ruled = begins_with "\\hline " row in
      if ruled <> (n = 1) then failwith "the rule of the table is not under its first row, and there alone";
      let row = if ruled then String.sub row 7 (String.length row - 7) else row in
      match split_at " & " row with
      | label :: cells ->
          if List.length cells <> String.length columns then failwith "a row does not have as many cells as the table has columns";
          if not (begins_with "\\text{" label && ends_with "}" label) then failwith ("not a label: " ^ label);
          (String.sub label 6 (String.length label - 7), cells)
      | [] -> failwith "a row of nothing")
    (split_at " \\\\ " body)

(* The items of a table: a row of names, a row of weights and a row of
   values. *)
let items_of ~columns body =
  match rows_of ~columns body with
  | [ ("item", names); ("weight", weights); ("value", values) ] ->
      let found =
        List.map2
          (fun (name, weight) value ->
            if not (String.length name = 1 && name.[0] >= 'A' && name.[0] <= 'Z') then failwith ("not the name of an item: " ^ name);
            { name; weight = integer weight; value = integer value })
          (List.combine names weights) values
      in
      if not (no_two_alike (List.map (fun item -> item.name) found)) then failwith "an item is named twice";
      found
  | _ -> failwith "the rows of the table are not the expected ones"

(* The costs of a matrix, row by row. *)
let square_of body = Array.of_list (List.map (fun row -> Array.of_list (List.map integer (split_at " & " row))) (split_at " \\\\ " body))

(* A number as the sentences write it in words. *)
let number_word word =
  match List.assoc_opt word [ ("two", 2); ("three", 3); ("four", 4); ("five", 5); ("six", 6); ("seven", 7) ] with
  | Some n -> n
  | None -> failwith ("not a number in words: " ^ word)

(* What was generated besides the kinds: each choice the grammar offers. *)
let noted : (string, string list) Hashtbl.t = Hashtbl.create 64

let note topic choice =
  let so_far = Option.value ~default:[] (Hashtbl.find_opt noted topic) in
  if not (List.mem choice so_far) then Hashtbl.replace noted topic (choice :: so_far)

let note_number topic n = note topic (string_of_int n)
let pair a b = Printf.sprintf "%d %d" a b
let yes_or_no condition = if condition then "yes" else "no"

(* How often something holds among the questions of a form. *)
let counted : (string, int) Hashtbl.t = Hashtbl.create 64
let count topic = Hashtbl.replace counted topic (1 + Option.value ~default:0 (Hashtbl.find_opt counted topic))
let count_of topic = Option.value ~default:0 (Hashtbl.find_opt counted topic)

(* Whether WeBWorK tells a mistaken answer from a right one that is a whole
   number: the engine writes a whole number so that no other whole number
   passes for it, with a relative tolerance below 1000; so the mistake is
   another number and, below 1000, more than 0.2% away. *)
let told_apart right slip =
  slip <> right && (abs right >= 1000 || float_of_int (abs (slip - right)) > 0.002 *. float_of_int (abs right))

(* What a mistake makes of a question: an answer, or nothing, where the
   grammar does not look for it because no student would give what it comes
   to. *)
type slip = Gives of int | Not_looked_for

(* ---- Price 1 ---------------------------------------------------------------- *)

let town =
  words "A town has a grid of streets, [`" ^ a_number ^ words "`] blocks from west to east and [`" ^ a_number
  ^ words "`] blocks from south to north. "

let asked_routes = "How many shortest routes along the streets lead from the south-west corner to the north-east corner"

(* Where a crossing is: so many blocks east and so many blocks north. *)
let a_crossing =
  words "[`" ^ a_number ^ words "`] " ^ "\\(blocks?\\)" ^ words " east and [`" ^ a_number ^ words "`] " ^ "\\(blocks?\\)" ^ words " north of the "

(* One block, and two blocks. *)
let said_of_blocks n word = if word <> (if n = 1 then "block" else "blocks") then failwith "the blocks are not counted in the right word"

let examine_grid prompt =
  match read 2 (town ^ words (asked_routes ^ "?")) prompt with
  | [ east; north ] ->
      let east = integer east and north = integer north in
      note "grid_routes: blocks east and north" (pair east north);
      let right = routes ~east ~north Any in
      (* a side of so many blocks has one crossing more *)
      let crossings = routes ~east:(east + 1) ~north:(north + 1) Any in
      (right, [ ("blocks_multiplied", Gives (east * north)); ("crossings_counted", Gives crossings) ])
  | _ -> failwith "two fields were expected"

let stairs_sentence =
  words "A staircase has [`" ^ a_number ^ words "`] stairs. In how many ways can it be climbed by steps of " ^ anything
  ^ words " stairs at a time, where the order of the steps counts?"

let steps_name steps = String.concat " " (List.map string_of_int steps)

let examine_stairs prompt =
  match read 2 stairs_sentence prompt with
  | [ stairs; steps ] ->
      let stairs = integer stairs and steps = items ~joiner:" or " steps in
      if not (increases steps) then failwith "the steps are not written from the smallest to the largest";
      note "stairs: stairs and steps" (Printf.sprintf "%d by %s" stairs (steps_name steps));
      let ways = climbs steps stairs in
      let right = List.length ways in
      (* the student leaves out the largest step *)
      let largest = greatest steps in
      let left = List.length (climbs (List.filter (fun step -> step <> largest) steps) stairs) in
      let forgotten =
        if List.length steps > 2 then Gives left
        else if left <> 1 then failwith "more than the one way by single stairs is left without the largest step"
        else Not_looked_for
      in
      (right, [ ("order_ignored", Gives (without_order ways)); ("largest_step_forgotten", forgotten) ])
  | _ -> failwith "two fields were expected"

(* The town and the crossing of a question that has both. *)
let read_crossing k = function
  | [ east; north; x; blocks_east; y; blocks_north ] ->
      let east = integer east and north = integer north and x = integer x and y = integer y in
      said_of_blocks x blocks_east;
      said_of_blocks y blocks_north;
      note (k ^ ": blocks east, and the crossing") (pair east x);
      note (k ^ ": blocks north, and the crossing") (pair north y);
      (east, north, x, y)
  | _ -> failwith "six fields were expected"

let examine_through prompt =
  let east, north, x, y =
    read_crossing "routes_through" (read 6 (town ^ words (asked_routes ^ " and pass the crossing that is ") ^ a_crossing ^ words "start?") prompt)
  in
  let right = routes ~east ~north (Passing (x, y)) in
  (* the two legs: to the crossing, and on from it to the far corner *)
  let first = routes ~east:x ~north:y Any and second = routes ~east:(east - x) ~north:(north - y) Any in
  (right, [ ("first_leg_only", Gives first); ("legs_added", Gives (first + second)) ])

(* ---- Price 2 ---------------------------------------------------------------- *)

let examine_avoiding prompt =
  let east, north, x, y =
    read_crossing "routes_avoiding"
      (read 6
         (town ^ words "The crossing that is " ^ a_crossing ^ words ("south-west corner is closed. " ^ asked_routes ^ " without passing the closed crossing?"))
         prompt)
  in
  let right = routes ~east ~north (Avoiding (x, y)) in
  (right, [ ("block_ignored", Gives (routes ~east ~north Any)); ("through_given", Gives (routes ~east ~north (Passing (x, y)))) ])

let run_sentence =
  words "Find the greatest sum that a run of neighbouring numbers of the list [`" ^ anything ^ words "`] can have. A run may be a single number."

let examine_run prompt =
  match read 1 run_sentence prompt with
  | [ list ] ->
      let list = numbers_of list in
      if List.length list <> 7 then failwith "the list does not have seven numbers";
      List.iteri (fun place n -> note_number (Printf.sprintf "best_run: number %d" (place + 1)) n) list;
      if not (List.exists (fun n -> n > 0) list && List.exists (fun n -> n < 0) list) then failwith "the list does not have a positive and a negative number";
      (* one number of either sign is enough, wherever it stands *)
      let places_of chosen = List.filter_map (fun (place, n) -> if chosen n then Some (place + 1) else None) (List.mapi (fun place n -> (place, n)) list) in
      (match places_of (fun n -> n < 0) with [ place ] -> note_number "best_run: the one negative number is number" place | _ -> ());
      (match places_of (fun n -> n > 0) with [ place ] -> note_number "best_run: the one positive number is number" place | _ -> ());
      let runs = every_run list in
      if List.length runs <> 28 then failwith "there are not 28 runs";
      let right = greatest (List.map sum runs) in
      let all = sum list in
      note "best_run: the whole list adds up to" (if all < 0 then "less than 0" else if all = 0 then "0" else "more");
      ( right,
        [ ("positives_added", Gives (sum (List.filter (fun n -> n > 0) list))); ("whole_sum", Gives all); ("largest_single", Gives (greatest list)) ] )
  | _ -> failwith "one field was expected"

let coins_sentence =
  words "Coins are worth " ^ anything ^ words ". What is the least number of coins that make up the sum [`" ^ a_number ^ words "`]?"

let examine_coins prompt =
  match read 2 coins_sentence prompt with
  | [ coins; amount ] ->
      let coins = items ~joiner:" and " coins and amount = integer amount in
      if not (increases coins) then failwith "the coins are not written from the smallest to the largest";
      note "fewest_coins: coins and sum" (Printf.sprintf "%s for %d" (steps_name coins) amount);
      if List.mem amount coins then failwith "the sum is one of the coins";
      let right = fewest_coins coins amount in
      let largest = greatest coins in
      ( right,
        [ ("greedy_coins", Gives (largest_first coins amount));
          ("largest_avoided", Gives (fewest_coins (List.filter (fun coin -> coin <> largest) coins) amount)) ] )
  | _ -> failwith "two fields were expected"

let triangle_sentence =
  words "A path goes down the triangle of numbers [`\\begin{array}{" ^ "\\(c+\\)" ^ words "} " ^ anything
  ^ words " \\end{array}`] from the top to the bottom row, at each step to one of the two numbers just below. Find the greatest sum that the "
  ^ "\\([a-z]+\\)"
  ^ words " numbers on such a path can have."

let examine_triangle prompt =
  match read 3 triangle_sentence prompt with
  | [ columns; body; on_a_path ] ->
      let rows = triangle_of ~columns:(String.length columns) body in
      if List.length rows <> 4 then failwith "the triangle does not have four rows";
      if number_word on_a_path <> List.length rows then failwith "a path does not have as many numbers as the sentence says";
      List.iteri (fun r row -> List.iteri (fun place (_, n) -> note_number (Printf.sprintf "triangle_path: row %d, number %d" (r + 1) (place + 1)) n) row) rows;
      let paths = every_path_down rows in
      if List.length paths <> 8 || List.exists (fun path -> List.length path <> 4) paths then failwith "there are not eight paths of four numbers";
      let right = greatest (List.map sum paths) in
      let near = nearest_path_down rows in
      if not (List.mem near paths) then failwith "the student's path is not a path";
      (right, [ ("greedy_path", Gives (sum near)); ("row_maxima", Gives (sum (List.map (fun row -> greatest (List.map snd row)) rows))) ])
  | _ -> failwith "three fields were expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

let increasing_sentence =
  words "Find the length of the longest increasing subsequence of the list [`" ^ anything
  ^ words "`]: the most numbers that can be picked, in the order of the list and not necessarily neighbours, so that each is larger than the one picked before it."

let examine_increasing prompt =
  match read 1 increasing_sentence prompt with
  | [ list ] ->
      let list = numbers_of list in
      if List.length list <> 7 then failwith "the list does not have seven numbers";
      List.iteri (fun place n -> note_number (Printf.sprintf "longest_increasing: number %d" (place + 1)) n) list;
      if not (no_two_alike list) then failwith "two numbers of the list are the same";
      let sets = subsets list in
      if List.length sets <> 128 then failwith "there are not 128 sets";
      let right = greatest (List.map List.length (List.filter increases sets)) in
      (* the shortest and the longest answer are rare, and need not come up *)
      if right > 1 && right < 7 then note_number "longest_increasing: the answer" right;
      (* the student wants neighbours *)
      let neighbours = greatest (List.map List.length (List.filter increases (every_run list))) in
      (* the student takes the first number, and then whatever is larger than
         the last one taken *)
      let taken =
        match list with
        | [] -> failwith "a list of nothing"
        | first :: later -> List.fold_left (fun taken n -> if n > List.hd taken then n :: taken else taken) [ first ] later
      in
      if not (List.mem (List.rev taken) sets && increases (List.rev taken)) then failwith "what the student takes is not an increasing subsequence";
      (right, [ ("run_only", Gives neighbours); ("greedy_from_first", Gives (List.length taken)) ])
  | _ -> failwith "one field was expected"

let bag_sentence =
  words "A bag can carry a weight of [`" ^ a_number ^ words "`]. " ^ "\\([A-Z][a-z]+\\)" ^ words " items have the weights and the values [`" ^ a_table
  ^ words "`]. Find the greatest total value of items that the bag can carry together."

let examine_bag prompt =
  match read 4 bag_sentence prompt with
  | [ room; how_many; columns; body ] ->
      let room = integer room and items = items_of ~columns body in
      if number_word (String.lowercase_ascii how_many) <> List.length items then failwith "there are not as many items as the sentence says";
      if List.map (fun item -> item.name) items <> [ "A"; "B"; "C"; "D" ] then failwith "the items are not A, B, C and D";
      let weights = List.map (fun item -> item.weight) items in
      List.iter (fun item -> note_number ("best_load: weight of " ^ item.name) item.weight) items;
      (* the values decrease from A to D *)
      let rec steps_down = function
        | (first : item) :: (second :: _ as rest) ->
            if first.value <= second.value then failwith "the values do not decrease from A to D";
            note_number (Printf.sprintf "best_load: value of %s above that of %s" first.name second.name) (first.value - second.value);
            steps_down rest
        | [ final ] -> note_number ("best_load: value of " ^ final.name) final.value
        | [] -> ()
      in
      steps_down items;
      (* the bag holds any one item and not all four, and less than twice the
         heaviest; that it holds some two items together is seen to below *)
      let heaviest = greatest weights in
      if room < heaviest then failwith "an item alone is too heavy for the bag";
      if room >= sum weights then failwith "the bag carries all the items";
      if room >= 2 * heaviest then failwith "the bag carries twice the heaviest item";
      note_number "best_load: room above the heaviest item" (room - heaviest);
      note "best_load: the bag is one short of twice the heaviest item" (yes_or_no (room = (2 * heaviest) - 1));
      note "best_load: the bag is one short of all the items" (yes_or_no (room = sum weights - 1));
      if List.length (subsets items) <> 16 then failwith "there are not 16 loads";
      let carried = loads_carried items ~room in
      let right = greatest (List.map value_of carried) in
      (* the bag holds some two items together: any two, and it need not
         hold more than their weight *)
      let two_together = List.filter (fun load -> List.length load = 2) carried in
      if two_together = [] then failwith "no two items fit into the bag together";
      (match two_together with
       | [ only ] -> note "best_load: the only two items that fit together are" (String.concat " " (List.map (fun item -> item.name) only))
       | _ -> ());
      note "best_load: the lightest two items fill the bag" (yes_or_no (List.for_all (fun load -> weight_of load = room) two_together));
      (* the student puts in the most valuable item that still fits *)
      let by_value = most_valuable_first items ~room in
      if not (List.exists (fun load -> List.sort compare load = List.sort compare by_value) carried) then failwith "the student's load is not one the bag carries";
      (* the student fills the bag as full as it can *)
      let fullest = greatest (List.map weight_of carried) in
      let filled = greatest (List.map value_of (List.filter (fun load -> weight_of load = fullest) carried)) in
      (right, [ ("greedy_by_value", Gives (value_of by_value)); ("bag_filled", Gives filled) ])
  | _ -> failwith "four fields were expected"

let square_sentence =
  words "A path crosses the square of costs [`\\begin{pmatrix} " ^ anything
  ^ words
      " \\end{pmatrix}`] from the top left corner to the bottom right corner, at each step one place to the right or one place down, and pays the cost of every place it passes, the first and the last included. Find the least total cost of such a path."

let examine_square prompt =
  match read 1 square_sentence prompt with
  | [ body ] ->
      let square = square_of body in
      if Array.length square <> 3 || Array.exists (fun row -> Array.length row <> 3) square then failwith "the costs are not a square of three by three";
      Array.iteri (fun r row -> Array.iteri (fun c cost -> note_number (Printf.sprintf "cheapest_path: row %d, column %d" (r + 1) (c + 1)) cost) row) square;
      let paths = every_path_across square in
      if List.length paths <> 6 || List.exists (fun path -> List.length path <> 5) paths then failwith "there are not six paths of five places";
      let right = least (List.map sum paths) in
      let near = nearest_path_across square in
      if List.length near <> 5 then failwith "the student's path does not have five places";
      (* the student leaves out the place where the path starts *)
      let unpaid = least (List.map (fun path -> sum (List.tl path)) paths) in
      (right, [ ("greedy_path", Gives (sum near)); ("start_not_counted", Gives unpaid) ])
  | _ -> failwith "one field was expected"

(* The right answer of a question and what each mistake that bears on its
   form makes of it, found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match kind q with
  | "grid_routes" -> examine_grid prompt
  | "stairs" -> examine_stairs prompt
  | "routes_through" -> examine_through prompt
  | "routes_avoiding" -> examine_avoiding prompt
  | "best_run" -> examine_run prompt
  | "fewest_coins" -> examine_coins prompt
  | "triangle_path" -> examine_triangle prompt
  | "longest_increasing" -> examine_increasing prompt
  | "best_load" -> examine_bag prompt
  | "cheapest_path" -> examine_square prompt
  | k -> failwith ("unknown kind " ^ k)

(* ---- The tables of the grammar's comment ------------------------------------- *)

(* The ways to climb 5 to 12 stairs, for each lot of steps: with the order of
   the steps, and without it. *)
let ways_said =
  [ ([ 1; 2 ], [ 8; 13; 21; 34; 55; 89; 144; 233 ], [ 3; 4; 4; 5; 5; 6; 6; 7 ]);
    ([ 1; 3 ], [ 4; 6; 9; 13; 19; 28; 41; 60 ], [ 2; 3; 3; 3; 4; 4; 4; 5 ]);
    ([ 1; 2; 3 ], [ 13; 24; 44; 81; 149; 274; 504; 927 ], [ 5; 7; 8; 10; 12; 14; 16; 19 ]) ]

(* The pairs of a middle coin and a large coin. *)
let coins_said = [ (3, 4); (4, 5); (4, 6); (5, 6); (5, 8) ]

(* ---- The working of this file, tried on examples --------------------------- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true | exception Invalid_argument _ -> true in
  (* reading *)
  List.iter
    (fun text -> expect ("this number should be refused: " ^ text) (refused (fun () -> integer text)))
    [ "01"; ""; "+3"; "3 "; "3.0"; "x"; "-"; "-0" ];
  expect "a number is read" (integer "36" = 36 && integer "0" = 0 && integer "-7" = -7);
  expect "lists are read"
    (items ~joiner:" or " "[`1`] or [`2`]" = [ 1; 2 ]
    && items ~joiner:" or " "[`1`], [`2`] or [`3`]" = [ 1; 2; 3 ]
    && items ~joiner:" and " "[`1`], [`4`] and [`6`]" = [ 1; 4; 6 ]
    && items ~joiner:" and " "[`5`]" = [ 5 ]);
  List.iter
    (fun text -> expect ("this list should be refused: " ^ text) (refused (fun () -> items ~joiner:" or " text)))
    [ ""; "1"; "[`1`], [`2`]"; "[`1`] or [`2`] or [`3`]"; "[`1`] or [`2`], [`3`]"; "[`1`],[`2`] or [`3`]"; "[``]"; "[`1`] and [`2`]"; "[`a`] or [`2`]" ];
  expect "the numbers of a list are read" (numbers_of "-7, 9, 3" = [ -7; 9; 3 ] && refused (fun () -> numbers_of "-7,9") && refused (fun () -> numbers_of "7, "));
  expect "numbers in words" (number_word "four" = 4 && refused (fun () -> number_word "4"));
  (* lists *)
  expect "what increases" (increases [ 1; 4; 9 ] && increases [ 3 ] && increases [] && (not (increases [ 1; 1 ])) && not (increases [ 1; 3; 2 ]));
  expect "the sets of three things" (List.length (subsets [ 1; 2; 3 ]) = 8 && List.mem [ 1; 3 ] (subsets [ 1; 2; 3 ]) && subsets [] = [ [] ]);
  expect "the sets keep the order of the list" (not (List.mem [ 3; 1 ] (subsets [ 1; 2; 3 ])));
  expect "the runs of three things" (List.sort compare (every_run [ 1; 2; 3 ]) = List.sort compare [ [ 1 ]; [ 2 ]; [ 3 ]; [ 1; 2 ]; [ 2; 3 ]; [ 1; 2; 3 ] ]);
  expect "the best run of a textbook list" (greatest (List.map sum (every_run [ -2; 1; -3; 4; -1; 2; 1; -5; 4 ])) = 6);
  (* routes *)
  expect "the routes across small towns"
    (routes ~east:1 ~north:1 Any = 2 && routes ~east:2 ~north:2 Any = 6 && routes ~east:3 ~north:2 Any = 10 && routes ~east:3 ~north:3 Any = 20
   && routes ~east:0 ~north:5 Any = 1 && routes ~east:7 ~north:7 Any = 3432);
  expect "the routes through a crossing, and round it"
    (routes ~east:2 ~north:2 (Passing (1, 1)) = 4
    && routes ~east:2 ~north:2 (Avoiding (1, 1)) = 2
    && routes ~east:3 ~north:3 (Passing (1, 2)) = 9
    && routes ~east:3 ~north:3 (Avoiding (1, 2)) = 11);
  expect "every route passes the two corners"
    (routes ~east:3 ~north:4 (Passing (0, 0)) = 35 && routes ~east:3 ~north:4 (Passing (3, 4)) = 35 && routes ~east:3 ~north:4 (Avoiding (3, 4)) = 0);
  List.iter
    (fun (east, north) ->
      List.iter
        (fun x ->
          List.iter
            (fun y ->
              expect "a route passes a crossing or keeps away from it"
                (routes ~east ~north (Passing (x, y)) + routes ~east ~north (Avoiding (x, y)) = routes ~east ~north Any))
            (ints 0 north))
        (ints 0 east))
    [ (3, 3); (4, 6); (6, 5) ];
  expect "a crossing out of town is refused" (refused (fun () -> routes ~east:3 ~north:3 (Passing (4, 1))));
  (* stairs: the tables of the grammar's comment, entry by entry *)
  expect "the ways to climb four stairs by 1 or 2"
    (List.sort compare (climbs [ 1; 2 ] 4) = [ [ 1; 1; 1; 1 ]; [ 1; 1; 2 ]; [ 1; 2; 1 ]; [ 2; 1; 1 ]; [ 2; 2 ] ] && without_order (climbs [ 1; 2 ] 4) = 3);
  expect "one way by single stairs" (climbs [ 1 ] 6 = [ [ 1; 1; 1; 1; 1; 1 ] ] && climbs [ 2 ] 5 = []);
  List.iter
    (fun (steps, ordered, unordered) ->
      List.iteri
        (fun n (with_order, no_order) ->
          let stairs = 5 + n in
          let ways = climbs steps stairs in
          expect (Printf.sprintf "%d stairs by steps of %s are climbed in %d ways" stairs (steps_name steps) with_order) (List.length ways = with_order);
          expect (Printf.sprintf "%d stairs by steps of %s, the order ignored, in %d ways" stairs (steps_name steps) no_order) (without_order ways = no_order);
          (* without the order, the comment says, steps of 1 and of k give the
             stairs over k, rounded down, and 1 more *)
          match steps with
          | [ 1; larger ] ->
              let rec times_in left = if left < larger then 0 else 1 + times_in (left - larger) in
              expect "the ways without order for two sizes of step" (no_order = times_in stairs + 1)
          | _ -> ())
        (List.combine ordered unordered))
    ways_said;
  expect "the tables of the comment are for 5 to 12 stairs" (List.for_all (fun (_, ordered, unordered) -> List.length ordered = 8 && List.length unordered = 8) ways_said);
  (* coins *)
  expect "the ways to pay 6 with 1, 3 and 4"
    (List.sort compare (every_payment [ 1; 3; 4 ] 6) = [ [ 0; 2; 0 ]; [ 2; 0; 1 ]; [ 3; 1; 0 ]; [ 6; 0; 0 ] ]);
  expect "every way to pay makes up the sum"
    (List.for_all (fun way -> sum (List.map2 ( * ) way [ 1; 5; 8 ]) = 23) (every_payment [ 1; 5; 8 ] 23) && List.length (every_payment [ 1; 5; 8 ] 23) = 11);
  expect "the fewest coins" (fewest_coins [ 1; 3; 4 ] 6 = 2 && fewest_coins [ 1; 5; 6 ] 13 = 3 && fewest_coins [ 1; 4; 6 ] 24 = 4 && fewest_coins [ 1; 4 ] 9 = 3);
  expect "the largest coin first" (largest_first [ 1; 3; 4 ] 6 = 3 && largest_first [ 4; 1; 3 ] 6 = 3 && largest_first [ 1; 5; 8 ] 23 = 5 && largest_first [ 1; 4; 6 ] 24 = 4);
  expect "coins that do not make up the sum are refused" (refused (fun () -> fewest_coins [ 4; 6 ] 9) && refused (fun () -> largest_first [ 4; 6 ] 9));
  (* the triangle *)
  let body = "& & & 2 & & & \\\\ & & 3 & & 3 & & \\\\ & 14 & & 14 & & 2 & \\\\ 27 & & 25 & & 20 & & 18" in
  let rows = triangle_of ~columns:7 body in
  expect "a triangle is read" (rows = [ [ (3, 2) ]; [ (2, 3); (4, 3) ]; [ (1, 14); (3, 14); (5, 2) ]; [ (0, 27); (2, 25); (4, 20); (6, 18) ] ]);
  expect "its paths"
    (List.sort compare (every_path_down rows)
    = List.sort compare
        [ [ 2; 3; 14; 27 ]; [ 2; 3; 14; 25 ]; [ 2; 3; 14; 25 ]; [ 2; 3; 14; 20 ]; [ 2; 3; 14; 25 ]; [ 2; 3; 14; 20 ]; [ 2; 3; 2; 20 ]; [ 2; 3; 2; 18 ] ]);
  expect "its short-sighted path keeps to the left where two numbers are equal" (nearest_path_down rows = [ 2; 3; 14; 27 ]);
  let other = triangle_of ~columns:7 "& & & 5 & & & \\\\ & & 1 & & 2 & & \\\\ & 9 & & 3 & & 3 & \\\\ 1 & & 1 & & 7 & & 30" in
  expect "another triangle: the best path is not the short-sighted one"
    (greatest (List.map sum (every_path_down other)) = 40 && nearest_path_down other = [ 5; 2; 3; 7 ]);
  List.iter
    (fun (name, body) -> expect (name ^ " is refused") (refused (fun () -> triangle_of ~columns:7 body)))
    [ ("a triangle with a row too short", "& & & 2 & & & \\\\ & & 3 & & 3 &");
      ("a triangle with two numbers at the top", "& & 2 & & 2 & & \\\\ & & 3 & & 3 & &");
      ("a triangle with a number out of place", "& & & 2 & & & \\\\ & 3 & & & 3 & &");
      ("a triangle with a number too many", "& & & 2 & & & \\\\ 1 & & 3 & & 3 & &");
      ("a triangle with two spaces", "& & & 2 & & & \\\\ & &  3 & & 3 & &");
      ("a triangle with two numbers in a cell", "& & & 2 & & & \\\\ & & 3 4 & & 3 & &") ];
  (* the bag *)
  let table = "\\text{item} & A & B & C & D \\\\ \\hline \\text{weight} & 9 & 6 & 4 & 1 \\\\ \\text{value} & 14 & 13 & 10 & 7" in
  let things = items_of ~columns:"cccc" table in
  expect "the items are read"
    (things
    = [ { name = "A"; weight = 9; value = 14 }; { name = "B"; weight = 6; value = 13 }; { name = "C"; weight = 4; value = 10 };
        { name = "D"; weight = 1; value = 7 } ]);
  expect "the loads a bag of 9 carries" (List.length (loads_carried things ~room:9) = 7 && List.length (loads_carried things ~room:20) = 16);
  expect "its best load" (greatest (List.map value_of (loads_carried things ~room:9)) = 20);
  expect "the most valuable item first" (List.map (fun item -> item.name) (most_valuable_first things ~room:9) = [ "A" ]);
  expect "the most valuable item first, and then what still fits"
    (List.sort compare (List.map (fun item -> item.name) (most_valuable_first things ~room:14)) = [ "A"; "C"; "D" ]);
  expect "a table with a column too few is refused" (refused (fun () -> items_of ~columns:"ccc" table));
  expect "a table with other rows is refused"
    (refused (fun () -> items_of ~columns:"cc" "\\text{item} & A & B \\\\ \\hline \\text{value} & 9 & 6 \\\\ \\text{weight} & 14 & 13"));
  expect "a table without its rule is refused"
    (refused (fun () -> items_of ~columns:"cc" "\\text{item} & A & B \\\\ \\text{weight} & 9 & 6 \\\\ \\text{value} & 14 & 13"));
  (* the square *)
  let square = square_of "8 & 4 & 16 \\\\ 3 & 19 & 19 \\\\ 14 & 17 & 5" in
  expect "a square is read" (square = [| [| 8; 4; 16 |]; [| 3; 19; 19 |]; [| 14; 17; 5 |] |]);
  expect "its paths"
    (List.sort compare (every_path_across square)
    = List.sort compare
        [ [ 8; 4; 16; 19; 5 ]; [ 8; 4; 19; 19; 5 ]; [ 8; 4; 19; 17; 5 ]; [ 8; 3; 19; 19; 5 ]; [ 8; 3; 19; 17; 5 ]; [ 8; 3; 14; 17; 5 ] ]);
  expect "its short-sighted path" (nearest_path_across square = [ 8; 3; 14; 17; 5 ]);
  expect "a short-sighted path goes to the right where the two places cost the same"
    (nearest_path_across [| [| 1; 2; 9 |]; [| 2; 2; 9 |]; [| 1; 1; 1 |] |] = [ 1; 2; 2; 1; 1 ]
    && nearest_path_across [| [| 1; 2; 2 |]; [| 2; 9; 9 |]; [| 1; 1; 1 |] |] = [ 1; 2; 2; 9; 1 ]);
  expect "a square with a row too short is refused" (refused (fun () -> every_path_across (square_of "8 & 4 & 16 \\\\ 3 & 19")));
  (* what WeBWorK tells apart *)
  expect "a whole answer and itself" (not (told_apart 2000 2000) && not (told_apart 0 0));
  expect "a whole answer and another number" (told_apart 2000 2001 && told_apart 16 15 && told_apart 0 3 && told_apart 3 0 && told_apart 8 (-12));
  expect "a whole answer and a neighbour too near" (not (told_apart 512 511))

(* ---- The questions ----------------------------------------------------------- *)

let questions_at_each_budget = 20000

(* A number added to every seed, to try other questions. *)
let seed_offset = 0

(* What each mistake's description says, word for word, in the order in which
   the grammar declares them. *)
let said =
  [ ("blocks_multiplied", "multiplies the two numbers of blocks");
    ("crossings_counted", "counts the crossings on each side, where the blocks are to be counted");
    ("order_ignored", "counts the steps that are used and ignores their order"); ("largest_step_forgotten", "leaves out the largest step");
    ("first_leg_only", "counts the routes as far as the crossing only");
    ("legs_added", "adds the routes of the two legs, where they are to be multiplied");
    ("block_ignored", "counts every route, the crossing closed or not"); ("through_given", "gives the routes that pass the crossing");
    ("positives_added", "adds every positive number, neighbours or not"); ("whole_sum", "adds the whole list");
    ("largest_single", "gives the largest number alone");
    ("greedy_coins", "takes the largest coin as often as it goes, and then the next"); ("largest_avoided", "never uses the largest coin");
    ("greedy_path", "steps to the better of the two neighbours each time, without looking further");
    ("row_maxima", "takes the largest number of every row, whether they hang together or not");
    ("run_only", "asks for the numbers to be neighbours in the list");
    ("greedy_from_first", "starts with the first number and takes every later number that is larger than the last one taken");
    ("greedy_by_value", "takes the most valuable item that still fits, again and again");
    ("bag_filled", "fills the bag as full as it can, whatever the values");
    ("start_not_counted", "leaves out the cost of the square where the path starts") ]

let declared_order = List.map fst said

(* What becomes of a mistake on the questions of a form: it is listed, it is
   left out because it comes to the right answer, or it is not looked for. *)
let listed = "listed"
let right_answer = "the right answer"
let not_looked_for = "not looked for"

(* The kinds, their prices, and the mistakes that bear on them, each with
   what becomes of it somewhere among the questions of the kind. *)
let kinds =
  [ ("grid_routes", 1, [ ("blocks_multiplied", [ listed ]); ("crossings_counted", [ listed ]) ]);
    ("stairs", 1, [ ("order_ignored", [ listed ]); ("largest_step_forgotten", [ listed; not_looked_for ]) ]);
    ("routes_through", 1, [ ("first_leg_only", [ listed ]); ("legs_added", [ listed ]) ]);
    ("routes_avoiding", 2, [ ("block_ignored", [ listed ]); ("through_given", [ listed; right_answer ]) ]);
    ( "best_run",
      2,
      [ ("positives_added", [ listed; right_answer ]); ("whole_sum", [ listed; right_answer ]); ("largest_single", [ listed; right_answer ]) ] );
    ("fewest_coins", 2, [ ("greedy_coins", [ listed; right_answer ]); ("largest_avoided", [ listed; right_answer ]) ]);
    ("triangle_path", 2, [ ("greedy_path", [ listed; right_answer ]); ("row_maxima", [ listed; right_answer ]) ]);
    ("longest_increasing", 3, [ ("run_only", [ listed; right_answer ]); ("greedy_from_first", [ listed; right_answer ]) ]);
    ("best_load", 3, [ ("greedy_by_value", [ listed; right_answer ]); ("bag_filled", [ listed; right_answer ]) ]);
    ("cheapest_path", 3, [ ("greedy_path", [ listed; right_answer ]); ("start_not_counted", [ listed ]) ]) ]

let lookup k = List.find_opt (fun (name, _, _) -> name = k) kinds

let examine k p (q : Rhema_engine.question) =
  let bearing = match lookup k with Some (_, _, bearing) -> List.map fst bearing | None -> [] in
  if q.Rhema_engine.context <> "Numeric" then fail (Printf.sprintf "%s in context %s" k q.Rhema_engine.context);
  match (whole q.Rhema_engine.answer, q.Rhema_engine.answers) with
  | None, _ | _, ([] | _ :: _ :: _) -> fail (Printf.sprintf "%s: one whole number was expected as the answer of %S" k p)
  | Some got, [ only ] -> (
      if whole only <> Some got then fail (Printf.sprintf "%s: the answer is not the one blank's, for %S" k p);
      if got < 1 then fail (Printf.sprintf "%s: the answer %d is not a positive number, for %S" k got p);
      match expected q with
      | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
      | exception e -> fail (Printf.sprintf "%s: %s, for %S" k (Printexc.to_string e) p)
      | want, slips ->
          if got <> want then fail (Printf.sprintf "%s: answer %d, worked out %d, for %S" k got want p);
          if List.map fst slips <> bearing then fail (Printf.sprintf "%s: the mistakes worked out are not those that bear on it" k);
          count k;
          List.iter
            (fun (name, slip) ->
              note (Printf.sprintf "%s: %s" k name)
                (match slip with Not_looked_for -> not_looked_for | Gives value -> if value = want then right_answer else listed))
            slips;
          (* a mistake that comes to the right answer is not one here, and
             neither is one that is not looked for *)
          let slips = List.filter_map (fun (name, slip) -> match slip with Gives value when value <> want -> Some (name, value) | _ -> None) slips in
          List.iter
            (fun (name, slip) ->
              count (Printf.sprintf "%s: %s" k name);
              (* the whole list alone can add up to 0 or less *)
              if slip < 1 && name <> "whole_sum" then fail (Printf.sprintf "%s: %s, worked out %d, is not a positive number, for %S" k name slip p);
              if not (told_apart want slip) then fail (Printf.sprintf "%s: %s, worked out %d, is too near the answer %d, for %S" k name slip want p))
            slips;
          let due = List.map fst slips in
          let given = q.Rhema_engine.mistakes in
          let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) given in
          if names <> due then
            fail (Printf.sprintf "%s: the mistakes listed are [%s], not [%s], for %S" k (String.concat ", " names) (String.concat ", " due) p);
          List.iter
            (fun (m : Rhema_engine.mistaken) ->
              (match List.assoc_opt m.mistake said with
               | Some text -> if m.description <> text then fail (Printf.sprintf "%s is described as %S, not %S" m.mistake m.description text)
               | None -> fail ("a mistake the header does not name: " ^ m.mistake));
              match m.mistaken_answers with
              | Some [ value ] -> (
                  match whole value with
                  | None -> fail (Printf.sprintf "%s: %s does not give a whole number, for %S" k m.mistake p)
                  | Some wrong -> (
                      if not (told_apart got wrong) then fail (Printf.sprintf "%s: %s gives %d, too near the answer %d, for %S" k m.mistake wrong got p);
                      match List.assoc_opt m.mistake slips with
                      | Some slip when wrong <> slip -> fail (Printf.sprintf "%s: %s gives %d, worked out %d, for %S" k m.mistake wrong slip p)
                      | _ -> ()))
              | _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
            given)

let () =
  trials ();
  if List.length said <> 20 then fail "the header speaks of twenty mistakes";
  (* the mistakes that bear on a kind are in the order of their declarations,
     and every mistake bears on some kind *)
  List.iter
    (fun (k, _, bearing) ->
      let bearing = List.map fst bearing in
      if List.filter (fun name -> List.mem name bearing) declared_order <> bearing then fail (k ^ ": its mistakes are not in the order of the header"))
    kinds;
  List.iter
    (fun name -> if not (List.exists (fun (_, _, bearing) -> List.mem_assoc name bearing) kinds) then fail (name ^ " bears on no kind"))
    declared_order;
  let base = load_file "dynamic_programming.rhm" in
  let seen = Hashtbl.create 16 and generated = Hashtbl.create 4 in
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at_each_budget - 1 do
      Random.init (seed + seed_offset + (100000 * cost));
      match Rhema_engine.generate spec with
      | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "cost %d seed %d: %s" cost seed m)
      | q -> (
          let k = kind q and p = q.Rhema_engine.prompt in
          Hashtbl.replace seen k ();
          Hashtbl.replace generated cost (1 + Option.value ~default:0 (Hashtbl.find_opt generated cost));
          if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
          (match Rhema_engine.attribute q.Rhema_engine.tree "text" with
           | Rhema_engine.Text t when t = p -> ()
           | _ -> fail (Printf.sprintf "%s: the prompt is not the text of the question, for %S" k p));
          match lookup k with
          | None -> fail ("a kind the header does not list: " ^ k)
          | Some (_, price, _) -> if price <> cost then fail (Printf.sprintf "%s at cost %d" k cost) else examine k p q)
    done
  done;
  for cost = 1 to 3 do
    let count = Option.value ~default:0 (Hashtbl.find_opt generated cost) in
    if count < questions_at_each_budget then fail (Printf.sprintf "only %d questions at cost %d" count cost)
  done;
  List.iter (fun (k, _, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) kinds;
  (* How often a short-sighted way misses the right answer. Down the triangle
     and across the square the comments say that it often does: in more than
     a fifth of the questions. The other short-sighted ways miss it in more
     than a tenth, and none of them misses it in more than three quarters. *)
  List.iter
    (fun (k, name, floor) ->
      let missed = count_of (Printf.sprintf "%s: %s" k name) and questions = count_of k in
      if float_of_int missed <= floor *. float_of_int questions || 4 * missed >= 3 * questions then
        fail (Printf.sprintf "%s: %s misses the right answer in %d of %d questions" k name missed questions))
    [ ("triangle_path", "greedy_path", 0.2); ("cheapest_path", "greedy_path", 0.2); ("fewest_coins", "greedy_coins", 0.1);
      ("longest_increasing", "greedy_from_first", 0.1); ("best_load", "greedy_by_value", 0.1); ("best_load", "bag_filled", 0.1) ];
  (* Every choice the grammar offers is taken at least once, and no other. *)
  let numbers first last = List.map string_of_int (ints first last) in
  let each names what = List.map (fun (name, choices) -> (what name, choices)) names in
  let pairs firsts seconds = List.concat_map (fun a -> List.map (pair a) (seconds a)) firsts in
  let places = ints 1 7 in
  (* the crossing is inside the town, not on its edge *)
  let inside = pairs (ints 3 6) (fun blocks -> ints 1 (blocks - 1)) in
  let choices =
    [ ("grid_routes: blocks east and north", pairs (ints 2 7) (fun _ -> ints 2 7));
      ( "stairs: stairs and steps",
        List.concat_map (fun (steps, _, _) -> List.map (fun stairs -> Printf.sprintf "%d by %s" stairs (steps_name steps)) (ints 5 12)) ways_said );
      ("routes_through: blocks east, and the crossing", inside); ("routes_through: blocks north, and the crossing", inside);
      ("routes_avoiding: blocks east, and the crossing", inside); ("routes_avoiding: blocks north, and the crossing", inside);
      ("best_run: the whole list adds up to", [ "less than 0"; "0"; "more" ]);
      ( "fewest_coins: coins and sum",
        List.concat_map
          (fun (middle, large) ->
            List.filter_map (fun amount -> if amount = large then None else Some (Printf.sprintf "1 %d %d for %d" middle large amount)) (ints 6 24))
          coins_said );
      ("longest_increasing: the answer", numbers 2 6); ("best_load: weight of A", numbers 5 9); ("best_load: weight of B", numbers 3 7);
      ("best_load: weight of C", numbers 2 6); ("best_load: weight of D", numbers 1 5); ("best_load: value of D", numbers 4 9);
      ("best_load: value of C above that of D", numbers 1 3); ("best_load: value of B above that of C", numbers 1 3);
      ("best_load: value of A above that of B", numbers 1 3); ("best_load: room above the heaviest item", numbers 0 8);
      ("best_load: the bag is one short of twice the heaviest item", [ "yes"; "no" ]);
      ("best_load: the bag is one short of all the items", [ "yes"; "no" ]);
      (* A and B are too heavy to be the only two that fit, and so are A and
         C: the bag that holds them holds a lighter two as well *)
      ("best_load: the only two items that fit together are", [ "A D"; "B C"; "B D"; "C D" ]);
      ("best_load: the lightest two items fill the bag", [ "yes"; "no" ]);
      ("best_run: the one negative number is number", numbers 1 7); ("best_run: the one positive number is number", numbers 1 7) ]
    @ each (List.map (fun place -> (place, numbers (-9) (-1) @ numbers 1 9)) places) (Printf.sprintf "best_run: number %d")
    @ each (List.map (fun place -> (place, numbers 10 99)) places) (Printf.sprintf "longest_increasing: number %d")
    (* the lower rows of the triangle have the larger numbers *)
    @ List.concat_map
        (fun (row, most) -> List.map (fun place -> (Printf.sprintf "triangle_path: row %d, number %d" row place, numbers 1 most)) (ints 1 row))
        [ (1, 9); (2, 9); (3, 15); (4, 30) ]
    (* the places of the square away from its two ends and from the two next
       to the start have the wider range of costs *)
    @ List.concat_map
        (fun row ->
          List.map
            (fun column ->
              let near_an_end = List.mem (row, column) [ (1, 1); (1, 2); (2, 1); (3, 3) ] in
              (Printf.sprintf "cheapest_path: row %d, column %d" row column, numbers 1 (if near_an_end then 9 else 20)))
            (ints 1 3))
        (ints 1 3)
    @ List.concat_map (fun (k, _, bearing) -> List.map (fun (name, becomes) -> (Printf.sprintf "%s: %s" k name, becomes)) bearing) kinds
  in
  List.iter
    (fun (topic, offered) ->
      let met = Option.value ~default:[] (Hashtbl.find_opt noted topic) in
      List.iter (fun choice -> if not (List.mem choice met) then fail (Printf.sprintf "never generated: %s %s" topic choice)) offered;
      List.iter (fun choice -> if not (List.mem choice offered) then fail (Printf.sprintf "not offered: %s %s" topic choice)) met)
    choices;
  Hashtbl.iter (fun topic _ -> if not (List.mem_assoc topic choices) then fail ("nothing is said of: " ^ topic)) noted;
  (* The grammar as it is written sets itself the budget 2 and gives a
     question of that price. *)
  for seed = 0 to 199 do
    Random.init (seed + seed_offset);
    match Rhema_engine.generate base with
    | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "the grammar's own budget, seed %d: %s" seed m)
    | q -> (
        match lookup (kind q) with
        | Some (_, 2, _) when Rhema_engine.consumption q.Rhema_engine.tree "cost" = 2 -> ()
        | _ -> fail (Printf.sprintf "the grammar's own budget gave %s, not a question of price 2" (kind q)))
  done;
  (* A budget that no form is priced at gives no question. *)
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
  if !failures = 0 then print_endline "Rhema dynamic_programming tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d dynamic_programming test(s) failed." !failures);
    exit 1
  end
