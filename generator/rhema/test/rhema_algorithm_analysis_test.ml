(* Independent checks for algorithm_analysis.rhm. Every question is matched
   against the whole sentence of its form, the numbers are read back from
   it, and the answer is found again by running the algorithm the question
   describes, never by the closed formulas the grammar uses:

   loop_rectangle, loop_triangle, loop_pairs
                     the two loops are run, with the bounds read from the
                     question, and the passes of the statement are counted
                     one by one.
   linear_average    a list of n different items is made, linear search is
                     run for the item at each place, its comparisons are
                     counted, and the mean over the n places is taken as an
                     exact fraction.
   stepped_loop      the loop is run from its first value by its step up to
                     its bound, and its values are counted. The three values
                     the question prints first are the first three of the
                     run, the loop lands on its bound, and the dots stand for
                     one value at least: the values cannot be counted off
                     the question.
   halving_steps     the loop is run: as long as n is above 1 it is halved
                     with whole-number division, and the halvings are
                     counted.
   binary_search     a sorted list of N items is made and a real binary
                     search is run for every item in it and for a target in
                     every gap (before the first, between two neighbours,
                     after the last); the comparisons with a middle item are
                     counted and the largest count is taken. It is done with
                     the lower and with the upper middle of a part of even
                     length, and the two must agree.
   recurrence_constant, recurrence_linear
                     T is unfolded as it is printed, by a recursive function:
                     T(1) is the value given, and T(n) is the number of
                     smaller problems times T(n / 2) plus the other term.
   master_exponent   T is worked out from the recurrence (with T(1) = 1) at
                     b^29 and b^30, in floating point; the logarithm to base
                     b of the ratio of the two values estimates the exponent
                     of the growth, which must be within 0.01 of a whole
                     number: that number is p. The promise of the header is
                     checked as well: a is a whole power b^e of b (e is found
                     by multiplying b by itself), and e is not the exponent
                     of the other term.
   loop_pyramid, loop_triples
                     the three loops are run and the passes of the statement
                     are counted.
   doubling_prefix, doubling_suffix
                     the outer loop is run by doubling from 1 until its bound
                     is passed (it must land on the bound, and the dots of
                     the list must stand for one value at least), the inner
                     loop is run on every pass, and the passes of the
                     statement are counted.

   The mistakes are found again from what their descriptions say the student
   does. lengths_added runs each of the two loops once, alone, and adds the
   two counts. square_taken runs the two loops with the inner one from 1 to
   n on every pass. diagonal_counted runs them with the inner loop from i,
   not from i + 1. half_of_n takes n / 2. fencepost divides the distance
   from the first value to the bound by the step (which must divide it).
   rounded_up takes the least t with 2^t at least n, found by doubling.
   one_fewer runs the binary search again, giving up without a comparison
   once one item alone is left, and takes its largest count (which must be
   one below the right answer). branching_dropped unfolds the recurrence with
   one smaller problem. other_exponent takes the smaller of the exponent
   printed and e. cube_taken runs three loops from 1 to n each.
   every_pass_full multiplies the number of passes of the outer loop by the
   length of the longest pass of the inner one. A mistake whose working
   leaves the answer as it is concerns no question, by the rules of the
   language, so a question lists exactly the mistakes of its form whose value
   found here differs from the right answer, in the order they are declared;
   only rounded_up (when n is a power of 2) and branching_dropped (when there
   is one smaller problem) can come to the right answer, and every other
   mistake must differ from it. Each mistake must be listed on each of its
   forms somewhere, and is described as itself, word for word as the grammar
   declares it.

   What WeBWorK's grading needs is pinned too: it compares with a tolerance
   of one part in a thousand, so a mistaken answer must be more than 1% away
   from the right one; where the right answer is a whole number, which the
   engine has compared so that no other whole number passes, the mistake
   must be a different number and, below 1000, more than 0.2% away.

   Every kind must come up at its price and at no other, the budget must be
   spent, the grammar's own budget must give a question of price 2, a budget
   outside 1 to 3 must give no question, and every answer must be one
   number: a whole one, but for the mean of linear search, which is a whole
   number or a half. What each form is asked with is pinned as well, from the
   ranges the grammar's comments and productions describe: every choice must
   come up, and nothing else. For the loop with a step, whose questions are
   too many to wait for each of them, what is pinned is each pair of its
   three numbers (the first value, the step, the number of steps). The sizes
   of the halving loop and of binary search are powers of 2 and numbers
   between them, as the header promises. The weights of the forms are not
   pinned. *)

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
let total = List.fold_left ( + ) 0
let largest = List.fold_left max min_int

(* ---- Fractions ---- *)

(* A fraction in lowest terms with a positive denominator, so that two equal
   fractions are equal as records. The numbers of this grammar are small. *)
type fraction = { top : int; bottom : int }

let rec gcd a b = if b = 0 then abs a else gcd b (a mod b)

let fraction top bottom =
  if bottom = 0 then failwith "division by zero";
  let top, bottom = if bottom < 0 then (-top, -bottom) else (top, bottom) in
  let divisor = gcd top bottom in
  { top = top / divisor; bottom = bottom / divisor }

let whole n = { top = n; bottom = 1 }
let is_whole a = a.bottom = 1
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom
let worth a = float_of_int a.top /. float_of_int a.bottom

let number = function
  | Rhema_engine.Num n -> Some (fraction n.Rhema_number.numerator n.Rhema_number.denominator)
  | _ -> None

(* Whether WeBWorK, which grades to one part in a thousand, tells a mistaken
   answer from the right one: it is more than 1% away. A right answer that
   is a whole number is graded more tightly by the engine (no other whole
   number passes), so there a different number is enough, more than 0.2%
   away below 1000. *)
let told_apart right slip =
  let r = worth right and s = worth slip in
  if is_whole right then slip <> right && (Float.abs r >= 1000.0 || Float.abs (s -. r) > 0.002 *. Float.abs r)
  else Float.abs (s -. r) > 0.01 *. Float.abs r

(* ---- Reading a question ---- *)

(* The pattern of a prompt is the whole sentence, with a group wherever a
   number stands. A number is written without a sign and without a leading
   zero; T(1) alone may be 0. A coefficient is left out when it is 1. *)
let words = Str.quote
let a_number = "\\([1-9][0-9]*\\)"
let a_count = "\\(0\\|[1-9][0-9]*\\)"
let a_coefficient = "\\([0-9]*\\)"

let fields count pattern text =
  if Str.string_match (Str.regexp pattern) text 0 && Str.match_end () = String.length text then
    List.init count (fun n -> Str.matched_group (n + 1) text)
  else failwith "the wording is not the expected one"

let numbers_of count pattern text = List.map int_of_string (fields count pattern text)

let coefficient text =
  if text = "" then 1
  else if text = "1" then failwith "a coefficient of 1 is written out"
  else if text.[0] = '0' then failwith "a coefficient with a leading zero"
  else int_of_string text

(* ---- Loops, run ---- *)

(* How many values a loop from first to last goes through, one by one. *)
let loop_length first last =
  let count = ref 0 in
  for _i = first to last do
    incr count
  done;
  !count

(* How often a statement inside two loops is carried out: i runs from 1 to
   n, and for each i the inner loop runs between the bounds given for it. *)
let two_loops n inner =
  let count = ref 0 in
  for i = 1 to n do
    let first, last = inner i in
    for _j = first to last do
      incr count
    done
  done;
  !count

(* The same inside three loops: the bounds of the second depend on i and
   those of the third on j. *)
let three_loops n second third =
  let count = ref 0 in
  for i = 1 to n do
    let j_first, j_last = second i in
    for j = j_first to j_last do
      let k_first, k_last = third j in
      for _k = k_first to k_last do
        incr count
      done
    done
  done;
  !count

(* The values of a loop that goes up from first, as long as it has not
   passed last: by adding a step, or by doubling. *)
let values_of next first last =
  if first < 1 || last > 100000 then failwith "a loop out of reach";
  let rec go i found = if i > last then List.rev found else go (next i) (i :: found) in
  go first []

let last_of list = List.nth list (size list - 1)

(* How often n is halved, as long as it is above 1. *)
let halvings start =
  let n = ref start and count = ref 0 in
  while !n > 1 do
    n := !n / 2;
    incr count
  done;
  !count

(* The least t with 2^t at least n: the logarithm to base 2, rounded up.
   With it, whether n is a power of 2. *)
let log_rounded_up n =
  let rec go power t = if power >= n then (t, power = n) else go (2 * power) (t + 1) in
  go 1 0

(* The whole e with b^e = a, found by multiplying b by itself. *)
let whole_log b a =
  if b < 2 then failwith "a base below 2";
  let rec go power e =
    if power = a then e else if power > a then failwith "a is not a whole power of b" else go (power * b) (e + 1)
  in
  go 1 0

(* ---- Searches, run ---- *)

(* The comparisons linear search makes until it finds the target, from the
   first item on. *)
let linear_search items target =
  let rec go place =
    if place >= Array.length items then failwith "linear search did not find the item"
    else if items.(place) = target then place + 1
    else go (place + 1)
  in
  go 0

(* Binary search for a target in a sorted array: the comparisons it makes
   with a middle item, and whether it finds the target. The part in play is
   from low to high; of a part of even length the middle is the lower or the
   upper of the two in the middle. When give_up is set, the search stops
   without a comparison once one item alone is left: the mistake of leaving
   out the last comparison. *)
let binary_search ~upper ~give_up items target =
  let low = ref 0 and high = ref (Array.length items - 1) in
  let comparisons = ref 0 and found = ref false in
  while (not !found) && !low <= !high && not (give_up && !low = !high) do
    let middle = if upper then (!low + !high + 1) / 2 else (!low + !high) / 2 in
    incr comparisons;
    if items.(middle) = target then found := true
    else if items.(middle) < target then low := middle + 1
    else high := middle - 1
  done;
  (!comparisons, !found)

(* The largest number of comparisons binary search needs on a sorted list of
   the given length, over every item of the list and a target in every gap;
   and the same for the search that gives up with one item left. The list is
   2, 4, ..., 2 N, so that the odd numbers from 1 to 2 N + 1 are the gaps.
   Kept by length: the same lengths come back many times. *)
let worst_cases : (int, int * int) Hashtbl.t = Hashtbl.create 64

let worst_case length =
  match Hashtbl.find_opt worst_cases length with
  | Some found -> found
  | None ->
      if length < 1 || length > 5000 then failwith "a list out of reach";
      let items = Array.init length (fun i -> 2 * (i + 1)) in
      let targets = range 1 ((2 * length) + 1) in
      let worst ~upper ~give_up =
        largest
          (List.map
             (fun target ->
               let comparisons, found = binary_search ~upper ~give_up items target in
               if (not give_up) && found <> (target mod 2 = 0) then failwith "binary search gave a wrong verdict";
               comparisons)
             targets)
      in
      let full = worst ~upper:false ~give_up:false and short = worst ~upper:false ~give_up:true in
      if worst ~upper:true ~give_up:false <> full || worst ~upper:true ~give_up:true <> short then
        failwith "the two choices of the middle item do not agree";
      Hashtbl.replace worst_cases length (full, short);
      (full, short)

(* ---- Recurrences, unfolded ---- *)

(* T(n) for n a power of 2: T(1) is the base, and T(n) is so many times
   T(n / 2) plus the other term at n. *)
let rec unfold ~branches ~base ~term n =
  if n = 1 then base
  else if n < 1 || n mod 2 <> 0 then failwith "n is not a power of 2"
  else (branches * unfold ~branches ~base ~term (n / 2)) + term n

(* The exponent of the growth of T(n) = a T(n / b) + n^d, estimated from the
   recurrence itself: T is worked out at two successive high powers of b,
   and the logarithm to base b of the ratio of the two values is taken. It
   must be close to a whole number. *)
let growth_exponent a b d =
  if a < 1 || b < 2 || d < 0 || a > 100 || b > 10 || d > 6 then failwith "a recurrence out of reach";
  let a = float_of_int a and b = float_of_int b in
  let power n = List.fold_left (fun product _ -> product *. n) 1.0 (range 1 d) in
  let rec t n = if n < 1.5 then 1.0 else (a *. t (n /. b)) +. power n in
  let high = List.fold_left (fun product _ -> product *. b) 1.0 (range 1 30) in
  let estimate = log (t high /. t (high /. b)) /. log b in
  let p = Float.round estimate in
  if Float.abs (estimate -. p) > 0.01 then failwith (Printf.sprintf "the growth exponent %g is not a whole number" estimate);
  int_of_float p

(* ---- What each form was asked with ---- *)

let asked : (string * string, unit) Hashtbl.t = Hashtbl.create 4096
let note label what = Hashtbl.replace asked (label, what) ()
let numbers values = String.concat " " (List.map string_of_int values)

(* The recurrences of the master theorem: the number of smaller problems and
   what the size is divided by. *)
let master_pairs = [ (4, 2); (8, 2); (9, 3); (16, 4); (16, 2); (27, 3); (2, 2); (3, 3) ]

(* Every choice the grammar offers, form by form. *)
let offered =
  let pairs firsts seconds = List.concat_map (fun x -> List.map (fun y -> numbers [ x; y ]) seconds) firsts in
  let one values = List.map string_of_int values in
  (* 2^k + j 2^(k-3) items, k from 3 to 9 and j from 0 to 7 *)
  let sizes =
    List.concat_map
      (fun k ->
        let eighth = List.fold_left (fun power _ -> 2 * power) 1 (range 1 (k - 3)) in
        List.map (fun j -> string_of_int ((8 + j) * eighth)) (range 0 7))
      (range 3 9)
  in
  (* T(1) from 0 to 5, 1 to 4 smaller problems, the other term 1 to 5 or 1
     to 5 times n, asked at 8 or 16 *)
  let recurrences =
    List.concat_map
      (fun c ->
        List.concat_map
          (fun a -> List.concat_map (fun d -> List.map (fun n -> numbers [ c; a; d; n ]) [ 8; 16 ]) (range 1 5))
          (range 1 4))
      (range 0 5)
  in
  (* each pair with the exponents 0 to 4 of the other term, but for its own *)
  let masters =
    List.concat_map
      (fun (a, b) ->
        List.filter_map (fun d -> if d = whole_log b a then None else Some (numbers [ a; b; d ])) (range 0 4))
      master_pairs
  in
  let powers = List.map (fun k -> List.fold_left (fun power _ -> 2 * power) 1 (range 1 k)) (range 4 12) in
  [ ("loop_rectangle", pairs (range 4 30) (range 3 12));
    ("loop_triangle", one (range 4 30));
    ("loop_pairs", one (range 4 30));
    ("linear_average", one (range 4 60));
    ("stepped_loop: first value and step", pairs (range 1 9) (range 2 7));
    ("stepped_loop: first value and steps", pairs (range 1 9) (range 4 20));
    ("stepped_loop: step and steps", pairs (range 2 7) (range 4 20));
    ("halving_steps", sizes);
    ("binary_search", sizes);
    ("recurrence_constant", recurrences);
    ("recurrence_linear", recurrences);
    ("master_exponent", masters);
    ("loop_pyramid", one (range 4 20));
    ("loop_triples", one (range 4 20));
    ("doubling_prefix", one powers);
    ("doubling_suffix", one powers) ]

(* Whether the sizes of a form were powers of 2, and numbers between them. *)
let shapes : (string * bool, unit) Hashtbl.t = Hashtbl.create 8

(* ---- The answer of each form, found again ---- *)

let two_loops_text =
  words "A statement [`S`] is inside two loops. The outer loop runs [`i`] from [`1`] to [`" ^ a_number
  ^ words "`], and for each [`i`] the inner loop runs [`j`] from "

let three_loops_text = words "A statement [`S`] is inside three loops. The first runs [`i`] from [`1`] to [`" ^ a_number

let doubling_text =
  words "A statement [`S`] is inside two loops. The outer loop runs [`i`] through [`1, 2, 4, \\ldots, " ^ a_number
  ^ words "`], doubling each time, and for each [`i`] the inner loop runs [`j`] from "

let carried_out = words ". How many times is [`S`] carried out?"

let recurrence_text other_term =
  words "[`T(1) = " ^ a_count ^ words "`] and [`T(n) = " ^ a_coefficient ^ words "T(n/2) + " ^ other_term
  ^ words "`] for [`n = 2, 4, 8, \\ldots`]. Find [`T(" ^ "\\(8\\|16\\)" ^ words ")`]."

(* A recurrence read from its four fields: the right value, and the value
   with one smaller problem, which is the right one when there is only one. *)
let recurrence form linear = function
  | [ c; a; d; n ] ->
      let c = int_of_string c and a = coefficient a and n = int_of_string n in
      let d = if linear then coefficient d else int_of_string d in
      note form (numbers [ c; a; d; n ]);
      let term size = if linear then d * size else d in
      let value = unfold ~branches:a ~base:c ~term n in
      (whole value, [ ("branching_dropped", whole (unfold ~branches:1 ~base:c ~term n), a = 1) ])
  | _ -> failwith "four fields were expected"

(* The outer loop that doubles up to its bound, with the inner loop between
   the bounds given for each i: the right count, and the count with every
   pass as long as the longest. *)
let doubling form bound inner =
  let outer = values_of (fun i -> 2 * i) 1 bound in
  if last_of outer <> bound then failwith "the doubling loop does not land on its bound";
  if size outer < 5 then failwith "the dots stand for no value";
  note form (string_of_int bound);
  let passes =
    List.map
      (fun i ->
        let first, last = inner i in
        loop_length first last)
      outer
  in
  (whole (total passes), [ ("every_pass_full", whole (size passes * largest passes), false) ])

(* The right answer of a question, and the answer of each mistake its form is
   open to, with whether that mistake may come to the right answer, all found
   again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let p = q.Rhema_engine.prompt in
  match kind q with
  | "loop_rectangle" -> (
      match numbers_of 2 (two_loops_text ^ words "[`1`] to [`" ^ a_number ^ words "`]" ^ carried_out) p with
      | [ n; m ] ->
          note "loop_rectangle" (numbers [ n; m ]);
          ( whole (two_loops n (fun _ -> (1, m))),
            [ ("lengths_added", whole (loop_length 1 n + loop_length 1 m), false) ] )
      | _ -> failwith "two numbers were expected")
  | "loop_triangle" -> (
      match numbers_of 1 (two_loops_text ^ words "[`1`] to [`i`]" ^ carried_out) p with
      | [ n ] ->
          note "loop_triangle" (string_of_int n);
          (whole (two_loops n (fun i -> (1, i))), [ ("square_taken", whole (two_loops n (fun _ -> (1, n))), false) ])
      | _ -> failwith "a number was expected")
  | "loop_pairs" -> (
      match numbers_of 2 (two_loops_text ^ words "[`i + 1`] to [`" ^ a_number ^ words "`]" ^ carried_out) p with
      | [ n; n' ] ->
          if n <> n' then failwith "the two loops do not end at the same number";
          note "loop_pairs" (string_of_int n);
          ( whole (two_loops n (fun i -> (i + 1, n))),
            [ ("square_taken", whole (two_loops n (fun _ -> (1, n))), false);
              ("diagonal_counted", whole (two_loops n (fun i -> (i, n))), false) ] )
      | _ -> failwith "two numbers were expected")
  | "linear_average" -> (
      match
        numbers_of 1
          (words "A list holds [`" ^ a_number
          ^ words
              "`] different items, and the item looked for is equally likely to be any one of them. Linear search \
               compares it with the items one after another from the first, until it is found. Find the expected \
               number of comparisons.")
          p
      with
      | [ n ] ->
          note "linear_average" (string_of_int n);
          let items = Array.init n (fun place -> (7 * place) + 3) in
          let comparisons = List.map (fun place -> linear_search items items.(place)) (range 0 (n - 1)) in
          (fraction (total comparisons) n, [ ("half_of_n", fraction n 2, false) ])
      | _ -> failwith "a number was expected")
  | "stepped_loop" -> (
      match
        numbers_of 7
          (words "A loop runs [`i`] from [`" ^ a_number ^ words "`] to [`" ^ a_number ^ words "`] in steps of [`" ^ a_number
         ^ words "`], so that [`i`] takes the values [`" ^ a_number ^ words ", " ^ a_number ^ words ", " ^ a_number
         ^ words ", \\ldots, " ^ a_number ^ words "`]. How many times is the body of the loop carried out?")
          p
      with
      | [ first; bound; step; v1; v2; v3; v_last ] ->
          let values = values_of (fun i -> i + step) first bound in
          (match values with
          | w1 :: w2 :: w3 :: _ :: _ :: _ ->
              if [ w1; w2; w3 ] <> [ v1; v2; v3 ] then failwith "the values printed are not the first three of the loop"
          | _ -> failwith "the dots stand for no value: the values can be counted off the question");
          if last_of values <> bound || v_last <> bound then failwith "the loop does not land on its bound";
          if (bound - first) mod step <> 0 then failwith "the step does not divide the distance";
          let steps = (bound - first) / step in
          note "stepped_loop: first value and step" (numbers [ first; step ]);
          note "stepped_loop: first value and steps" (numbers [ first; steps ]);
          note "stepped_loop: step and steps" (numbers [ step; steps ]);
          (whole (size values), [ ("fencepost", whole steps, false) ])
      | _ -> failwith "seven numbers were expected")
  | "halving_steps" -> (
      match
        numbers_of 1
          (words "A loop starts with [`n = " ^ a_number
          ^ words "`] and, as long as [`n > 1`], replaces [`n`] by [`n / 2`] rounded down. How many times is [`n`] halved?")
          p
      with
      | [ n ] ->
          let rounded_up, power_of_two = log_rounded_up n in
          note "halving_steps" (string_of_int n);
          Hashtbl.replace shapes ("halving_steps", power_of_two) ();
          (whole (halvings n), [ ("rounded_up", whole rounded_up, power_of_two) ])
      | _ -> failwith "a number was expected")
  | "binary_search" -> (
      match
        numbers_of 1
          (words "A sorted list holds [`" ^ a_number
          ^ words
              "`] items. Binary search compares the item looked for with the middle item of the part still in play and \
               goes on with the half that can hold it, until it is found or no part is left. What is the largest number \
               of comparisons it can need?")
          p
      with
      | [ n ] ->
          let full, short = worst_case n in
          if short <> full - 1 then failwith "leaving out the last comparison does not save exactly one";
          note "binary_search" (string_of_int n);
          Hashtbl.replace shapes ("binary_search", snd (log_rounded_up n)) ();
          (whole full, [ ("one_fewer", whole short, false) ])
      | _ -> failwith "a number was expected")
  | "recurrence_constant" -> recurrence "recurrence_constant" false (fields 4 (recurrence_text a_number) p)
  | "recurrence_linear" -> recurrence "recurrence_linear" true (fields 4 (recurrence_text (a_coefficient ^ "n")) p)
  | "master_exponent" -> (
      match
        fields 3
          (words "The recurrence [`T(n) = " ^ a_number ^ words "T(n/" ^ a_number ^ words ") + "
         ^ "\\(1\\|n\\|n\\^{[2-9]}\\)"
          ^ words "`] has [`T(n) = \\Theta(n^{p})`] for a whole number [`p`]. Find [`p`].")
          p
      with
      | [ a; b; term ] ->
          let a = int_of_string a and b = int_of_string b in
          let d = match term with "1" -> 0 | "n" -> 1 | power -> Char.code power.[3] - Char.code '0' in
          let e = whole_log b a in
          if d = e then failwith "the two exponents are the same: a logarithm appears";
          note "master_exponent" (numbers [ a; b; d ]);
          (whole (growth_exponent a b d), [ ("other_exponent", whole (min d e), false) ])
      | _ -> failwith "three fields were expected")
  | "loop_pyramid" -> (
      match
        numbers_of 1
          (three_loops_text
          ^ words
              "`]; for each [`i`] the second runs [`j`] from [`1`] to [`i`]; and for each [`j`] the third runs [`k`] from \
               [`1`] to [`j`]."
          ^ words " How many times is [`S`] carried out?")
          p
      with
      | [ n ] ->
          note "loop_pyramid" (string_of_int n);
          ( whole (three_loops n (fun i -> (1, i)) (fun j -> (1, j))),
            [ ("cube_taken", whole (three_loops n (fun _ -> (1, n)) (fun _ -> (1, n))), false) ] )
      | _ -> failwith "a number was expected")
  | "loop_triples" -> (
      match
        numbers_of 3
          (three_loops_text ^ words "`]; for each [`i`] the second runs [`j`] from [`i + 1`] to [`" ^ a_number
         ^ words "`]; and for each [`j`] the third runs [`k`] from [`j + 1`] to [`" ^ a_number
         ^ words "`]. How many times is [`S`] carried out?")
          p
      with
      | [ n; n'; n'' ] ->
          if n <> n' || n <> n'' then failwith "the three loops do not end at the same number";
          note "loop_triples" (string_of_int n);
          ( whole (three_loops n (fun i -> (i + 1, n)) (fun j -> (j + 1, n))),
            [ ("cube_taken", whole (three_loops n (fun _ -> (1, n)) (fun _ -> (1, n))), false) ] )
      | _ -> failwith "three numbers were expected")
  | "doubling_prefix" -> (
      match numbers_of 1 (doubling_text ^ words "[`1`] to [`i`]" ^ carried_out) p with
      | [ bound ] -> doubling "doubling_prefix" bound (fun i -> (1, i))
      | _ -> failwith "a number was expected")
  | "doubling_suffix" -> (
      match numbers_of 2 (doubling_text ^ words "[`i`] to [`" ^ a_number ^ words "`]" ^ carried_out) p with
      | [ bound; bound' ] ->
          if bound <> bound' then failwith "the two loops do not end at the same number";
          doubling "doubling_suffix" bound (fun i -> (i, bound))
      | _ -> failwith "two numbers were expected")
  | k -> failwith ("unknown kind " ^ k)

let questions_at cost = if cost = 1 then 40000 else if cost = 2 then 24000 else 6000

let () =
  let base = load_file "algorithm_analysis.rhm" in
  let prices =
    [ ("loop_rectangle", 1); ("loop_triangle", 1); ("loop_pairs", 1); ("linear_average", 1); ("stepped_loop", 1);
      ("halving_steps", 2); ("binary_search", 2); ("recurrence_constant", 2); ("recurrence_linear", 2);
      ("master_exponent", 3); ("loop_pyramid", 3); ("loop_triples", 3); ("doubling_prefix", 3); ("doubling_suffix", 3) ]
  in
  (* the description of each mistake, word for word *)
  let described =
    [ ( "lengths_added",
        "adds the lengths of the two loops, where the inner loop runs in full for every pass of the outer one" );
      ("square_taken", "takes the inner loop to run n times on every pass, n^2 in all");
      ("diagonal_counted", "counts the pairs with i = j as well, n (n + 1) / 2 in all");
      ("half_of_n", "takes n / 2 for the mean position of the item, where (n + 1) / 2 belongs");
      ("fencepost", "divides the distance by the step and forgets the first value");
      ("rounded_up", "rounds the logarithm to base 2 up, where it is rounded down");
      ("one_fewer", "leaves out the last comparison, with the one item that is left");
      ("branching_dropped", "leaves out the number of smaller problems, as if T(n) = T(n / 2) + f(n)");
      ("other_exponent", "takes the smaller of the two exponents, where the larger one decides");
      ("cube_taken", "takes all three loops to run n times, n^3 in all");
      ("every_pass_full", "takes every pass of the inner loop to be as long as the longest") ]
  in
  let seen = Hashtbl.create 16 and made = Hashtbl.create 16 in
  (* a budget below the lowest or above the highest is refused *)
  List.iter
    (fun cost ->
      match Rhema_check.with_initial base "cost" cost with
      | Error _ -> ()
      | Ok spec ->
          for seed = 0 to 19 do
            Random.init seed;
            match Rhema_engine.generate spec with
            | exception Rhema_engine.Generation_error _ -> ()
            | q -> fail (Printf.sprintf "budget %d gave a question: %s" cost q.Rhema_engine.prompt)
          done)
    [ -1; 0; 4; 5; 6; 9 ];
  (* the grammar as it is written, with the budget it sets itself, gives a
     question of price 2 *)
  for seed = 0 to 199 do
    Random.init seed;
    match Rhema_engine.generate base with
    | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "the grammar's own budget, seed %d: %s" seed m)
    | q ->
        if List.assoc_opt (kind q) prices <> Some 2 || Rhema_engine.consumption q.Rhema_engine.tree "cost" <> 2 then
          fail (Printf.sprintf "the grammar's own budget gave %s, not a question of price 2" (kind q))
  done;
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at cost - 1 do
      Random.init (seed + (100000 * cost));
      match Rhema_engine.generate spec with
      | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "cost %d seed %d: %s" cost seed m)
      | q -> (
          let k = kind q and p = q.Rhema_engine.prompt in
          Hashtbl.replace seen k ();
          if List.assoc_opt k prices <> Some cost then fail (Printf.sprintf "%s at cost %d" k cost);
          if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
          if q.Rhema_engine.context <> "Numeric" then fail (Printf.sprintf "%s in context %s" k q.Rhema_engine.context);
          match (number q.Rhema_engine.answer, q.Rhema_engine.answers) with
          | None, _ | _, ([] | _ :: _ :: _) -> fail (Printf.sprintf "%s: one number was expected as the answer of %S" k p)
          | Some got, [ only ] -> (
              if number only <> Some got then fail (Printf.sprintf "%s: the answer is not the one blank's, for %S" k p);
              (* a whole number, but for the mean of linear search: a whole
                 number or a half *)
              if not (is_whole got || (k = "linear_average" && got.bottom = 2)) then
                fail (Printf.sprintf "%s: the answer %s is not a whole number, for %S" k (show got) p);
              match expected q with
              | exception e -> fail (Printf.sprintf "%s: %s for %S" k (Printexc.to_string e) p)
              | want, slips ->
                  if got <> want then fail (Printf.sprintf "%s: answer %s, recomputed %s, for %S" k (show got) (show want) p);
                  List.iter
                    (fun (name, slip, may_coincide) ->
                      (* a mistake comes to the right answer when it may, and
                         only then *)
                      if (slip = want) <> may_coincide then
                        fail
                          (Printf.sprintf "%s: %s gives %s and the right answer is %s, for %S" k name (show slip) (show want) p);
                      (* a marker with a tolerance of one part in a thousand
                         must not take the mistake for the answer *)
                      if slip <> want && not (told_apart want slip) then
                        fail
                          (Printf.sprintf "%s: %s gives %s, too close to the answer %s, for %S" k name (show slip) (show want) p))
                    slips;
                  (* a mistake whose working leaves the answer as it is
                     concerns no question *)
                  let slips = List.filter_map (fun (name, slip, _) -> if slip = want then None else Some (name, slip)) slips in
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
                          match number value with
                          | Some wrong ->
                              if wrong <> slip then
                                fail
                                  (Printf.sprintf "%s: %s gives %s, recomputed %s, for %S" k m.mistake (show wrong) (show slip) p);
                              if wrong = got then fail (Printf.sprintf "%s: %s gives the right answer, for %S" k m.mistake p)
                          | None -> fail (Printf.sprintf "%s: %s does not give a number, for %S" k m.mistake p))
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
    [ ("lengths_added", "loop_rectangle"); ("square_taken", "loop_triangle"); ("square_taken", "loop_pairs");
      ("diagonal_counted", "loop_pairs"); ("half_of_n", "linear_average"); ("fencepost", "stepped_loop");
      ("rounded_up", "halving_steps"); ("one_fewer", "binary_search"); ("branching_dropped", "recurrence_constant");
      ("branching_dropped", "recurrence_linear"); ("other_exponent", "master_exponent"); ("cube_taken", "loop_pyramid");
      ("cube_taken", "loop_triples"); ("every_pass_full", "doubling_prefix"); ("every_pass_full", "doubling_suffix") ];
  (* the lists that are halved or searched have powers of 2 for their sizes,
     and numbers between them *)
  List.iter
    (fun form ->
      if not (Hashtbl.mem shapes (form, true)) then fail (form ^ ": never asked with a power of 2");
      if not (Hashtbl.mem shapes (form, false)) then fail (form ^ ": never asked with a number between two powers of 2"))
    [ "halving_steps"; "binary_search" ];
  (* every choice the grammar offers came up, and nothing else *)
  List.iter
    (fun (label, choices) ->
      List.iter
        (fun what -> if not (Hashtbl.mem asked (label, what)) then fail (label ^ ": never asked with " ^ what))
        choices)
    offered;
  let offered_set = Hashtbl.create 4096 in
  List.iter (fun (label, choices) -> List.iter (fun what -> Hashtbl.replace offered_set (label, what) ()) choices) offered;
  Hashtbl.iter
    (fun (label, what) () ->
      if not (List.mem_assoc label offered) then fail ("nothing is known of what is offered for " ^ label)
      else if not (Hashtbl.mem offered_set (label, what)) then fail (label ^ ": asked with " ^ what))
    asked;
  if !failures = 0 then print_endline "Rhema algorithm_analysis tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d algorithm_analysis test(s) failed." !failures);
    exit 1
  end
