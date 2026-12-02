(* Independent checks for partitions.rhm. Every question is matched against
   the whole sentence of its form, the numbers are read back from it as they
   are printed, and the answer is found again by really counting: the things
   asked for are written out or built one step at a time and counted, never
   with the table of partition numbers or the closed formulas the grammar
   uses (n / 2 rounded down, n^2 / 12 rounded, the binomial coefficients, the
   formulas of the Stirling numbers, (2n choose n) / (n + 1), the factorials
   of the teams, the share (a - b) / (a + b) of the ballot problem):

   exact_parts      every partition of n is written out (the sums in falling
                    order, each once) and those of exactly two or three
                    numbers are counted.
   at_most_parts    the same list; those of at most two or three numbers are
                    counted, n alone among them. The count is that of n + k
                    with exactly k numbers, as the grammar's comment promises.
   ordered_sums     the first number of the sum is tried at every value, then
                    the second, and the rows of k positive numbers that add
                    up to n are counted.
   partition_count  the partitions of n written out are counted. This is the
                    grammar's table, entry by entry, from 5 to 20.
   unnamed_groups   the students are placed one at a time, each into one of
                    the groups there are already or into a new one (the
                    restricted growth strings), and the splits that end with
                    k groups are counted.
   catalan          each story by its own count. Brackets: every row of n
                    opening and n closing brackets is written out and those
                    that match are counted (the depth never falls below 0).
                    Polygon: every set of sides - 3 diagonals no two of which
                    cross is built, diagonal by diagonal, and counted. Paths:
                    the number of ways to reach each point on or below the
                    line y = x is the sum of those of the point to its left
                    and of the point below it, from (0, 0) to (n, n).
                    Handshakes: the first person still free takes each other
                    free person in turn as partner, a pair of arms that
                    crosses one already there is thrown away, and the ways
                    that leave nobody free are counted. The four counts
                    agree, as the comment promises.
   different_parts  the partitions of n written out in which no number
                    stands twice are counted: the second column of the
                    grammar's table, entry by entry.
   odd_parts        the partitions of n written out in which every number is
                    odd are counted. There are as many as into different
                    numbers, as the comment promises.
   equal_teams      the first player's team is picked (the m - 1 others out
                    of those left, by Pascal's triangle), and then the teams
                    of the rest in the same way. The number of players is
                    m k, at most 16.
   ballot           the number of counts that reach each state of the vote
                    with the winner strictly ahead at every state after the
                    start is the sum of those of the two states one vote
                    earlier, from 0 : 0 to a : b.
   identical_boxes  the splits of the books into one group, into two, ...,
                    into k groups (found as for unnamed_groups) are added up:
                    the boxes left over stay empty.
   largest_part     the partitions of n written out whose largest number is
                    k are counted. There are as many as with exactly k
                    numbers, as the comment promises.

   At start-up every one of these counts is tried against a second one that
   works in another way: the partitions against the dynamic programme over
   the allowed parts and the recurrence p(n, k) = p(n - 1, k - 1) +
   p(n - k, k); the ordered sums against the rearrangements of the partitions
   written out; the splits against the set partitions written out as lists
   and the recurrence S(n, k) = k S(n - 1, k) + S(n - 1, k - 1); the matched
   rows against the recurrence over the first matching pair, the cuts of a
   polygon against the recurrence over the triangle on one side, the paths
   against every path written out, the handshakes against the recurrence over
   the partner of one person; the teams against teams really formed; the
   ballot against every order of the votes written out. The closed formulas
   of the grammar's comments are tried there too, as the promises they are.

   The mistakes are found again from what their descriptions say the student
   does. order_counted counts the rows of k numbers that add up to n
   (exact_parts) or every row of positive numbers that adds up to n, the
   first number tried at every value (partition_count). exactly_counted
   counts the partitions of exactly k numbers. order_ignored counts the
   partitions of exactly k numbers too, where the rows were asked for.
   groups_named gives the groups names: the students are put one at a time
   into any of k named groups and the ways that leave none empty are counted
   (unnamed_groups); the players are seated one at a time in any named team
   that still has room (equal_teams). central_binomial is the entry (2n, n)
   of Pascal's triangle. all_partitions counts every partition of n.
   empty_forbidden counts the splits into exactly k groups. all_orders counts
   every order of the votes, state by state. smaller_allowed counts the
   partitions with no number above k. Every one of them changes the answer
   of every question of its form, so a question lists exactly the mistake of
   its form (the form of the sums with the order left out has two, one for
   each of its two kinds), described word for word as the grammar declares
   it.

   Every answer is a whole number, and the engine writes a whole number so
   that WeBWorK takes no other whole number for it; so a mistaken answer need
   only be another number and, below 1000, more than 0.2% away. That is why
   two boxes are asked with at most 9 books: with 10 the count without an
   empty box, 511, would be too near 512.

   For every question: there is one blank, the context is Numeric, the answer
   is one whole number. Every kind must come up at its price and at no other,
   the budget must be spent, the grammar's own budget must give a question of
   price 2, and a budget outside 1 to 3 must give no question.

   What each form is asked with is pinned: every choice must come up, and
   nothing else. exact_parts, at_most_parts and largest_part have 6 to 30
   with 2 or 3; ordered_sums 5 to 20 with 2 or 3; partition_count,
   different_parts and odd_parts 5 to 20; unnamed_groups 4 to 10 students in
   2 to 4 groups, more students than groups; catalan each of its four stories
   with n from 3 to 9; equal_teams 2 to 8 teams of 2 to 8 with at most 16
   players; ballot 3 to 10 votes against 2 to 9, fewer; identical_boxes 4 to
   10 books in 2 to 4 boxes, more books than boxes and at most 9 books for 2
   boxes. The weights of the forms are not pinned. *)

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
let numbers values = String.concat " " (List.map string_of_int values)

(* A count is made once for each question it is asked of, and kept. *)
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
   zero; no form prints a zero. The number of parts, groups or boxes is
   written as a word. *)
let words = Str.quote
let a_number = "\\([1-9][0-9]*\\)"
let two_or_three = "\\(two\\|three\\)"
let two_to_four = "\\(two\\|three\\|four\\)"

let fields count pattern text =
  if Str.string_match (Str.regexp pattern) text 0 && Str.match_end () = String.length text then
    List.init count (fun n -> Str.matched_group (n + 1) text)
  else failwith "the wording is not the expected one"

let fits pattern text = Str.string_match (Str.regexp pattern) text 0 && Str.match_end () = String.length text
let numbers_of count pattern text = List.map int_of_string (fields count pattern text)

let number_of_word = function
  | "two" -> 2
  | "three" -> 3
  | "four" -> 4
  | word -> failwith ("not a number written as a word: " ^ word)

(* ---- Pascal's triangle ---- *)

(* The entry of row n at place k, by additions alone. *)
let binomial =
  let known = Hashtbl.create 512 in
  let rec entry n k =
    if k < 0 || k > n then 0
    else if k = 0 || k = n then 1
    else
      match Hashtbl.find_opt known (n, k) with
      | Some sum -> sum
      | None ->
          let sum = entry (n - 1) (k - 1) + entry (n - 1) k in
          Hashtbl.replace known (n, k) sum;
          sum
  in
  fun n k ->
    if n < 0 || n > 40 then failwith "a row of Pascal's triangle out of reach";
    entry n k

(* ---- The partitions of a number ---- *)

(* Every partition of n, written out: its numbers in falling order, the
   first tried at every value that the number before it allows. *)
let partitions =
  remembered (fun n ->
      if n < 0 || n > 40 then failwith "a number out of reach";
      let rec from left ceiling =
        if left = 0 then [ [] ]
        else
          List.concat_map
            (fun first -> List.map (fun rest -> first :: rest) (from (left - first) first))
            (List.rev (range 1 (min left ceiling)))
      in
      from n n)

let largest parts = List.fold_left max 0 parts
let all_different parts = size (List.sort_uniq compare parts) = size parts
let all_odd parts = List.for_all (fun part -> part mod 2 = 1) parts
let every_partition = remembered (fun n -> size (partitions n))
let with_exactly = remembered (fun (n, k) -> count_if (fun parts -> size parts = k) (partitions n))
let with_at_most = remembered (fun (n, k) -> count_if (fun parts -> size parts <= k) (partitions n))
let with_largest = remembered (fun (n, k) -> count_if (fun parts -> largest parts = k) (partitions n))
let with_none_above = remembered (fun (n, k) -> count_if (fun parts -> largest parts <= k) (partitions n))
let into_different = remembered (fun n -> count_if all_different (partitions n))
let into_odd = remembered (fun n -> count_if all_odd (partitions n))

(* The second count: the dynamic programme over the allowed parts. The ways
   of making each total are added up, one allowed part after another; a part
   that may stand once only is added from the top down. *)
let sums_from ?(once = false) parts n =
  if n < 0 then 0
  else begin
    let ways = Array.make (n + 1) 0 in
    ways.(0) <- 1;
    List.iter
      (fun part ->
        if part < 1 then failwith "a part that is not positive";
        if once then
          for sum = n downto part do
            ways.(sum) <- ways.(sum) + ways.(sum - part)
          done
        else
          for sum = part to n do
            ways.(sum) <- ways.(sum) + ways.(sum - part)
          done)
      parts;
    ways.(n)
  end

(* The second count of the partitions of exactly k numbers: the smallest
   number is 1 and is taken away, or every number is made 1 smaller. *)
let rec parts_recurrence n k =
  if n = 0 && k = 0 then 1 else if n <= 0 || k <= 0 then 0 else parts_recurrence (n - 1) (k - 1) + parts_recurrence (n - k) k

(* ---- Sums with the order counted ---- *)

(* The rows of k positive numbers that add up to n: the first number is tried
   at every value, then the rest. *)
let rec ordered_sums n k =
  if k = 0 then if n = 0 then 1 else 0 else total (List.map (fun first -> ordered_sums (n - first) (k - 1)) (range 1 n))

(* Every row of positive numbers that adds up to n, of any length: each row
   is reached once, number by number. *)
let all_ordered_sums =
  remembered (fun n ->
      if n < 1 || n > 22 then failwith "a number out of reach";
      let rec rows left =
        if left = 0 then 1
        else begin
          let found = ref 0 in
          for first = 1 to left do
            found := !found + rows (left - first)
          done;
          !found
        end
      in
      rows n)

(* The second count: the different orders in which the numbers of a
   partition can be written, each written out. *)
let rec orders_of = function
  | [] -> [ [] ]
  | list ->
      List.concat_map
        (fun first ->
          let rec without = function [] -> [] | x :: rest -> if x = first then rest else x :: without rest in
          List.map (fun rest -> first :: rest) (orders_of (without list)))
        (List.sort_uniq compare list)

(* ---- Splits of a set into groups ---- *)

(* The splits of a number of things into unnamed groups, none empty, counted
   by the number of groups: the things are placed one at a time, each into
   one of the groups there are already or into a new one. *)
let splits =
  remembered (fun things ->
      if things < 0 || things > 11 then failwith "a set out of reach";
      let counts = Array.make (things + 1) 0 in
      let rec place thing groups =
        if thing = things then counts.(groups) <- counts.(groups) + 1
        else begin
          for _group = 1 to groups do
            place (thing + 1) groups
          done;
          place (thing + 1) (groups + 1)
        end
      in
      place 0 0;
      counts)

let unnamed_groups things groups = if groups < 0 || groups > things then 0 else (splits things).(groups)

(* Boxes that look the same and may stay empty: the things make one group,
   or two, ..., or as many as there are boxes. *)
let at_most_groups things groups = total (List.map (unnamed_groups things) (range 1 groups))

(* Groups with names: each thing goes into any of the groups, and the ways
   that leave no group empty are counted. *)
let named_groups =
  remembered (fun (things, groups) ->
      if things < 0 || things > 11 || groups < 1 || groups > 4 then failwith "a set out of reach";
      let full = (1 lsl groups) - 1 in
      let rec place thing used =
        if thing = things then if used = full then 1 else 0
        else begin
          let ways = ref 0 in
          for group = 0 to groups - 1 do
            ways := !ways + place (thing + 1) (used lor (1 lsl group))
          done;
          !ways
        end
      in
      place 0 0)

(* The second counts: the set partitions written out as lists of groups, and
   the recurrence that puts the last thing into one of the k groups of the
   others or into a group of its own. *)
let rec listed_splits = function
  | [] -> [ [] ]
  | thing :: rest ->
      List.concat_map
        (fun split ->
          ([ thing ] :: split)
          :: List.mapi (fun i _ -> List.mapi (fun j group -> if i = j then thing :: group else group) split) split)
        (listed_splits rest)

let rec stirling n k =
  if n = 0 && k = 0 then 1 else if n <= 0 || k <= 0 then 0 else (k * stirling (n - 1) k) + stirling (n - 1) (k - 1)

(* ---- The four stories of the Catalan numbers ---- *)

(* Every row of a of one letter and b of another, written out. *)
let rec rows first second a b =
  if a = 0 && b = 0 then [ "" ]
  else
    (if a > 0 then List.map (fun rest -> first ^ rest) (rows first second (a - 1) b) else [])
    @ if b > 0 then List.map (fun rest -> second ^ rest) (rows first second a (b - 1)) else []

(* Whether the brackets of a row match: none is closed before it is opened,
   and none is left open. *)
let matched row =
  let depth = ref 0 and sound = ref true in
  String.iter
    (fun bracket ->
      if bracket = '(' then incr depth else decr depth;
      if !depth < 0 then sound := false)
    row;
  !sound && !depth = 0

let matched_rows =
  remembered (fun n ->
      if n < 0 || n > 9 then failwith "too many brackets";
      count_if matched (rows "(" ")" n n))

(* The second count: the first bracket is closed after i matched pairs, and
   the rest of the row is a matched row of its own. *)
let rec rows_recurrence n =
  if n = 0 then 1 else total (List.map (fun i -> rows_recurrence i * rows_recurrence (n - 1 - i)) (range 0 (n - 1)))

(* Two chords of a circle whose ends are numbered round it cross when
   exactly one end of the one lies between the ends of the other. *)
let crossing (a, b) (c, d) = (a < c && c < b && b < d) || (c < a && a < d && d < b)

(* The ways of cutting a convex polygon into triangles: every set of
   sides - 3 diagonals of which no two cross inside it, built diagonal by
   diagonal. *)
let cuts =
  remembered (fun sides ->
      if sides < 3 || sides > 11 then failwith "a polygon out of reach";
      let diagonals =
        List.concat_map
          (fun i ->
            List.filter_map
              (fun j -> if j - i >= 2 && not (i = 1 && j = sides) then Some (i, j) else None)
              (range (i + 1) sides))
          (range 1 sides)
      in
      let wanted = sides - 3 in
      let rec choose chosen taken open_ones =
        if taken = wanted then 1
        else
          match open_ones with
          | [] -> 0
          | diagonal :: rest ->
              (if List.exists (crossing diagonal) chosen then 0 else choose (diagonal :: chosen) (taken + 1) rest)
              + choose chosen taken rest
      in
      choose [] 0 diagonals)

(* The second count: the triangle on one side of the polygon has its third
   corner at one of the other corners, and leaves a polygon on either side
   of it (two corners alone are a side, cut in one way). *)
let rec cuts_recurrence corners =
  if corners = 2 then 1
  else total (List.map (fun third -> cuts_recurrence (third + 1) * cuts_recurrence (corners - third)) (range 1 (corners - 2)))

(* The paths from (0, 0) to (n, n) by steps right and up that never go above
   the line y = x: a point on or below the line is reached from its left or
   from below. *)
let paths_below =
  remembered (fun n ->
      if n < 0 || n > 20 then failwith "a path out of reach";
      let ways = Array.make_matrix (n + 1) (n + 1) 0 in
      for x = 0 to n do
        for y = 0 to x do
          ways.(x).(y) <-
            (if x = 0 && y = 0 then 1 else (if x > 0 then ways.(x - 1).(y) else 0) + if y > 0 then ways.(x).(y - 1) else 0)
        done
      done;
      ways.(n).(n))

(* The second count: every path written out, and followed step by step. *)
let never_above path =
  let x = ref 0 and y = ref 0 and sound = ref true in
  String.iter
    (fun step ->
      if step = 'R' then incr x else incr y;
      if !y > !x then sound := false)
    path;
  !sound

(* The ways for the people round a table to shake hands in pairs with no two
   pairs of arms crossing: the first person still free takes each other free
   person in turn, and a pair that crosses one already there is thrown away. *)
let handshakes =
  remembered (fun people ->
      if people < 0 || people > 18 then failwith "a table out of reach";
      let rec shake free pairs =
        match free with
        | [] -> 1
        | first :: rest ->
            total
              (List.map
                 (fun partner ->
                   let pair = (first, partner) in
                   if List.exists (crossing pair) pairs then 0
                   else shake (List.filter (fun person -> person <> partner) rest) (pair :: pairs))
                 rest)
      in
      shake (range 1 people) [])

(* The second count: one person's partner leaves an even number of people on
   either side, who shake hands among themselves. *)
let rec handshakes_recurrence people =
  if people = 0 then 1
  else if people mod 2 = 1 then 0
  else
    total
      (List.map
         (fun between -> handshakes_recurrence between * handshakes_recurrence (people - 2 - between))
         (range 0 (people - 2)))

(* ---- Equal teams ---- *)

(* Unnamed teams of a size: the first player's team is picked, the others of
   it out of those left, and then the teams of the rest. *)
let rec equal_teams players team =
  if team < 1 || players mod team <> 0 then failwith "the players do not make whole teams";
  if players = 0 then 1 else binomial (players - 1) (team - 1) * equal_teams (players - team) team

(* Teams with names: the players are seated one at a time, each in any team
   that still has room. The rooms left are the state. *)
let named_teams =
  let known = Hashtbl.create 4096 in
  let rec seat rooms =
    if List.for_all (fun room -> room = 0) rooms then 1
    else
      match Hashtbl.find_opt known rooms with
      | Some ways -> ways
      | None ->
          let ways =
            total
              (List.mapi
                 (fun i room ->
                   if room = 0 then 0 else seat (List.mapi (fun j other -> if i = j then other - 1 else other) rooms))
                 rooms)
          in
          Hashtbl.replace known rooms ways;
          ways
  in
  fun teams team ->
    if teams < 1 || team < 1 || teams * team > 16 then failwith "teams out of reach";
    seat (List.init teams (fun _ -> team))

(* Every way of taking a number of the items of a list. *)
let rec taken count list =
  if count = 0 then [ [] ]
  else match list with [] -> [] | x :: rest -> List.map (fun others -> x :: others) (taken (count - 1) rest) @ taken count rest

(* The second count: the teams really formed, the first player still without
   a team taking every choice of team-mates in turn. *)
let rec teams_formed players team =
  match players with
  | [] -> 1
  | _first :: rest ->
      total
        (List.map
           (fun mates -> teams_formed (List.filter (fun player -> not (List.mem player mates)) rest) team)
           (taken (team - 1) rest))

let rec factorial n = if n <= 1 then 1 else n * factorial (n - 1)

(* ---- The ballot problem ---- *)

(* The counts of the votes that reach x : y, state by state. With `ahead`
   only the counts are kept in which the winner is strictly ahead at every
   state after the start. *)
let counts_reaching ~ahead a b =
  if a < 0 || b < 0 || a + b > 40 then failwith "an election out of reach";
  let ways = Array.make_matrix (a + 1) (b + 1) 0 in
  for x = 0 to a do
    for y = 0 to b do
      ways.(x).(y) <-
        (if x = 0 && y = 0 then 1
         else if ahead && x <= y then 0
         else (if x > 0 then ways.(x - 1).(y) else 0) + if y > 0 then ways.(x).(y - 1) else 0)
    done
  done;
  ways.(a).(b)

let winner_ahead = remembered (fun (a, b) -> counts_reaching ~ahead:true a b)
let every_order = remembered (fun (a, b) -> counts_reaching ~ahead:false a b)

(* The second count: every order of the votes written out, W for the winner
   and L for the loser, and followed vote by vote. *)
let always_ahead count =
  let winner = ref 0 and loser = ref 0 and sound = ref true in
  String.iter
    (fun vote ->
      if vote = 'W' then incr winner else incr loser;
      if !winner <= !loser then sound := false)
    count;
  !sound

(* ---- What each form was asked with ---- *)

let asked : (string * string, unit) Hashtbl.t = Hashtbl.create 1024
let note label what = Hashtbl.replace asked (label, what) ()
let stories = [ "brackets"; "polygon"; "paths"; "handshakes" ]

(* Every choice the grammar offers, form by form. *)
let offered =
  let pairs firsts seconds keep =
    List.concat_map (fun a -> List.filter_map (fun b -> if keep a b then Some (numbers [ a; b ]) else None) seconds) firsts
  in
  let any _ _ = true in
  let alone values = List.map string_of_int values in
  [ ("exact_parts", pairs (range 6 30) [ 2; 3 ] any);
    ("at_most_parts", pairs (range 6 30) [ 2; 3 ] any);
    ("ordered_sums", pairs (range 5 20) [ 2; 3 ] any);
    ("partition_count", alone (range 5 20));
    ("unnamed_groups", pairs (range 4 10) (range 2 4) (fun students groups -> students > groups));
    ("catalan", List.concat_map (fun story -> List.map (fun n -> Printf.sprintf "%s %d" story n) (range 3 9)) stories);
    ("different_parts", alone (range 5 20));
    ("odd_parts", alone (range 5 20));
    ("equal_teams", pairs (range 2 8) (range 2 8) (fun team teams -> team * teams <= 16));
    ("ballot", pairs (range 3 10) (range 2 9) (fun winner loser -> loser < winner));
    ("identical_boxes", pairs (range 4 10) (range 2 4) (fun books boxes -> books > boxes && (boxes > 2 || books <= 9)));
    ("largest_part", pairs (range 6 30) [ 2; 3 ] any) ]

(* ---- The answer of each form, found again ---- *)

(* The right answer of a question and the answer of the mistake its form is
   open to, both found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let p = q.Rhema_engine.prompt in
  let k = kind q in
  match k with
  | "exact_parts" -> (
      match
        fields 2
          (words "In how many ways can [`" ^ a_number ^ words "`] be written as a sum of exactly " ^ two_or_three
          ^ words " positive whole numbers, when the order of the numbers does not matter?")
          p
      with
      | [ n; word ] ->
          let n = int_of_string n and parts = number_of_word word in
          note k (numbers [ n; parts ]);
          (with_exactly (n, parts), [ ("order_counted", ordered_sums n parts) ])
      | _ -> failwith "a number and a word were expected")
  | "at_most_parts" -> (
      match
        fields 3
          (words "In how many ways can [`" ^ a_number ^ words "`] be written as a sum of at most " ^ two_or_three
          ^ words " positive whole numbers, when the order of the numbers does not matter? The number [`"
          ^ a_number ^ words "`] alone counts as a sum of one number.")
          p
      with
      | [ n; word; again ] ->
          if n <> again then failwith "the number is not repeated as it was";
          let n = int_of_string n and parts = number_of_word word in
          let exactly = with_exactly (n, parts) and at_most = with_at_most (n, parts) in
          (* the promise of the comment: 1 can be added to each of the k
             numbers, a missing one counting as 0 *)
          if at_most <> with_exactly (n + parts, parts) then
            failwith "the count is not that of n + k with exactly k numbers";
          note k (numbers [ n; parts ]);
          (at_most, [ ("exactly_counted", exactly) ])
      | _ -> failwith "two numbers and a word were expected")
  | "ordered_sums" -> (
      match
        fields 2
          (words "In how many ways can [`" ^ a_number ^ words "`] be written as a sum of exactly " ^ two_or_three
          ^ words " positive whole numbers, when sums with the same numbers in a different order are counted as different?")
          p
      with
      | [ n; word ] ->
          let n = int_of_string n and parts = number_of_word word in
          note k (numbers [ n; parts ]);
          (ordered_sums n parts, [ ("order_ignored", with_exactly (n, parts)) ])
      | _ -> failwith "a number and a word were expected")
  | "partition_count" -> (
      match
        numbers_of 1
          (words
             "A partition of a number is a way of writing it as a sum of positive whole numbers in which the order does \
              not matter; the number alone counts as one. How many partitions has [`"
          ^ a_number ^ words "`]?")
          p
      with
      | [ n ] ->
          note k (string_of_int n);
          (every_partition n, [ ("order_counted", all_ordered_sums n) ])
      | _ -> failwith "a number was expected")
  | "unnamed_groups" -> (
      match
        fields 2
          (words "In how many ways can [`" ^ a_number ^ words "`] students be split into " ^ two_to_four
          ^ words " groups, none of them empty, when the groups have no names and no order?")
          p
      with
      | [ students; word ] ->
          let students = int_of_string students and groups = number_of_word word in
          note k (numbers [ students; groups ]);
          (unnamed_groups students groups, [ ("groups_named", named_groups (students, groups)) ])
      | _ -> failwith "a number and a word were expected")
  | "catalan" ->
      let brackets =
        words "In how many ways can [`" ^ a_number ^ words "`] opening brackets and [`" ^ a_number
        ^ words "`] closing brackets be written in a row so that the brackets match?"
      and polygon =
        words "In how many ways can a convex polygon with [`" ^ a_number
        ^ words "`] sides be cut into triangles by diagonals that do not cross inside it?"
      and paths =
        words "A path goes from [`(0, 0)`] to [`(" ^ a_number ^ words ", " ^ a_number
        ^ words
            ")`] by steps of one unit to the right or one unit up. How many such paths never go above the line [`y = x`]?"
      and table =
        words "[`" ^ a_number
        ^ words
            "`] people sit round a table, and each shakes hands with one other. In how many ways can they do this so that \
             no two pairs of arms cross?"
      in
      let story, n, count =
        if fits brackets p then
          match numbers_of 2 brackets p with
          | [ opening; closing ] ->
              if opening <> closing then failwith "the brackets are not as many of each";
              ("brackets", opening, matched_rows opening)
          | _ -> failwith "two numbers were expected"
        else if fits polygon p then
          match numbers_of 1 polygon p with
          | [ sides ] -> ("polygon", sides - 2, cuts sides)
          | _ -> failwith "a number was expected"
        else if fits paths p then
          match numbers_of 2 paths p with
          | [ across; up ] ->
              if across <> up then failwith "the path does not end on the line";
              ("paths", across, paths_below across)
          | _ -> failwith "two numbers were expected"
        else
          match numbers_of 1 table p with
          | [ people ] ->
              if people mod 2 <> 0 then failwith "an odd number of people";
              ("handshakes", people / 2, handshakes people)
          | _ -> failwith "a number was expected"
      in
      (* the promise of the comment: the Catalan number is (2n choose n)
         divided by n + 1 *)
      if (n + 1) * count <> binomial (2 * n) n then failwith "the count is not (2n choose n) / (n + 1)";
      note k (Printf.sprintf "%s %d" story n);
      (count, [ ("central_binomial", binomial (2 * n) n) ])
  | "different_parts" -> (
      match
        fields 2
          (words "In how many ways can [`" ^ a_number
          ^ words
              "`] be written as a sum of positive whole numbers that are all different, when the order of the numbers \
               does not matter? The number [`"
          ^ a_number ^ words "`] alone counts as a sum.")
          p
      with
      | [ n; again ] ->
          if n <> again then failwith "the number is not repeated as it was";
          let n = int_of_string n in
          note k (string_of_int n);
          (into_different n, [ ("all_partitions", every_partition n) ])
      | _ -> failwith "two numbers were expected")
  | "odd_parts" -> (
      match
        fields 2
          (words "In how many ways can [`" ^ a_number
          ^ words
              "`] be written as a sum of positive whole numbers that are all odd, and may be repeated, when the order of \
               the numbers does not matter? The number [`"
          ^ a_number ^ words "`] alone counts as a sum where it is odd.")
          p
      with
      | [ n; again ] ->
          if n <> again then failwith "the number is not repeated as it was";
          let n = int_of_string n in
          (* the promise of the comment *)
          if into_odd n <> into_different n then failwith "not as many partitions into odd numbers as into different ones";
          note k (string_of_int n);
          (into_odd n, [ ("all_partitions", every_partition n) ])
      | _ -> failwith "two numbers were expected")
  | "equal_teams" -> (
      match
        numbers_of 3
          (words "In how many ways can [`" ^ a_number ^ words "`] players be split into [`" ^ a_number
         ^ words "`] teams of [`" ^ a_number ^ words "`], when the teams have no names and no order?")
          p
      with
      | [ players; teams; team ] ->
          if players <> teams * team then failwith "the players do not fill the teams";
          if players > 16 then failwith "more than 16 players";
          let unnamed = equal_teams players team and named = named_teams teams team in
          (* the promise of the comment: k! orders of the teams are one split *)
          if named <> factorial teams * unnamed then failwith "the named teams are not k! times the unnamed ones";
          note k (numbers [ team; teams ]);
          (unnamed, [ ("groups_named", named) ])
      | _ -> failwith "three numbers were expected")
  | "ballot" -> (
      match
        numbers_of 2
          (words "In an election one candidate gets [`" ^ a_number ^ words "`] votes and the other [`" ^ a_number
          ^ words
              "`]. The votes are counted one at a time. Two counts are the same when the votes for the two candidates \
               come in the same order. In how many counts is the winner ahead of the loser all the time after the first \
               vote?")
          p
      with
      | [ a; b ] ->
          if b >= a then failwith "the first candidate does not win";
          let ahead = winner_ahead (a, b) and all = every_order (a, b) in
          (* the promise of the comment: the share (a - b) / (a + b) *)
          if (a + b) * ahead <> (a - b) * all then failwith "the share of the counts is not (a - b) / (a + b)";
          note k (numbers [ a; b ]);
          (ahead, [ ("all_orders", all) ])
      | _ -> failwith "two numbers were expected")
  | "identical_boxes" -> (
      match
        fields 2
          (words "In how many ways can [`" ^ a_number ^ words "`] different books be put into " ^ two_to_four
          ^ words " boxes that look the same, when a box may stay empty?")
          p
      with
      | [ books; word ] ->
          let books = int_of_string books and boxes = number_of_word word in
          note k (numbers [ books; boxes ]);
          (at_most_groups books boxes, [ ("empty_forbidden", unnamed_groups books boxes) ])
      | _ -> failwith "a number and a word were expected")
  | "largest_part" -> (
      match
        numbers_of 2
          (words
             "A partition of a number is a way of writing it as a sum of positive whole numbers in which the order does \
              not matter. How many partitions of [`"
          ^ a_number ^ words "`] have [`" ^ a_number ^ words "`] as their largest number?")
          p
      with
      | [ n; top ] ->
          (* the promises of the comment: as many partitions have largest
             part k as have exactly k parts, and as many have no part above
             k as have at most k parts *)
          if with_largest (n, top) <> with_exactly (n, top) then
            failwith "not as many partitions with largest part k as with exactly k parts";
          if with_none_above (n, top) <> with_at_most (n, top) then
            failwith "not as many partitions with no part above k as with at most k parts";
          note k (numbers [ n; top ]);
          (with_largest (n, top), [ ("smaller_allowed", with_none_above (n, top)) ])
      | _ -> failwith "two numbers were expected")
  | k -> failwith ("unknown kind " ^ k)

(* ---- The working of this file, tried on examples ---- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  let every list condition = List.for_all condition list in
  let rec power base exponent = if exponent = 0 then 1 else base * power base (exponent - 1) in
  expect "Pascal's triangle"
    (List.map (binomial 6) (range 0 6) = [ 1; 6; 15; 20; 15; 6; 1 ]
    && binomial 10 3 = 120 && binomial 5 7 = 0 && binomial 0 0 = 1);
  expect "factorials" (List.map factorial (range 0 6) = [ 1; 1; 2; 6; 24; 120; 720 ]);
  (* the partitions written out *)
  expect "the partitions of 4" (partitions 4 = [ [ 4 ]; [ 3; 1 ]; [ 2; 2 ]; [ 2; 1; 1 ]; [ 1; 1; 1; 1 ] ]);
  expect "the partitions of 0 and of 1" (partitions 0 = [ [] ] && partitions 1 = [ [ 1 ] ]);
  expect "a number out of reach is refused" (refused (fun () -> partitions (-1)) && refused (fun () -> partitions 41));
  expect "every partition is a sum of positive numbers in falling order, and stands once"
    (every (range 1 33) (fun n ->
         let list = partitions n in
         every list (fun parts ->
             total parts = n && every parts (fun part -> part >= 1) && List.sort (fun a b -> compare b a) parts = parts)
         && size (List.sort_uniq compare list) = size list));
  expect "some numbers of partitions"
    (List.map every_partition [ 1; 2; 3; 4; 5; 6; 10; 20; 30 ] = [ 1; 2; 3; 5; 7; 11; 42; 627; 5604 ]);
  expect "the partitions of 6 by their kinds"
    (with_exactly (6, 2) = 3 && with_exactly (6, 3) = 3 && with_at_most (6, 3) = 7 && with_largest (6, 2) = 3
    && with_none_above (6, 2) = 4 && into_different 6 = 4 && into_odd 6 = 4);
  expect "different and odd numbers"
    (all_different [ 5; 3; 1 ] && (not (all_different [ 3; 3 ])) && all_odd [ 5; 1; 1 ] && not (all_odd [ 3; 2 ]));
  (* the written-out partitions against the dynamic programme over the
     allowed parts, and against the recurrence on the number of parts *)
  expect "the dynamic programme"
    (sums_from [ 1; 2; 5 ] 10 = 10
    && sums_from ~once:true [ 1; 2; 3; 4 ] 5 = 2
    && sums_from [ 2 ] 5 = 0
    && sums_from [ 1 ] (-1) = 0);
  expect "a part of 0 is refused" (refused (fun () -> sums_from [ 0 ] 3));
  List.iter
    (fun n ->
      let name what = Printf.sprintf "%s of %d, counted twice" what n in
      expect (name "the partitions") (sums_from (range 1 n) n = every_partition n);
      expect (name "the partitions into different numbers") (sums_from ~once:true (range 1 n) n = into_different n);
      expect (name "the partitions into odd numbers")
        (sums_from (List.filter (fun part -> part mod 2 = 1) (range 1 n)) n = into_odd n);
      (* the promise of the comment, beyond the numbers asked *)
      expect (name "the partitions into different and into odd numbers") (into_different n = into_odd n);
      List.iter
        (fun k ->
          expect
            (name (Printf.sprintf "the partitions with no number above %d" k))
            (sums_from (range 1 k) n = with_none_above (n, k));
          expect
            (name (Printf.sprintf "the partitions with largest number %d" k))
            (sums_from (range 1 k) (n - k) = with_largest (n, k));
          expect (name (Printf.sprintf "the partitions of %d numbers" k)) (parts_recurrence n k = with_exactly (n, k));
          expect (name (Printf.sprintf "the partitions of at most %d numbers" k))
            (total (List.map (parts_recurrence n) (range 1 k)) = with_at_most (n, k));
          (* the promises of the comment on the diagram turned on its side *)
          expect (name (Printf.sprintf "largest number %d and %d numbers" k k)) (with_largest (n, k) = with_exactly (n, k));
          expect
            (name (Printf.sprintf "no number above %d and at most %d numbers" k k))
            (with_none_above (n, k) = with_at_most (n, k)))
        (range 1 5))
    (range 1 33);
  (* the promises of the comment of price 1: n / 2 rounded down, n^2 / 12
     rounded to the nearest whole number (it is never half-way), and the
     count with at most k numbers that of n + k with exactly k *)
  List.iter
    (fun n ->
      expect (Printf.sprintf "%d as a sum of two numbers" n) (with_exactly (n, 2) = n / 2);
      expect (Printf.sprintf "%d as a sum of three numbers" n) (abs ((12 * with_exactly (n, 3)) - (n * n)) < 6);
      if n <= 30 then
        expect (Printf.sprintf "%d as a sum of at most two or three numbers" n)
          (with_at_most (n, 2) = with_exactly (n + 2, 2) && with_at_most (n, 3) = with_exactly (n + 3, 3)))
    (range 1 33);
  (* sums with the order counted *)
  expect "the ordered sums of 5"
    (ordered_sums 5 2 = 4 && ordered_sums 5 3 = 6 && ordered_sums 5 5 = 1 && ordered_sums 5 6 = 0 && all_ordered_sums 5 = 16);
  expect "the orders of a partition"
    (orders_of [ 2; 1; 1 ] = [ [ 1; 1; 2 ]; [ 1; 2; 1 ]; [ 2; 1; 1 ] ] && size (orders_of [ 3; 2; 1 ]) = 6);
  List.iter
    (fun n ->
      (* against the partitions written out in each of their orders *)
      if n <= 9 then begin
        expect (Printf.sprintf "the ordered sums of %d, counted twice" n)
          (all_ordered_sums n = total (List.map (fun parts -> size (orders_of parts)) (partitions n)));
        List.iter
          (fun k ->
            expect (Printf.sprintf "the ordered sums of %d with %d numbers, counted twice" n k)
              (ordered_sums n k
              = total (List.map (fun parts -> if size parts = k then size (orders_of parts) else 0) (partitions n))))
          (range 1 n)
      end;
      (* the promises of the comments: the k - 1 places to cut a row of n
         ones, and every gap cut or not *)
      expect (Printf.sprintf "the ordered sums of %d and the cuts of a row of ones" n)
        (ordered_sums n 2 = binomial (n - 1) 1 && ordered_sums n 3 = binomial (n - 1) 2 && all_ordered_sums n = power 2 (n - 1)))
    (range 1 20);
  (* splits into groups *)
  expect "the splits of 4 things" (Array.to_list (splits 4) = [ 0; 1; 7; 6; 1 ]);
  expect "the numbers of all splits"
    (List.map (fun n -> total (Array.to_list (splits n))) (range 1 10) = [ 1; 2; 5; 15; 52; 203; 877; 4140; 21147; 115975 ]);
  expect "no split into more groups than things" (unnamed_groups 3 4 = 0 && unnamed_groups 3 0 = 0 && unnamed_groups 0 0 = 1);
  List.iter
    (fun n ->
      if n <= 8 then begin
        let listed = listed_splits (range 1 n) in
        let tidy split = List.sort compare (List.map (List.sort compare) split) in
        expect (Printf.sprintf "the splits of %d things written out are splits, each once" n)
          (every listed (fun split -> List.sort compare (List.concat split) = range 1 n && not (List.mem [] split))
          && size (List.sort_uniq compare (List.map tidy listed)) = size listed);
        List.iter
          (fun k ->
            expect (Printf.sprintf "the splits of %d things into %d groups, counted twice" n k)
              (count_if (fun split -> size split = k) listed = unnamed_groups n k))
          (range 0 (n + 1))
      end;
      List.iter
        (fun k ->
          expect
            (Printf.sprintf "the splits of %d things into %d groups and the recurrence" n k)
            (stirling n k = unnamed_groups n k))
        (range 0 (n + 1));
      (* the promises of the comments: the formulas of the Stirling numbers,
         k! times as many with names, and the formulas of the boxes *)
      expect (Printf.sprintf "the formulas for %d things in groups" n)
        (unnamed_groups n 2 = power 2 (n - 1) - 1
        && 2 * unnamed_groups n 3 = power 3 (n - 1) - power 2 n + 1
        && 24 * unnamed_groups n 4 = power 4 n - (4 * power 3 n) + (6 * power 2 n) - 4);
      List.iter
        (fun k ->
          expect (Printf.sprintf "%d things in %d named groups" n k) (named_groups (n, k) = factorial k * unnamed_groups n k))
        (range 1 4);
      expect (Printf.sprintf "the formulas for %d books in boxes" n)
        (at_most_groups n 2 = power 2 (n - 1)
        && 2 * at_most_groups n 3 = power 3 (n - 1) + 1
        && 6 * at_most_groups n 4 = power 4 (n - 1) + (3 * power 2 (n - 1)) + 2))
    (range 1 10);
  expect "named groups" (named_groups (3, 2) = 6 && named_groups (2, 3) = 0 && named_groups (4, 1) = 1);
  (* the Catalan numbers, story by story *)
  let catalan = [ 1; 1; 2; 5; 14; 42; 132; 429; 1430; 4862 ] in
  expect "rows written out" (rows "(" ")" 1 2 = [ "())"; ")()"; "))(" ] && rows "W" "L" 0 0 = [ "" ]);
  expect "matched rows" (matched "(()())" && matched "" && (not (matched "())(")) && not (matched "(()"));
  expect "chords that cross"
    (crossing (1, 3) (2, 4) && crossing (2, 5) (1, 3) && (not (crossing (1, 4) (2, 3))) && not (crossing (1, 2) (2, 3)));
  expect "paths followed" (never_above "RRUU" && never_above "RURU" && (not (never_above "RUUR")) && not (never_above "URRU"));
  expect "the matched rows" (List.map matched_rows (range 0 9) = catalan);
  expect "the cuts of a polygon" (List.map cuts (range 3 11) = List.tl catalan && cuts 4 = 2 && cuts 6 = 14);
  expect "the paths below the line" (List.map paths_below (range 0 9) = catalan);
  expect "the handshakes" (List.map (fun n -> handshakes (2 * n)) (range 0 9) = catalan && handshakes 5 = 0);
  List.iter
    (fun n ->
      expect (Printf.sprintf "%d pairs of brackets, counted twice" n) (rows_recurrence n = matched_rows n);
      expect (Printf.sprintf "a polygon of %d sides, counted twice" (n + 2)) (cuts_recurrence (n + 2) = cuts (n + 2));
      expect
        (Printf.sprintf "the paths to (%d, %d), counted twice" n n)
        (count_if never_above (rows "R" "U" n n) = paths_below n);
      expect
        (Printf.sprintf "%d people round a table, counted twice" (2 * n))
        (handshakes_recurrence (2 * n) = handshakes (2 * n));
      (* the promise of the comment: one number counts all four, and it is
         (2n choose n) / (n + 1); (2n choose n) counts all the rows *)
      expect (Printf.sprintf "the four stories for %d" n)
        (matched_rows n = cuts (n + 2) && matched_rows n = paths_below n && matched_rows n = handshakes (2 * n));
      expect (Printf.sprintf "the Catalan number of %d and the binomial coefficient" n)
        ((n + 1) * matched_rows n = binomial (2 * n) n && size (rows "(" ")" n n) = binomial (2 * n) n))
    (range 1 9);
  (* equal teams *)
  expect "teams of two and of three"
    (equal_teams 4 2 = 3 && equal_teams 6 2 = 15 && equal_teams 6 3 = 10 && equal_teams 9 3 = 280);
  expect "players that do not make whole teams are refused" (refused (fun () -> equal_teams 7 2));
  expect "ways of taking" (size (taken 2 [ 1; 2; 3; 4 ]) = 6 && taken 3 [ 1; 2 ] = [] && taken 0 [ 1 ] = [ [] ]);
  expect "named teams" (named_teams 2 2 = 6 && named_teams 3 1 = 6 && named_teams 1 5 = 1 && named_teams 2 3 = 20);
  List.iter
    (fun team ->
      List.iter
        (fun teams ->
          let players = team * teams in
          if players <= 16 then begin
            if players <= 14 then
              expect (Printf.sprintf "%d teams of %d, counted twice" teams team)
                (teams_formed (range 1 players) team = equal_teams players team);
            (* the promise of the comment: k! orders of the teams are one
               split; and the named teams picked one after another *)
            expect (Printf.sprintf "%d named teams of %d" teams team)
              (named_teams teams team = factorial teams * equal_teams players team
              && named_teams teams team
                 = List.fold_left (fun ways picked -> ways * binomial (players - (picked * team)) team) 1 (range 0 (teams - 1)))
          end)
        (range 1 8))
    (range 1 8);
  (* the ballot problem *)
  expect "votes followed"
    (always_ahead "WWLWL" && always_ahead "W" && (not (always_ahead "WLWWL")) && not (always_ahead "LWWWW"));
  expect "three votes against two" (winner_ahead (3, 2) = 2 && every_order (3, 2) = 10 && winner_ahead (2, 2) = 0);
  List.iter
    (fun a ->
      List.iter
        (fun b ->
          if a <= 8 then begin
            let counts = rows "W" "L" a b in
            expect (Printf.sprintf "%d votes against %d, counted twice" a b)
              (count_if always_ahead counts = winner_ahead (a, b) && size counts = every_order (a, b))
          end;
          (* the promise of the comment *)
          expect (Printf.sprintf "the share of the counts for %d votes against %d" a b)
            ((a + b) * winner_ahead (a, b) = (a - b) * every_order (a, b) && every_order (a, b) = binomial (a + b) a))
        (range 0 (a - 1)))
    (range 1 10);
  (* what WeBWorK tells apart, and the promise of the comment on two boxes:
     up to 9 books the count without an empty box, one less, is far enough,
     and with 10 it would not be *)
  expect "a whole answer and itself" (not (told_apart 2000 2000));
  expect "a whole answer and its neighbour" (told_apart 2000 2001 && told_apart 16 15 && told_apart 256 255);
  expect "a whole answer and a neighbour too near" (not (told_apart 512 511));
  List.iter
    (fun books ->
      expect (Printf.sprintf "%d books in two boxes, with and without an empty box" books)
        (at_most_groups books 2 - unnamed_groups books 2 = 1
        && told_apart (at_most_groups books 2) (unnamed_groups books 2) = (books <= 9)))
    (range 4 10)

(* A number added to every seed, to try other questions. *)
let seed_offset = 0
let questions_at cost = if cost = 1 then 6000 else if cost = 2 then 5000 else 10000

let () =
  trials ();
  let base = load_file "partitions.rhm" in
  let prices =
    [ ("exact_parts", 1); ("at_most_parts", 1); ("ordered_sums", 1); ("partition_count", 1); ("unnamed_groups", 2);
      ("catalan", 2); ("different_parts", 2); ("odd_parts", 2); ("equal_teams", 3); ("ballot", 3); ("identical_boxes", 3);
      ("largest_part", 3) ]
  in
  (* the description of each mistake, word for word *)
  let described =
    [ ("order_counted", "counts sums that differ only in the order of their numbers as different");
      ("exactly_counted", "counts only the sums with exactly that many numbers, where fewer are allowed too");
      ("order_ignored", "counts sums that differ only in the order of their numbers once, where the order is to count");
      ( "groups_named",
        "counts the groups as if they had names, so that every split is counted once for each order of its groups" );
      ("central_binomial", "gives the binomial coefficient of 2n over n, without dividing by n + 1");
      ("all_partitions", "counts every partition, without the condition on its numbers");
      ("empty_forbidden", "counts only the ways in which no box stays empty");
      ("all_orders", "counts every order of the votes");
      ( "smaller_allowed",
        "counts the partitions with no number above the one given, though that number need not occur in them" ) ]
  in
  let seen = Hashtbl.create 16 and made = Hashtbl.create 16 in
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
                  List.iter
                    (fun (name, slip) ->
                      (* no mistake of this grammar leaves an answer as it is *)
                      if slip = want then fail (Printf.sprintf "%s: %s gives the right answer %d, for %S" k name want p)
                      else if
                        (* a marker must not take the mistake for the answer *)
                        not (told_apart want slip)
                      then fail (Printf.sprintf "%s: %s gives %d, too close to the answer %d, for %S" k name slip want p))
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
    (fun (mistake, k) ->
      if not (Hashtbl.mem made (mistake, k)) then fail (Printf.sprintf "%s never listed on %s" mistake k))
    [ ("order_counted", "exact_parts"); ("exactly_counted", "at_most_parts"); ("order_ignored", "ordered_sums");
      ("order_counted", "partition_count"); ("groups_named", "unnamed_groups"); ("central_binomial", "catalan");
      ("all_partitions", "different_parts"); ("all_partitions", "odd_parts"); ("groups_named", "equal_teams");
      ("all_orders", "ballot"); ("empty_forbidden", "identical_boxes"); ("smaller_allowed", "largest_part") ];
  (* every choice the grammar offers came up, and nothing else *)
  List.iter
    (fun (label, choices) ->
      List.iter
        (fun what -> if not (Hashtbl.mem asked (label, what)) then fail (label ^ ": never asked with " ^ what))
        choices)
    offered;
  let offered_set = Hashtbl.create 1024 in
  List.iter (fun (label, choices) -> List.iter (fun what -> Hashtbl.replace offered_set (label, what) ()) choices) offered;
  Hashtbl.iter
    (fun (label, what) () ->
      if not (List.mem_assoc label offered) then fail ("nothing is known of what is offered for " ^ label)
      else if not (Hashtbl.mem offered_set (label, what)) then fail (label ^ ": asked with " ^ what))
    asked;
  if !failures = 0 then print_endline "Rhema partitions tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d partitions test(s) failed." !failures);
    exit 1
  end
