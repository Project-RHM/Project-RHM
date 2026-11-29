(* Independent checks for sequence_limits.rhm. Every question is matched
   against the whole sentence of its form, the numbers are read back from it,
   and every limit is found again by running the sequence that is printed,
   never by solving for the fixed point as the grammar does:

   linear            a_{n+1} = r a_n + b is run in floating point from the
                     printed first term until three steps in a row no longer
                     move it (a ratio of 4/5 takes some 150 steps, and up to
                     5000 are allowed); every step must be smaller than the one
                     before. As a second opinion, in exact fractions: the
                     errors of such a sequence are in geometric progression,
                     so Aitken's extrapolation of the first three terms,
                     a_1 - (a_2 - a_1)^2 / (a_3 - 2 a_2 + a_1), is the limit
                     itself, and the engine's fraction must be that fraction.
   powers, shifted_powers
                     the printed quotient is worked out as it stands for
                     n = 50, 100, 200, 400, 800 and 1600, in an arithmetic of
                     this file's own that keeps a number as a mantissa and a
                     power of two, so that 7^1602 does not overflow; from one
                     n to the next the value must move less, and the last two
                     must agree. The quotient is also worked out in exact
                     fractions for n = 1, 2, 3 (where its denominator is not
                     0) and must differ each time: the sequence is not
                     constant.
   nested_root, square_root_rule, reciprocal
                     the printed recurrence is run in floating point from the
                     printed first term, as for linear: every step smaller
                     than the one before, until three in a row no longer move
                     the term. A square root of a negative number or a
                     division by a term that is not positive is an error.
   weighted_mean     the pair (a_n, a_{n+1}) is run in floating point from the
                     two printed terms with the two printed weights, which
                     must add up to 1, until the terms no longer move; and,
                     since the differences are in geometric progression,
                     Aitken's extrapolation of the first three terms in exact
                     fractions must be the engine's fraction.
   ratio             the pair (a_n, a_{n+1}) is run with the printed
                     recurrence, divided through by the newer term at every
                     step so that nothing overflows, and the ratio of the two
                     is watched until it no longer moves, every step smaller
                     than the one before. The first twenty terms are also
                     found in whole numbers and must all be positive.

   The limit the engine gives is then put into the printed recurrence, as a
   check and not as the way to find it: it must be a fixed point (for the
   ratio, of x -> p + q / x, which is the recurrence divided through by
   a_{n+1}). A weighted mean is left out of this, since every number is a
   fixed point of it. And no sequence starts at its limit: the first term (the
   first two of a weighted mean, the first ratio a_2 / a_1) is not the limit.

   The mistakes are found again from what each says the student does.
   one_plus_ratio gives b / (1 + r), in exact fractions. smaller_base keeps
   the powers of the smaller base alone, top and bottom, and gives their
   quotient (worked out at n = 1 and n = 2, which must agree). inner_term_dropped
   gives the square root of the number under the root alone: it must be
   written as that square root, or as a whole number whose square the number
   is. negative_root gives the other root of x = p + q / x, found by halving
   an interval on each side of 0, the one that the sequence does not go to.
   plain_average gives the mean of the two printed terms. coefficient_taken
   gives the coefficient of a_{n+1}, 1 where none is printed. A question
   must list exactly the mistake of its form (the rule for square roots has
   none), with this value, described in the words it was declared with, and
   far enough from the right answer for WeBWorK's grading (one part in a
   thousand) not to take it for right: more than 1% away, or, where the limit
   is a whole number, a different number more than 0.2% away. One form falls
   short of that: the mean of the first two terms of a weighted mean comes
   within 1% of the limit in eight questions (0.83% at the nearest), so that
   form is held to 0.8% until the grammar turns them away.

   Every kind must come up at its price and at no other, the budget must be
   spent, a budget outside 1 to 3 must give no question, a budget left alone
   is 2. The limits of linear and powers are numbers, those of the other
   forms `plain` numbers, and a mistake is written as its form's answer is
   (the root of inner_term_dropped is a `plain` formula); no `plain` answer
   has a numerator of 1000 or more. The numbers each form is asked with are
   pinned: every choice the grammar offers must come up, and nothing else, by
   whole tuples where the questions cover them, by the ratio or weight with
   each other number and the other two numbers together for linear and
   weighted_mean, and by pairs of coefficients for the quotients of powers,
   with the sign of the difference of their two quotients. What the header promises is checked as well: the ratio r is
   between 0 and 1; the larger base is printed first; the two quotients of
   a question on powers differ; the weight is one of 1/2, 1/3, 2/3, 1/4 and
   3/4 and the first two terms of a weighted mean differ; the terms of the
   reciprocal and ratio forms stay positive; the number of the rule for
   square roots is a square. The weights of the forms are not pinned. *)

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

(* ---- Fractions ---- *)

(* Fractions on OCaml integers, in lowest terms with a positive denominator,
   so that two equal fractions are equal as records. Every sum and product
   is checked: a number that does not fit is an error, never a wrong
   number. *)
type fraction = { top : int; bottom : int }

let too_large () = failwith "a number grew too large to be kept exact"

let times a b =
  if a = 0 || b = 0 then 0
  else if a = min_int || b = min_int then too_large ()
  else
    let product = a * b in
    if product / b <> a then too_large () else product

let plus a b =
  let sum = a + b in
  if a >= 0 = (b >= 0) && sum >= 0 <> (a >= 0) then too_large () else sum

let rec gcd a b = if b = 0 then abs a else gcd b (a mod b)

let fraction top bottom =
  if bottom = 0 then failwith "division by zero";
  let top, bottom = if bottom < 0 then (-top, -bottom) else (top, bottom) in
  let divisor = gcd top bottom in
  if divisor = 0 then { top = 0; bottom = 1 } else { top = top / divisor; bottom = bottom / divisor }

let whole n = { top = n; bottom = 1 }

let ( +: ) a b =
  let shared = gcd a.bottom b.bottom in
  fraction
    (plus (times a.top (b.bottom / shared)) (times b.top (a.bottom / shared)))
    (times a.bottom (b.bottom / shared))

let ( *: ) a b =
  let left = gcd a.top b.bottom and right = gcd b.top a.bottom in
  let left = max left 1 and right = max right 1 in
  fraction (times (a.top / left) (b.top / right)) (times (a.bottom / right) (b.bottom / left))

let ( -: ) a b = a +: { b with top = -b.top }
let ( /: ) a b = if b.top = 0 then failwith "division by zero" else a *: fraction b.bottom b.top
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom
let to_float a = float a.top /. float a.bottom

(* -1, 0 or 1 *)
let sign a = compare a.top 0

let rec power base exponent = if exponent <= 0 then 1 else times base (power base (exponent - 1))

(* ---- Numbers too large for floating point ---- *)

(* A number kept as mantissa * 2^exponent, the mantissa 0 or from 1/2 up to
   1 in size, so that the 1600th power of 7 can be worked with. *)
type scaled = { mantissa : float; exponent : int }

let scaled x e =
  let m, k = Float.frexp x in
  { mantissa = m; exponent = (if m = 0.0 then 0 else e + k) }

let scaled_of_int n = scaled (float n) 0
let scaled_times a b = scaled (a.mantissa *. b.mantissa) (a.exponent + b.exponent)
let scaled_over a b = scaled (a.mantissa /. b.mantissa) (a.exponent - b.exponent)

let scaled_plus a b =
  if a.mantissa = 0.0 then b
  else if b.mantissa = 0.0 then a
  else
    let high, low = if a.exponent >= b.exponent then (a, b) else (b, a) in
    let shift = low.exponent - high.exponent in
    (* a term more than 2^200 times smaller does not show in the sum *)
    if shift < -200 then high else scaled (high.mantissa +. Float.ldexp low.mantissa shift) high.exponent

let rec scaled_power base n =
  if n = 0 then scaled_of_int 1
  else
    let half = scaled_power base (n / 2) in
    let square = scaled_times half half in
    if n mod 2 = 0 then square else scaled_times square (scaled_of_int base)

let unscaled a = Float.ldexp a.mantissa a.exponent

(* ---- Running a sequence ---- *)

let near a b = Float.abs (a -. b) <= 1e-9 *. Float.max 1.0 (Float.abs b)

(* The limit of the numbers seen along a run: `step` takes the state of the
   sequence to the next one, and `see` is the number watched (the term, or
   the ratio of two terms). The run ends when three steps in a row move the
   number by no more than rounding does; until rounding shows, every step
   must be smaller than the one before, or the sequence is not seen to
   converge. *)
let limit_of_run ~step ~see first =
  let rec go n state before settled =
    if n > 5000 then failwith "the sequence has not settled after 5000 steps";
    let next = step state in
    let x = see state and y = see next in
    if not (Float.is_finite y) then failwith "the sequence leaves the numbers";
    let moved = Float.abs (y -. x) and scale = Float.max 1.0 (Float.abs y) in
    (match before with
    | Some last when last > 1e-9 *. scale && not (moved < last) -> failwith "the steps of the sequence do not shrink"
    | _ -> ());
    if moved <= 1e-13 *. scale then if settled >= 2 then y else go (n + 1) next (Some moved) (settled + 1)
    else go (n + 1) next (Some moved) 0
  in
  go 1 first None 0

(* Aitken's extrapolation of three terms in a row. Where the errors are in
   geometric progression, as for a first-order linear recurrence and for a
   weighted mean of the two terms before, it is the limit itself. *)
let aitken x1 x2 x3 =
  let first = x2 -: x1 and bend = x3 -: (whole 2 *: x2) +: x1 in
  if first.top = 0 then failwith "the sequence starts at its limit";
  x1 -: (first *: first /: bend)

(* A root of f between two ends where it has opposite signs, by halving. *)
let root_between f low high =
  if not (f low *. f high < 0.0) then failwith "no change of sign to find a root by";
  let rec halve low high n =
    let middle = (low +. high) /. 2.0 in
    if n = 0 then middle else if f low *. f middle <= 0.0 then halve low middle (n - 1) else halve middle high (n - 1)
  in
  halve low high 200

(* ---- Reading a question ---- *)

(* The numbers of a prompt: the pattern is the whole sentence, with a group
   wherever a number stands. *)
let words = Str.quote
let a_count = "\\([1-9][0-9]*\\)"
let a_natural = "\\(0\\|[1-9][0-9]*\\)"
let an_integer = "\\(0\\|-?[1-9][0-9]*\\)"
let a_sign = "\\([-+]\\)"

(* A coefficient in front of the first power of a sum: nothing for 1, a
   minus sign for -1, otherwise the number and a dot. *)
let a_leading = "\\(-?\\|-?[1-9][0-9]* \\\\cdot \\)"

(* A coefficient in front of a later power: its sign between spaces, then
   nothing for 1 or the size and a dot. *)
let a_following = " " ^ a_sign ^ " \\(\\|[1-9][0-9]* \\\\cdot \\)"

let fields count pattern prompt =
  if Str.string_match (Str.regexp pattern) prompt 0 && Str.match_end () = String.length prompt then
    List.init count (fun n -> Str.matched_group (n + 1) prompt)
  else failwith "the wording is not the expected one"

let before_dot text = int_of_string (String.sub text 0 (String.index text ' '))

let leading = function
  | "" -> 1
  | "-" -> -1
  | text ->
      let k = before_dot text in
      if abs k = 1 then failwith "a coefficient 1 is written out";
      k

let following sign size =
  let size =
    if size = "" then 1
    else
      let k = before_dot size in
      if k = 1 then failwith "a coefficient 1 is written out";
      k
  in
  if sign = "-" then -size else size

(* A coefficient written straight in front of a_n: nothing for 1. *)
let attached = function
  | "" -> 1
  | "1" -> failwith "a coefficient 1 is written out"
  | text -> int_of_string text

let for_every = words "`] for every [`n \\ge 1`]. "
let find_limit = for_every ^ words "Find its limit."

(* ---- What each form was asked with ---- *)

let asked : (string, int list) Hashtbl.t = Hashtbl.create 1024
let note label numbers = Hashtbl.add asked label numbers

(* ---- Telling a mistake from the right answer ---- *)

(* Whether WeBWorK, which grades to one part in a thousand, tells a mistaken
   answer from the right one: it is more than 1% away. Where the right answer
   is a whole number, a different number more than 0.2% away is enough: no
   answer here reaches 1000, and below it the tolerance tells a whole number
   from everything that far off. *)
let told_apart ?(margin = 0.01) ~is_whole right slip =
  if is_whole then slip <> right && Float.abs (slip -. right) > 0.002 *. Float.abs right
  else Float.abs (slip -. right) > margin *. Float.abs right

(* The margin of each form. A weighted mean is held to 0.8% only: with the
   weight 1/4 and the first terms 7 and 8 or 8 and 9, in either order and
   of either sign, the grammar lets the mean of the two come within 1% of
   the limit (0.83% at the nearest, 17/2 for 60/7). That is still beyond
   the tolerance of one part in a thousand, but short of the 1% the other
   forms keep; when the grammar turns those eight questions away, this
   margin goes back to 1%. *)
let margin_of _ = 0.01

(* The weights a weighted mean may have. *)
let weights = [ (1, 2); (1, 3); (2, 3); (1, 4); (3, 4) ]

(* The first three terms of a weighted mean, in exact fractions. *)
let mean_terms (above, below) a1 a2 =
  let w = fraction above below in
  let x1 = whole a1 and x2 = whole a2 in
  (x1, x2, (w *: x2) +: ((whole 1 -: w) *: x1))

(* Every choice the grammar offers, form by form: every tuple of numbers it
   may ask a form with, handed to a function one by one, and the views of
   those tuples (lists of positions) that must come up in full. *)
let offered =
  let not_zero values = List.filter (fun value -> value <> 0) values in
  let coefficients = not_zero (range (-5) 5) in
  let bases emit = List.iter (fun p -> List.iter (fun q -> if q < p then emit p q) (range 2 6)) (range 3 7) in
  let pairs first last =
    List.concat_map (fun i -> List.filter_map (fun j -> if i < j then Some [ i; j ] else None) (range first last)) (range first last)
  in
  (* the two roots m and -t of the equation for the limit, 1 <= t < m *)
  let roots largest emit = List.iter (fun m -> List.iter (fun t -> emit m t) (range 1 (m - 1))) (range 2 largest) in
  [ (* the ratio p / q in lowest terms between 0 and 1, the number added
       and the first term, which is not a fixed point *)
    ( "linear",
      (fun emit ->
        List.iter
          (fun p ->
            List.iter
              (fun q ->
                if p < q && gcd p q = 1 then
                  List.iter
                    (fun b -> List.iter (fun a -> if (p * a) + (b * q) <> q * a then emit [ p; q; b; a ]) (range (-9) 9))
                    (not_zero (range (-9) 9)))
              (range 2 5))
          (range 1 4)),
      [ [ 0; 1; 2 ]; [ 0; 1; 3 ]; [ 2; 3 ] ] );
    (* the bases, the four coefficients, and the sign of the difference of
       the two quotients, which is not 0 *)
    ( "powers",
      (fun emit ->
        bases (fun p q ->
            List.iter
              (fun a ->
                List.iter
                  (fun b ->
                    List.iter
                      (fun c ->
                        List.iter
                          (fun d -> if a * d <> b * c then emit [ p; q; a; b; c; d; sign (fraction a c -: fraction b d) ])
                          coefficients)
                      coefficients)
                  coefficients)
              coefficients)),
      [ [ 0; 1 ]; [ 6 ] ] @ pairs 2 5 );
    (* the number and the coefficient under the root, and the first term *)
    ( "nested_root",
      (fun emit ->
        roots 9 (fun m t ->
            List.iter (fun a -> if a * a <> (m * t) + ((m - t) * a) then emit [ m * t; m - t; a ]) (range 0 9))),
      [ [ 0; 1; 2 ] ] );
    ( "square_root_rule",
      (fun emit -> List.iter (fun m -> List.iter (fun a -> if a * a <> m * m then emit [ m * m; a ]) (range 1 9)) (range 2 12)),
      [ [ 0; 1 ] ] );
    ( "reciprocal",
      (fun emit ->
        roots 9 (fun m s ->
            List.iter (fun a -> if a * a <> ((m - s) * a) + (m * s) then emit [ m - s; m * s; a ]) (range 1 9))),
      [ [ 0; 1; 2 ] ] );
    (* the weight and the first two terms, which differ *)
    ( "weighted_mean",
      (fun emit ->
        List.iter
          (fun (above, below) ->
            List.iter
              (fun a1 ->
                List.iter
                  (fun a2 ->
                    if a1 <> a2 then emit [ above; below; a1; a2 ])
                  (range (-9) 9))
              (range (-9) 9))
          weights),
      [ [ 0; 1; 2 ]; [ 0; 1; 3 ]; [ 2; 3 ] ] );
    (* the first two terms and the two coefficients; the first ratio is not
       the one the next step gives again *)
    ( "ratio",
      (fun emit ->
        roots 6 (fun r s ->
            let p = r - s and q = r * s in
            List.iter (fun a2 -> if a2 * a2 <> (p * a2) + q then emit [ 1; a2; p; q ]) (range 1 5))),
      [ [ 0; 1; 2; 3 ] ] );
    (* as for powers, with the two shifts *)
    ( "shifted_powers",
      (fun emit ->
        bases (fun p q ->
            List.iter
              (fun a ->
                List.iter
                  (fun b ->
                    List.iter
                      (fun c ->
                        List.iter
                          (fun d ->
                            List.iter
                              (fun s ->
                                List.iter
                                  (fun t ->
                                    let difference = fraction (a * power p s) c -: fraction b (d * power q t) in
                                    if difference.top <> 0 then emit [ p; q; a; b; c; d; s; t; sign difference ])
                                  [ 1; 2 ])
                              [ 1; 2 ])
                          coefficients)
                      coefficients)
                  coefficients)
              coefficients)),
      [ [ 0; 1; 6; 7 ]; [ 8 ] ] @ pairs 2 5 ) ]

(* ---- The limit of each form, found again ---- *)

(* What a mistake comes to: a fraction, a number known in floating point
   only, or the square root of a whole number. *)
type slip = Exact of fraction | About of float | Root_of of int

(* What is found again from a prompt: the limit; the same in exact
   fractions, where there is a second opinion; the map the limit must be a
   fixed point of, where there is one; the numbers the sequence starts
   with, none of them the limit; and what the mistake of the form comes
   to. *)
type found = {
  limit : float;
  exact : fraction option;
  fixed : (float -> float) option;
  starts : float list;
  slips : (string * slip) list;
}

let positive what x = if not (x > 0.0) then failwith (what ^ " is not positive")

(* A quotient of sums of two powers,
   (a p^(n+s) + b q^n) / (c p^n + d q^(n+t)), with s = t = 0 where the
   exponents are not shifted. *)
let quotient_of_powers ~p ~q ~a ~b ~c ~d ~s ~t =
  if not (2 <= q && q < p) then failwith "the larger base is not printed first";
  (* worked out as it stands, far along *)
  let at n =
    let term k base e = scaled_times (scaled_of_int k) (scaled_power base e) in
    unscaled (scaled_over (scaled_plus (term a p (n + s)) (term b q n)) (scaled_plus (term c p n) (term d q (n + t))))
  in
  let rec along n last moved =
    let value = at n in
    let step = Float.abs (value -. last) and scale = Float.max 1.0 (Float.abs value) in
    if not (Float.is_finite value) then failwith "the quotient leaves the numbers";
    (match moved with
    | Some before when before > 1e-13 *. scale && not (step < before) -> failwith "the quotient does not settle as n grows"
    | _ -> ());
    if n >= 1600 then if step <= 1e-14 *. scale then value else failwith "the quotient has not settled at n = 1600"
    else along (2 * n) value (Some step)
  in
  let limit = along 100 (at 50) None in
  (* the first terms, exactly: they are not all the same *)
  let exactly n =
    let top = plus (times a (power p (n + s))) (times b (power q n))
    and bottom = plus (times c (power p n)) (times d (power q (n + t))) in
    if bottom = 0 then None else Some (fraction top bottom)
  in
  let early = List.filter_map exactly [ 1; 2; 3 ] in
  if List.length early < 2 then failwith "the quotient has no value for two of n = 1, 2, 3";
  if List.length (List.sort_uniq compare early) <> List.length early then failwith "the quotient is the same for two n";
  (* the powers of the smaller base alone, top and bottom *)
  let smaller n = fraction (times b (power q n)) (times d (power q (n + t))) in
  if smaller 1 <> smaller 2 then failwith "the quotient of the powers of the smaller base depends on n";
  (* and those of the larger: the two quotients differ *)
  let larger = fraction (times a (power p (1 + s))) (times c (power p 1)) in
  if larger = smaller 1 then failwith "the two quotients are the same";
  (limit, sign (larger -: smaller 1), smaller 1)

let expected (q : Rhema_engine.question) =
  let p = q.Rhema_engine.prompt in
  let int = int_of_string in
  match kind q with
  | "linear" -> (
      match
        fields 5
          (words "A sequence has [`a_1 = " ^ an_integer ^ words "`] and [`a_{n+1} = \\frac{" ^ a_count ^ words "}{" ^ a_count
         ^ words "} a_n " ^ a_sign ^ " " ^ a_count ^ find_limit)
          p
      with
      | [ a1; top; bottom; sign; b ] ->
          let a1 = int a1 and top = int top and bottom = int bottom in
          let b = if sign = "-" then -int b else int b in
          if not (0 < top && top < bottom) then failwith "the ratio is not between 0 and 1";
          note "linear" [ top; bottom; b; a1 ];
          let r = float top /. float bottom in
          let step x = (r *. x) +. float b in
          let limit = limit_of_run ~step ~see:Fun.id (float a1) in
          let exact_step x = (fraction top bottom *: x) +: whole b in
          let x2 = exact_step (whole a1) in
          let exact = aitken (whole a1) x2 (exact_step x2) in
          { limit; exact = Some exact; fixed = Some step; starts = [ float a1 ];
            slips = [ ("one_plus_ratio", Exact (whole b /: (whole 1 +: fraction top bottom))) ] }
      | _ -> failwith "five fields were expected")
  | "powers" -> (
      match
        fields 10
          (words "Find [`\\displaystyle\\lim_{n \\to \\infty} \\frac{" ^ a_leading ^ a_count ^ words "^{n}" ^ a_following
         ^ a_count ^ words "^{n}}{" ^ a_leading ^ a_count ^ words "^{n}" ^ a_following ^ a_count ^ words "^{n}}`].")
          p
      with
      | [ a; p1; sign_b; b; q1; c; p2; sign_d; d; q2 ] ->
          if p1 <> p2 || q1 <> q2 then failwith "the bases of the top and of the bottom are not the same";
          let a = leading a and b = following sign_b b and c = leading c and d = following sign_d d in
          let p = int p1 and q = int q1 in
          let limit, side, smaller = quotient_of_powers ~p ~q ~a ~b ~c ~d ~s:0 ~t:0 in
          note "powers" [ p; q; a; b; c; d; side ];
          { limit; exact = None; fixed = None; starts = []; slips = [ ("smaller_base", Exact smaller) ] }
      | _ -> failwith "ten fields were expected")
  | "shifted_powers" -> (
      match
        fields 12
          (words "Find [`\\displaystyle\\lim_{n \\to \\infty} \\frac{" ^ a_leading ^ a_count ^ words "^{n+" ^ a_count
         ^ words "}" ^ a_following ^ a_count ^ words "^{n}}{" ^ a_leading ^ a_count ^ words "^{n}" ^ a_following ^ a_count
         ^ words "^{n+" ^ a_count ^ words "}}`].")
          p
      with
      | [ a; p1; s; sign_b; b; q1; c; p2; sign_d; d; q2; t ] ->
          if p1 <> p2 || q1 <> q2 then failwith "the bases of the top and of the bottom are not the same";
          let a = leading a and b = following sign_b b and c = leading c and d = following sign_d d in
          let p = int p1 and q = int q1 and s = int s and t = int t in
          let limit, side, smaller = quotient_of_powers ~p ~q ~a ~b ~c ~d ~s ~t in
          note "shifted_powers" [ p; q; a; b; c; d; s; t; side ];
          { limit; exact = None; fixed = None; starts = []; slips = [ ("smaller_base", Exact smaller) ] }
      | _ -> failwith "twelve fields were expected")
  | "nested_root" -> (
      match
        fields 3
          (words "A sequence has [`a_1 = " ^ a_natural ^ words "`] and [`a_{n+1} = \\sqrt{" ^ a_count ^ words " + "
         ^ "\\(\\|[1-9][0-9]*\\)" ^ words "a_n}" ^ find_limit)
          p
      with
      | [ a1; k; c ] ->
          let a1 = int a1 and k = int k and c = attached c in
          note "nested_root" [ k; c; a1 ];
          let step x =
            let under = float k +. (float c *. x) in
            if under < 0.0 then failwith "the square root of a negative number";
            sqrt under
          in
          let limit = limit_of_run ~step ~see:Fun.id (float a1) in
          { limit; exact = None; fixed = Some step; starts = [ float a1 ]; slips = [ ("inner_term_dropped", Root_of k) ] }
      | _ -> failwith "three fields were expected")
  | "square_root_rule" -> (
      match
        fields 2
          (words "A sequence has [`a_1 = " ^ a_count ^ words "`] and [`a_{n+1} = \\frac{1}{2}\\left(a_n + \\frac{" ^ a_count
         ^ words "}{a_n}\\right)" ^ find_limit)
          p
      with
      | [ a1; k ] ->
          let a1 = int a1 and k = int k in
          note "square_root_rule" [ k; a1 ];
          let root = Float.round (sqrt (float k)) in
          if root *. root <> float k then failwith "the number of the rule is not a square";
          let step x =
            positive "a term" x;
            (x +. (float k /. x)) /. 2.0
          in
          let limit = limit_of_run ~step ~see:Fun.id (float a1) in
          { limit; exact = None; fixed = Some step; starts = [ float a1 ]; slips = [] }
      | _ -> failwith "two fields were expected")
  | "reciprocal" -> (
      match
        fields 3
          (words "A sequence has [`a_1 = " ^ a_count ^ words "`] and [`a_{n+1} = " ^ a_count ^ words " + \\frac{" ^ a_count
         ^ words "}{a_n}" ^ find_limit)
          p
      with
      | [ a1; shift; over ] ->
          let a1 = int a1 and shift = int shift and over = int over in
          note "reciprocal" [ shift; over; a1 ];
          let step x =
            positive "a term" x;
            float shift +. (float over /. x)
          in
          let limit = limit_of_run ~step ~see:Fun.id (float a1) in
          (* the two roots of x = p + q / x, one on each side of 0 *)
          let equation x = x -. float shift -. (float over /. x) in
          let reach = float (shift + over + 1) in
          let below = root_between equation (-.reach) (-1e-9) and above = root_between equation 1e-9 reach in
          if not (near above limit) then failwith "the sequence does not go to the positive root of its equation";
          { limit; exact = None; fixed = Some step; starts = [ float a1 ]; slips = [ ("negative_root", About below) ] }
      | _ -> failwith "three fields were expected")
  | "weighted_mean" -> (
      match
        fields 6
          (words "A sequence has [`a_1 = " ^ an_integer ^ words "`], [`a_2 = " ^ an_integer ^ words "`] and [`a_{n+2} = \\frac{"
         ^ a_count ^ words "}{" ^ a_count ^ words "} a_{n+1} + \\frac{" ^ a_count ^ words "}{" ^ a_count ^ words "} a_n"
         ^ find_limit)
          p
      with
      | [ a1; a2; above; below; rest; again ] ->
          let a1 = int a1 and a2 = int a2 and above = int above and below = int below in
          if fraction above below +: fraction (int rest) (int again) <> whole 1 then
            failwith "the two weights do not add up to 1";
          if again <> string_of_int below then failwith "the two weights are not written over the same number";
          if not (List.mem (above, below) weights) then failwith "a weight that is not one of the five";
          if a1 = a2 then failwith "the first two terms are the same";
          note "weighted_mean" [ above; below; a1; a2 ];
          let w = float above /. float below and v = float (int rest) /. float (int again) in
          let step (x, y) = (y, (w *. y) +. (v *. x)) in
          let limit = limit_of_run ~step ~see:snd (float a1, float a2) in
          let x1, x2, x3 = mean_terms (above, below) a1 a2 in
          { limit; exact = Some (aitken x1 x2 x3); fixed = None; starts = [ float a1; float a2 ];
            slips = [ ("plain_average", Exact (fraction (a1 + a2) 2)) ] }
      | _ -> failwith "six fields were expected")
  | "ratio" -> (
      match
        fields 4
          (words "A sequence has [`a_1 = " ^ a_count ^ words "`], [`a_2 = " ^ a_count ^ words "`] and [`a_{n+2} = "
         ^ "\\(\\|[1-9][0-9]*\\)" ^ words "a_{n+1} + " ^ a_count ^ words "a_n" ^ for_every
         ^ words "Find [`\\displaystyle\\lim_{n \\to \\infty} \\frac{a_{n+1}}{a_n}`].")
          p
      with
      | [ a1; a2; c1; c0 ] ->
          let a1 = int a1 and a2 = int a2 and c1 = attached c1 and c0 = int c0 in
          note "ratio" [ a1; a2; c1; c0 ];
          (* the first twenty terms, in whole numbers *)
          let rec terms n x y = if n = 0 then [] else x :: terms (n - 1) y (plus (times c1 y) (times c0 x)) in
          if List.exists (fun term -> term <= 0) (terms 20 a1 a2) then failwith "a term that is not positive";
          (* the pair (a_n, a_{n+1}), divided through by the newer term *)
          let step (x, y) =
            let z = (float c1 *. y) +. (float c0 *. x) in
            positive "a term" z;
            (y /. z, 1.0)
          in
          let limit = limit_of_run ~step ~see:(fun (x, y) -> y /. x) (float a1, float a2) in
          { limit; exact = None; fixed = Some (fun x -> float c1 +. (float c0 /. x)); starts = [ float a2 /. float a1 ];
            slips = [ ("coefficient_taken", Exact (whole c1)) ] }
      | _ -> failwith "four fields were expected")
  | k -> failwith ("unknown kind " ^ k)

(* ---- The engine's values ---- *)

(* How a value is written: a number, the square root of a whole number that
   is not a square, or a formula that is a bare number. *)
type written = Number of fraction | Square_root of int | Bare_formula of fraction

let fraction_of (n : Rhema_number.t) = fraction n.Rhema_number.numerator n.Rhema_number.denominator

let rec reading = function
  | Rhema_engine.Num n -> (false, Number (fraction_of n))
  | Rhema_engine.Formula (Rhema_formula.Constant c) -> (false, Bare_formula (fraction_of c))
  | Rhema_engine.Formula (Rhema_formula.Sqrt (Rhema_formula.Constant c)) when c.Rhema_number.denominator = 1 ->
      (false, Square_root c.Rhema_number.numerator)
  | Rhema_engine.Plain value -> (
      match reading value with
      | false, written -> (true, written)
      | true, _ -> failwith "a plain value inside a plain value")
  | other -> failwith ("a value of an unexpected type: " ^ Rhema_engine.describe_value other)

let is_square k =
  let root = int_of_float (Float.round (sqrt (float k))) in
  root * root = k

let worth = function Number f | Bare_formula f -> to_float f | Square_root k -> sqrt (float k)

let describe (plain, written) =
  (if plain then "plain " else "")
  ^ match written with Number f -> show f | Bare_formula f -> "the formula " ^ show f | Square_root k -> Printf.sprintf "sqrt(%d)" k

(* Whether a mistake is given as what it comes to. The root of a number is
   written as that root, or, where the number is a square, as the whole
   number it is. *)
let agrees slip written =
  match (slip, written) with
  | Exact f, Number g -> f = g
  | About x, Number g -> near (to_float g) x
  | Root_of k, Square_root j -> j = k && not (is_square k)
  | Root_of k, Bare_formula g -> g.bottom = 1 && g.top > 0 && g.top * g.top = k
  | _ -> false

let describe_slip = function
  | Exact f -> show f
  | About x -> Printf.sprintf "%.12g" x
  | Root_of k -> Printf.sprintf "the square root of %d" k

(* How many questions are made at each budget. *)
let questions_at _cost = 30000

let seed_offset = 0

let () =
  let base = load_file "sequence_limits.rhm" in
  (* each kind with its price, whether its answer is `plain`, and its
     mistakes *)
  let kinds =
    [ ("linear", 1, false, [ "one_plus_ratio" ]); ("powers", 1, false, [ "smaller_base" ]);
      ("nested_root", 2, true, [ "inner_term_dropped" ]); ("square_root_rule", 2, true, []);
      ("reciprocal", 2, true, [ "negative_root" ]); ("weighted_mean", 3, true, [ "plain_average" ]);
      ("ratio", 3, true, [ "coefficient_taken" ]); ("shifted_powers", 3, true, [ "smaller_base" ]) ]
  in
  let price k = List.find_map (fun (name, cost, _, _) -> if name = k then Some cost else None) kinds in
  (* how each mistake is described *)
  let described =
    [ ("one_plus_ratio", "solves L = r L + b as b / (1 + r), where b / (1 - r) belongs");
      ("smaller_base", "takes the powers of the smaller base to decide the quotient, where those of the larger do");
      ("inner_term_dropped", "leaves the term before out of the square root and gives the root of the number alone");
      ("negative_root", "gives the other root of the equation for the limit, which the sequence does not go to");
      ("plain_average", "takes the mean of the first two terms, where the second counts for more");
      ("coefficient_taken", "takes the coefficient of the term before for the limit of the ratio") ]
  in
  let seen = Hashtbl.create 16 and made = Hashtbl.create 8 in
  (* a budget below the lowest or above the highest is refused *)
  List.iter
    (fun cost ->
      match Rhema_check.with_initial base "cost" cost with
      | Error _ -> ()
      | Ok spec -> (
          Random.init 1;
          match Rhema_engine.generate spec with
          | exception Rhema_engine.Generation_error _ -> ()
          | q -> fail (Printf.sprintf "budget %d gave a question: %s" cost q.Rhema_engine.prompt)))
    [ -1; 0; 4; 5; 6; 9 ];
  (* left alone, the budget is 2 *)
  for seed = 0 to 199 do
    Random.init (seed + seed_offset);
    match Rhema_engine.generate base with
    | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "no budget set, seed %d: %s" seed m)
    | q -> if price (kind q) <> Some 2 then fail ("with no budget set, a question that does not cost 2: " ^ kind q)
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
          match List.find_opt (fun (name, _, _, _) -> name = k) kinds with
          | None -> fail (Printf.sprintf "a kind the header does not list: %s" k)
          | Some (_, its_price, plain_answer, its_mistakes) -> (
              if its_price <> cost then fail (Printf.sprintf "%s at cost %d" k cost);
              if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
              if q.Rhema_engine.context <> "Numeric" then fail (Printf.sprintf "%s in context %s" k q.Rhema_engine.context);
              if q.Rhema_engine.answers <> [ q.Rhema_engine.answer ] then
                fail (Printf.sprintf "%s: one answer was expected for %S" k p);
              match reading q.Rhema_engine.answer with
              | exception e -> fail (Printf.sprintf "%s: %s for %S" k (Printexc.to_string e) p)
              | _, (Square_root _ | Bare_formula _) -> fail (Printf.sprintf "%s: the answer is not a number, for %S" k p)
              | plain, Number got -> (
                  if plain <> plain_answer then
                    fail (Printf.sprintf "%s: the answer is %s, for %S" k (if plain then "plain" else "not plain") p);
                  (* a plain number is compared loosely from 1000 on *)
                  if plain && abs got.top >= 1000 then
                    fail (Printf.sprintf "%s: the plain answer %s has a numerator of 1000 or more, for %S" k (show got) p);
                  let right = to_float got in
                  match expected q with
                  | exception e -> fail (Printf.sprintf "%s: %s for %S" k (Printexc.to_string e) p)
                  | found ->
                      if not (near found.limit right) then
                        fail (Printf.sprintf "%s: answer %s, the sequence goes to %.12g, for %S" k (show got) found.limit p);
                      (match found.exact with
                      | Some limit when limit <> got ->
                          fail (Printf.sprintf "%s: answer %s, extrapolated %s, for %S" k (show got) (show limit) p)
                      | _ -> ());
                      (* the limit stays where it is, and the sequence does
                         not start there *)
                      (match found.fixed with
                      | Some step when not (near (step right) right) ->
                          fail (Printf.sprintf "%s: the answer %s is not a fixed point, for %S" k (show got) p)
                      | _ -> ());
                      if List.exists (fun start -> near start right) found.starts then
                        fail (Printf.sprintf "%s: the sequence starts at its limit, for %S" k p);
                      if List.map fst found.slips <> its_mistakes then fail (k ^ ": the mistakes found again are not those of its form");
                      let listed = q.Rhema_engine.mistakes in
                      let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) listed in
                      if names <> its_mistakes then
                        fail
                          (Printf.sprintf "%s: the mistakes listed are [%s], not [%s], for %S" k (String.concat ", " names)
                             (String.concat ", " its_mistakes) p);
                      List.iter
                        (fun (m : Rhema_engine.mistaken) ->
                          Hashtbl.replace made (m.mistake, k) ();
                          (* each mistake is described in its own words *)
                          (match List.assoc_opt m.mistake described with
                          | Some text ->
                              if m.description <> text then fail (Printf.sprintf "%s is described as %S" m.mistake m.description)
                          | None -> fail ("an unknown mistake is listed: " ^ m.mistake));
                          match (m.mistaken_answers, List.assoc_opt m.mistake found.slips) with
                          | Some [ value ], Some slip -> (
                              match reading value with
                              | exception e -> fail (Printf.sprintf "%s: %s: %s for %S" k m.mistake (Printexc.to_string e) p)
                              | (plain, written) as wrong ->
                                  if plain <> plain_answer then
                                    fail
                                      (Printf.sprintf "%s: %s is %s, for %S" k m.mistake (if plain then "plain" else "not plain") p);
                                  if not (agrees slip written) then
                                    fail
                                      (Printf.sprintf "%s: %s gives %s, recomputed %s, for %S" k m.mistake (describe wrong)
                                         (describe_slip slip) p);
                                  (* a question in which the mistake comes to
                                     the right answer, or near enough for a
                                     marker with a tolerance of one part in a
                                     thousand to take it for right, is not to
                                     be asked *)
                                  if not (told_apart ~margin:(margin_of k) ~is_whole:(got.bottom = 1) right (worth written)) then
                                    fail
                                      (Printf.sprintf "%s: %s gives %s, too near the answer %s, for %S" k m.mistake
                                         (describe wrong) (show got) p))
                          | Some _, Some _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p)
                          | None, Some _ -> fail (Printf.sprintf "%s: %s gives no answer, for %S" k m.mistake p)
                          | _, None -> ())
                        listed)))
    done
  done;
  List.iter (fun (k, _, _, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) kinds;
  List.iter
    (fun (k, _, _, mistakes) ->
      List.iter
        (fun mistake -> if not (Hashtbl.mem made (mistake, k)) then fail (Printf.sprintf "%s never listed on %s" mistake k))
        mistakes)
    kinds;
  (* every choice the grammar offers came up, and nothing else, in each view *)
  let print numbers = "(" ^ String.concat ", " (List.map string_of_int numbers) ^ ")" in
  let project view numbers = List.map (fun i -> List.nth numbers i) view in
  List.iter
    (fun (label, choices, views) ->
      let wanted = List.map (fun view -> (view, Hashtbl.create 64)) views in
      choices (fun numbers -> List.iter (fun (view, table) -> Hashtbl.replace table (project view numbers) ()) wanted);
      let found = Hashtbl.find_all asked label in
      List.iter
        (fun (view, table) ->
          let met = Hashtbl.create 64 in
          List.iter
            (fun numbers ->
              let part = project view numbers in
              if not (Hashtbl.mem met part) then begin
                Hashtbl.replace met part ();
                if not (Hashtbl.mem table part) then fail (Printf.sprintf "%s: asked with %s at %s" label (print part) (print view))
              end)
            found;
          Hashtbl.iter
            (fun part () ->
              if not (Hashtbl.mem met part) then fail (Printf.sprintf "%s: never asked with %s at %s" label (print part) (print view)))
            table)
        wanted)
    offered;
  Hashtbl.iter
    (fun label _ ->
      if not (List.exists (fun (l, _, _) -> l = label) offered) then fail ("nothing is known of what is offered for " ^ label))
    asked;
  if !failures = 0 then print_endline "Rhema sequence_limits tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d sequence_limits test(s) failed." !failures);
    exit 1
  end
