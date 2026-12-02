(* Independent checks for functions.rhm. Every question is matched against
   the whole sentence of its form, the numbers are read back from it, and the
   functions it names are built again as functions of the test's own, each
   one written once and worked out either in floating point or exactly, in
   fractions. The answer is then found from what the question asks, by
   working the functions out, by a search or by a scan, and confirmed in
   exact arithmetic. The grammar's own formulas, a (k^2 + c) + b and
   (a k + b)^2 + c, b / (1 - a), c + d, the choice between q and the smaller
   end value, (p + h, a q + k), h + m and h - m, (a - c) / b, and the number
   m each inverse question is built from, are never used:

   f_after_g,         f and g are built from the text and the one is worked
   g_after_f          out at the value of the other, in the order the
                      question writes them.
   inverse_linear     every whole number from -100 to 100 is tried in
                      f(x) = k: exactly one fits.
   fixed_point        f(x) - x changes sign once from -1000 to 1000; the
                      place is found by halving the interval, the fraction
                      with the least denominator that has this value is
                      taken, and f(x) = x is confirmed exactly.
   inverse_rational   every whole number from -100 to 100 is tried in
                      f(x) = k as it is printed: exactly one fits. f is
                      undefined at the number the text excludes and nowhere
                      else, and at no whole number does it take the value of
                      the number in front of x.
   least_value        f is worked out exactly at every eighth from one end of
                      the interval to the other, and the least of these is
                      taken. The turning point of f is found numerically,
                      where f(x + 1/2) - f(x - 1/2) changes sign, and
                      confirmed exactly (the graph is the same on both sides
                      of it, and higher). Where it lies in the interval the
                      scan finds nothing below the value there; where it does
                      not, the scan's least value is at an end.
   turning_point      a function with the turning point given is taken,
                      (x - p)^2 + q, the function the question writes is
                      built from it as it is printed, and its turning point
                      is found numerically and confirmed exactly, as for
                      least_value. A second function with the same turning
                      point, q - 2 (x - p)^2, must give the same point.
   two_rules          the function is built with its break as it is printed,
                      and worked out at the two numbers. The first lies below
                      the break and the second does not.
   inverse_composite  h is f worked out at the value of g; every whole number
                      from -100 to 100 is tried in h(x) = k: exactly one
                      fits.
   inverse_quadratic  the end of the domain printed is the turning point of
                      f, found as for least_value, so f goes one way only on
                      the domain. Every whole number of the domain within 100
                      of its end is tried in f(x) = k: exactly one fits, and
                      it is not the end itself.
   composite_domain   sqrt(g(x) - a) is worked out in floating point: it is a
                      number at one of -1000 and 1000 and not at the other,
                      and the place where that changes is found by halving
                      the interval. The fraction with the least denominator
                      that has this value is taken and confirmed exactly:
                      what stands under the root is 0 there, positive on one
                      side of it and negative on the other. The side is to
                      the right where the slope of g is positive and to the
                      left where it is negative.
   applied_twice      every whole number from -100 to 100 is tried in
                      f(f(x)) = k: exactly one fits.

   The mistakes are worked out from their descriptions, with the same
   functions. order_swapped works the two functions out in the other order;
   for the domain it looks where g(sqrt(x - a)) is a number.
   applied_not_undone works f out at the number given, where that can be
   done, and reciprocal_for_inverse takes 1 over that value, where it is not
   0. zero_for_fixed solves f(x) = 0, by halving an interval and confirming
   exactly. ends_only takes the smaller of the values at the two ends, and
   vertex_always the value at the turning point. shift_reversed builds the
   function with the shift along the x-axis the other way, and
   shift_before_stretch adds the last number before multiplying; the turning
   point of each is located as for the right answer. rules_exchanged builds
   the function with its two rules exchanged. inverses_same_order solves
   g(y) = k and then f(x) = y. wrong_branch is the one whole number outside
   the domain at which f takes the value. applied_once solves f(x) = k.
   threshold_dropped looks where g(x) is not negative. A mistake whose
   working cannot be done, or comes to the right answer, concerns no
   question, and the engine must not list it there: the two ends hold the
   least value where the turning point is not strictly inside the interval,
   and the turning point holds it where it is inside, so exactly one of the
   two mistakes of least_value is listed unless the turning point is an end;
   on inverse_rational f is its own inverse wherever the number in front of
   x is the number excluded, about one question in twelve, and working f out
   is then right, and f has no value at the number given where that is the
   number excluded; the others coincide only now and then (the number given
   is a fixed point, the two orders agree). Each such case must come up, so
   the grammar does not turn those questions away. zero_for_fixed, the two
   mistakes of
   turning_point, wrong_branch and threshold_dropped never give the right
   answer. The engine must list exactly these mistakes on these forms, in the
   order they are declared, with these values and these descriptions.

   WeBWorK compares with a tolerance of one part in a thousand, so a mistaken
   answer must not pass for the right one: a mistaken fraction is more than
   1% away, a mistaken point more than 1% away in some coordinate; and where
   the right answer is a whole number, which the engine writes so that no
   other whole number passes, the mistaken one is another number and, below
   1000, more than 0.2% away. No coordinate of a point that is asked for
   reaches 1000.

   For every question: the prompt is the text of the question, there is one
   blank and it holds answer_value, the context is "Numeric" (a point carries
   its own), and the answer is what its form asks for: a whole number, a
   fraction (fixed_point, composite_domain), or a point with whole
   coordinates (turning_point). Each kind appears at its price and at no
   other, no other kind appears, the budget is spent, the grammar's own
   budget gives a question of price 2, and a budget outside 1 to 3 gives no
   question. Every linear function printed has a slope from 2 to 5 either
   way and a constant from -9 to 9 that is not 0. The turning point of
   least_value lies in the interval about half the time (between 40% and 60%
   of the questions).

   What each form is asked with is pinned, from the ranges the grammar's
   comments and productions describe: every choice must come up, and nothing
   else. Where a form has too many questions for each to come up, the
   choices are pinned a few numbers at a time, each number in at least one
   group. The free term above the line of inverse_rational, which the
   grammar does not let be 0, takes every other value from -30 to 30 and
   none beyond 50. The weights of the forms are not pinned. *)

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

(* ---- Exact fractions ------------------------------------------------------ *)

(* A value that does not exist: a division by 0. *)
exception Undefined

(* A fraction with a positive denominator. It is not brought to lowest terms:
   two fractions are compared by multiplying across, so the test needs no
   common divisor of its own. *)
type fraction = { top : int; bottom : int }

let whole n = { top = n; bottom = 1 }

let fraction top bottom =
  if bottom = 0 then raise Undefined
  else if bottom < 0 then { top = -top; bottom = -bottom }
  else { top; bottom }

let ( +: ) a b = fraction ((a.top * b.bottom) + (b.top * a.bottom)) (a.bottom * b.bottom)
let ( -: ) a b = fraction ((a.top * b.bottom) - (b.top * a.bottom)) (a.bottom * b.bottom)
let ( *: ) a b = fraction (a.top * b.top) (a.bottom * b.bottom)
let ( /: ) a b = fraction (a.top * b.bottom) (a.bottom * b.top)
let times n a = { a with top = n * a.top }
let absolute a = { a with top = abs a.top }
let same a b = a.top * b.bottom = b.top * a.bottom
let less a b = a.top * b.bottom < b.top * a.bottom
let is_whole a = a.top mod a.bottom = 0
let zero = whole 0
let show a = if is_whole a then string_of_int (a.top / a.bottom) else Printf.sprintf "%d/%d" a.top a.bottom
let of_number (n : Rhema_number.t) = { top = n.Rhema_number.numerator; bottom = n.Rhema_number.denominator }
let to_float a = float_of_int a.top /. float_of_int a.bottom

(* The whole number a fraction is, where it is one. *)
let whole_of what a = if is_whole a then a.top / a.bottom else failwith (Printf.sprintf "%s is %s, not a whole number" what (show a))

(* An answer: a number, or a point of the plane. *)
type answer = Number of fraction | Place of fraction * fraction

let show_answer = function Number x -> show x | Place (x, y) -> Printf.sprintf "(%s, %s)" (show x) (show y)

let equal_answers left right =
  match (left, right) with
  | Number x, Number y -> same x y
  | Place (x1, y1), Place (x2, y2) -> same x1 x2 && same y1 y2
  | _ -> false

let read = function
  | Rhema_engine.Num n -> Number (of_number n)
  | Rhema_engine.Point [ x; y ] -> Place (of_number x, of_number y)
  | other -> failwith ("neither a number nor a point of the plane: " ^ Rhema_engine.describe_value other)

(* Whether `wrong` is more than one part in `parts` of `right` away from it. *)
let beyond parts wrong right = less (absolute right) (times parts (absolute (wrong -: right)))

(* A marker with a tolerance of one part in a thousand must not take the
   mistaken answer for the right one. A fraction is more than 1% away, a
   point more than 1% away in some coordinate. A right answer that is a whole
   number is written by the engine so that no other whole number passes: the
   mistaken answer is then another number, and below 1000 more than 0.2%
   away. *)
let apart wrong right =
  match (wrong, right) with
  | Number w, Number r when is_whole r -> (not (same w r)) && ((not (less (absolute r) (whole 1000))) || beyond 500 w r)
  | Number w, Number r -> beyond 100 w r
  | Place (wx, wy), Place (rx, ry) -> beyond 100 wx rx || beyond 100 wy ry
  | _ -> true

(* What a form asks for. *)
type shape = Whole_number | Any_fraction | Whole_point

let shape_of = function
  | "fixed_point" | "composite_domain" -> Any_fraction
  | "turning_point" -> Whole_point
  | _ -> Whole_number

let has_shape shape answer =
  match (shape, answer) with
  | Whole_number, Number x -> x.bottom = 1
  | Any_fraction, Number x -> x.bottom >= 1
  | Whole_point, Place (x, y) -> x.bottom = 1 && y.bottom = 1
  | _ -> false

(* ---- Functions, worked out in floating point or exactly -------------------- *)

(* The arithmetic a function is worked out in. *)
type 'n field = {
  of_int : int -> 'n;
  add : 'n -> 'n -> 'n;
  sub : 'n -> 'n -> 'n;
  mul : 'n -> 'n -> 'n;
  div : 'n -> 'n -> 'n;
  below : 'n -> 'n -> bool;
}

let exact = { of_int = whole; add = ( +: ); sub = ( -: ); mul = ( *: ); div = ( /: ); below = less }
let floating = { of_int = float_of_int; add = ( +. ); sub = ( -. ); mul = ( *. ); div = ( /. ); below = ( < ) }

(* A function of one number, written once for both. *)
type func = { at : 'n. 'n field -> 'n -> 'n }

let value f x = f.at exact x
let approx f x = f.at floating x

(* a x + b *)
let linear a b = { at = (fun k x -> k.add (k.mul (k.of_int a) x) (k.of_int b)) }

(* x^2 + l x + c *)
let quadratic l c = { at = (fun k x -> k.add (k.add (k.mul x x) (k.mul (k.of_int l) x)) (k.of_int c)) }

(* f after g: f worked out at the value of g. *)
let after f g = { at = (fun k x -> f.at k (g.at k x)) }
let quotient above under = { at = (fun k x -> k.div (above.at k x) (under.at k x)) }
let stretched a f = { at = (fun k x -> k.mul (k.of_int a) (f.at k x)) }
let lifted c f = { at = (fun k x -> k.add (f.at k x) (k.of_int c)) }
let less_itself f = { at = (fun k x -> k.sub (f.at k x) x) }

(* One rule below the break, the other from the break on. *)
let in_two_rules ~break first second =
  { at = (fun k x -> if k.below x (k.of_int break) then first.at k x else second.at k x) }

(* ---- Searches -------------------------------------------------------------- *)

let range first last = List.init (max 0 (last - first + 1)) (fun i -> first + i)
let size = List.length
let close x y = abs_float (x -. y) < 1e-9 *. (1. +. abs_float y)

(* The whole numbers of a list at which f takes the value given. *)
let whole_solutions f target among =
  List.filter (fun x -> match value f (whole x) with y -> same y target | exception Undefined -> false) among

let candidates = range (-100) 100

(* The one whole number among those given at which f takes the value. *)
let the_one what f target among =
  match whole_solutions f target among with
  | [ x ] -> x
  | found -> failwith (Printf.sprintf "%d whole numbers fit %s, not one" (size found) what)

(* The place between -1000 and 1000 where a property of a number changes: it
   holds at one end and not at the other, and the interval is halved until it
   is as short as floating point allows. *)
let change_of holds =
  let at_low = holds (-1000.) in
  if holds 1000. = at_low then failwith "nothing changes between -1000 and 1000";
  let rec go low high steps =
    let middle = (low +. high) /. 2. in
    if steps = 0 then middle else if holds middle = at_low then go middle high (steps - 1) else go low middle (steps - 1)
  in
  go (-1000.) 1000. 48

(* The fraction with the least denominator, from 1 to 200, that has the
   value given. *)
let simplest_fraction target =
  let rec go bottom =
    if bottom > 200 then failwith "no fraction with a denominator up to 200 has the value found"
    else
      let top = Float.round (target *. float_of_int bottom) in
      if abs_float top < 1e6 && close (top /. float_of_int bottom) target then fraction (int_of_float top) bottom
      else go (bottom + 1)
  in
  go 1

(* The number at which f, which goes one way only, takes the value given:
   found where f(x) passes the value, and confirmed exactly. *)
let solve what f target =
  let goal = to_float target in
  let x = simplest_fraction (change_of (fun x -> approx f x > goal)) in
  if not (same (value f x) target) then failwith (Printf.sprintf "%s: the number found, %s, does not fit exactly" what (show x));
  x

(* The turning point of a graph: found where f(x + 1/2) - f(x - 1/2) changes
   sign, and confirmed exactly. The graph is the same on both sides of it,
   and it lies above the point on both sides (`true`) or below it. *)
let turning_point what f =
  let x = simplest_fraction (change_of (fun x -> approx f (x +. 0.5) > approx f (x -. 0.5))) in
  let y = value f x in
  let steps = [ fraction 1 8; fraction 1 2; whole 1; whole 2; whole 5; whole 10; whole 40 ] in
  if List.exists (fun t -> not (same (value f (x +: t)) (value f (x -: t)))) steps then
    failwith (what ^ ": the graph is not the same on both sides of the point found");
  let above = List.for_all (fun t -> less y (value f (x +: t))) steps
  and under = List.for_all (fun t -> less (value f (x +: t)) y) steps in
  if above = under then failwith (what ^ ": the point found is not a turning point");
  (x, y, above)

(* The end of the set of numbers at which something is defined, where that
   set is all the numbers on one side of a number: found where `defined`
   changes, and confirmed exactly with what has to be 0 or more for it.
   That is 0 at the end, positive on one side and negative on the other;
   the side is `true` where it is the right one. *)
let end_of_domain what defined needed =
  let x = simplest_fraction (change_of defined) in
  if not (same (value needed x) zero) then failwith (Printf.sprintf "%s: the end found, %s, is not the end exactly" what (show x));
  let steps = [ fraction 1 1000; fraction 1 7; whole 1; whole 30; whole 900 ] in
  let right = List.for_all (fun t -> less zero (value needed (x +: t)) && less (value needed (x -: t)) zero) steps
  and left = List.for_all (fun t -> less zero (value needed (x -: t)) && less (value needed (x +: t)) zero) steps in
  if right = left then failwith (what ^ ": the numbers that fit are not those on one side of the end found");
  (x, right)

let is_a_number x = not (Float.is_nan x)

(* ---- Reading a question --------------------------------------------------- *)

(* The pattern of a prompt is the whole sentence, with a group wherever a
   number or a sign stands. *)
let words = Str.quote
let a_nonzero = "\\(-?[1-9][0-9]*\\)"
let a_whole = "\\(0\\|-?[1-9][0-9]*\\)"

(* The number in front of x: nothing stands there for 1. *)
let a_factor = "\\([0-9]*\\)"

(* A term added or taken away. *)
let a_term = "\\( [-+] [1-9][0-9]*\\)"

(* The same, or nothing where it is 0. *)
let a_tail = "\\(\\| [-+] [1-9][0-9]*\\)"

(* A linear function a x + b as the grammar prints it: two groups. *)
let a_linear = a_nonzero ^ "x" ^ a_term

(* x^2 with a term in x and a free term, either of which may be missing: two
   groups. *)
let a_quadratic = words "x^2" ^ "\\(\\| [-+] [1-9][0-9]*x\\)" ^ a_tail

(* Each pattern is compiled once. *)
let compiled : (string, Str.regexp) Hashtbl.t = Hashtbl.create 16

let fields_of count pattern text =
  let regexp =
    match Hashtbl.find_opt compiled pattern with
    | Some regexp -> regexp
    | None ->
        let regexp = Str.regexp pattern in
        Hashtbl.replace compiled pattern regexp;
        regexp
  in
  if Str.string_match regexp text 0 && Str.match_end () = String.length text then
    List.init count (fun n -> Str.matched_group (n + 1) text)
  else failwith "the wording is not the expected one"

let number = int_of_string
let sign_of = function " + " -> 1 | " - " -> -1 | other -> failwith ("not a sign: " ^ other)

let factor_of = function
  | "" -> 1
  | text -> if text.[0] = '0' || number text < 2 then failwith "a factor 0 or 1 is written out" else number text

let tail_of text =
  if text = "" then 0 else sign_of (String.sub text 0 3) * number (String.sub text 3 (String.length text - 3))

(* A term in x: its number. *)
let term_in_x text = if text = "" then 0 else tail_of (String.sub text 0 (String.length text - 1))

(* The linear function printed, which has a slope from 2 to 5 either way and
   a constant that is not 0, from -9 to 9: the function, and the two
   numbers. *)
let linear_of slope constant =
  let a = number slope and b = tail_of constant in
  if abs a < 2 || abs a > 5 then failwith (Printf.sprintf "a linear function with the slope %d" a);
  if b = 0 || abs b > 9 then failwith (Printf.sprintf "a linear function with the constant %d" b);
  (linear a b, a, b)

(* ---- What each form was asked with ---------------------------------------- *)

let asked : (string * string, unit) Hashtbl.t = Hashtbl.create 4096
let note label values = Hashtbl.replace asked (label, String.concat " " (List.map string_of_int values)) ()

(* Every choice the grammar offers, form by form. *)
let offered =
  let nonzero first last = List.filter (fun n -> n <> 0) (range first last) in
  let tuples lists =
    List.fold_right (fun values rest -> List.concat_map (fun x -> List.map (fun others -> x :: others) rest) values) lists [ [] ]
  in
  let written tuples = List.sort_uniq compare (List.map (fun tuple -> String.concat " " (List.map string_of_int tuple)) tuples) in
  let all lists = written (tuples lists) in
  let slopes = [ -5; -4; -3; -2; 2; 3; 4; 5 ] and constants = nonzero (-9) 9 in
  let either = [ 0; 1 ] in
  (* a from 1 to 5, c from -6 to 6, d from -4 to 4 and e from -5 to 5, none
     of the last three 0, but for those that leave no free term above *)
  let rational =
    List.filter_map
      (function [ a; c; d; e ] -> if (d * e) - (a * c) = 0 then None else Some (a, c, d, e) | _ -> None)
      (tuples [ range 1 5; nonzero (-6) 6; nonzero (-4) 4; nonzero (-5) 5 ])
  in
  let stretches = [ -3; -2; -1; 2; 3 ] in
  [ ("composite: f", all [ slopes; constants ]);
    ("composite: g, number, order", all [ constants; nonzero (-4) 4; either ]);
    ("composite: slope, number, order", all [ slopes; nonzero (-4) 4; either ]);
    ("inverse_linear: f", all [ slopes; constants ]);
    ("inverse_linear: slope, answer", all [ slopes; range (-9) 9 ]);
    ("inverse_linear: constant, answer", all [ constants; range (-9) 9 ]);
    ("fixed_point", all [ slopes; constants ]);
    ("inverse_rational: a, c, d", written (List.map (fun (a, c, d, _) -> [ a; c; d ]) rational));
    ("inverse_rational: a, c, e", written (List.map (fun (a, c, _, e) -> [ a; c; e ]) rational));
    ("inverse_rational: d, e", written (List.map (fun (_, _, d, e) -> [ d; e ]) rational));
    ("inverse_rational: a, d, e", written (List.map (fun (a, _, d, e) -> [ a; d; e ]) rational));
    (* the free term above, where it is no more than 30 in size: the larger
       ones, up to 50, are too rare for each to come up *)
    ( "inverse_rational: free term",
      written (List.filter_map (fun (a, c, d, e) -> if abs ((d * e) - (a * c)) <= 30 then Some [ (d * e) - (a * c) ] else None) rational) );
    ("least_value: turning point", all [ range (-5) 5; range (-9) 9 ]);
    ("least_value: place, interval", all [ range (-5) 5; range (-2) 6; range 2 5 ]);
    ("least_value: value, interval", all [ range (-9) 9; range (-2) 6; range 2 5 ]);
    ("turning_point: point", all [ range (-9) 9; range (-9) 9 ]);
    ("turning_point: stretch, shift", all [ stretches; nonzero (-6) 6 ]);
    ("turning_point: stretch, lift", all [ stretches; nonzero (-9) 9 ]);
    ("turning_point: shift, lift", all [ nonzero (-6) 6; nonzero (-9) 9 ]);
    ("turning_point: p, shift", all [ range (-9) 9; nonzero (-6) 6 ]);
    ("turning_point: q, stretch", all [ range (-9) 9; stretches ]);
    ("turning_point: q, lift", all [ range (-9) 9; nonzero (-9) 9 ]);
    ("two_rules: f", all [ slopes; constants ]);
    ("two_rules: break, steps", all [ range (-3) 3; range 1 4; range 0 3 ]);
    ("two_rules: break, free term", all [ range (-3) 3; constants ]);
    ("two_rules: slope, steps", all [ slopes; range 1 4; range 0 3 ]);
    ("two_rules: free term, steps", all [ constants; range 1 4; range 0 3 ]);
    ("inverse_composite: f", all [ slopes; constants ]);
    ("inverse_composite: g", all [ slopes; constants ]);
    ("inverse_composite: slopes", all [ slopes; slopes ]);
    ("inverse_composite: slope of f, answer", all [ slopes; range (-6) 6 ]);
    ("inverse_composite: slope of g, answer", all [ slopes; range (-6) 6 ]);
    ("inverse_composite: constants", all [ constants; constants ]);
    ("inverse_quadratic: end, step, side", all [ range (-6) 6; range 1 7; either ]);
    ("inverse_quadratic: least value, step, side", all [ range (-9) 9; range 1 7; either ]);
    ("inverse_quadratic: turning point", all [ range (-6) 6; range (-9) 9 ]);
    ("composite_domain: g", all [ slopes; constants ]);
    ("composite_domain: slope, a", all [ slopes; constants ]);
    ("composite_domain: constant, a", all [ constants; constants ]);
    ("applied_twice: f", all [ slopes; constants ]);
    ("applied_twice: slope, answer", all [ slopes; range (-6) 6 ]);
    ("applied_twice: constant, answer", all [ constants; range (-6) 6 ]) ]

(* How often the turning point of least_value lies in the interval. *)
let least_inside = ref 0
let least_asked = ref 0

(* ---- The answer of each form, found again --------------------------------- *)

(* The right answer of a question, and what each mistake its form is open to
   comes to, found again from the prompt: nothing where the mistake's working
   cannot be done, and with whether the mistake may come to the right
   answer. *)
let expected (q : Rhema_engine.question) =
  let p = q.Rhema_engine.prompt in
  let a_number x = Number x in
  match kind q with
  | ("f_after_g" | "g_after_f") as k -> (
      match
        fields_of 5
          (words "Let [`f(x) = " ^ a_linear ^ words "`] and [`g(x) = x^2" ^ a_term ^ words "`]. Find [`" ^ "\\(f(g(\\|g(f(\\)"
         ^ a_nonzero ^ words "))`].")
          p
      with
      | [ slope; constant; c; order; n ] ->
          let f, a, b = linear_of slope constant in
          let c = tail_of c and n = number n in
          let g = quadratic 0 c in
          let f_last = order = "f(g(" in
          if f_last <> (k = "f_after_g") then failwith "the kind is not the order the question writes";
          note "composite: f" [ a; b ];
          note "composite: g, number, order" [ c; n; (if f_last then 0 else 1) ];
          note "composite: slope, number, order" [ a; n; (if f_last then 0 else 1) ];
          let f_of_g = value (after f g) (whole n) and g_of_f = value (after g f) (whole n) in
          let want, other = if f_last then (f_of_g, g_of_f) else (g_of_f, f_of_g) in
          (a_number want, [ ("order_swapped", Some (a_number other), true) ])
      | _ -> failwith "five fields were expected")
  | "inverse_linear" -> (
      match fields_of 3 (words "Let [`f(x) = " ^ a_linear ^ words "`]. Find [`f^{-1}(" ^ a_whole ^ words ")`].") p with
      | [ slope; constant; given ] ->
          let f, a, b = linear_of slope constant in
          let given = whole (number given) in
          let m = the_one "f(x) = k" f given candidates in
          note "inverse_linear: f" [ a; b ];
          note "inverse_linear: slope, answer" [ a; m ];
          note "inverse_linear: constant, answer" [ b; m ];
          (* f at the number, and 1 over that *)
          let applied = value f given in
          let reciprocal = if same applied zero then None else Some (a_number (whole 1 /: applied)) in
          ( a_number (whole m),
            [ ("applied_not_undone", Some (a_number applied), true); ("reciprocal_for_inverse", reciprocal, true) ] )
      | _ -> failwith "three fields were expected")
  | "fixed_point" -> (
      match
        fields_of 2 (words "Let [`f(x) = " ^ a_linear ^ words "`]. Find the number [`x`] for which [`f(x) = x`].") p
      with
      | [ slope; constant ] ->
          let f, a, b = linear_of slope constant in
          note "fixed_point" [ a; b ];
          let x = solve "f(x) = x" (less_itself f) zero in
          if not (same (value f x) x) then failwith "f does not leave the number found where it is";
          (a_number x, [ ("zero_for_fixed", Some (a_number (solve "f(x) = 0" f zero)), false) ])
      | _ -> failwith "two fields were expected")
  | "inverse_rational" -> (
      match
        fields_of 5
          (words "Let [`f(x) = \\frac{" ^ a_factor ^ "x" ^ a_term ^ words "}{x" ^ a_term ^ words "}`] for [`x \\ne " ^ a_nonzero
         ^ words "`]. Find [`f^{-1}(" ^ a_whole ^ words ")`].")
          p
      with
      | [ a; b; under; excluded; given ] ->
          let a = factor_of a and b = tail_of b and excluded = number excluded and given = number given in
          let f = quotient (linear a b) (linear 1 (tail_of under)) in
          (* undefined at the number excluded, and nowhere else *)
          let undefined = List.filter (fun x -> match value f (whole x) with _ -> false | exception Undefined -> true) candidates in
          if undefined <> [ excluded ] then failwith "the number excluded is not the one at which f is undefined";
          let x = the_one "f(x) = k" f (whole given) candidates in
          if whole_solutions f (whole a) candidates <> [] then failwith "f takes the value of the number in front of x";
          let c = excluded in
          let d = x - c and e = given - a in
          note "inverse_rational: a, c, d" [ a; c; d ];
          note "inverse_rational: a, c, e" [ a; c; e ];
          note "inverse_rational: d, e" [ d; e ];
          note "inverse_rational: a, d, e" [ a; d; e ];
          if abs b > 50 then failwith "the free term above is beyond 50";
          if abs b <= 30 then note "inverse_rational: free term" [ b ];
          (* f at the number, where it has a value there, and 1 over that *)
          let applied = match value f (whole given) with y -> Some y | exception Undefined -> None in
          let reciprocal =
            match applied with Some y when not (same y zero) -> Some (a_number (whole 1 /: y)) | _ -> None
          in
          ( a_number (whole x),
            [ ("applied_not_undone", Option.map a_number applied, true); ("reciprocal_for_inverse", reciprocal, true) ] )
      | _ -> failwith "five fields were expected")
  | "least_value" -> (
      match
        fields_of 4
          (words "Find the least value of [`f(x) = " ^ a_quadratic ^ words "`] for [`" ^ a_whole ^ words " \\le x \\le " ^ a_whole
         ^ words "`].")
          p
      with
      | [ in_x; free; u; v ] ->
          let f = quadratic (term_in_x in_x) (tail_of free) and u = number u and v = number v in
          if u >= v then failwith "the interval is empty or a single number";
          (* every eighth from u to v *)
          let scanned = List.map (fun i -> value f (fraction ((8 * u) + i) 8)) (range 0 (8 * (v - u))) in
          let least = List.fold_left (fun low y -> if less y low then y else low) (List.hd scanned) scanned in
          let at_u = value f (whole u) and at_v = value f (whole v) in
          let at_ends = if less at_u at_v then at_u else at_v in
          let x, y, above = turning_point "f" f in
          if not above then failwith "the turning point of f is not its lowest point";
          let inside = (not (less x (whole u))) && not (less (whole v) x) in
          if inside && not (same least y) then failwith "the scan and the turning point inside the interval do not agree";
          if (not inside) && not (same least at_ends) then failwith "the turning point is outside, and the least value is not at an end";
          let h = whole_of "the place of the turning point" x and bottom = whole_of "the value at the turning point" y in
          note "least_value: turning point" [ h; bottom ];
          note "least_value: place, interval" [ h; h - u; v - u ];
          note "least_value: value, interval" [ bottom; h - u; v - u ];
          incr least_asked;
          if inside then incr least_inside;
          (a_number least, [ ("ends_only", Some (a_number at_ends), true); ("vertex_always", Some (a_number y), true) ])
      | _ -> failwith "four fields were expected")
  | "turning_point" -> (
      match
        fields_of 5
          (words "The graph of [`y = f(x)`] has a turning point at [`(" ^ a_whole ^ ", " ^ a_whole
         ^ words ")`]. Find the turning point of the graph of [`y = " ^ "\\(-\\|-?[1-9][0-9]*\\)" ^ words "f(x" ^ a_term ^ ")"
         ^ a_term ^ words "`]. Enter it as a point.")
          p
      with
      | [ p'; q'; stretch; shift; lift ] ->
          let p' = number p' and q' = number q' and shift = tail_of shift and lift = tail_of lift in
          let stretch =
            if stretch = "-" then -1
            else if abs (number stretch) < 2 then failwith "a factor 1 is written out"
            else number stretch
          in
          note "turning_point: point" [ p'; q' ];
          note "turning_point: stretch, shift" [ stretch; -shift ];
          note "turning_point: stretch, lift" [ stretch; lift ];
          note "turning_point: shift, lift" [ -shift; lift ];
          note "turning_point: p, shift" [ p'; -shift ];
          note "turning_point: q, stretch" [ q'; stretch ];
          note "turning_point: q, lift" [ q'; lift ];
          (* two functions with the turning point given: one with a lowest
             point and one with a highest *)
          let cup = lifted q' (after (quadratic 0 0) (linear 1 (-p'))) in
          let cap = lifted q' (stretched (-2) (after (quadratic 0 0) (linear 1 (-p')))) in
          let point_of what f =
            let x, y, _ = turning_point what f in
            Place (x, y)
          in
          List.iter
            (fun f ->
              if not (equal_answers (point_of "f" f) (Place (whole p', whole q'))) then
                failwith "the function taken has not the turning point given")
            [ cup; cap ];
          (* each graph as it is printed, and as each mistake makes it *)
          let agreed what graph =
            let first = point_of what (graph cup) and second = point_of what (graph cap) in
            if not (equal_answers first second) then failwith (what ^ ": the turning point depends on the function taken");
            first
          in
          let printed f = lifted lift (stretched stretch (after f (linear 1 shift))) in
          let reversed f = lifted lift (stretched stretch (after f (linear 1 (-shift)))) in
          let lifted_first f = stretched stretch (lifted lift (after f (linear 1 shift))) in
          ( agreed "the graph printed" printed,
            [ ("shift_reversed", Some (agreed "the graph moved the other way" reversed), false);
              ("shift_before_stretch", Some (agreed "the graph with the shift added first" lifted_first), false) ] )
      | _ -> failwith "five fields were expected")
  | "two_rules" -> (
      match
        fields_of 7
          (words "Let [`f(x) = " ^ a_linear ^ words "`] for [`x < " ^ a_whole ^ words "`] and [`f(x) = x^2" ^ a_term
         ^ words "`] for [`x \\ge " ^ a_whole ^ words "`]. Find [`f(" ^ a_whole ^ words ") + f(" ^ a_whole ^ words ")`].")
          p
      with
      | [ slope; constant; break; d; again; u; v ] ->
          let line, a, b = linear_of slope constant in
          let break = number break and d = tail_of d and u = number u and v = number v in
          if number again <> break then failwith "the two rules do not meet at one number";
          if not (u < break && break <= v) then failwith "the two numbers are not one below the break and one from it on";
          note "two_rules: f" [ a; b ];
          note "two_rules: break, steps" [ break; break - u; v - break ];
          note "two_rules: break, free term" [ break; d ];
          note "two_rules: slope, steps" [ a; break - u; v - break ];
          note "two_rules: free term, steps" [ d; break - u; v - break ];
          let square = quadratic 0 d in
          let sum f = value f (whole u) +: value f (whole v) in
          ( a_number (sum (in_two_rules ~break line square)),
            [ ("rules_exchanged", Some (a_number (sum (in_two_rules ~break square line))), true) ] )
      | _ -> failwith "seven fields were expected")
  | "inverse_composite" -> (
      match
        fields_of 5
          (words "Let [`f(x) = " ^ a_linear ^ words "`], [`g(x) = " ^ a_linear ^ words "`] and [`h(x) = f(g(x))`]. Find [`h^{-1}("
         ^ a_whole ^ words ")`].")
          p
      with
      | [ slope_f; constant_f; slope_g; constant_g; given ] ->
          let f, a, b = linear_of slope_f constant_f and g, c, d = linear_of slope_g constant_g in
          let given = whole (number given) in
          let m = the_one "h(x) = k" (after f g) given candidates in
          note "inverse_composite: f" [ a; b ];
          note "inverse_composite: g" [ c; d ];
          note "inverse_composite: slopes" [ a; c ];
          note "inverse_composite: slope of f, answer" [ a; m ];
          note "inverse_composite: slope of g, answer" [ c; m ];
          note "inverse_composite: constants" [ b; d ];
          (* g undone first, then f *)
          let through_g = solve "g(y) = k" g given in
          let through_f = solve "f(x) = y" f through_g in
          (a_number (whole m), [ ("inverses_same_order", Some (a_number through_f), true) ])
      | _ -> failwith "five fields were expected")
  | "inverse_quadratic" -> (
      match
        fields_of 5
          (words "Let [`f(x) = " ^ a_quadratic ^ words "`] for [`x " ^ "\\(\\\\[gl]e\\)" ^ " " ^ a_whole ^ words "`]. Find [`f^{-1}("
         ^ a_whole ^ words ")`].")
          p
      with
      | [ in_x; free; side; h; given ] ->
          let f = quadratic (term_in_x in_x) (tail_of free) and h = number h and given = whole (number given) in
          let to_the_right = side = "\\ge" in
          (* the domain ends at the turning point, so f goes one way on it *)
          let x, y, above = turning_point "f" f in
          if not (above && same x (whole h)) then failwith "the domain does not end at the turning point of f";
          let right = range h (h + 100) and left = range (h - 100) h in
          let inside, outside = if to_the_right then (right, left) else (left, right) in
          let answer = the_one "f(x) = k on the domain" f given inside in
          if answer = h then failwith "the answer is the end of the domain";
          let other = the_one "f(x) = k outside the domain" f given (List.filter (fun x -> x <> h) outside) in
          note "inverse_quadratic: end, step, side" [ h; abs (answer - h); (if to_the_right then 0 else 1) ];
          note "inverse_quadratic: least value, step, side"
            [ whole_of "the least value" y; abs (answer - h); (if to_the_right then 0 else 1) ];
          note "inverse_quadratic: turning point" [ h; whole_of "the least value" y ];
          (a_number (whole answer), [ ("wrong_branch", Some (a_number (whole other)), false) ])
      | _ -> failwith "five fields were expected")
  | "composite_domain" -> (
      match
        fields_of 3
          (words "Let [`f(x) = \\sqrt{x" ^ a_term ^ words "}`] and [`g(x) = " ^ a_linear
         ^ words "`]. The numbers [`x`] for which [`f(g(x))`] is defined are all the numbers on one side of a certain number,"
         ^ words " that number included. Find the number.")
          p
      with
      | [ under; slope; constant ] ->
          let g, b, c = linear_of slope constant in
          (* what stands under the root of f is x - a *)
          let a = -tail_of under in
          let under = linear 1 (tail_of under) in
          note "composite_domain: g" [ b; c ];
          note "composite_domain: slope, a" [ b; a ];
          note "composite_domain: constant, a" [ c; a ];
          let root f x = sqrt (approx f x) in
          let x, right = end_of_domain "f(g(x))" (fun x -> is_a_number (root (after under g) x)) (after under g) in
          if right <> (b > 0) then failwith "the side of the domain does not go with the sign of the slope of g";
          (* g after f, and g alone not negative *)
          let swapped, _ = end_of_domain "g(f(x))" (fun x -> is_a_number (approx g (root under x))) under in
          let dropped, _ = end_of_domain "g(x) >= 0" (fun x -> approx g x >= 0.) g in
          ( a_number x,
            [ ("order_swapped", Some (a_number swapped), true); ("threshold_dropped", Some (a_number dropped), false) ] )
      | _ -> failwith "three fields were expected")
  | "applied_twice" -> (
      match
        fields_of 3
          (words "Let [`f(x) = " ^ a_linear ^ words "`]. Find the number [`x`] for which [`f(f(x)) = " ^ a_whole ^ words "`].")
          p
      with
      | [ slope; constant; given ] ->
          let f, a, b = linear_of slope constant in
          let given = whole (number given) in
          let m = the_one "f(f(x)) = k" (after f f) given candidates in
          note "applied_twice: f" [ a; b ];
          note "applied_twice: slope, answer" [ a; m ];
          note "applied_twice: constant, answer" [ b; m ];
          (a_number (whole m), [ ("applied_once", Some (a_number (solve "f(x) = k" f given)), true) ])
      | _ -> failwith "three fields were expected")
  | k -> failwith ("unknown kind " ^ k)

let questions_at cost = if cost = 1 then 40000 else 48000

(* The mistakes the grammar declares, in its order, each described word for
   word. *)
let described =
  [ ("order_swapped", "applies the two functions in the other order");
    ("applied_not_undone", "applies the function to the number, where its inverse is asked");
    ("reciprocal_for_inverse", "takes the inverse function to be 1 over the function");
    ("zero_for_fixed", "solves f(x) = 0, where f(x) = x is asked");
    ("ends_only", "compares the values at the two ends only, and misses the turning point between them");
    ("vertex_always", "gives the value at the turning point, though it lies outside the interval");
    ("shift_reversed", "moves the graph the wrong way along the x-axis");
    ("shift_before_stretch", "adds the shift before multiplying, where the multiplication comes first");
    ("rules_exchanged", "uses each of the two rules on the wrong side of the break");
    ( "inverses_same_order",
      "undoes the two functions in the order in which they were applied, where the last applied is undone first" );
    ("wrong_branch", "takes the other square root, which lies outside the domain given");
    ("applied_once", "solves f(x) = k, where f(f(x)) = k is asked");
    ( "threshold_dropped",
      "asks only that the inner function is not negative, where it has to reach the number under the root" ) ]

let () =
  let base = load_file "functions.rhm" in
  if base.Rhema_check.mistakes <> described then fail "the mistakes declared are not the thirteen of the header, in its order";
  let prices =
    [ ("f_after_g", 1); ("g_after_f", 1); ("inverse_linear", 1); ("fixed_point", 1); ("inverse_rational", 2);
      ("least_value", 2); ("turning_point", 2); ("two_rules", 2); ("inverse_composite", 3); ("inverse_quadratic", 3);
      ("composite_domain", 3); ("applied_twice", 3) ]
  in
  let seen = Hashtbl.create 16 and made = Hashtbl.create 32 and spared = Hashtbl.create 32 in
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
  for seed = 0 to 19 do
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
          (match Rhema_engine.attribute q.Rhema_engine.tree "text" with
          | Rhema_engine.Text t when t = p -> ()
          | _ -> fail (Printf.sprintf "%s: the prompt is not the text of the question, for %S" k p));
          (* a point carries its own context, so every form stays in the
             default one *)
          if q.Rhema_engine.context <> "Numeric" then fail (Printf.sprintf "%s in context %s" k q.Rhema_engine.context);
          match q.Rhema_engine.answers with
          | [ only ] -> (
              match
                let got = read only in
                (got, expected q)
              with
              | exception e -> fail (Printf.sprintf "%s: %s for %S" k (Printexc.to_string e) p)
              | got, (want, slips) ->
                  (match read q.Rhema_engine.answer with
                  | first when first = got -> ()
                  | _ | (exception Failure _) -> fail (Printf.sprintf "%s: the answer is not the answer of the blank, for %S" k p));
                  (match Rhema_engine.attribute q.Rhema_engine.tree "answer_value" with
                  | value when (try read value = got with Failure _ -> false) -> ()
                  | _ -> fail (Printf.sprintf "%s: the blank does not hold answer_value, for %S" k p));
                  if not (has_shape (shape_of k) got) then
                    fail (Printf.sprintf "%s: the answer %s is not what the form asks for, for %S" k (show_answer got) p);
                  if not (equal_answers got want) then
                    fail (Printf.sprintf "%s: answer %s, found again %s, for %S" k (show_answer got) (show_answer want) p);
                  (* no coordinate of a point reaches 1000 *)
                  (match got with
                  | Place (x, y) ->
                      if not (less (absolute x) (whole 1000) && less (absolute y) (whole 1000)) then
                        fail (Printf.sprintf "%s: a coordinate of %s reaches 1000, for %S" k (show_answer got) p)
                  | Number _ -> ());
                  (* a mistake that must change the answer and does not *)
                  List.iter
                    (fun (name, slip, may_coincide) ->
                      match slip with
                      | Some slip when equal_answers slip want ->
                          if may_coincide then Hashtbl.replace spared (name, k) ()
                          else fail (Printf.sprintf "%s: %s gives the right answer %s, for %S" k name (show_answer want) p)
                      | Some _ -> ()
                      | None -> Hashtbl.replace spared (name, k) ())
                    slips;
                  (* a mistake whose working cannot be done, or leaves the
                     answer as it is, concerns no question; any other must
                     not pass for the right answer with a marker of one part
                     in a thousand *)
                  let slips =
                    List.filter_map
                      (fun (name, slip, _) ->
                        match slip with Some slip when not (equal_answers slip want) -> Some (name, slip) | _ -> None)
                      slips
                  in
                  List.iter
                    (fun (name, slip) ->
                      if not (apart slip want) then
                        fail
                          (Printf.sprintf "%s: %s gives %s, too near the answer %s for a marker to tell apart, for %S" k name
                             (show_answer slip) (show_answer want) p))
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
                      | Some description ->
                          if m.description <> description then
                            fail (Printf.sprintf "%s is described as %S" m.mistake m.description)
                      | None -> fail ("an unknown mistake is listed: " ^ m.mistake));
                      match (m.mistaken_answers, List.assoc_opt m.mistake slips) with
                      | Some [ value ], Some slip -> (
                          match read value with
                          | exception Failure message -> fail (Printf.sprintf "%s: %s gives %s, for %S" k m.mistake message p)
                          | wrong ->
                              if not (equal_answers wrong slip) then
                                fail
                                  (Printf.sprintf "%s: %s gives %s, found again %s, for %S" k m.mistake (show_answer wrong)
                                     (show_answer slip) p);
                              if equal_answers wrong got then
                                fail (Printf.sprintf "%s: %s gives the right answer, for %S" k m.mistake p))
                      | _, None -> ()
                      | _, Some _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                    listed)
          | answers -> fail (Printf.sprintf "%s: %d blanks, one was expected, for %S" k (size answers) p))
    done
  done;
  List.iter (fun (k, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) prices;
  Hashtbl.iter (fun k () -> if not (List.mem_assoc k prices) then fail ("a kind the header does not list: " ^ k)) seen;
  (* each mistake is listed on its forms, and on no other *)
  let forms =
    [ ("order_swapped", "f_after_g"); ("order_swapped", "g_after_f"); ("applied_not_undone", "inverse_linear");
      ("reciprocal_for_inverse", "inverse_linear"); ("zero_for_fixed", "fixed_point");
      ("applied_not_undone", "inverse_rational"); ("reciprocal_for_inverse", "inverse_rational");
      ("ends_only", "least_value"); ("vertex_always", "least_value"); ("shift_reversed", "turning_point");
      ("shift_before_stretch", "turning_point"); ("rules_exchanged", "two_rules");
      ("inverses_same_order", "inverse_composite"); ("wrong_branch", "inverse_quadratic");
      ("order_swapped", "composite_domain"); ("threshold_dropped", "composite_domain"); ("applied_once", "applied_twice") ]
  in
  List.iter
    (fun (mistake, k) -> if not (Hashtbl.mem made (mistake, k)) then fail (Printf.sprintf "%s never listed on %s" mistake k))
    forms;
  Hashtbl.iter
    (fun (mistake, k) () -> if not (List.mem (mistake, k) forms) then fail (Printf.sprintf "%s is listed on %s" mistake k))
    made;
  (* the questions on which a mistake comes to the right answer, or cannot
     be made, are asked all the same *)
  let sometimes_spared =
    [ ("order_swapped", "f_after_g"); ("order_swapped", "g_after_f"); ("applied_not_undone", "inverse_linear");
      ("reciprocal_for_inverse", "inverse_linear"); ("applied_not_undone", "inverse_rational");
      ("reciprocal_for_inverse", "inverse_rational"); ("ends_only", "least_value"); ("vertex_always", "least_value");
      ("rules_exchanged", "two_rules"); ("inverses_same_order", "inverse_composite");
      ("order_swapped", "composite_domain"); ("applied_once", "applied_twice") ]
  in
  List.iter
    (fun (mistake, k) ->
      if not (Hashtbl.mem spared (mistake, k)) then
        fail (Printf.sprintf "%s: no question on which %s comes to the right answer or cannot be made" k mistake))
    sometimes_spared;
  (* the turning point lies in the interval about half the time *)
  if 10 * !least_inside < 4 * !least_asked || 10 * !least_inside > 6 * !least_asked then
    fail (Printf.sprintf "least_value: the turning point is inside the interval in %d questions of %d" !least_inside !least_asked);
  (* every choice the grammar offers came up, and nothing else *)
  List.iter
    (fun (label, choices) ->
      if choices = [] then fail ("nothing is offered for " ^ label);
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
  if !failures = 0 then print_endline "Rhema functions tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d functions test(s) failed." !failures);
    exit 1
  end
