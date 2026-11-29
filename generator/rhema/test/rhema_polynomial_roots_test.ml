(* Independent checks for polynomial_roots.rhm. Every question is matched
   against the whole sentence of its form, the polynomial is read back from
   it by a strict reader of this file's own (what is read must print back to
   exactly the text shown), and every answer is found again from the
   definitions, never by the closed formula the grammar uses:

   remainder          the long division by x - a is done term by term, with
                      this file's own exact polynomial arithmetic; what is
                      left must be a constant and the dividend must be the
                      divisor times the quotient plus it. That constant is
                      the answer.
   quotient           the same division; the quotient is the answer, and the
                      engine's own answer, put back, must leave a constant.
   quadratic_sum, quadratic_product, cubic_sum, cubic_pairs, cubic_product,
   sum_of_squares, sum_of_reciprocals
                      Vieta's formulas are not used. The roots are found
                      numerically in the complex numbers: the repeated roots
                      are first split off exactly (the greatest common
                      divisor of the polynomial and its derivative, by
                      Euclid's algorithm on exact fractions), and the roots
                      of each part, which are then simple, are found by the
                      Durand-Kerner iteration on floats with this file's own
                      complex arithmetic. Each must be a root of the printed
                      polynomial to a tight tolerance, and the polynomial
                      must be its leading coefficient times the product of
                      the x - z at several points. The sum, the sum of the
                      products in pairs, the product, the sum of the squares
                      and the sum of the reciprocals are formed from the
                      roots themselves; each must be real to within rounding
                      and is taken to the one fraction with a denominator up
                      to 100 that it is, which must be the engine's.
   third_root         the two numbers given must be roots (exact
                      evaluation); they are divided out by the long division
                      above, and the k x + m that is left is solved. The
                      root must be whole and neither of the two given.
   factor_coefficient the polynomial is read with k x left out; every whole
                      k from -200 to 200 is tried, and exactly one makes it
                      vanish at a (it is linear in k with the slope a, which
                      is not 0, so no other number does either).
   from_roots         the factors x - r are multiplied out with this file's
                      own multiplication and scaled; and the engine's own
                      answer must have degree 3, the leading coefficient
                      given, and vanish at the three roots, which are
                      different: there is one such polynomial.

   The mistakes are found again from what each says the student does.
   sign_of_root: the value at -a for the remainder, the quotient of the
   division by x + a, and the one k in -200 to 200 that makes the polynomial
   vanish at -a. coefficient_sign_kept: the ratio of the coefficient to the
   leading one with its own sign; it must differ from the answer for a sum
   and for the product of three roots, and must BE the answer for the
   product of two and the sum of the products in pairs, where it is then no
   mistake and is not listed. square_of_sum: the square of the sum of the
   roots found, for the sum of the squares only. factor_sign: the factors
   x + r multiplied out and scaled. A question must list exactly the
   mistakes of its form, in the order they are declared, each described in
   the words of the header, with these values, each different from the
   right answer. WeBWorK compares with a relative tolerance of one part in a
   thousand: a mistaken fraction must be more than 1% away; where the right
   answer is a whole number, which the engine writes so that no other whole
   number passes, the mistaken one must be another number and, below 1000,
   more than 0.2% away; a mistaken polynomial must be more than 1% away at
   thirteen at least of fifteen points of [-2, 2] (two different polynomials
   of these degrees cross at two points at most that matter here). No answer
   is made with plain(), a vector, a matrix or a multiple of a constant, so
   the other rules have nothing to bite on.

   Every kind must come up at its price and at no other, the budget must be
   spent, a budget outside 1 to 3 must give no question, a budget left alone
   is 2, the prompt is the text of the question, there is one blank and it
   holds answer_value, and the answer is what its form asks for: a whole
   number (remainder, third_root, factor_coefficient), a number, a quadratic
   in x with whole coefficients (quotient) or a cubic in x (from_roots).
   The numbers each form is asked with are pinned: every choice the grammar
   offers must come up, and nothing else, in full where the questions made
   can cover it and by pairs or triples where they cannot. What the header
   promises is checked: the polynomials are cubics or quadratics with whole
   coefficients, multiplied out; a sum or product of the roots of a cubic is
   never 0; the three roots of third_root are different and whole, the
   smaller given first; the terms of even degree of factor_coefficient do
   not vanish at a; the roots of from_roots are different, in rising order,
   and not the same set as their opposites. The weights are not pinned. *)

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

(* ---- Fractions ------------------------------------------------------------ *)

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
let zero = whole 0
let one = whole 1
let ( +: ) a b = fraction (plus (times a.top b.bottom) (times b.top a.bottom)) (times a.bottom b.bottom)
let ( *: ) a b = fraction (times a.top b.top) (times a.bottom b.bottom)
let ( -: ) a b = a +: { b with top = -b.top }
let ( /: ) a b = if b.top = 0 then failwith "division by zero" else a *: fraction b.bottom b.top
let absolute a = { a with top = abs a.top }
let less a b = (a -: b).top < 0
let to_float a = float a.top /. float a.bottom
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom
let of_number (n : Rhema_number.t) = fraction n.Rhema_number.numerator n.Rhema_number.denominator

(* ---- Polynomials with exact coefficients ------------------------------------ *)

(* The coefficients from the constant term up, the last of them not 0; the
   empty list is the polynomial 0. *)
type polynomial = fraction list

let trim (p : polynomial) : polynomial =
  let rec drop = function c :: rest when c = zero -> drop rest | kept -> kept in
  List.rev (drop (List.rev p))

let degree (p : polynomial) = List.length p - 1
let coefficient (p : polynomial) d = match List.nth_opt p d with Some c -> c | None -> zero
let leading (p : polynomial) = if p = [] then zero else coefficient p (degree p)

let add (p : polynomial) (q : polynomial) : polynomial =
  let rec go p q =
    match (p, q) with [], rest | rest, [] -> rest | a :: p, b :: q -> (a +: b) :: go p q
  in
  trim (go p q)

let scale c (p : polynomial) : polynomial = trim (List.map (fun a -> c *: a) p)
let subtract p q = add p (scale (whole (-1)) q)

(* p times x^n *)
let shift n (p : polynomial) : polynomial = if p = [] then [] else List.init n (fun _ -> zero) @ p
let multiply (p : polynomial) (q : polynomial) = List.fold_left add [] (List.mapi (fun i a -> shift i (scale a q)) p)

(* the value at x, by Horner's rule *)
let value (p : polynomial) x = List.fold_right (fun c total -> c +: (total *: x)) p zero
let derivative (p : polynomial) : polynomial =
  match p with [] -> [] | _ :: rest -> trim (List.mapi (fun i c -> whole (i + 1) *: c) rest)

(* x - a *)
let x_minus a : polynomial = [ whole (-a); one ]

(* Long division, term by term: the leading term of what is left over the
   leading term of the divisor goes to the quotient, and that term times the
   divisor is taken away, until what is left has a lower degree. *)
let divide (p : polynomial) (d : polynomial) =
  if d = [] then failwith "a division by the polynomial 0";
  let rec go quotient rest =
    if degree rest < degree d then (quotient, rest)
    else
      let term = shift (degree rest - degree d) [ leading rest /: leading d ] in
      go (add quotient term) (subtract rest (multiply term d))
  in
  go [] p

(* The division by x - a: the quotient and the constant left, with the
   dividend checked to be the divisor times the quotient plus that
   constant. *)
let division p a =
  let quotient, rest = divide p (x_minus a) in
  if degree rest > 0 then failwith "the remainder is not a constant";
  if add (multiply (x_minus a) quotient) rest <> p then failwith "the division does not multiply back";
  (quotient, coefficient rest 0)

(* The greatest common divisor, by Euclid's algorithm, with leading
   coefficient 1. *)
let rec common p q = if q = [] then scale (one /: leading p) p else common q (snd (divide p q))

(* The whole coefficients of a polynomial of the degree given, from the
   leading one down. *)
let coefficients_of p n =
  if degree p <> n then failwith (Printf.sprintf "a polynomial of degree %d, where %d was expected" (degree p) n);
  List.map
    (fun d ->
      let c = coefficient p d in
      if c.bottom <> 1 then failwith "a coefficient that is not whole";
      c.top)
    (List.rev (range 0 n))

(* A polynomial as the grammar writes it: 3x^{3} - x^{2} + 4x - 9. *)
let written (p : polynomial) =
  let term size d =
    (if size = 1 && d > 0 then "" else string_of_int size)
    ^ if d = 0 then "" else if d = 1 then "x" else Printf.sprintf "x^{%d}" d
  in
  let terms = List.filter (fun (_, c) -> c <> zero) (List.rev (List.mapi (fun d c -> (d, c)) p)) in
  List.iter (fun (_, c) -> if c.bottom <> 1 then failwith "a coefficient that is not whole") terms;
  match terms with
  | [] -> "0"
  | (d, c) :: rest ->
      (if c.top < 0 then "-" else "")
      ^ term (abs c.top) d
      ^ String.concat "" (List.map (fun (d, c) -> (if c.top < 0 then " - " else " + ") ^ term (abs c.top) d) rest)

(* The strict reader: terms joined by " + " and " - ", each a number, a
   number before x, or a number before x^{n}; and what is read must print
   back to the very text, which refuses a coefficient 1 or 0 written out,
   terms out of order, a term twice, a missing space. *)
let read_polynomial text : polynomial =
  let term sign t =
    let is pattern = Str.string_match (Str.regexp pattern) t 0 && Str.match_end () = String.length t in
    let size group = match Str.matched_group group t with s -> int_of_string s | exception Not_found -> 1 in
    if is "\\([1-9][0-9]*\\)?x\\^{\\([1-9][0-9]*\\)}" then
      shift (int_of_string (Str.matched_group 2 t)) [ whole (sign * size 1) ]
    else if is "\\([1-9][0-9]*\\)?x" then shift 1 [ whole (sign * size 1) ]
    else if is "[1-9][0-9]*" then [ whole (sign * int_of_string t) ]
    else failwith ("not a term of a polynomial: " ^ t)
  in
  let rec go sign total = function
    | [] -> total
    | Str.Delim d :: rest -> go (if d = " - " then -1 else 1) total rest
    | Str.Text t :: rest -> go 1 (add total (term sign t)) rest
  in
  let p = go 1 [] (Str.full_split (Str.regexp " [+-] ") text) in
  if written p <> text then failwith (Printf.sprintf "%S is not a polynomial as it is written (it reads as %S)" text (written p));
  p

(* ---- Complex numbers and roots ---------------------------------------------- *)

type complex = { re : float; im : float }

let real x = { re = x; im = 0. }
let ( +| ) a b = { re = a.re +. b.re; im = a.im +. b.im }
let ( -| ) a b = { re = a.re -. b.re; im = a.im -. b.im }
let ( *| ) a b = { re = (a.re *. b.re) -. (a.im *. b.im); im = (a.re *. b.im) +. (a.im *. b.re) }

let ( /| ) a b =
  let d = (b.re *. b.re) +. (b.im *. b.im) in
  { re = ((a.re *. b.re) +. (a.im *. b.im)) /. d; im = ((a.im *. b.re) -. (a.re *. b.im)) /. d }

let size a = Float.hypot a.re a.im
let total = List.fold_left ( +| ) (real 0.)
let product = List.fold_left ( *| ) (real 1.)

(* the value of an exact polynomial at a complex number *)
let at (p : polynomial) z = List.fold_right (fun c sum -> real (to_float c) +| (sum *| z)) p (real 0.)

(* the sum of the sizes of the terms at z: what a residual is measured by *)
let weight (p : polynomial) z = List.fold_right (fun c sum -> Float.abs (to_float c) +. (sum *. size z)) p 0.

(* The roots of a polynomial without repeated roots, by the Durand-Kerner
   iteration: every approximation is moved by the value there over the
   leading coefficient times its differences from the others. It starts on
   a circle that holds every root (1 + the largest coefficient over the
   leading one), turned so that no start is real. *)
let simple_roots (p : polynomial) =
  let n = degree p in
  let top = real (to_float (leading p)) in
  let reach = 1. +. List.fold_left (fun m c -> Float.max m (Float.abs (to_float (c /: leading p)))) 0. p in
  let z =
    Array.init n (fun k ->
        let angle = 0.4 +. (8. *. atan 1. *. float k /. float n) in
        { re = reach *. cos angle; im = reach *. sin angle })
  in
  let round () =
    let moved = ref 0. in
    for i = 0 to n - 1 do
      let others = ref top in
      for j = 0 to n - 1 do
        if j <> i then others := !others *| (z.(i) -| z.(j))
      done;
      let step = at p z.(i) /| !others in
      z.(i) <- z.(i) -| step;
      moved := Float.max !moved (size step /. Float.max 1. (size z.(i)))
    done;
    !moved
  in
  let rec improve rounds =
    if rounds = 0 then failwith "the roots were not found"
    else if round () > 1e-12 then improve (rounds - 1)
  in
  improve 500;
  ignore (round ());
  ignore (round ());
  Array.to_list z

(* The roots of a polynomial, each as often as it is one. The greatest
   common divisor g of p and its derivative holds every root once less
   often than p does, so p / g has the roots of p once each: its roots are
   found, and those of g after them. *)
let rec roots (p : polynomial) =
  if degree p <= 0 then []
  else
    let g = common p (derivative p) in
    let once, rest = divide p g in
    if rest <> [] then failwith "the common divisor does not divide";
    simple_roots once @ roots g

(* The roots, checked: as many as the degree, each a root of p to a tight
   tolerance, and p the leading coefficient times the product of the x - z
   at five points. *)
let roots_of (p : polynomial) =
  let found = roots p in
  if List.length found <> degree p then failwith "not as many roots as the degree";
  List.iter
    (fun z -> if not (size (at p z) <= 1e-11 *. weight p z) then failwith "a root found is not a root")
    found;
  List.iter
    (fun t ->
      let built = real (to_float (leading p)) *| product (List.map (fun z -> t -| z) found) in
      if not (size (at p t -| built) <= 1e-10 *. weight p t) then failwith "the polynomial is not the product of its factors x - z")
    [ real 0.37; real (-1.91); { re = 2.3; im = 0.7 }; { re = -0.6; im = -3.1 }; real 5.2 ];
  found

(* A number worked out from the roots, as the fraction it is: real to
   within rounding, and within rounding of one fraction with a denominator
   up to 100 (two such fractions are 1/10000 apart at least). *)
let exact z =
  let allowed x = 1e-9 *. Float.max 1. (Float.abs x) in
  if not (Float.abs z.im <= allowed z.re) then failwith (Printf.sprintf "%.12g + %.3g i is not real" z.re z.im);
  let x = z.re in
  let rec search d =
    if d > 100 then failwith (Printf.sprintf "%.12g is not a fraction with a denominator up to 100" x)
    else
      let n = Float.round (x *. float d) in
      if Float.abs (x -. (n /. float d)) <= allowed x then fraction (int_of_float n) d else search (d + 1)
  in
  search 1

(* the sum of the products of the numbers two at a time *)
let rec pairs = function [] -> real 0. | z :: rest -> (z *| total rest) +| pairs rest

(* ---- Answers ---------------------------------------------------------------- *)

type answer = Number of fraction | Poly of polynomial

let show_answer = function Number x -> show x | Poly p -> written p

let read = function
  | Rhema_engine.Num n -> Number (of_number n)
  | Rhema_engine.Polynomial p ->
      if Rhema_polynomial.variable_name p <> "x" then failwith "a polynomial that is not in x";
      Poly (trim (List.map of_number (Rhema_polynomial.coefficients p)))
  | other -> failwith ("neither a number nor a polynomial: " ^ Rhema_engine.describe_value other)

(* Whether `wrong` is more than one part in `parts` of `right` away from it. *)
let beyond parts wrong right = less (absolute right) (whole parts *: absolute (wrong -: right))

(* Fifteen points of [-2, 2], the interval WeBWorK takes its own from. *)
let sample_points =
  List.map (fun n -> fraction n 100) [ -193; -164; -137; -112; -85; -58; -31; -12; 17; 44; 71; 96; 129; 158; 187 ]

let points_apart wrong right =
  List.length (List.filter (fun x -> beyond 100 (value wrong x) (value right x)) sample_points)

(* A marker with a tolerance of one part in a thousand must not take the
   mistaken answer for the right one. *)
let apart wrong right =
  match (wrong, right) with
  | Number w, Number r when r.bottom = 1 -> w <> r && ((not (less (absolute r) (whole 1000))) || beyond 500 w r)
  | Number w, Number r -> beyond 100 w r
  | Poly w, Poly r -> points_apart w r >= 13
  | _ -> true

(* What a form asks for. *)
type shape = Whole_number | Any_number | Quadratic | Cubic

let shape_of = function
  | "remainder" | "third_root" | "factor_coefficient" -> Whole_number
  | "quotient" -> Quadratic
  | "from_roots" -> Cubic
  | _ -> Any_number

let has_shape shape answer =
  let whole_coefficients p = List.for_all (fun c -> c.bottom = 1) p in
  match (shape, answer) with
  | Whole_number, Number x -> x.bottom = 1
  | Any_number, Number _ -> true
  | Quadratic, Poly p -> degree p = 2 && whole_coefficients p
  | Cubic, Poly p -> degree p = 3 && whole_coefficients p
  | _ -> false

(* ---- Reading a question ------------------------------------------------------- *)

let words = Str.quote
let a_polynomial = "\\([^`]*\\)"
let a_whole = "\\(0\\|-?[1-9][0-9]*\\)"
let a_natural = "\\([1-9][0-9]*\\)"

(* x - a or x + a *)
let a_divisor = "x \\([+-]\\) " ^ a_natural
let root_of sign amount = if sign = "-" then int_of_string amount else -int_of_string amount

let fields count pattern prompt =
  if Str.string_match (Str.regexp pattern) prompt 0 && Str.match_end () = String.length prompt then
    List.init count (fun n -> Str.matched_group (n + 1) prompt)
  else failwith "the wording is not the expected one"

(* ---- What each form was asked with ---------------------------------------------- *)

let asked : (string, int list) Hashtbl.t = Hashtbl.create 1024
let note label numbers = Hashtbl.add asked label numbers

let rec tuples choices emit =
  match choices with [] -> emit [] | first :: rest -> List.iter (fun v -> tuples rest (fun tail -> emit (v :: tail))) first

let not_zero values = List.filter (fun v -> v <> 0) values

(* Every choice the grammar offers, form by form: every tuple of numbers it
   may ask a form with, and the views of those tuples (lists of positions)
   that must come up in full. *)
let offered =
  let cubic = [ range 1 3; range (-6) 6; range (-6) 6; not_zero (range (-9) 9) ] in
  let cubics keep emit = tuples cubic (fun c -> if keep c then emit c) in
  let pairs_of n = List.concat_map (fun i -> List.map (fun j -> [ i; j ]) (range (i + 1) (n - 1))) (range 0 (n - 1)) in
  let singles n = List.map (fun i -> [ i ]) (range 0 (n - 1)) in
  let quadratic = tuples [ range 1 6; not_zero (range (-9) 9); not_zero (range (-9) 9) ] in
  [ (* c3, c2, c1, c0 and a, the value at a not the value at -a *)
    ( "remainder",
      (fun emit ->
        tuples (cubic @ [ not_zero (range (-3) 3) ]) (fun t ->
            match t with
            | [ c3; c2; c1; c0; a ] ->
                let f x = (((((c3 * x) + c2) * x) + c1) * x) + c0 in
                if f a <> f (-a) then emit t
            | _ -> ())),
      singles 5 @ pairs_of 5 @ [ [ 0; 2; 4 ] ] );
    ("quadratic_sum", quadratic, pairs_of 3);
    ("quadratic_product", quadratic, pairs_of 3);
    (* the quotient q2, q1, q0, the remainder and a *)
    ( "quotient",
      tuples [ range 1 3; range (-5) 5; not_zero (range (-6) 6); range (-9) 9; not_zero (range (-3) 3) ],
      singles 5 @ pairs_of 5 @ [ [ 0; 1; 4 ] ] );
    ("cubic_sum", cubics (fun c -> List.nth c 1 <> 0), pairs_of 4);
    ("cubic_pairs", cubics (fun c -> List.nth c 2 <> 0), pairs_of 4);
    ("cubic_product", cubics (fun _ -> true), pairs_of 4);
    (* the leading coefficient, the two roots given and the third *)
    ( "third_root",
      (fun emit ->
        tuples [ range 1 3; range (-5) 5; range (-5) 5; range (-5) 5 ] (fun t ->
            match t with [ _; r1; r2; r3 ] -> if r1 < r2 && r3 <> r1 && r3 <> r2 then emit t | _ -> ())),
      [ [ 0 ]; [ 1; 2; 3 ]; [ 0; 3 ]; [ 0; 1; 2 ] ] );
    ("sum_of_squares", cubics (fun c -> List.nth c 1 <> 0 && List.nth c 2 <> 0), pairs_of 4);
    ("sum_of_reciprocals", cubics (fun c -> List.nth c 2 <> 0), pairs_of 4);
    (* a and the other factor x^2 + u x + v: the terms of even degree of the
       product do not vanish at a *)
    ( "factor_coefficient",
      (fun emit ->
        tuples [ not_zero (range (-3) 3); range (-5) 5; not_zero (range (-6) 6) ] (fun t ->
            match t with
            | [ a; u; v ] ->
                let f = multiply (x_minus a) [ whole v; whole u; one ] in
                if (coefficient f 2 *: whole (a * a)) +: coefficient f 0 <> zero then emit t
            | _ -> ())),
      [ [ 0; 1; 2 ] ] );
    (* the leading coefficient and three roots in rising order that are not
       their own opposites *)
    ( "from_roots",
      (fun emit ->
        tuples [ range 1 3; range (-4) 4; range (-4) 4; range (-4) 4 ] (fun t ->
            match t with
            | [ _; r1; r2; r3 ] -> if r1 < r2 && r2 < r3 && [ r1; r2; r3 ] <> [ -r3; -r2; -r1 ] then emit t
            | _ -> ())),
      [ [ 0; 1; 2; 3 ] ] ) ]

(* ---- The answer of each form, found again ------------------------------------------ *)

(* What a mistake does to the answer of a form: it changes it, or it leaves
   it as it is and is then no mistake of the question. *)
type outcome = Changes | Leaves

(* The right answer of a question and the answer of each mistake its form
   is open to, all found again from the prompt. `got` is the engine's
   answer: it is put to the test of the definition where there is one. *)
let expected (q : Rhema_engine.question) got =
  let p = q.Rhema_engine.prompt in
  let cubic shown =
    let f = read_polynomial shown in
    (f, coefficients_of f 3)
  in
  match kind q with
  | "remainder" -> (
      match fields 3 (words "Find the remainder when [`" ^ a_polynomial ^ words "`] is divided by [`" ^ a_divisor ^ words "`].") p with
      | [ shown; sign; amount ] ->
          let f, numbers = cubic shown and a = root_of sign amount in
          note "remainder" (numbers @ [ a ]);
          let _, rest = division f a in
          (Number rest, [ ("sign_of_root", Number (value f (whole (-a))), Changes) ])
      | _ -> failwith "three fields were expected")
  | ("quadratic_sum" | "quadratic_product") as k -> (
      let sum = k = "quadratic_sum" in
      match
        fields 1
          (words ("Find the " ^ (if sum then "sum" else "product") ^ " of the two roots of [`")
          ^ a_polynomial ^ words " = 0`], counted in the complex numbers.")
          p
      with
      | [ shown ] ->
          let f = read_polynomial shown in
          note k (coefficients_of f 2);
          let found = roots_of f in
          if sum then
            (Number (exact (total found)), [ ("coefficient_sign_kept", Number (coefficient f 1 /: leading f), Changes) ])
          else (Number (exact (product found)), [ ("coefficient_sign_kept", Number (coefficient f 0 /: leading f), Leaves) ])
      | _ -> failwith "one field was expected")
  | "quotient" -> (
      match
        fields 3
          (words "Find the quotient when [`" ^ a_polynomial ^ words "`] is divided by [`" ^ a_divisor
         ^ words "`]. Give the quotient alone, without the remainder.")
          p
      with
      | [ shown; sign; amount ] ->
          let f = read_polynomial shown and a = root_of sign amount in
          let quotient, rest = division f a in
          note "quotient" (coefficients_of quotient 2 @ [ rest.top; a ]);
          if rest.bottom <> 1 then failwith "the remainder is not whole";
          (* the engine's quotient, put back, leaves a constant *)
          (match got with
          | Poly g -> if degree (subtract f (multiply (x_minus a) g)) > 0 then failwith "the answer does not leave a constant"
          | Number _ -> failwith "the answer is not a polynomial");
          let slip, _ = division f (-a) in
          (Poly quotient, [ ("sign_of_root", Poly slip, Changes) ])
      | _ -> failwith "three fields were expected")
  | ("cubic_sum" | "cubic_pairs" | "cubic_product" | "sum_of_squares" | "sum_of_reciprocals") as k -> (
      let asks =
        match k with
        | "cubic_sum" -> "their sum."
        | "cubic_pairs" -> "the sum of their products two at a time."
        | "cubic_product" -> "their product."
        | "sum_of_squares" -> "the sum of their squares."
        | _ -> "the sum of their reciprocals."
      in
      match
        fields 1
          (words "The equation [`" ^ a_polynomial ^ words (" = 0`] has three roots, counted in the complex numbers. Find " ^ asks))
          p
      with
      | [ shown ] -> (
          let f, numbers = cubic shown in
          note k numbers;
          let found = roots_of f in
          let kept d = Number (coefficient f d /: leading f) in
          match k with
          | "cubic_sum" | "cubic_pairs" | "cubic_product" ->
              let right, slip, outcome =
                match k with
                | "cubic_sum" -> (exact (total found), kept 2, Changes)
                | "cubic_pairs" -> (exact (pairs found), kept 1, Leaves)
                | _ -> (exact (product found), kept 0, Changes)
              in
              if right = zero then failwith "the answer is 0";
              (Number right, [ ("coefficient_sign_kept", slip, outcome) ])
          | "sum_of_squares" ->
              let sum = total found in
              (Number (exact (total (List.map (fun z -> z *| z) found))), [ ("square_of_sum", Number (exact (sum *| sum)), Changes) ])
          | _ ->
              List.iter (fun z -> if size z < 1e-6 then failwith "a root is 0") found;
              (Number (exact (total (List.map (fun z -> real 1. /| z) found))), []))
      | _ -> failwith "one field was expected")
  | "third_root" -> (
      match
        fields 3
          (words "The equation [`" ^ a_polynomial ^ words " = 0`] has the roots [`" ^ a_whole ^ words "`] and [`" ^ a_whole
         ^ words "`]. Find its third root.")
          p
      with
      | [ shown; r1; r2 ] ->
          let f, numbers = cubic shown and r1 = int_of_string r1 and r2 = int_of_string r2 in
          if value f (whole r1) <> zero || value f (whole r2) <> zero then failwith "a number given is not a root";
          let once, rest1 = divide f (x_minus r1) in
          let twice, rest2 = divide once (x_minus r2) in
          if rest1 <> [] || rest2 <> [] || degree twice <> 1 then failwith "the two roots do not divide out";
          (* what is left is k x + m *)
          let third = zero -: (coefficient twice 0 /: coefficient twice 1) in
          if third.bottom <> 1 then failwith "the third root is not whole";
          note "third_root" [ List.hd numbers; r1; r2; third.top ];
          (Number third, [])
      | _ -> failwith "three fields were expected")
  | "factor_coefficient" -> (
      match
        fields 3 (words "For which value of [`k`] is [`" ^ a_divisor ^ words "`] a factor of [`" ^ a_polynomial ^ words "`]?") p
      with
      | [ sign; amount; shown ] -> (
          let a = root_of sign amount in
          (* the polynomial without its term k x, which stands between the
             terms of degree 2 and 0 *)
          let hidden = " + kx" in
          let cut = try Str.search_forward (Str.regexp_string hidden) shown 0 with Not_found -> failwith "no term kx" in
          let high = String.sub shown 0 cut
          and low = String.sub shown (cut + String.length hidden) (String.length shown - cut - String.length hidden) in
          let f = read_polynomial (high ^ low) in
          if coefficient f 1 <> zero || coefficient f 0 = zero then failwith "kx does not stand where the term in x does";
          if written (trim (zero :: zero :: List.tl (List.tl f))) <> high then failwith "kx is not after the terms of degree 2 and above";
          if coefficients_of f 3 = [] || leading f <> one then failwith "the leading coefficient is not 1";
          let with_k k = add f [ zero; whole k ] in
          let vanishing x = List.filter (fun k -> value (with_k k) (whole x) = zero) (range (-200) 200) in
          match (vanishing a, vanishing (-a)) with
          | [ k ], [ slip ] ->
              (* the other factor, x^2 + u x + v *)
              let other, _ = division (with_k k) a in
              (match coefficients_of other 2 with [ _; u; v ] -> note "factor_coefficient" [ a; u; v ] | _ -> ());
              (match got with
              | Number g when g.bottom = 1 -> if value (with_k g.top) (whole a) <> zero then failwith "x - a is not a factor with the answer"
              | _ -> failwith "the answer is not a whole number");
              (Number (whole k), [ ("sign_of_root", Number (whole slip), Changes) ])
          | _ -> failwith "not one k from -200 to 200 for a, and one for -a")
      | _ -> failwith "three fields were expected")
  | "from_roots" -> (
      match
        fields 5
          (words "Find the polynomial of degree [`" ^ a_natural ^ words "`] with leading coefficient [`" ^ a_natural
         ^ words "`] and the roots [`" ^ a_whole ^ words "`], [`" ^ a_whole ^ words "`] and [`" ^ a_whole
         ^ words "`]. Give it multiplied out.")
          p
      with
      | [ n; lead; r1; r2; r3 ] ->
          let lead = int_of_string lead and given = List.map int_of_string [ r1; r2; r3 ] in
          if n <> "3" then failwith "the degree asked is not 3";
          note "from_roots" (lead :: given);
          if List.length (List.sort_uniq compare given) <> 3 then failwith "the roots are not different";
          (match got with
          | Poly g ->
              if degree g <> 3 || leading g <> whole lead then failwith "the answer has not the degree and leading coefficient asked";
              List.iter (fun r -> if value g (whole r) <> zero then failwith "the answer does not vanish at a root given") given
          | Number _ -> failwith "the answer is not a polynomial");
          let built sign = scale (whole lead) (List.fold_left (fun f r -> multiply f (x_minus (sign * r))) [ one ] given) in
          (Poly (built 1), [ ("factor_sign", Poly (built (-1)), Changes) ])
      | _ -> failwith "five fields were expected")
  | k -> failwith ("unknown kind " ^ k)

let questions_at _cost = 30000

(* The mistakes the grammar declares, in its order, each described word for
   word. *)
let described =
  [ ("sign_of_root", "puts -a into the polynomial for the division by x - a, or divides by x + a");
    ( "coefficient_sign_kept",
      "gives the coefficient its own sign, where the sum of the roots, and the product of an odd number of them, has the opposite sign" );
    ("square_of_sum", "takes the square of the sum of the roots for the sum of their squares");
    ("factor_sign", "writes the factor x + r for the root r, where x - r belongs") ]

(* This file's own working, tried on what is known. *)
let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused f = match f () with _ -> false | exception Failure _ -> true in
  let ints = List.map whole in
  expect "a cubic is read" (read_polynomial "3x^{3} - x^{2} + 4x - 9" = ints [ -9; 4; -1; 3 ]);
  expect "a cubic with gaps is read" (read_polynomial "x^{3} - 12" = ints [ -12; 0; 0; 1 ]);
  List.iter
    (fun text -> expect ("this should be refused: " ^ text) (refused (fun () -> read_polynomial text)))
    [ "1x^{3} + 2"; "x^{3} + 0x + 2"; "x + x^{3}"; "x^{3} +2"; "x^{3} + x^{3}"; "x^{3} + 2 "; "x^{3} - -2"; "x^{1} + 2"; "x^{3} + 02"; "" ];
  expect "a division" (division (ints [ -11; 14; -6; 1 ]) 2 = (ints [ 6; -4; 1 ], whole 1));
  expect "a product" (multiply (x_minus 1) (x_minus (-2)) = ints [ -2; 1; 1 ]);
  expect "a common divisor" (common (ints [ 2; -3; 0; 1 ]) (derivative (ints [ 2; -3; 0; 1 ])) = ints [ -1; 1 ]);
  let sorted p = List.sort compare (List.map (fun z -> (Float.round (z.re *. 1e9) /. 1e9) +. 0., (Float.round (z.im *. 1e9) /. 1e9) +. 0.) (roots_of p)) in
  expect "the roots of (x - 1)^2 (x + 2)" (sorted (ints [ 2; -3; 0; 1 ]) = [ (-2., 0.); (1., 0.); (1., 0.) ]);
  expect "the roots of (x + 1)^3" (sorted (ints [ 1; 3; 3; 1 ]) = [ (-1., 0.); (-1., 0.); (-1., 0.) ]);
  expect "the roots of x^2 + 1" (sorted (ints [ 1; 0; 1 ]) = [ (0., -1.); (0., 1.) ]);
  expect "the roots of 2x^2 - 3x - 2" (sorted (ints [ -2; -3; 2 ]) = [ (-0.5, 0.); (2., 0.) ]);
  expect "a fraction is recognised" (exact (real (-0.4444444444444444)) = fraction (-4) 9);
  expect "a number that is not real is refused" (refused (fun () -> exact { re = 1.; im = 1e-6 }));
  expect "a whole number is told from the next" (apart (Number (whole 162)) (Number (whole 161)));
  expect "1% away is not enough" (not (apart (Number (fraction 101 3)) (Number (fraction 100 3))));
  expect "a polynomial is not told from itself" (not (apart (Poly (ints [ 1; 2; 3 ])) (Poly (ints [ 1; 2; 3 ]))))

let () =
  trials ();
  let base = load_file "polynomial_roots.rhm" in
  if base.Rhema_check.mistakes <> described then fail "the mistakes declared are not the four of the header, in its order";
  let prices =
    [ ("remainder", 1); ("quadratic_sum", 1); ("quadratic_product", 1); ("quotient", 2); ("cubic_sum", 2); ("cubic_pairs", 2);
      ("cubic_product", 2); ("third_root", 2); ("sum_of_squares", 3); ("sum_of_reciprocals", 3); ("factor_coefficient", 3);
      ("from_roots", 3) ]
  in
  let seen = Hashtbl.create 16 and made = Hashtbl.create 8 in
  (* a budget below the lowest or above the highest is refused *)
  List.iter
    (fun cost ->
      match Rhema_check.with_initial base "cost" cost with
      | Error _ -> ()
      | Ok spec ->
          for seed = 0 to 9 do
            Random.init seed;
            match Rhema_engine.generate spec with
            | exception Rhema_engine.Generation_error _ -> ()
            | q -> fail (Printf.sprintf "budget %d gave a question: %s" cost q.Rhema_engine.prompt)
          done)
    [ -1; 0; 4; 5; 6; 9 ];
  (* the grammar as it is written, with the budget it sets itself, gives a
     question of price 2 *)
  for seed = 0 to 49 do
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
          if q.Rhema_engine.context <> "Numeric" then fail (Printf.sprintf "%s in context %s" k q.Rhema_engine.context);
          match q.Rhema_engine.answers with
          | [ only ] -> (
              match
                let got = read only in
                (got, expected q got)
              with
              | exception e -> fail (Printf.sprintf "%s: %s for %S" k (Printexc.to_string e) p)
              | got, (want, slips) ->
                  (match read q.Rhema_engine.answer with
                  | first when first = got -> ()
                  | _ | (exception Failure _) -> fail (Printf.sprintf "%s: the answer is not the answer of the blank, for %S" k p));
                  (match Rhema_engine.attribute q.Rhema_engine.tree "answer_value" with
                  | held when (try read held = got with Failure _ -> false) -> ()
                  | _ -> fail (Printf.sprintf "%s: the blank does not hold answer_value, for %S" k p));
                  if not (has_shape (shape_of k) got) then
                    fail (Printf.sprintf "%s: the answer %s is not what the form asks for, for %S" k (show_answer got) p);
                  if got <> want then
                    fail (Printf.sprintf "%s: answer %s, found again %s, for %S" k (show_answer got) (show_answer want) p);
                  (* a mistake that must change the answer and does not, or
                     one that must leave it and does not *)
                  List.iter
                    (fun (name, slip, outcome) ->
                      if (slip = want) <> (outcome = Leaves) then
                        fail
                          (Printf.sprintf "%s: %s gives %s where the right answer is %s, for %S" k name (show_answer slip)
                             (show_answer want) p))
                    slips;
                  let slips = List.filter_map (fun (name, slip, outcome) -> if outcome = Leaves then None else Some (name, slip)) slips in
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
                      (match List.assoc_opt m.mistake described with
                      | Some description ->
                          if m.description <> description then fail (Printf.sprintf "%s is described as %S" m.mistake m.description)
                      | None -> fail ("an unknown mistake is listed: " ^ m.mistake));
                      match (m.mistaken_answers, List.assoc_opt m.mistake slips) with
                      | Some [ held ], Some slip -> (
                          match read held with
                          | exception Failure message -> fail (Printf.sprintf "%s: %s gives %s, for %S" k m.mistake message p)
                          | wrong ->
                              if wrong <> slip then
                                fail
                                  (Printf.sprintf "%s: %s gives %s, found again %s, for %S" k m.mistake (show_answer wrong)
                                     (show_answer slip) p);
                              if wrong = got then fail (Printf.sprintf "%s: %s gives the right answer, for %S" k m.mistake p))
                      | _, None -> ()
                      | _, Some _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                    listed)
          | answers -> fail (Printf.sprintf "%s: %d blanks, one was expected, for %S" k (List.length answers) p))
    done
  done;
  List.iter (fun (k, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) prices;
  Hashtbl.iter (fun k () -> if not (List.mem_assoc k prices) then fail ("a kind the header does not list: " ^ k)) seen;
  (* each mistake is listed on its forms, and on no other *)
  let forms =
    [ ("sign_of_root", "remainder"); ("sign_of_root", "quotient"); ("sign_of_root", "factor_coefficient");
      ("coefficient_sign_kept", "quadratic_sum"); ("coefficient_sign_kept", "cubic_sum"); ("coefficient_sign_kept", "cubic_product");
      ("square_of_sum", "sum_of_squares"); ("factor_sign", "from_roots") ]
  in
  List.iter
    (fun (mistake, k) -> if not (Hashtbl.mem made (mistake, k)) then fail (Printf.sprintf "%s never listed on %s" mistake k))
    forms;
  Hashtbl.iter
    (fun (mistake, k) () -> if not (List.mem (mistake, k) forms) then fail (Printf.sprintf "%s is listed on %s" mistake k))
    made;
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
  if !failures = 0 then print_endline "Rhema polynomial_roots tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d polynomial_roots test(s) failed." !failures);
    exit 1
  end
