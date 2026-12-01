(* Independent checks for rings_fields.rhm. Every question is matched against
   the whole sentence of its form, the numbers are read back from it, and the
   answer is found again from the definitions, by trying every element or by
   carrying out what the question describes, never by Euler's product for the
   units, the least common multiple, the greatest common divisor, the count
   of square roots prime power by prime power, the value f(r), the quotient
   n / radical, the worked-out product (a c + b e d, a e + b c), the norm
   a^2 - d b^2 or the binomial coefficient the grammar uses:

   units_count         every x of Z_n is tried with every y, and the x that
                       some y multiplies to 1 are counted.
   zero_divisors_count the x other than 0 that some y other than 0 multiplies
                       to 0 are counted. Every element other than 0 is a unit
                       or a zero divisor and never both: the two counts and 1
                       make up n.
   characteristic      (1, 1) is added to itself in Z_m x Z_n, one coordinate
                       at a time, until (0, 0) comes back; the number of
                       additions is the answer. Neither modulus divides the
                       other, as the comment says.
   ideal_sum           every a x + b y with x from -b to b and y from -2 a to
                       2 a is formed. That window holds every element of
                       a Z + b Z of size up to a b (x can be brought into
                       0 .. b - 1, and then b y lies between -2 a b and a b).
                       The least positive element found is d, and the
                       elements of size up to a b are exactly the multiples
                       of d there, so the sum is d Z on the window.
   ideal_intersection  the whole numbers of size up to a b that are multiples
                       of a and of b are listed; the least positive one is d,
                       and the list is exactly the multiples of d there.
                       Neither of a and b divides the other, as the comment
                       says.
   roots_of_one        every x of Z_n is squared, and those whose square is 1
                       are counted. Z_n is not a field: some element other
                       than 0 has no inverse.
   remainder           the cubic is read term by term and written again the
                       way the form writes it. It is then really divided by
                       the printed x - r or x + r with coefficients in Z_p,
                       by long division: the leading term is cleared again
                       and again; the quotient times the divisor plus what is
                       left gives the cubic back, and what is left is a
                       number, the answer.
   nilpotents          for every x of Z_n the powers x, x^2, ... up to x^n
                       are formed, and the x one of whose powers is 0 are
                       counted. There are more than 0 alone.
   field_product       the two elements are multiplied as polynomials in t,
                       the term in t^2 is replaced by the printed d, and the
                       coefficients are reduced modulo p.
   field_inverse       all p^2 elements are multiplied with the printed one
                       in the same way; exactly one product is 1, and that
                       element is the answer.
   binomial_mod        x + a is multiplied by itself n times as a polynomial,
                       the coefficients reduced modulo p after each step, and
                       the coefficient of x^j is read off. The power is
                       written x for j = 1 and x^{j} from 2 up.

   For both forms in a field of p^2 elements: p has no divisor from 2 to
   p - 1, the number of elements printed is p times p, and no x of Z_p has
   the square d, as the header promises; the coordinates of the answer are
   from 0 to p - 1.

   A modulus whose units, zero divisors or nilpotent elements are counted is
   what the header promises: split into primes by trial division it is a
   power p^a of 2, 3 or 5 with a from 2 to 3, or p^a q^b with p among 2, 3
   and 5, a larger q among 3, 5 and 7, a from 1 to 3 and b from 1 to 2, and
   it is at most 200. So it is never a prime, and six of the 33 are powers of
   one prime (the b = 0 of the grammar).

   The mistakes are worked out from their descriptions. zero_counted counts
   every x, 0 too, that some y other than 0 multiplies to 0; on units_count
   the grammar's line leaves the answer as it is, so nothing is listed there.
   orders_multiplied is the product of the two moduli. gcd_lcm_swapped gives
   the generator of the intersection for the sum, and of the sum for the
   intersection, each found as above. degree_bound is 2. root_sign_lost puts
   the wrong number into the cubic: -r for the divisor x - r and r for the
   divisor x + r, and gives that value modulo p. radical_given is the
   smallest nilpotent element other than 0, by the same trial of powers; it
   is the product of the primes of n. square_dropped multiplies the two
   elements as polynomials and leaves the term in t^2 out. conjugate_only is
   (a, -b) reduced modulo p. not_reduced multiplies x + a out over the whole
   numbers and reads the coefficient off as it stands. Where a mistake comes
   to the right answer (two moduli without a common factor, a ring with just
   two square roots of 1, a cubic with the same value at r and -r, a modulus
   that is the square of its radical, an element whose norm is 1, a
   coefficient already below p) the engine lists nothing, and the question
   is still asked; square_dropped never comes to the right answer. The
   engine must list exactly these mistakes on these forms, in the order they
   are declared, with these values and these descriptions.

   WeBWorK compares with a tolerance of one part in a thousand, so a mistaken
   answer must not pass for the right one. Where the right answer is a whole
   number, which the engine writes so that no other whole number passes, the
   mistaken one is another number and, below 1000, more than 0.2% away; a
   mistaken point is more than 1% away in some coordinate. No coordinate of
   a point reaches 1000.

   For every question: the prompt is the text of the question, there is one
   blank and it holds answer_value, the context is "Numeric" (a point carries
   its own), and the answer is what its form asks for: a whole number, or a
   point with whole coordinates. Each kind appears at its price and at no
   other, no other kind appears, the budget is spent, the grammar's own
   budget gives a question of price 2, and a budget outside 1 to 3 gives no
   question.

   What each form is asked with is pinned: every choice must come up, and
   nothing else. The units and the zero divisors have each of the 33 moduli
   above; the nilpotent elements the 27 of them with a square factor. The
   characteristic has the 86 pairs of moduli from 2 to 12 of which neither
   divides the other, in either order. An ideal question has the pairs from 4 to 30 that share a
   factor and of which neither divides the other, each as a sum and as an
   intersection. x^2 = 1 has the 26 moduli from 8 to 180 that are 2^a 3^b,
   with a up to 3 and b up to 2, times 1, 5 or 7. A remainder has p among 5,
   7 and 11, the coefficients of x^2, x and 1 from 0 to p - 1, the first two
   not both 0, and the number in the divisor from 1 to p - 1 after either
   sign: every two of these five come up together in every way, for each p.
   A field has p among 3, 5, 7, 11 and 13, with d = 3 for 7 and d = 2 for the
   others; a product has four coordinates from 1 to p - 1, every two of them
   in every way; an inverse has every a and b from 1 to p - 1. A binomial
   coefficient has p among 3, 5 and 7, n from 4 to 10, j from 1 to n - 1 and
   a from 1 to p - 1, all 504 of them: those whose coefficient is a multiple
   of p, which the grammar keeps one time in three, come up like the others.
   The weights of the forms, and how often a form keeps a choice, are not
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

(* ---- Answers -------------------------------------------------------------- *)

(* An answer: a whole number, or a point of the plane with whole coordinates.
   Nothing else is asked for, so nothing else can be read. *)
type answer = Whole of int | Spot of int * int

let show_answer = function Whole x -> string_of_int x | Spot (x, y) -> Printf.sprintf "(%d, %d)" x y

let whole_of (n : Rhema_number.t) =
  if n.Rhema_number.denominator = 1 then n.Rhema_number.numerator else failwith "a number that is not whole"

let read = function
  | Rhema_engine.Num n -> Whole (whole_of n)
  | Rhema_engine.Point [ x; y ] -> Spot (whole_of x, whole_of y)
  | other -> failwith ("neither a number nor a point of the plane: " ^ Rhema_engine.describe_value other)

(* What a form asks for. *)
let has_shape k answer =
  match (k, answer) with
  | ("field_product" | "field_inverse"), Spot _ -> true
  | ("field_product" | "field_inverse"), Whole _ -> false
  | _, Whole _ -> true
  | _, Spot _ -> false

(* A marker with a tolerance of one part in a thousand must not take the
   mistaken answer for the right one. A right answer that is a whole number
   is written by the engine so that no other whole number passes: the
   mistaken answer is then another number, and below 1000 more than 0.2%
   away. A point is more than 1% away in some coordinate. *)
let apart wrong right =
  match (wrong, right) with
  | Whole w, Whole r -> w <> r && (abs r >= 1000 || abs r < 500 * abs (w - r))
  | Spot (wx, wy), Spot (rx, ry) -> abs rx < 100 * abs (wx - rx) || abs ry < 100 * abs (wy - ry)
  | _ -> true

(* ---- Reading a question --------------------------------------------------- *)

(* The pattern of a prompt is the whole sentence, with a group wherever a
   number stands. *)
let words = Str.quote
let a_count = "\\([1-9][0-9]*\\)"

(* The number in front of a letter: nothing for 1, and never 0. *)
let a_factor = "\\([1-9][0-9]+\\|[2-9]\\|\\)"
let a_sign = "\\([-+]\\)"
let a_cubic = "\\([^`]*\\)"
let a_power = "\\([^`]*\\)"
let ring = words "\\mathbb{Z}_{" ^ a_count ^ words "}"

let fields_of count pattern text =
  if Str.string_match pattern text 0 && Str.match_end () = String.length text then
    List.init count (fun n -> Str.matched_group (n + 1) text)
  else failwith "the wording is not the expected one"

let numbers_of count pattern text = List.map int_of_string (fields_of count pattern text)
let factor_of text = if text = "" then 1 else int_of_string text

(* The power of x a coefficient is asked for, the way the form writes it:
   nothing after x for 1, and ^{j} from 2 up. *)
let power_of text =
  if text = "" then 1
  else
    let length = String.length text in
    let j = if length > 3 then int_of_string_opt (String.sub text 2 (length - 3)) else None in
    match j with
    | Some j when j >= 2 && text = Printf.sprintf "^{%d}" j -> j
    | _ -> failwith "the power of x is not written the way the form writes it"
let range first last = List.init (max 0 (last - first + 1)) (fun i -> first + i)
let size = List.length
let count_if f list = size (List.filter f list)

let units_pattern = Str.regexp (words "How many units does the ring [`" ^ ring ^ words "`] have?")
let zero_divisors_pattern = Str.regexp (words "How many zero divisors does the ring [`" ^ ring ^ words "`] have?")

let characteristic_pattern =
  Str.regexp (words "Find the characteristic of the ring [`" ^ ring ^ words " \\times " ^ ring ^ words "`].")

let ideal_pattern name sign =
  Str.regexp
    (words "In the ring [`\\mathbb{Z}`], the " ^ words name ^ words " [`" ^ a_count ^ words "\\mathbb{Z} " ^ words sign
   ^ words " " ^ a_count
    ^ words "\\mathbb{Z}`] of two ideals is the ideal [`d\\mathbb{Z}`] for a positive whole number [`d`]. Find [`d`].")

let sum_pattern = ideal_pattern "sum" "+"
let intersection_pattern = ideal_pattern "intersection" "\\cap"

let roots_pattern =
  Str.regexp (words "How many elements [`x`] of the ring [`" ^ ring ^ words "`] satisfy [`x^2 = 1`]?")

let remainder_pattern =
  Str.regexp
    (words "Over [`" ^ ring ^ words "`], the polynomial [`" ^ a_cubic ^ words "`] is divided by [`x " ^ a_sign ^ words " "
   ^ a_count
    ^ words "`]. Find the remainder, as a number from [`0`] to [`"
    ^ a_count ^ words "`].")

let nilpotents_pattern =
  Str.regexp
    (words "An element of a ring is nilpotent when one of its powers is [`0`]. How many nilpotent elements does [`"
    ^ ring ^ words "`] have, counting [`0`]?")

let field_words =
  words "The field [`F`] of [`" ^ a_count ^ words "`] elements consists of [`a + bt`] with [`a`] and [`b`] in [`" ^ ring
  ^ words "`], where [`t^2 = " ^ a_count ^ words "`]. Write "

let point_words =
  words " as [`u + vt`] with [`u`] and [`v`] from [`0`] to [`" ^ a_count ^ words "`]. Enter the point [`(u, v)`]."

let product_pattern =
  Str.regexp
    (field_words ^ words "[`(" ^ a_count ^ words " + " ^ a_factor ^ words "t)(" ^ a_count ^ words " + " ^ a_factor
   ^ words "t)`]" ^ point_words)

let inverse_pattern =
  Str.regexp (field_words ^ words "the inverse of [`" ^ a_count ^ words " + " ^ a_factor ^ words "t`]" ^ point_words)

let binomial_pattern =
  Str.regexp
    (words "Find the coefficient of [`x" ^ a_power ^ words "`] in [`(x + " ^ a_count ^ words ")^{" ^ a_count
   ^ words "}`] over [`" ^ ring
    ^ words "`], as a number from [`0`] to [`"
    ^ a_count ^ words "`].")

(* ---- The rings Z_n, element by element ------------------------------------ *)

let table : (string * int, int) Hashtbl.t = Hashtbl.create 256

(* A count that is worked out once for each n. *)
let once label n work =
  match Hashtbl.find_opt table (label, n) with
  | Some value -> value
  | None ->
      if n < 2 || n > 400 then failwith "a modulus out of reach";
      let value = work () in
      Hashtbl.replace table (label, n) value;
      value

(* The x of Z_n that some y multiplies to 1. *)
let units n =
  once "units" n (fun () ->
      count_if (fun x -> List.exists (fun y -> x * y mod n = 1) (range 0 (n - 1))) (range 0 (n - 1)))

(* The x from `first` to n - 1 that some y other than 0 multiplies to 0: the
   zero divisors from 1, and with 0 counted among them from 0. *)
let killed_from first n =
  once (if first = 0 then "killed, with 0" else "killed") n (fun () ->
      count_if (fun x -> List.exists (fun y -> x * y mod n = 0) (range 1 (n - 1))) (range first (n - 1)))

(* How often (1, 1) is added to itself in Z_m x Z_n before (0, 0) comes back. *)
let characteristic m n =
  if m < 1 || n < 1 || m > 1000 || n > 1000 then failwith "a modulus out of reach";
  let rec go i j steps =
    let i = (i + 1) mod m and j = (j + 1) mod n in
    if i = 0 && j = 0 then steps + 1 else go i j (steps + 1)
  in
  go 0 0 0

(* The x of Z_n whose square is 1. *)
let square_roots_of_one n = once "roots" n (fun () -> count_if (fun x -> x * x mod n = 1) (range 0 (n - 1)))

(* Whether one of x, x^2, ..., x^n is 0 in Z_n. *)
let nilpotent n x =
  let rec go power k = power = 0 || (k < n && go (power * x mod n) (k + 1)) in
  go (x mod n) 1

let nilpotents n = once "nilpotents" n (fun () -> count_if (nilpotent n) (range 0 (n - 1)))

(* The smallest nilpotent element other than 0; n itself where there is none. *)
let least_nilpotent n =
  once "least nilpotent" n (fun () -> match List.filter (nilpotent n) (range 1 (n - 1)) with x :: _ -> x | [] -> n)

(* The primes of n with their exponents, the smallest first, by trial
   division. *)
let primes_of n =
  let rec go n t found =
    if n = 1 then List.rev found
    else if n mod t <> 0 then go n (t + 1) found
    else
      let rec strip n e = if n mod t = 0 then strip (n / t) (e + 1) else (n, e) in
      let rest, e = strip n 0 in
      go rest (t + 1) ((t, e) :: found)
  in
  if n < 1 then failwith "no primes" else go n 2 []

let is_prime n = n >= 2 && List.for_all (fun t -> n mod t <> 0) (range 2 (n - 1))

(* The moduli the header promises for the units, the zero divisors and the
   nilpotent elements: p^a q^b up to 200 for two of the primes 2, 3, 5 and 7,
   the smaller with a from 1 to 3 and the larger with b from 0 to 2, and not
   a prime. *)
let promised n =
  n <= 200
  &&
  match primes_of n with
  | [ (p, a) ] -> List.mem p [ 2; 3; 5 ] && a >= 2 && a <= 3
  | [ (p, a); (q, b) ] -> List.mem p [ 2; 3; 5 ] && List.mem q [ 3; 5; 7 ] && a <= 3 && b <= 2
  | _ -> false

let moduli = List.filter promised (range 2 200)

(* The moduli of x^2 = 1: 2^a 3^b with a up to 3 and b up to 2, times 1, 5
   or 7, from 8 to 180. *)
let root_moduli =
  let fits n =
    let primes = primes_of n in
    let power t = match List.assoc_opt t primes with Some e -> e | None -> 0 in
    List.for_all (fun (t, _) -> List.mem t [ 2; 3; 5; 7 ]) primes
    && power 2 <= 3 && power 3 <= 2
    && power 5 + power 7 <= 1
  in
  List.filter fits (range 8 180)

(* ---- The ideals of Z, on a window ----------------------------------------- *)

let ideal_table : (string * int * int, int) Hashtbl.t = Hashtbl.create 1024

(* The generator of an ideal of which `inside` holds the elements of size up
   to `bound`: the least positive element, once every element there is seen
   to be a multiple of it and every multiple of it there to be an element. *)
let generator bound inside =
  let rec least d = if d > bound then failwith "no positive element on the window" else if inside.(bound + d) then d else least (d + 1) in
  let d = least 1 in
  for v = -bound to bound do
    if inside.(bound + v) <> (v mod d = 0) then failwith "the ideal is not the multiples of its least positive element"
  done;
  d

(* a Z + b Z: every a x + b y with x from -b to b and y from -2 a to 2 a.
   That holds every element of size up to a b, since x can be brought into
   0 .. b - 1 by adding b to x and taking a from y, and then b y = v - a x
   lies between -2 a b and a b. *)
let ideal_sum a b =
  match Hashtbl.find_opt ideal_table ("sum", a, b) with
  | Some d -> d
  | None ->
      if a < 1 || b < 1 || a > 100 || b > 100 then failwith "an ideal out of reach";
      let bound = a * b in
      let inside = Array.make ((2 * bound) + 1) false in
      for x = -b to b do
        for y = -2 * a to 2 * a do
          let v = (a * x) + (b * y) in
          if abs v <= bound then inside.(bound + v) <- true
        done
      done;
      let d = generator bound inside in
      Hashtbl.replace ideal_table ("sum", a, b) d;
      d

(* a Z meets b Z in the numbers that are multiples of both. *)
let ideal_intersection a b =
  match Hashtbl.find_opt ideal_table ("intersection", a, b) with
  | Some d -> d
  | None ->
      if a < 1 || b < 1 || a > 100 || b > 100 then failwith "an ideal out of reach";
      let bound = a * b in
      let inside = Array.init ((2 * bound) + 1) (fun i -> (i - bound) mod a = 0 && (i - bound) mod b = 0) in
      let d = generator bound inside in
      Hashtbl.replace ideal_table ("intersection", a, b) d;
      d

(* ---- Polynomials ---------------------------------------------------------- *)

(* A polynomial is the array of its coefficients, that of x^i at index i. *)
let residue p x = ((x mod p) + p) mod p

let multiply f g =
  let h = Array.make (Array.length f + Array.length g - 1) 0 in
  Array.iteri (fun i x -> Array.iteri (fun j y -> h.(i + j) <- h.(i + j) + (x * y)) g) f;
  h

let multiply_modulo p f g = Array.map (residue p) (multiply f g)

(* f multiplied by itself n times, with the given multiplication. *)
let rec power_with times f n = if n = 1 then f else times f (power_with times f (n - 1))

(* The y of Z_p with x y = 1, by trying them all. *)
let inverse_modulo p x =
  match List.filter (fun y -> x * y mod p = 1) (range 1 (p - 1)) with
  | [ y ] -> y
  | _ -> failwith "not exactly one inverse"

(* Long division of f by g with coefficients in Z_p: the leading term of what
   is left is cleared by a multiple of g, again and again, until what is
   left has a lower degree than g. The quotient and what is left. *)
let divide p f g =
  let degree = Array.length g - 1 in
  if degree < 1 || Array.length f <= degree || g.(degree) mod p = 0 then failwith "not a division to carry out";
  let back = inverse_modulo p g.(degree) in
  let left = Array.map (residue p) f in
  let quotient = Array.make (Array.length f - degree) 0 in
  for top = Array.length f - 1 downto degree do
    let factor = left.(top) * back mod p in
    quotient.(top - degree) <- factor;
    for i = 0 to degree do
      left.(top - degree + i) <- residue p (left.(top - degree + i) - (factor * g.(i)))
    done
  done;
  (* the division is checked by multiplying back *)
  let again = multiply_modulo p quotient g in
  Array.iteri (fun i x -> again.(i) <- residue p (x + left.(i))) again;
  if again <> Array.map (residue p) f then failwith "the quotient times the divisor and the remainder do not give the polynomial";
  for i = degree to Array.length left - 1 do
    if left.(i) <> 0 then failwith "the remainder has too high a degree"
  done;
  (quotient, Array.sub left 0 degree)

(* The value of f at x in Z_p, power by power. *)
let value_at p f x =
  let total = ref 0 and power = ref 1 in
  Array.iter
    (fun k ->
      total := residue p (!total + (k * !power));
      power := residue p (!power * x))
    f;
  !total

(* The cubic of the remainder form, the way the form writes it: no term with
   the coefficient 0, and no 1 in front of a power of x. *)
let cubic_text a b c =
  let term k letters = if k = 0 then "" else " + " ^ (if k = 1 && letters <> "" then "" else string_of_int k) ^ letters in
  "x^3" ^ term a "x^2" ^ term b "x" ^ term c ""

(* The cubic read term by term: x^3, then the terms in x^2, in x and without
   x that are there, each once and in that order. *)
let read_cubic text =
  let coefficients = Array.make 4 0 in
  let strip_end ending term =
    let cut = String.length term - String.length ending in
    if cut >= 0 && String.sub term cut (String.length ending) = ending then Some (String.sub term 0 cut) else None
  in
  let read_term lowest term =
    let degree, front =
      match (strip_end "x^3" term, strip_end "x^2" term, strip_end "x" term) with
      | Some front, _, _ -> (3, front)
      | None, Some front, _ -> (2, front)
      | None, None, Some front -> (1, front)
      | None, None, None -> (0, term)
    in
    if degree >= lowest then failwith "the terms of the polynomial are out of order";
    let k = if front = "" && degree > 0 then 1 else match int_of_string_opt front with Some k -> k | None -> failwith "a term that cannot be read" in
    coefficients.(degree) <- k;
    degree
  in
  ignore (List.fold_left read_term 4 (Str.split_delim (Str.regexp_string " + ") text));
  if coefficients.(3) <> 1 || cubic_text coefficients.(2) coefficients.(1) coefficients.(0) <> text then
    failwith "the polynomial is not written the way the form writes it";
  coefficients

(* ---- A field of p^2 elements ---------------------------------------------- *)

(* An element u + v t is the pair (u, v). A polynomial in t becomes one by
   putting d for t^2, from the highest power down, and reducing modulo p. *)
let into_field p d f =
  let f = Array.append f [| 0; 0 |] in
  for k = Array.length f - 1 downto 2 do
    f.(k - 2) <- f.(k - 2) + (d * f.(k));
    f.(k) <- 0
  done;
  (residue p f.(0), residue p f.(1))

let field_product p d (a, b) (c, e) = into_field p d (multiply [| a; b |] [| c; e |])

(* The elements u + v t whose product with a + b t is 1, by trying all p^2
   of them; worked out once for each element. *)
let inverse_table : (int * int * int * int, (int * int) list) Hashtbl.t = Hashtbl.create 512

let inverses p d (a, b) =
  match Hashtbl.find_opt inverse_table (p, d, a, b) with
  | Some found -> found
  | None ->
      if p < 2 || p > 100 then failwith "a field out of reach";
      let all = range 0 (p - 1) in
      let found =
        List.concat_map
          (fun u -> List.filter_map (fun v -> if field_product p d (a, b) (u, v) = (1, 0) then Some (u, v) else None) all)
          all
      in
      Hashtbl.replace inverse_table (p, d, a, b) found;
      found

(* The header's promise: p is a prime, the field has p^2 elements, and d is
   the square of no element of Z_p. *)
let check_field elements p d top =
  if not (is_prime p) then failwith "p is not a prime";
  if elements <> p * p then failwith "the number of elements is not p^2";
  if top <> p - 1 then failwith "the coordinates do not end at p - 1";
  if List.exists (fun x -> (x * x) mod p = d mod p) (range 0 (p - 1)) then failwith "d has a square root modulo p"

(* ---- What each form was asked with ---------------------------------------- *)

let asked : (string * string, unit) Hashtbl.t = Hashtbl.create 8192
let offered : (string * string, unit) Hashtbl.t = Hashtbl.create 8192
let note label what = Hashtbl.replace asked (label, what) ()
let offer label what = Hashtbl.replace offered (label, what) ()
let numbers values = String.concat " " (List.map string_of_int values)

(* Every two of the named numbers together, under the prime they belong to. *)
let each_pair tell label prime named =
  List.iteri
    (fun i (first, x) ->
      List.iteri
        (fun j (second, y) -> if i < j then tell (Printf.sprintf "%s: %s with %s" label first second) (numbers [ prime; x; y ]))
        named)
    named

(* Whether two numbers share a factor: some number from 2 up divides both. *)
let share_a_factor x y = List.exists (fun t -> x mod t = 0 && y mod t = 0) (range 2 (min x y))

let field_primes = [ (3, 2); (5, 2); (7, 3); (11, 2); (13, 2) ]

(* Every choice the grammar offers, form by form. *)
let () =
  List.iter
    (fun n ->
      offer "units_count" (string_of_int n);
      offer "zero_divisors_count" (string_of_int n);
      (* a square factor: some prime twice *)
      if List.exists (fun (_, e) -> e >= 2) (primes_of n) then offer "nilpotents" (string_of_int n))
    moduli;
  List.iter
    (fun m ->
      List.iter (fun n -> if m mod n <> 0 && n mod m <> 0 then offer "characteristic" (numbers [ m; n ])) (range 2 12))
    (range 2 12);
  List.iter
    (fun a ->
      List.iter
        (fun b ->
          if share_a_factor a b && a mod b <> 0 && b mod a <> 0 then begin
            offer "ideal_sum" (numbers [ a; b ]);
            offer "ideal_intersection" (numbers [ a; b ])
          end)
        (range 4 30))
    (range 4 30);
  List.iter (fun n -> offer "roots_of_one" (string_of_int n)) root_moduli;
  List.iter
    (fun p ->
      let all = range 0 (p - 1) and some = range 1 (p - 1) in
      List.iter
        (fun a ->
          List.iter
            (fun b ->
              if a + b >= 1 then
                List.iter
                  (fun c ->
                    List.iter
                      (fun shown ->
                        List.iter
                          (fun sign ->
                            each_pair offer "remainder" p
                              [ ("x^2", a); ("x", b); ("1", c); ("the number", shown); ("the sign", sign) ])
                          [ 0; 1 ])
                      some)
                  all)
            all)
        all)
    [ 5; 7; 11 ];
  List.iter
    (fun (p, d) ->
      offer "field_product: field" (numbers [ p; d ]);
      offer "field_inverse: field" (numbers [ p; d ]);
      let some = range 1 (p - 1) in
      List.iter
        (fun x ->
          List.iter
            (fun y ->
              offer "field_inverse" (numbers [ p; x; y ]);
              (* the four coordinates are free, so every two of them take
                 every pair of values *)
              each_pair
                (fun label _ -> offer label (numbers [ p; x; y ]))
                "field_product" p
                [ ("a", 0); ("b", 0); ("c", 0); ("e", 0) ])
            some)
        some)
    field_primes;
  List.iter
    (fun p ->
      List.iter
        (fun n ->
          List.iter (fun j -> List.iter (fun a -> offer "binomial_mod" (numbers [ p; n; j; a ])) (range 1 (p - 1))) (range 1 (n - 1)))
        (range 4 10))
    [ 3; 5; 7 ]

(* ---- The answer of each form, found again --------------------------------- *)

(* The right answer of a question, and the answer of each mistake its form is
   open to, with whether that mistake may come to the right answer, all found
   again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let p = q.Rhema_engine.prompt in
  match kind q with
  | "units_count" -> (
      match numbers_of 1 units_pattern p with
      | [ n ] ->
          if not (promised n) then failwith "the modulus is not the p^a q^b of the header";
          note "units_count" (string_of_int n);
          (* the grammar's line for zero_counted leaves this answer as it is *)
          (Whole (units n), [])
      | _ -> failwith "a number was expected")
  | "zero_divisors_count" -> (
      match numbers_of 1 zero_divisors_pattern p with
      | [ n ] ->
          if not (promised n) then failwith "the modulus is not the p^a q^b of the header";
          note "zero_divisors_count" (string_of_int n);
          let count = killed_from 1 n in
          if units n + count + 1 <> n then failwith "the units, the zero divisors and 0 do not make up the ring";
          (Whole count, [ ("zero_counted", Whole (killed_from 0 n), false) ])
      | _ -> failwith "a number was expected")
  | "characteristic" -> (
      match numbers_of 2 characteristic_pattern p with
      | [ m; n ] ->
          if m mod n = 0 || n mod m = 0 then failwith "one of the two moduli divides the other";
          note "characteristic" (numbers [ m; n ]);
          let steps = characteristic m n in
          (* the product is the characteristic exactly when the moduli share
             no factor *)
          if (steps = m * n) = share_a_factor m n then failwith "the product of the moduli is the characteristic, or is not, against their common factor";
          (Whole steps, [ ("orders_multiplied", Whole (m * n), true) ])
      | _ -> failwith "two numbers were expected")
  | ("ideal_sum" | "ideal_intersection") as k -> (
      match numbers_of 2 (if k = "ideal_sum" then sum_pattern else intersection_pattern) p with
      | [ a; b ] ->
          if a mod b = 0 || b mod a = 0 then failwith "one of the two numbers divides the other";
          note k (numbers [ a; b ]);
          let sum = ideal_sum a b and intersection = ideal_intersection a b in
          if k = "ideal_sum" then (Whole sum, [ ("gcd_lcm_swapped", Whole intersection, false) ])
          else (Whole intersection, [ ("gcd_lcm_swapped", Whole sum, false) ])
      | _ -> failwith "two numbers were expected")
  | "roots_of_one" -> (
      match numbers_of 1 roots_pattern p with
      | [ n ] ->
          note "roots_of_one" (string_of_int n);
          if units n = n - 1 then failwith "the ring is a field";
          (Whole (square_roots_of_one n), [ ("degree_bound", Whole 2, true) ])
      | _ -> failwith "a number was expected")
  | "remainder" -> (
      match fields_of 5 remainder_pattern p with
      | [ prime; cubic; sign; shown; top ] ->
          let prime = int_of_string prime and shown = int_of_string shown and top = int_of_string top in
          if not (is_prime prime) then failwith "the modulus is not a prime";
          if top <> prime - 1 then failwith "the remainders do not end at p - 1";
          if shown > top then failwith "the number in the divisor is not below p";
          let f = read_cubic cubic in
          if Array.exists (fun k -> k < 0 || k > top) f then failwith "a coefficient is not below p";
          each_pair note "remainder" prime
            [ ("x^2", f.(2)); ("x", f.(1)); ("1", f.(0)); ("the number", shown); ("the sign", if sign = "-" then 0 else 1) ];
          (* x - r is x + (p - r) over Z_p *)
          let divisor = [| (if sign = "-" then prime - shown else shown); 1 |] in
          let _, left = divide prime f divisor in
          (* the wrong number put in: -r for x - r, and r for x + r *)
          let wrong = if sign = "-" then prime - shown else shown in
          (Whole left.(0), [ ("root_sign_lost", Whole (value_at prime f wrong), true) ])
      | _ -> failwith "five fields were expected")
  | "nilpotents" -> (
      match numbers_of 1 nilpotents_pattern p with
      | [ n ] ->
          if not (promised n) then failwith "the modulus is not the p^a q^b of the header";
          note "nilpotents" (string_of_int n);
          let count = nilpotents n in
          if count < 2 then failwith "0 is the only nilpotent element";
          let least = least_nilpotent n in
          if least <> List.fold_left (fun product (t, _) -> product * t) 1 (primes_of n) then
            failwith "the smallest nilpotent element is not the product of the primes";
          (Whole count, [ ("radical_given", Whole least, true) ])
      | _ -> failwith "a number was expected")
  | "field_product" -> (
      match fields_of 8 product_pattern p with
      | [ elements; prime; d; a; b; c; e; top ] ->
          let prime = int_of_string prime and d = int_of_string d in
          let a = int_of_string a and b = factor_of b and c = int_of_string c and e = factor_of e in
          check_field (int_of_string elements) prime d (int_of_string top);
          if List.exists (fun x -> x > prime - 1) [ a; b; c; e ] then failwith "a coordinate is not below p";
          note "field_product: field" (numbers [ prime; d ]);
          each_pair note "field_product" prime [ ("a", a); ("b", b); ("c", c); ("e", e) ];
          let product = multiply [| a; b |] [| c; e |] in
          (* the term in t^2 left out *)
          let short = Array.mapi (fun i x -> if i = 2 then 0 else x) product in
          let u, v = into_field prime d product and u', v' = into_field prime d short in
          if (u, v) <> field_product prime d (c, e) (a, b) then failwith "the product depends on the order";
          (Spot (u, v), [ ("square_dropped", Spot (u', v'), false) ])
      | _ -> failwith "eight fields were expected")
  | "field_inverse" -> (
      match fields_of 6 inverse_pattern p with
      | [ elements; prime; d; a; b; top ] -> (
          let prime = int_of_string prime and d = int_of_string d in
          let a = int_of_string a and b = factor_of b in
          check_field (int_of_string elements) prime d (int_of_string top);
          if a > prime - 1 || b > prime - 1 then failwith "a coordinate is not below p";
          note "field_inverse: field" (numbers [ prime; d ]);
          note "field_inverse" (numbers [ prime; a; b ]);
          let found = inverses prime d (a, b) in
          match found with
          | [ (u, v) ] -> (Spot (u, v), [ ("conjugate_only", Spot (residue prime a, residue prime (-b)), true) ])
          | _ -> failwith (Printf.sprintf "%d inverses, not one" (size found)))
      | _ -> failwith "six fields were expected")
  | "binomial_mod" -> (
      match fields_of 5 binomial_pattern p with
      | [ j; a; n; prime; top ] ->
          let j = power_of j and a = int_of_string a and n = int_of_string n in
          let prime = int_of_string prime and top = int_of_string top in
          if not (is_prime prime) then failwith "the modulus is not a prime";
          if top <> prime - 1 then failwith "the coefficients do not end at p - 1";
          if a > top then failwith "the number added to x is not below p";
          if j >= n then failwith "the power of x asked for is not below n";
          if n > 20 then failwith "a power out of reach";
          note "binomial_mod" (numbers [ prime; n; j; a ]);
          let reduced = power_with (multiply_modulo prime) [| a; 1 |] n in
          let over_the_integers = power_with multiply [| a; 1 |] n in
          (Whole reduced.(j), [ ("not_reduced", Whole over_the_integers.(j), true) ])
      | _ -> failwith "five fields were expected")
  | k -> failwith ("unknown kind " ^ k)

(* A form whose requirements turn many choices away comes up less often, and
   a choice it keeps one time in three less often still: the binomial
   coefficients that are multiples of p, at price 3, which therefore gets
   the most questions. *)
let questions_at cost = if cost = 1 then 35000 else if cost = 2 then 40000 else 170000

(* The mistakes the grammar declares, in its order, each described word for
   word. *)
let described =
  [ ("zero_counted", "counts 0 among the zero divisors");
    ("orders_multiplied", "multiplies the two moduli, where their least common multiple is enough");
    ( "gcd_lcm_swapped",
      "exchanges the two: the sum of two ideals goes with the greatest common divisor, the intersection with the least common multiple"
    );
    ("degree_bound", "gives two solutions, as a quadratic has at most over a field, where Z_n is not a field");
    ( "root_sign_lost",
      "takes the wrong sign for the number put in: dividing by x - r asks for the value at r, and by x + r at -r" );
    ("radical_given", "gives the smallest positive nilpotent element, the product of the primes, where their number is asked");
    ("square_dropped", "leaves out the term with the square of t, as if it were 0");
    ("conjugate_only", "gives the conjugate a - b t, without dividing by a^2 - d b^2");
    ("not_reduced", "leaves the number as it is over the integers, without reducing it modulo p") ]

let () =
  let base = load_file "rings_fields.rhm" in
  if base.Rhema_check.mistakes <> described then fail "the mistakes declared are not the nine of the header, in its order";
  let prices =
    [ ("units_count", 1); ("zero_divisors_count", 1); ("characteristic", 1); ("ideal_sum", 1); ("ideal_intersection", 1);
      ("roots_of_one", 2); ("remainder", 2); ("nilpotents", 2); ("field_product", 3); ("field_inverse", 3);
      ("binomial_mod", 3) ]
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
                  if not (has_shape k got) then
                    fail (Printf.sprintf "%s: the answer %s is not what the form asks for, for %S" k (show_answer got) p);
                  if got <> want then
                    fail (Printf.sprintf "%s: answer %s, found again %s, for %S" k (show_answer got) (show_answer want) p);
                  (* no coordinate of a point reaches 1000 *)
                  (match got with
                  | Spot (x, y) ->
                      if abs x >= 1000 || abs y >= 1000 then
                        fail (Printf.sprintf "%s: a coordinate of %s reaches 1000, for %S" k (show_answer got) p)
                  | Whole _ -> ());
                  (* a mistake that must change the answer and does not *)
                  List.iter
                    (fun (name, slip, may_coincide) ->
                      if slip = want && not may_coincide then
                        fail (Printf.sprintf "%s: %s gives the right answer %s, for %S" k name (show_answer want) p))
                    slips;
                  (* a mistake that comes to the right answer is not listed;
                     any other must not pass for the right answer with a
                     marker of one part in a thousand *)
                  let slips = List.filter_map (fun (name, slip, _) -> if slip = want then None else Some (name, slip)) slips in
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
                              if wrong <> slip then
                                fail
                                  (Printf.sprintf "%s: %s gives %s, found again %s, for %S" k m.mistake (show_answer wrong)
                                     (show_answer slip) p);
                              if wrong = got then fail (Printf.sprintf "%s: %s gives the right answer, for %S" k m.mistake p))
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
    [ ("zero_counted", "zero_divisors_count"); ("orders_multiplied", "characteristic"); ("gcd_lcm_swapped", "ideal_sum");
      ("gcd_lcm_swapped", "ideal_intersection"); ("degree_bound", "roots_of_one"); ("root_sign_lost", "remainder");
      ("radical_given", "nilpotents"); ("square_dropped", "field_product"); ("conjugate_only", "field_inverse");
      ("not_reduced", "binomial_mod") ]
  in
  List.iter
    (fun (mistake, k) -> if not (Hashtbl.mem made (mistake, k)) then fail (Printf.sprintf "%s never listed on %s" mistake k))
    forms;
  Hashtbl.iter
    (fun (mistake, k) () -> if not (List.mem (mistake, k) forms) then fail (Printf.sprintf "%s is listed on %s" mistake k))
    made;
  (* every choice the grammar offers came up, and nothing else *)
  let sorted table = List.sort compare (Hashtbl.fold (fun key () keys -> key :: keys) table []) in
  List.iter
    (fun (label, what) -> if not (Hashtbl.mem asked (label, what)) then fail (label ^ ": never asked with " ^ what))
    (sorted offered);
  List.iter
    (fun (label, what) -> if not (Hashtbl.mem offered (label, what)) then fail (label ^ ": asked with " ^ what))
    (sorted asked);
  if !failures = 0 then print_endline "Rhema rings_fields tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d rings_fields test(s) failed." !failures);
    exit 1
  end
