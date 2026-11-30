(* Independent checks for surds.rhm. Every question is matched against the
   whole sentence of its form, the numbers are read back from it, and the
   answer is found again by a search over whole numbers whose floating-point
   value must match that of the expression as it is printed, and then
   confirmed exactly by the test's own arithmetic on numbers u + v sqrt(c)
   with u and v fractions, in which two such numbers are multiplied term by
   term and the root times itself is c. The grammar's identities, a d + b e c
   and a e + b d, a^2 + b^2 c and 2 a b, n / (m c), m a and -m b, s - c and
   a - c - s, are never used:

   square_taken_out   every a from 1 up whose square divides the number N
                      under the root is tried, with b = N / a^2; the pair
                      with the least b is the answer. Its a sqrt(b) has the
                      floating-point value of sqrt(N), and its b has no
                      square factor.
   roots_added        the left side is worked out in floating point, and the
                      whole numbers k from -200 to 200 for which k sqrt(c)
                      has that value are kept: exactly one. The two numbers
                      under the roots are different, each is a square times
                      c, and k is not 0.
   product, square    the expression is worked out in floating point. For
                      each q from -100 to 100 the whole number p nearest to
                      what is left is tried, and the pairs for which
                      p + q sqrt(c) has that value are kept: exactly one.
                      The two brackets multiplied term by term in the test's
                      exact arithmetic give the same pair.
   one_term_          the left side is worked out in floating point, divided
   denominator        by sqrt(c), and the fraction with the least denominator
                      from 1 to 200 that has this value is taken. It is
                      confirmed exactly: q sqrt(c) times the denominator as
                      printed is the numerator. The fraction printed is in
                      lowest terms (no number from 2 up divides both the
                      numerator and the number below), and q is not 1.
   denominator_       the quotient is worked out in floating point and the
   cleared            one whole pair (p, q) with that value is found as for a
                      product. It is confirmed exactly: p + q sqrt(c) times
                      the denominator as printed is the numerator.
   nested_root        every pair of whole numbers 100 >= x > y >= 0 is tried,
                      and those for which sqrt(x) + sqrt(y), or
                      sqrt(x) - sqrt(y), has the floating-point value of the
                      nested root are kept: exactly one pair, as the text
                      promises. Its sum and its product are the two numbers
                      printed, neither x nor y has a square factor, and x y
                      is not a square.
   root_equation      every whole x from -300 to 300 is tried in the equation
                      as printed: what stands under the root is not negative,
                      the right side is not negative, and its square is what
                      stands under the root. Exactly one x fits. The squared
                      equation, of the second degree, has exactly two whole
                      solutions in that range, so it has no others: the one
                      that fits, and one at which the right side is negative.

   The mistakes are worked out from their descriptions. square_left_inside
   takes out the smallest square above 1 that divides the number under the
   root and leaves the rest: that is the right answer exactly when the number
   taken out by the right answer is a prime, and then the mistake is not
   listed, by the rules of the language; where it is listed, what it leaves
   under the root has a square factor. coefficients_only adds the two numbers
   in front of the roots as they are printed, with the sign between them.
   term_by_term gives the product of the whole parts and the product of the
   numbers in front of the roots. power_term_by_term adds the square of the
   whole term and the square of the root term, each worked out exactly, and
   has no root left. conjugate_sign_lost multiplies the numerator by the
   denominator as printed and divides by the whole number that the
   denominator times its conjugate comes to. extraneous_root is the solution
   of the squared equation that does not fit the equation. The engine must
   list exactly these mistakes on these forms, in the order they are
   declared, with these values and these descriptions, and none on the other
   forms.

   WeBWorK compares with a tolerance of one part in a thousand, so a mistaken
   answer must not pass for the right one: a mistaken point is more than 1%
   away in some coordinate; and where the right answer is a whole number,
   which the engine writes so that no other whole number passes, the mistaken
   one is another number and, below 1000, more than 0.2% away. No coordinate
   of a point that is asked for reaches 1000.

   For every question: the prompt is the text of the question, there is one
   blank and it holds answer_value, the context is "Numeric" (a point carries
   its own), and the answer is what its form asks for: a whole number, a
   fraction, or a point with whole coordinates. Each kind appears at its
   price and at no other, no other kind appears, the budget is spent, the
   grammar's own budget gives a question of price 2, and a budget outside 1
   to 3 gives no question. The number c under a root that is printed for the
   answer is 2, 3, 5, 6, 7 or 10 and has no square factor.

   What each form is asked with is pinned, from the ranges the grammar's
   comments and productions describe: every choice must come up, and nothing
   else. square_taken_out has a from 2 to 9 with each c (48 questions).
   roots_added has p from 1 to 4, q from -4 to 4 and not 0, and a and b from
   1 to 5 and different, all those for which neither the sum vanishes nor
   the mistake gives the right answer, and every a and b with every c.
   product has whole parts from -6 to 6 and numbers in front of the root
   from -4 to 4, none 0: each bracket with each c, every pair of whole parts
   and every pair of root parts. square has a from -7 to 7 and b from -4 to
   4, none 0, with each c (672 questions). one_term_denominator has a
   numerator from 1 to 20 and a number from 1 to 4 below that share no
   factor, with each c, but for those with q = 1 (318).
   denominator_cleared has a from 1 to 6, b from -3 to 3 and not 0, each c,
   and a numerator that is -3 to 3 times a^2 - b^2 c, not 0 (1296).
   nested_root has the 45 pairs x > y, x from 3 to 15 and y from 2 to 14,
   with no square factor in either, with either sign (90). root_equation has
   a solution r with s = r + c from 2 to 7, a from 1 to s - 1 and c from -5
   to 5 (231). The weights of the forms are not pinned. *)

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

(* A fraction with a positive denominator. It is not brought to lowest terms:
   two fractions are compared by multiplying across, so the test needs no
   common divisor of its own. *)
type fraction = { top : int; bottom : int }

let whole n = { top = n; bottom = 1 }

let fraction top bottom =
  if bottom = 0 then failwith "a division by zero"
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
let show a = if is_whole a then string_of_int (a.top / a.bottom) else Printf.sprintf "%d/%d" a.top a.bottom
let of_number (n : Rhema_number.t) = { top = n.Rhema_number.numerator; bottom = n.Rhema_number.denominator }
let to_float a = float_of_int a.top /. float_of_int a.bottom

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

let spot x y = Place (whole x, whole y)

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
  | "roots_added" | "root_equation" -> Whole_number
  | "one_term_denominator" -> Any_fraction
  | _ -> Whole_point

let has_shape shape answer =
  match (shape, answer) with
  | Whole_number, Number x -> x.bottom = 1
  | Any_fraction, Number x -> x.bottom >= 1
  | Whole_point, Place (x, y) -> x.bottom = 1 && y.bottom = 1
  | _ -> false

(* ---- Reading a question --------------------------------------------------- *)

(* The pattern of a prompt is the whole sentence, with a group wherever a
   number or a sign stands. *)
let words = Str.quote
let a_count = "\\([1-9][0-9]*\\)"
let a_nonzero = "\\(-?[1-9][0-9]*\\)"

(* The sign between two terms. *)
let a_sign = "\\( [-+] \\)"

(* The number in front of a root or of x: nothing stands there for 1. *)
let a_factor = "\\([0-9]*\\)"

(* A term added or taken away, or nothing where it is 0. *)
let a_tail = "\\(\\| [-+] [1-9][0-9]*\\)"

(* A sign, a number in front and a root: three groups. *)
let a_root_term = a_sign ^ a_factor ^ words "\\sqrt{" ^ a_count ^ words "}"

let fields_of count pattern text =
  if Str.string_match (Str.regexp pattern) text 0 && Str.match_end () = String.length text then
    List.init count (fun n -> Str.matched_group (n + 1) text)
  else failwith "the wording is not the expected one"

let number = int_of_string
let sign_of = function " + " -> 1 | " - " -> -1 | other -> failwith ("not a sign: " ^ other)

let factor_of = function
  | "" -> 1
  | text -> if text.[0] = '0' || number text < 2 then failwith "a factor 0 or 1 is written out" else number text

let tail_of text =
  if text = "" then 0 else sign_of (String.sub text 0 3) * number (String.sub text 3 (String.length text - 3))

let range first last = List.init (max 0 (last - first + 1)) (fun i -> first + i)
let size = List.length

(* ---- Whole numbers and roots ---------------------------------------------- *)

(* The whole number, from 0 up, whose square is n, if there is one. *)
let root n =
  let rec go r = if r * r > n then None else if r * r = n then Some r else go (r + 1) in
  if n < 0 then None else go 0

let is_square n = root n <> None

(* Whether the square of some whole number above 1 divides n. *)
let has_square_factor n = List.exists (fun t -> t * t <= n && n mod (t * t) = 0) (range 2 (max 2 n))

(* Whether two numbers share a factor: some number from 2 up divides both. *)
let share_a_factor x y = List.exists (fun t -> x mod t = 0 && y mod t = 0) (range 2 (min x y))

(* Whether a is a prime: above 1 and with no divisor between 1 and itself. *)
let is_prime a = a > 1 && not (List.exists (fun t -> a mod t = 0) (range 2 (a - 1)))

(* The numbers the grammar puts under a root that stays. *)
let under_roots = [ 2; 3; 5; 6; 7; 10 ]

(* The c of a question: printed the same wherever it stands, one of the six,
   and with no square factor. *)
let under = function
  | [] -> failwith "no number under a root"
  | first :: others ->
      let c = number first in
      if List.exists (fun other -> number other <> c) others then failwith "the number under the root changes within the question";
      if not (List.mem c under_roots) then failwith (Printf.sprintf "%d under a root, not one of 2, 3, 5, 6, 7, 10" c);
      if has_square_factor c then failwith (Printf.sprintf "%d under a root has a square factor" c);
      c

(* ---- Floating-point values ------------------------------------------------ *)

let real = float_of_int
let close x y = abs_float (x -. y) < 1e-9 *. (1. +. abs_float y)

(* The one pair of whole numbers (p, q), with q from -100 to 100, for which
   p + q sqrt(c) has the value given. For each q only the whole number
   nearest to what is left can do. Two pairs cannot both fit: their
   difference would be a p + q sqrt(c) of size below 1e-6 with |q| <= 200,
   and sqrt(c) is not that near to a fraction with so small a denominator. *)
let whole_pair c target =
  let r = sqrt (real c) in
  let found =
    List.filter_map
      (fun q ->
        let p = Float.round (target -. (real q *. r)) in
        if abs_float p < 1e6 && close (p +. (real q *. r)) target then Some (int_of_float p, q) else None)
      (range (-100) 100)
  in
  match found with [ pair ] -> pair | _ -> failwith (Printf.sprintf "%d whole pairs have the value of the expression, not one" (size found))

(* The fraction with the least denominator, from 1 to 200, that has the
   value given. *)
let simplest_fraction target =
  let rec go bottom =
    if bottom > 200 then failwith "no fraction with a denominator up to 200 has the value of the expression"
    else
      let top = Float.round (target *. real bottom) in
      if abs_float top < 1e6 && close (top /. real bottom) target then fraction (int_of_float top) bottom else go (bottom + 1)
  in
  go 1

(* ---- Exact arithmetic on u + v sqrt(c) ------------------------------------- *)

(* u + v sqrt(c), with u and v fractions; c goes with the question. *)
type surd = { rational : fraction; irrational : fraction }

let surd u v = { rational = whole u; irrational = whole v }
let nothing = surd 0 0

(* The product, term by term: a term is a fraction times the root to the
   power 0 or 1, and the root times itself is c. *)
let multiply c left right =
  let terms s = [ (s.rational, 0); (s.irrational, 1) ] in
  List.fold_left
    (fun sum (x, i) ->
      List.fold_left
        (fun sum (y, j) ->
          let product = x *: y in
          match i + j with
          | 0 -> { sum with rational = sum.rational +: product }
          | 1 -> { sum with irrational = sum.irrational +: product }
          | _ -> { sum with rational = sum.rational +: times c product })
        sum (terms right))
    nothing (terms left)

let add left right = { rational = left.rational +: right.rational; irrational = left.irrational +: right.irrational }
let same_surd left right = same left.rational right.rational && same left.irrational right.irrational
let value c s = to_float s.rational +. (to_float s.irrational *. sqrt (real c))
let place s = Place (s.rational, s.irrational)

(* The whole pair with the floating-point value given, which must be the
   exact result too. *)
let pair_confirmed c target exact =
  let p, q = whole_pair c target in
  if not (same_surd (surd p q) exact) then
    failwith
      (Printf.sprintf "the pair (%d, %d) found by its value is not the exact result (%s, %s)" p q (show exact.rational)
         (show exact.irrational));
  spot p q

(* ---- Searches from the definitions ---------------------------------------- *)

(* The pairs (a, b) of whole numbers with a^2 b = n, the least a first. *)
let square_splits n =
  if n < 1 || n > 100000 then failwith "a number under the root out of reach";
  List.filter_map (fun a -> if a * a <= n && n mod (a * a) = 0 then Some (a, n / (a * a)) else None) (range 1 n)

(* The pairs of whole numbers 100 >= x > y >= 0 for which sqrt(x) + sqrt(y),
   or sqrt(x) - sqrt(y) where `sign` is -1, has the value of
   sqrt(s + 2 sqrt(t)), or of sqrt(s - 2 sqrt(t)). There are 90 questions, so
   each search is kept. *)
let nested_table : (int * int * int, (int * int) list) Hashtbl.t = Hashtbl.create 64

let nested_pairs s t sign =
  match Hashtbl.find_opt nested_table (s, t, sign) with
  | Some list -> list
  | None ->
      let inside = real s +. (real sign *. 2. *. sqrt (real t)) in
      if not (inside > 0.) then failwith "what stands under the outer root is not positive";
      let target = sqrt inside in
      let list =
        List.concat_map
          (fun x ->
            List.filter_map
              (fun y -> if close (sqrt (real x) +. (real sign *. sqrt (real y))) target then Some (x, y) else None)
              (range 0 (x - 1)))
          (range 1 100)
      in
      Hashtbl.replace nested_table (s, t, sign) list;
      list

(* The whole numbers from -300 to 300 that fit sqrt(a x + b) = x + c as it is
   printed, and those that fit the squared equation a x + b = (x + c)^2. A
   whole number that is not negative is the root of a whole number exactly
   when its square is that number. *)
let candidates = range (-300) 300
let fits_squared a b c x = (a * x) + b = (x + c) * (x + c)
let fits a b c x = (a * x) + b >= 0 && x + c >= 0 && fits_squared a b c x

(* ---- What each form was asked with ---------------------------------------- *)

let asked : (string * string, unit) Hashtbl.t = Hashtbl.create 4096
let note label what = Hashtbl.replace asked (label, what) ()
let numbers values = String.concat " " (List.map string_of_int values)

(* Every choice the grammar offers, form by form. *)
let offered =
  let product f xs ys = List.concat_map (fun x -> List.map (fun y -> f x y) ys) xs in
  let nonzero first last = List.filter (fun n -> n <> 0) (range first last) in
  let with_root lists = product (fun list c -> numbers (list @ [ c ])) lists under_roots in
  let pairs xs ys = product (fun x y -> [ x; y ]) xs ys in
  let triples xs ys zs = List.concat_map (fun x -> List.map (fun rest -> x :: rest) (pairs ys zs)) xs in
  [ ("square_taken_out", with_root (List.map (fun a -> [ a ]) (range 2 9)));
    ( "roots_added: numbers",
      List.concat_map
        (fun p ->
          List.concat_map
            (fun q ->
              List.filter_map
                (fun (a, b) ->
                  let k = (p * a) + (q * b) in
                  if a <> b && k <> 0 && k <> p + q then Some (numbers [ p; a; q; b ]) else None)
                (product (fun a b -> (a, b)) (range 1 5) (range 1 5)))
            (nonzero (-4) 4))
        (range 1 4) );
    ("roots_added: roots", with_root (List.filter (fun pair -> List.hd pair <> List.nth pair 1) (pairs (range 1 5) (range 1 5))));
    ("product: first bracket", with_root (pairs (nonzero (-6) 6) (nonzero (-4) 4)));
    ("product: second bracket", with_root (pairs (nonzero (-6) 6) (nonzero (-4) 4)));
    ("product: whole parts", List.map numbers (pairs (nonzero (-6) 6) (nonzero (-6) 6)));
    ("product: root parts", List.map numbers (pairs (nonzero (-4) 4) (nonzero (-4) 4)));
    ("square", with_root (pairs (nonzero (-7) 7) (nonzero (-4) 4)));
    (* in lowest terms, and not with q = 1, which is m c over m sqrt(c) *)
    ( "one_term_denominator",
      List.concat_map
        (fun c ->
          List.filter_map
            (fun (n, m) -> if share_a_factor n m || n = m * c then None else Some (numbers [ n; m; c ]))
            (product (fun n m -> (n, m)) (range 1 20) (range 1 4)))
        under_roots );
    ("denominator_cleared", with_root (triples (nonzero (-3) 3) (range 1 6) (nonzero (-3) 3)));
    ( "nested_root",
      List.concat_map
        (fun sign ->
          List.filter_map
            (fun (x, y) ->
              if y < x && not (has_square_factor x || has_square_factor y) then Some (numbers [ x; y; sign ]) else None)
            (product (fun x y -> (x, y)) (range 3 15) (range 2 14)))
        [ 1; -1 ] );
    ( "root_equation",
      List.concat_map (fun s -> List.map numbers (triples [ s ] (range 1 (s - 1)) (range (-5) 5))) (range 2 7) ) ]

(* ---- The answer of each form, found again --------------------------------- *)

let as_p_q = words "`] as [`p + q\\sqrt{" ^ a_count ^ words "}`] with whole numbers [`p`] and [`q`]. Enter the point [`(p, q)`]."

(* The right answer of a question, and the answer of each mistake its form is
   open to, with whether that mistake may come to the right answer, all found
   again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let p = q.Rhema_engine.prompt in
  match kind q with
  | "square_taken_out" -> (
      match
        fields_of 1
          (words "Write [`\\sqrt{" ^ a_count
         ^ words "}`] as [`a\\sqrt{b}`], where [`a`] and [`b`] are whole numbers and [`b`] is as small as it can be."
         ^ words " Enter the point [`(a, b)`].")
          p
      with
      | [ n ] -> (
          let n = number n in
          (* the least a first, so the least b last *)
          match List.rev (square_splits n) with
          | (a, b) :: _ as splits ->
              if has_square_factor b then failwith "a square is left under the root of the answer";
              if not (close (real a *. sqrt (real b)) (sqrt (real n))) then failwith "the answer has not the value of the root";
              note "square_taken_out" (numbers [ a; b ]);
              (* the smallest square above 1 that divides n is taken out *)
              let part, left =
                match List.filter (fun (t, _) -> t > 1) (List.rev splits) with
                | first :: _ -> first
                | [] -> failwith "no square comes out of the root"
              in
              if (part = a && left = b) <> is_prime a then
                failwith
                  "taking the smallest square out is the whole of the work, though the number taken out is not a prime, or the other way round";
              if part <> a && not (has_square_factor left) then failwith "the part taken out leaves no square under the root";
              (spot a b, [ ("square_left_inside", spot part left, true) ])
          | [] -> failwith "nothing comes out of the root")
      | _ -> failwith "one number was expected")
  | "roots_added" -> (
      match
        fields_of 6
          (words "[`" ^ a_factor ^ words "\\sqrt{" ^ a_count ^ words "}" ^ a_root_term ^ words " = k\\sqrt{" ^ a_count
         ^ words "}`] for a whole number [`k`]. Find [`k`].")
          p
      with
      | [ front; first; sign; back; second; c ] ->
          let c = under [ c ] in
          let first = number first and second = number second in
          let p' = factor_of front and q' = sign_of sign * factor_of back in
          if first = second then failwith "the two roots are the same";
          (* each number under a root is a square times c *)
          let taken n =
            match if n mod c = 0 then root (n / c) else None with
            | Some a when a >= 1 -> a
            | _ -> failwith (Printf.sprintf "%d is not a square times %d" n c)
          in
          let a = taken first and b = taken second in
          note "roots_added: numbers" (numbers [ p'; a; q'; b ]);
          note "roots_added: roots" (numbers [ a; b; c ]);
          let target = (real p' *. sqrt (real first)) +. (real q' *. sqrt (real second)) in
          let k =
            match List.filter (fun k -> close (real k *. sqrt (real c)) target) (range (-200) 200) with
            | [ k ] -> k
            | found -> failwith (Printf.sprintf "%d whole numbers k fit, not one" (size found))
          in
          if k = 0 then failwith "the two terms cancel";
          (Number (whole k), [ ("coefficients_only", Number (whole (p' + q')), false) ])
      | _ -> failwith "six fields were expected")
  | "product" -> (
      match
        fields_of 9
          (words "Write [`\\left(" ^ a_nonzero ^ a_root_term ^ words "\\right)\\left(" ^ a_nonzero ^ a_root_term
         ^ words "\\right)" ^ as_p_q)
          p
      with
      | [ a; sign_b; b; c1; d; sign_e; e; c2; c3 ] ->
          let c = under [ c1; c2; c3 ] in
          let a = number a and b = sign_of sign_b * factor_of b and d = number d and e = sign_of sign_e * factor_of e in
          note "product: first bracket" (numbers [ a; b; c ]);
          note "product: second bracket" (numbers [ d; e; c ]);
          note "product: whole parts" (numbers [ a; d ]);
          note "product: root parts" (numbers [ b; e ]);
          let left = surd a b and right = surd d e in
          let want = pair_confirmed c (value c left *. value c right) (multiply c left right) in
          (* whole part by whole part, root part by root part *)
          (want, [ ("term_by_term", spot (a * d) (b * e), false) ])
      | _ -> failwith "nine fields were expected")
  | "square" -> (
      match fields_of 5 (words "Write [`\\left(" ^ a_nonzero ^ a_root_term ^ words "\\right)^{2}" ^ as_p_q) p with
      | [ a; sign_b; b; c1; c2 ] ->
          let c = under [ c1; c2 ] in
          let a = number a and b = sign_of sign_b * factor_of b in
          note "square" (numbers [ a; b; c ]);
          let bracket = surd a b in
          let want = pair_confirmed c (value c bracket *. value c bracket) (multiply c bracket bracket) in
          (* each term squared, and nothing else *)
          let whole_term = surd a 0 and root_term = surd 0 b in
          let squares = add (multiply c whole_term whole_term) (multiply c root_term root_term) in
          (want, [ ("power_term_by_term", place squares, false) ])
      | _ -> failwith "five fields were expected")
  | "one_term_denominator" -> (
      match
        fields_of 4
          (words "[`\\frac{" ^ a_count ^ words "}{" ^ a_factor ^ words "\\sqrt{" ^ a_count ^ words "}} = q\\sqrt{" ^ a_count
         ^ words "}`] for a rational number [`q`]. Find [`q`].")
          p
      with
      | [ n; m; c1; c2 ] ->
          let c = under [ c1; c2 ] in
          let n = number n and m = factor_of m in
          if share_a_factor n m then failwith "the fraction printed is not in lowest terms";
          note "one_term_denominator" (numbers [ n; m; c ]);
          let r = sqrt (real c) in
          let found = simplest_fraction (real n /. (real m *. r) /. r) in
          (* q sqrt(c) times the denominator is the numerator *)
          if not (same_surd (multiply c { rational = whole 0; irrational = found } (surd 0 m)) (surd n 0)) then
            failwith "the fraction found by its value does not give the numerator back";
          if same found (whole 1) then failwith "q is 1";
          (Number found, [])
      | _ -> failwith "four fields were expected")
  | "denominator_cleared" -> (
      match fields_of 6 (words "Write [`\\frac{" ^ a_nonzero ^ words "}{" ^ a_count ^ a_root_term ^ words "}" ^ as_p_q) p with
      | [ n; a; sign_b; b; c1; c2 ] ->
          let c = under [ c1; c2 ] in
          let n = number n and a = number a and b = sign_of sign_b * factor_of b in
          let below = surd a b in
          let found_p, found_q = whole_pair c (real n /. value c below) in
          (* p + q sqrt(c) times the denominator is the numerator *)
          if not (same_surd (multiply c (surd found_p found_q) below) (surd n 0)) then
            failwith "the pair found by its value does not give the numerator back";
          (* the denominator times its conjugate is a whole number, and the
             numerator is a whole number of times it *)
          let norm = multiply c below (surd a (-b)) in
          if not (same norm.irrational (whole 0)) || same norm.rational (whole 0) || not (is_whole norm.rational) then
            failwith "the denominator times its conjugate is not a whole number other than 0";
          let m = whole n /: norm.rational in
          if not (is_whole m) then failwith "the numerator is not a multiple of the denominator times its conjugate";
          note "denominator_cleared" (numbers [ m.top / m.bottom; a; b; c ]);
          (* the numerator times the denominator itself, over that number *)
          let above = multiply c (surd n 0) below in
          let kept = { rational = above.rational /: norm.rational; irrational = above.irrational /: norm.rational } in
          (spot found_p found_q, [ ("conjugate_sign_lost", place kept, false) ])
      | _ -> failwith "six fields were expected")
  | "nested_root" -> (
      match
        fields_of 4
          (words "[`\\sqrt{" ^ a_count ^ a_sign ^ words "2\\sqrt{" ^ a_count ^ words "}} = \\sqrt{x} " ^ "\\([-+]\\)"
         ^ words " \\sqrt{y}`] for whole numbers [`x > y`]. Enter the point [`(x, y)`].")
          p
      with
      | [ s; sign; t; again ] -> (
          let s = number s and t = number t and sign = sign_of sign in
          if sign_of (" " ^ again ^ " ") <> sign then failwith "the two sides have not the same sign";
          match nested_pairs s t sign with
          | [ (x, y) ] ->
              if x + y <> s || x * y <> t then failwith "the pair found by its value does not square to what is printed";
              if has_square_factor x || has_square_factor y then failwith "x or y has a square factor";
              if is_square (x * y) then failwith "x y is a square";
              note "nested_root" (numbers [ x; y; sign ]);
              (spot x y, [])
          | found -> failwith (Printf.sprintf "%d pairs x > y fit, not one" (size found)))
      | _ -> failwith "four fields were expected")
  | "root_equation" -> (
      match fields_of 3 (words "Solve [`\\sqrt{" ^ a_factor ^ words "x" ^ a_tail ^ words "} = x" ^ a_tail ^ words "`].") p with
      | [ a; b; c ] -> (
          let a = factor_of a and b = tail_of b and c = tail_of c in
          match (List.filter (fits a b c) candidates, List.filter (fits_squared a b c) candidates) with
          | [ x ], ([ _; _ ] as both) -> (
              match List.filter (fun other -> other <> x) both with
              | [ other ] ->
                  if other + c >= 0 then failwith "the second root of the squared equation does not make the right side negative";
                  note "root_equation" (numbers [ x + c; a; c ]);
                  (Number (whole x), [ ("extraneous_root", Number (whole other), false) ])
              | _ -> failwith "the solution is not one of the two roots of the squared equation")
          | fitting, both ->
              failwith
                (Printf.sprintf "%d whole numbers fit the equation and %d the squared equation, not one and two" (size fitting)
                   (size both)))
      | _ -> failwith "three fields were expected")
  | k -> failwith ("unknown kind " ^ k)

let questions_at cost = if cost = 1 then 30000 else if cost = 2 then 60000 else 90000

(* The mistakes the grammar declares, in its order, each described word for
   word. *)
let described =
  [ ( "square_left_inside",
      "takes only part of the square out of the root, so that what is left under it still has a square factor" );
    ("coefficients_only", "adds the numbers in front of the roots as they stand, without simplifying the roots first");
    ( "term_by_term",
      "multiplies whole part by whole part and root part by root part, and leaves out the two cross products" );
    ("power_term_by_term", "squares the two terms one by one and leaves out twice their product");
    ( "conjugate_sign_lost",
      "multiplies by the denominator itself, where its conjugate belongs, and so keeps the sign of the root" );
    ("extraneous_root", "gives the root of the squared equation that does not satisfy the equation itself") ]

let () =
  let base = load_file "surds.rhm" in
  if base.Rhema_check.mistakes <> described then fail "the mistakes declared are not the six of the header, in its order";
  let prices =
    [ ("square_taken_out", 1); ("roots_added", 1); ("product", 2); ("square", 2); ("one_term_denominator", 2);
      ("denominator_cleared", 3); ("nested_root", 3); ("root_equation", 3) ]
  in
  let seen = Hashtbl.create 16 and made = Hashtbl.create 8 in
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
                      if equal_answers slip want && not may_coincide then
                        fail (Printf.sprintf "%s: %s gives the right answer %s, for %S" k name (show_answer want) p))
                    slips;
                  (* a mistake whose working leaves the answer as it is
                     concerns no question; any other must not pass for the
                     right answer with a marker of one part in a thousand *)
                  let slips =
                    List.filter_map (fun (name, slip, _) -> if equal_answers slip want then None else Some (name, slip)) slips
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
  (* each mistake is listed on its form, and on no other *)
  let forms =
    [ ("square_left_inside", "square_taken_out"); ("coefficients_only", "roots_added"); ("term_by_term", "product");
      ("power_term_by_term", "square"); ("conjugate_sign_lost", "denominator_cleared"); ("extraneous_root", "root_equation") ]
  in
  List.iter
    (fun (mistake, k) -> if not (Hashtbl.mem made (mistake, k)) then fail (Printf.sprintf "%s never listed on %s" mistake k))
    forms;
  Hashtbl.iter
    (fun (mistake, k) () -> if not (List.mem (mistake, k) forms) then fail (Printf.sprintf "%s is listed on %s" mistake k))
    made;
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
  if !failures = 0 then print_endline "Rhema surds tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d surds test(s) failed." !failures);
    exit 1
  end
