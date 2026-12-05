(* Independent checks for generating_functions.rhm. Every question is matched
   against the whole sentence of its form and its numbers are read back from
   it. The function is then read a second time, as LaTeX, by a reader that
   knows nothing of the forms: a fraction with a polynomial on top and a
   polynomial or a row of bracketed factors, each with its power, underneath;
   e to a polynomial; or a bracketed polynomial to a power. The two readings
   must agree, and the answer is found from the function by real arithmetic
   on power series cut off after x^n, with exact fractions whose whole
   numbers cannot wrap round, never by the closed formulas the grammar uses
   (a^n, the binomial coefficients, n - j + 1, a^n / n!, the quotient of
   partial fractions, min(n, 2m - n) + 1, n / c rounded down plus 1,
   (n + 1) a^n, the sum over the fives, the recurrence written out to a_5,
   inclusion and exclusion):

   every fraction   the reciprocal of each factor underneath is found by the
                    usual recurrence (the product with the factor is 1, so
                    each coefficient is minus the sum of the earlier ones
                    times the coefficients of the factor), the reciprocals
                    are multiplied by convolution, each as often as its
                    power says, and the result is multiplied by the series
                    of the top. The series is then multiplied back by every
                    factor and must give the top again.
   e^(a x)          the defining series, term by term: each term is the one
                    before it times a x and divided by its number.
   (1 + ... + x^m)^k  the polynomial as printed (the dots filled in) is
                    multiplied by itself by convolution.

   Where a form counts something, it is also counted directly, and the two
   must agree:

   power_coefficient   the rows of k numbers from 0 on that add up to n,
                       tried one number at a time.
   two_geometric       the sum of a^i b^(n - i), as the comment says.
   bounded_square      the pairs of numbers from 0 to m with the sum n, every
                       pair tried.
   two_coins           the ways to pay n with coins of 1 and of c: every
                       number of each coin from 0 to n is tried.
   three_coins         the same with coins of 1, 2 and 5.
   bounded_cube        the triples of numbers from 0 to m with the sum n,
                       every triple tried.
   rational_recurrence the recurrence of the comment is really run from a_0
                       and a_1 and must give the coefficient of the long
                       division.

   The promises of the comments are tried on every question as the promises
   they are: a^n; C(n + k - 1, k - 1), from Pascal's triangle by additions;
   n - j + 1; a^n / n!; (b^(n + 1) - a^(n + 1)) / (b - a); n + 1 pairs up to
   n = m and 2m - n + 1 after it, with n from m - 1 to 2m - 1; one way for
   each number of the larger coin, from none to as many as go into n;
   (n + 1) a^n; for each number of fives as many ways as there are numbers
   of twos that go into what is left, none included, with at most 6 fives;
   all the triples less three times those with one given number above m plus
   three times those with two, and no triple with all three above m. Every
   answer is a whole number except that of e^(a x), which is a fraction (and
   is whole only for e^(2x) and e^(4x) at x^2).

   The mistakes are found again from what their descriptions say the student
   does:

   sign_dropped        the series of 1 / (1 - |a| x), by the same division.
   power_as_product    a times n.
   wrong_lower_index   the entry (n + k - 1, k) of Pascal's triangle.
   one_not_taken       the entry (n + k, k - 1).
   shift_ignored       the coefficient of x^n in 1 / (1 - x)^2, the top
                       left out.
   shift_added         the coefficient of x^(n + j) there.
   factorial_forgotten the terms of the series of e^(a x) built without the
                       division: each is the one before it times a x.
   power_forgotten     a times the coefficient of x^n in e^x.
   coefficients_multiplied, coefficients_added
                       the coefficients of x^n in the two geometric series,
                       each found by division, multiplied or added.
   unbounded           the same product with 1 / (1 - x) in place of each
                       bounded factor; it is also counted as the pairs or
                       triples of numbers from 0 to n.
   one_correction_only every triple of numbers from 0 on with the sum n is
                       written out; those with the first number above m are
                       taken off, then those with the second, then those
                       with the third. It must be the coefficient in
                       (1 - 3 x^(m + 1)) / (1 - x)^3.
   none_forgotten      the ways to pay that use at least one larger coin,
                       counted; it must be the coefficient in
                       x^c / ((1 - x)(1 - x^c)).
   factor_forgotten    the coefficient in 1 / (1 - a x), which times n + 1
                       must be the answer.
   index_not_raised    n times that coefficient.
   largest_factor_forgotten
                       the series with the last factor underneath left out;
                       it must count the ways to pay with coins of 1 and 2.
   ones_forgotten      for every number of fives that can be used, the ways
                       with that many fives less one, added up.
   numerator_ignored   the same division with the constant alone on top.
   signs_kept          the recurrence run with the numbers that stand at x
                       and at x^2 underneath, signs and all; it must be the
                       series of the same top over 1 + p x + q x^2.

   A mistake that comes to the right answer is not listed, and the suite
   pins where: sign_dropped where a is positive or n even; power_as_product
   for 1 / (1 - 2x) at x^2; wrong_lower_index where n = k; unbounded where n
   is at most m; one_correction_only where n is at most 2m + 1 (no triple
   has two numbers above m); numerator_ignored where there is no x on top,
   and for 1 - x + x^2 at x^3 and 1 - 2x + 2x^2 at x^4, where the series of
   the reciprocal has a 0 one place earlier; signs_kept at 24 of the 945
   questions of its form. Every other mistake changes every question of its
   form. The mistakes that are listed stand in the order of their
   declarations, each described word for word.

   What WeBWorK needs: a whole answer is written so that no other whole
   number passes for it, so a mistaken answer need only be another number
   and, below 1000, more than 0.2% away; the fraction of e^(a x) must be more
   than 1% away from each of its mistakes. Both are tried on every question
   and, at start-up, on every choice of numbers the grammar offers. There is
   no formula, vector or set among the answers.

   For every question: there is one blank, the context is Numeric, the answer
   is one number. Every kind must come up at its price and at no other, the
   budget must be spent, the grammar's own budget must give a question of
   price 2, and a budget outside 1 to 3 must give no question.

   What each form is asked with is pinned: every choice must come up, and
   nothing else. 1 / (1 - a x) has a = 2, 3, 4, 5, -2 or -3 and n from 2 to
   6; 1 / (1 - x)^k has k from 2 to 5 and n from 3 to 10; x^j / (1 - x)^2 has
   j from 1 to 4 and n from 6 to 15; e^(a x) has a and n from 2 to 5; the two
   geometric series have a < b from 1 to 4 and n from 2 to 6; the square has
   m from 3 to 9 and n from m - 1 to 2m - 1; the two coins have c from 2 to 5
   and n from 6 to 30; 1 / (1 - a x)^2 has a from 2 to 4 and n from 2 to 6;
   the three coins have n from 10 to 30; the quadratic has p from 1 to 3, q
   from -2 to 3 but not 0, c from 1 to 3, d from -3 to 3 and n from 3 to 5;
   the cube has m from 2 to 6 and n from 3 to 3m - 2. The weights of the
   forms are not pinned. *)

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
let numbers values = String.concat " " (List.map string_of_int values)

(* A result is worked out once for each question it is asked of, and kept. *)
let remembered work =
  let known = Hashtbl.create 64 in
  fun key ->
    match Hashtbl.find_opt known key with
    | Some result -> result
    | None ->
        let result = work key in
        Hashtbl.replace known key result;
        result

(* ---- Exact arithmetic ---- *)

(* Whole numbers that are not allowed to wrap round: a sum or a product that
   does not fit the 63 bits is refused. *)
let too_large () = failwith "a number too large to be kept exact"

let plus a b =
  let sum = a + b in
  if a >= 0 = (b >= 0) && sum >= 0 <> (a >= 0) then too_large () else sum

let times a b =
  if a = 0 || b = 0 then 0
  else if a = min_int || b = min_int then too_large ()
  else
    let product = a * b in
    if product / b <> a then too_large () else product

let rec common_divisor a b = if b = 0 then abs a else common_divisor b (a mod b)

(* A fraction in lowest terms, with its bottom positive: equal fractions are
   equal as records. *)
type fraction = { top : int; bottom : int }

let fraction top bottom =
  if bottom = 0 then failwith "a division by zero";
  if top = min_int || bottom = min_int then too_large ();
  let sign = if bottom < 0 then -1 else 1 in
  let divisor = common_divisor top bottom in
  { top = sign * top / divisor; bottom = sign * bottom / divisor }

let of_whole n = fraction n 1
let zero = of_whole 0
let one = of_whole 1
let sum a b = fraction (plus (times a.top b.bottom) (times b.top a.bottom)) (times a.bottom b.bottom)
let negative a = fraction (-a.top) a.bottom
let difference a b = sum a (negative b)
let product a b = fraction (times a.top b.top) (times a.bottom b.bottom)
let over a b = fraction (times a.top b.bottom) (times a.bottom b.top)
let is_whole a = a.bottom = 1
let size_of a = fraction (abs a.top) a.bottom
let less a b = times a.top b.bottom < times b.top a.bottom
let shown a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom

(* A power by repeated multiplication. *)
let rec power base exponent =
  if exponent < 0 then failwith "a negative power" else if exponent = 0 then 1 else times base (power base (exponent - 1))

let rec factorial n = if n <= 1 then 1 else times n (factorial (n - 1))

(* The entry of row n of Pascal's triangle at place k, by additions alone. *)
let pascal =
  let known = Hashtbl.create 512 in
  let rec entry n k =
    if k < 0 || k > n then 0
    else if k = 0 || k = n then 1
    else
      match Hashtbl.find_opt known (n, k) with
      | Some found -> found
      | None ->
          let found = plus (entry (n - 1) (k - 1)) (entry (n - 1) k) in
          Hashtbl.replace known (n, k) found;
          found
  in
  fun n k ->
    if n < 0 || n > 60 then failwith "a row of Pascal's triangle out of reach";
    entry n k

(* Whether WeBWorK tells a mistaken answer from the right one. A right answer
   that is a whole number is written so that no other whole number passes for
   it, with a relative tolerance below 1000: the mistake must be another
   number and, below 1000, more than 0.2% away. Any other answer is compared
   to one part in a thousand, and the mistake must be more than 1% away. *)
let told_apart right slip =
  slip <> right
  &&
  let gap = size_of (difference slip right) and size = size_of right in
  if is_whole right then size.top >= 1000 || less size (product (of_whole 500) gap)
  else less size (product (of_whole 100) gap)

(* ---- Power series, cut off after a power of x ---- *)

(* A polynomial is the list of its coefficients, the constant first, the
   last one not 0. A series is the array of its coefficients up to the power
   it is cut off after. *)
let series_of order polynomial =
  if order < 0 then failwith "a series cut off before its constant";
  let coefficients = Array.of_list polynomial in
  Array.init (order + 1) (fun i -> if i < Array.length coefficients then of_whole coefficients.(i) else zero)

(* The product of two series: the coefficient of x^n is the sum of the
   products of the coefficients whose powers add up to n. *)
let multiplied a b =
  if Array.length a <> Array.length b then failwith "series cut off at different powers";
  Array.init (Array.length a) (fun n ->
      let total = ref zero in
      for i = 0 to n do
        total := sum !total (product a.(i) b.(n - i))
      done;
      !total)

(* The reciprocal of a series whose constant is 1: its product with the
   series is 1, so its constant is 1 and each later coefficient is minus the
   sum of the earlier ones times the coefficients of the series. *)
let reciprocal a =
  if a.(0) <> one then failwith "a reciprocal of a series whose constant is not 1";
  let b = Array.make (Array.length a) zero in
  b.(0) <- one;
  for n = 1 to Array.length a - 1 do
    let total = ref zero in
    for i = 1 to n do
      total := sum !total (product a.(i) b.(n - i))
    done;
    b.(n) <- negative !total
  done;
  b

(* A series multiplied by itself as often as a power says. *)
let rec raised a exponent =
  if exponent < 0 then failwith "a negative power of a series"
  else if exponent = 0 then series_of (Array.length a - 1) [ 1 ]
  else multiplied a (raised a (exponent - 1))

(* The series of e^(a x) from its definition, the sum of (a x)^k / k!: each
   term is the one before it times a x and divided by its number. With
   `divided` off the division is left out. *)
let exponential ?(divided = true) order a =
  let terms = Array.make (order + 1) one in
  for k = 1 to order do
    let next = product terms.(k - 1) (of_whole a) in
    terms.(k) <- (if divided then over next (of_whole k) else next)
  done;
  terms

(* ---- The function, as it is printed ---- *)

type shape =
  | Quotient of int list * (int list * int) list
      (* a polynomial on top; underneath, factors that are polynomials, each
         with its power *)
  | Exponential of int list  (* e to a polynomial *)
  | Raised of int list * int  (* a polynomial to a power *)

let is_digit character = character >= '0' && character <= '9'

(* A positive whole number as it is written: digits, the first not 0. *)
let written_number text =
  if text = "" || text.[0] = '0' || not (String.for_all is_digit text) then failwith ("not a number as it is written: " ^ text);
  int_of_string text

(* A power as it is written after x or after a bracket: nothing, ^ and one
   digit, or ^ and a number in braces. A power of 0 or 1 is never written. *)
let written_power text =
  let length = String.length text in
  if text = "" then 1
  else begin
    let exponent =
      if length = 2 && text.[0] = '^' && is_digit text.[1] then written_number (String.sub text 1 1)
      else if length >= 4 && text.[0] = '^' && text.[1] = '{' && text.[length - 1] = '}' then
        written_number (String.sub text 2 (length - 3))
      else failwith ("not a power as it is written: " ^ text)
    in
    if exponent < 2 then failwith "a power of 1 written out";
    exponent
  end

(* One term of a polynomial, without its sign: a number, or x with a power,
   or a number before x with a power. A 1 before x is never written. The
   result is the coefficient and the power. *)
let term_of text =
  match String.index_opt text 'x' with
  | None -> (written_number text, 0)
  | Some at ->
      let before = String.sub text 0 at and after = String.sub text (at + 1) (String.length text - at - 1) in
      let coefficient = if before = "" then 1 else written_number before in
      if before <> "" && coefficient = 1 then failwith "a 1 written before x";
      (coefficient, written_power after)

(* A polynomial as it is printed: terms with " + " or " - " between them,
   the powers rising. Dots stand for the powers left out between two powers
   one after the other, each with the coefficient 1, and the next power
   printed, with the coefficient 1 too; they must stand for a term at least. *)
let polynomial_of text =
  let rec signed sign = function
    | Str.Text term :: rest -> (
        (sign, term)
        ::
        (match rest with
        | [] -> []
        | Str.Delim sign :: rest -> signed (if sign = " + " then 1 else -1) rest
        | Str.Text _ :: _ -> failwith "two terms without a sign between them"))
    | _ -> failwith "a sign without a term"
  in
  let place (placed, dots) (sign, term) =
    if term = "\\cdots" then begin
      if dots || sign <> 1 then failwith "dots out of place";
      match placed with
      | (second, 1) :: (first, 1) :: _ when second = first + 1 -> (placed, true)
      | _ -> failwith "dots that do not follow two powers one after the other"
    end
    else begin
      let coefficient, exponent = term_of term in
      match placed with
      | (last, _) :: _ when dots ->
          if sign <> 1 || coefficient <> 1 || exponent < last + 2 then failwith "dots that stand for no term";
          (((exponent, 1) :: List.rev_map (fun between -> (between, 1)) (range (last + 1) (exponent - 1))) @ placed, false)
      | (last, _) :: _ when exponent <= last -> failwith "the powers do not rise"
      | _ -> ((exponent, sign * coefficient) :: placed, false)
    end
  in
  match List.fold_left place ([], false) (signed 1 (Str.full_split (Str.regexp " [-+] ") text)) with
  | _, true -> failwith "dots at the end"
  | [], _ -> failwith "no term"
  | ((degree, _) :: _ as placed), false ->
      List.init (degree + 1) (fun exponent -> match List.assoc_opt exponent placed with Some c -> c | None -> 0)

(* What stands in the braces that open at a place, and the place after them. *)
let braced text start =
  let length = String.length text in
  if start >= length || text.[start] <> '{' then failwith "a brace was expected";
  let rec close at depth =
    if at >= length then failwith "a brace is not closed"
    else if text.[at] = '{' then close (at + 1) (depth + 1)
    else if text.[at] = '}' then if depth = 0 then at else close (at + 1) (depth - 1)
    else close (at + 1) depth
  in
  let finish = close (start + 1) 0 in
  (String.sub text (start + 1) (finish - start - 1), finish + 1)

(* What stands underneath: one polynomial, or bracketed polynomials one
   after another, each with a power after it or none. *)
let factors_of text =
  let length = String.length text in
  if text <> "" && text.[0] = '(' then begin
    let rec factors at =
      if at = length then []
      else if text.[at] <> '(' then failwith "a bracket was expected"
      else
        match String.index_from_opt text at ')' with
        | None -> failwith "a bracket is not closed"
        | Some finish ->
            let next = match String.index_from_opt text finish '(' with Some next -> next | None -> length in
            (polynomial_of (String.sub text (at + 1) (finish - at - 1)), written_power (String.sub text (finish + 1) (next - finish - 1)))
            :: factors next
    in
    factors 0
  end
  else [ (polynomial_of text, 1) ]

(* The function of a question, read from its LaTeX with no knowledge of the
   forms. *)
let function_of text =
  let length = String.length text in
  let starts prefix = String.length text >= String.length prefix && String.sub text 0 (String.length prefix) = prefix in
  if starts "\\frac{" then begin
    let top, after = braced text 5 in
    let underneath, finish = braced text after in
    if finish <> length then failwith "something stands after the fraction";
    Quotient (polynomial_of top, factors_of underneath)
  end
  else if starts "e^{" then begin
    let exponent, finish = braced text 2 in
    if finish <> length then failwith "something stands after the power of e";
    Exponential (polynomial_of exponent)
  end
  else if starts "\\left(" then begin
    let closing = "\\right)" in
    let rec find at =
      if at + String.length closing > length then failwith "a bracket is not closed"
      else if String.sub text at (String.length closing) = closing then at
      else find (at + 1)
    in
    let finish = find 6 in
    let after = finish + String.length closing in
    if after = length then failwith "a bracket to no power";
    let exponent = written_power (String.sub text after (length - after)) in
    Raised (polynomial_of (String.sub text 6 (finish - 6)), exponent)
  end
  else failwith "not a function of a known shape"

(* The series of a function, cut off after a power of x. A fraction is found
   by the reciprocals of its factors, multiplied together and by the top;
   then the series is multiplied back by every factor and must give the top
   again. *)
let series order = function
  | Quotient (top, factors) ->
      let top = series_of order top in
      let found =
        List.fold_left
          (fun so_far (factor, exponent) -> multiplied so_far (raised (reciprocal (series_of order factor)) exponent))
          top factors
      in
      let back =
        List.fold_left (fun so_far (factor, exponent) -> multiplied so_far (raised (series_of order factor) exponent)) found factors
      in
      if back <> top then failwith "the series times what stands underneath does not give the top";
      found
  | Exponential [ 0; a ] -> exponential order a
  | Exponential _ -> failwith "e to something other than a number times x"
  | Raised (polynomial, exponent) -> raised (series_of order polynomial) exponent

let coefficient order shape = (series order shape).(order)

(* A coefficient that has to be a whole number. *)
let whole_coefficient order shape =
  let found = coefficient order shape in
  if is_whole found then found.top else failwith "a coefficient that is not a whole number"

(* ---- Counting directly ---- *)

(* The rows of a number of numbers from 0 to a largest that add up to a
   total, written out: every number is tried at every value. *)
let rows_adding =
  remembered (fun (count, largest, total) ->
      if count < 0 || count > 5 || largest > 30 then failwith "rows out of reach";
      let rec rows count =
        if count = 0 then [ [] ]
        else List.concat_map (fun first -> List.map (fun rest -> first :: rest) (rows (count - 1))) (range 0 largest)
      in
      List.filter (fun row -> List.fold_left ( + ) 0 row = total) (rows count))

(* The rows of k numbers from 0 on that add up to n, counted one number at a
   time: the first is tried at every value, then the rest. *)
let rec rows_from_zero count total =
  if count = 0 then if total = 0 then 1 else 0
  else List.fold_left (fun found first -> found + rows_from_zero (count - 1) (total - first)) 0 (range 0 total)

(* The ways to pay a sum with coins of given values, written out as the
   numbers of each coin: every number of each coin from 0 to the sum is
   tried. *)
let payments =
  remembered (fun (coins, total) ->
      if size coins > 3 || total > 40 || List.exists (fun coin -> coin < 1) coins then failwith "coins out of reach";
      let rec pay = function
        | [] -> [ [] ]
        | _ :: rest -> List.concat_map (fun count -> List.map (fun others -> count :: others) (pay rest)) (range 0 total)
      in
      List.filter (fun counts -> List.fold_left2 (fun paid coin count -> paid + (coin * count)) 0 coins counts = total) (pay coins))

(* The recurrence of a fraction (c + d x) / (1 + u x + v x^2), run as the
   student runs it who multiplies out: a_0 = c, a_1 = d + s c and a_n =
   s a_(n-1) + t a_(n-2). The right numbers are s = -u and t = -v. *)
let recurrence c d s t n =
  let rec from index earlier last = if index = n then last else from (index + 1) last (plus (times s last) (times t earlier)) in
  if n = 0 then c else from 1 c (plus d (times s c))

(* ---- What each form was asked with ---- *)

let asked : (string * int list, unit) Hashtbl.t = Hashtbl.create 2048
let note label what = Hashtbl.replace asked (label, what) ()

(* Every choice the grammar offers, form by form. *)
let offered =
  let pairs firsts seconds keep =
    List.concat_map (fun a -> List.filter_map (fun b -> if keep a b then Some [ a; b ] else None) seconds) firsts
  in
  let any _ _ = true in
  let before choices rows = List.concat_map (fun first -> List.map (fun rest -> first :: rest) rows) choices in
  [ ("geometric_coefficient", pairs [ 2; 3; 4; 5; -2; -3 ] (range 2 6) any);
    ("power_coefficient", pairs (range 2 5) (range 3 10) any);
    ("shifted_coefficient", pairs (range 1 4) (range 6 15) any);
    ("exponential_coefficient", pairs (range 2 5) (range 2 5) any);
    ("two_geometric", List.concat_map (fun n -> List.map (fun pair -> pair @ [ n ]) (pairs (range 1 4) (range 1 4) ( < ))) (range 2 6));
    ("bounded_square", pairs (range 3 9) (range 0 40) (fun m n -> n >= m - 1 && n <= (2 * m) - 1));
    ("two_coins", pairs (range 2 5) (range 6 30) any);
    ("squared_geometric", pairs (range 2 4) (range 2 6) any);
    ("three_coins", List.map (fun n -> [ n ]) (range 10 30));
    ( "rational_recurrence",
      before (range 1 3) (before [ -2; -1; 1; 2; 3 ] (before (range 1 3) (before (range (-3) 3) (List.map (fun n -> [ n ]) (range 3 5)))))
    );
    ("bounded_cube", pairs (range 2 6) (range 0 40) (fun m n -> n >= 3 && n <= (3 * m) - 2)) ]

(* ---- The answer of each form, found again ---- *)

let ones count = List.init count (fun _ -> 1)

(* x to a power, as a polynomial; and 1 - a x^power. *)
let x_to exponent = List.init (exponent + 1) (fun i -> if i = exponent then 1 else 0)
let one_less a exponent = List.init (exponent + 1) (fun i -> if i = 0 then 1 else if i = exponent then -a else 0)

(* The function that the numbers of a form stand for. The last number is
   always the power of x that is asked for. *)
let shape_of k values =
  match (k, values) with
  | "geometric_coefficient", [ a; _ ] -> Quotient ([ 1 ], [ (one_less a 1, 1) ])
  | "power_coefficient", [ exponent; _ ] -> Quotient ([ 1 ], [ (one_less 1 1, exponent) ])
  | "shifted_coefficient", [ j; _ ] -> Quotient (x_to j, [ (one_less 1 1, 2) ])
  | "exponential_coefficient", [ a; _ ] -> Exponential [ 0; a ]
  | "two_geometric", [ a; b; _ ] -> Quotient ([ 1 ], [ (one_less a 1, 1); (one_less b 1, 1) ])
  | "bounded_square", [ m; _ ] -> Raised (ones (m + 1), 2)
  | "two_coins", [ c; _ ] -> Quotient ([ 1 ], [ (one_less 1 1, 1); (one_less 1 c, 1) ])
  | "squared_geometric", [ a; _ ] -> Quotient ([ 1 ], [ (one_less a 1, 2) ])
  | "three_coins", [ _ ] -> Quotient ([ 1 ], [ (one_less 1 1, 1); (one_less 1 2, 1); (one_less 1 5, 1) ])
  | "rational_recurrence", [ p; q; c; d; _ ] -> Quotient ((if d = 0 then [ c ] else [ c; d ]), [ ([ 1; -p; -q ], 1) ])
  | "bounded_cube", [ m; _ ] -> Raised (ones (m + 1), 3)
  | _ -> failwith ("no function is known for " ^ k)

(* The right answer of a form with given numbers, and the answer of each of
   its mistakes in the order of their declarations, all found again. Where
   the form counts something, the count is made directly too; and the
   promises of the grammar's comments are tried. *)
let answers_of =
  remembered (fun (k, values) ->
      let promise condition what = if not condition then failwith ("the comment's promise does not hold: " ^ what) in
      let agree a b what = if a <> b then failwith (Printf.sprintf "%s: the series gives %d, the count %d" what a b) in
      let shape = shape_of k values in
      let whole_answer n = whole_coefficient n shape in
      let wholes right slips = (of_whole right, List.map (fun (name, slip) -> (name, of_whole slip)) slips) in
      match (k, values) with
      | "geometric_coefficient", [ a; n ] ->
          let right = whole_answer n in
          promise (right = power a n) "a^n";
          wholes right
            [ ("sign_dropped", whole_coefficient n (Quotient ([ 1 ], [ (one_less (abs a) 1, 1) ]))); ("power_as_product", times a n) ]
      | "power_coefficient", [ exponent; n ] ->
          let right = whole_answer n in
          agree right (rows_from_zero exponent n) "the rows of k numbers that add up to n";
          promise (right = pascal (n + exponent - 1) (exponent - 1)) "C(n + k - 1, k - 1)";
          wholes right
            [ ("wrong_lower_index", pascal (n + exponent - 1) exponent); ("one_not_taken", pascal (n + exponent) (exponent - 1)) ]
      | "shifted_coefficient", [ j; n ] ->
          let right = whole_answer n in
          let plain = Quotient ([ 1 ], [ (one_less 1 1, 2) ]) in
          promise (right = n - j + 1) "n - j + 1";
          promise (whole_coefficient n plain = n + 1) "the coefficient n + 1 of 1 / (1 - x)^2";
          wholes right [ ("shift_ignored", whole_coefficient n plain); ("shift_added", whole_coefficient (n + j) plain) ]
      | "exponential_coefficient", [ a; n ] ->
          let right = coefficient n shape in
          promise (right = fraction (power a n) (factorial n)) "a^n / n!";
          ( right,
            [ ("factorial_forgotten", (exponential ~divided:false n a).(n));
              ("power_forgotten", product (of_whole a) (exponential n 1).(n)) ] )
      | "two_geometric", [ a; b; n ] ->
          let right = whole_answer n in
          let first = whole_coefficient n (Quotient ([ 1 ], [ (one_less a 1, 1) ]))
          and second = whole_coefficient n (Quotient ([ 1 ], [ (one_less b 1, 1) ])) in
          agree right
            (List.fold_left (fun total i -> plus total (times (power a i) (power b (n - i)))) 0 (range 0 n))
            "the sum of a^i b^(n - i)";
          promise (times right (b - a) = power b (n + 1) - power a (n + 1)) "the quotient of the partial fractions";
          wholes right [ ("coefficients_multiplied", times first second); ("coefficients_added", plus first second) ]
      | "bounded_square", [ m; n ] ->
          let right = whole_answer n in
          let unbounded = whole_coefficient n (Quotient ([ 1 ], [ (one_less 1 1, 2) ])) in
          agree right (size (rows_adding (2, m, n))) "the pairs from 0 to m";
          agree unbounded (size (rows_adding (2, n, n))) "the pairs from 0 on";
          promise (right = if n <= m then n + 1 else (2 * m) - n + 1) "n + 1 pairs up to n = m, 2m - n + 1 after it";
          promise (n >= m - 1 && n <= (2 * m) - 1) "n from m - 1 to 2m - 1";
          wholes right [ ("unbounded", unbounded) ]
      | "two_coins", [ c; n ] ->
          let right = whole_answer n in
          let ways = payments ([ 1; c ], n) in
          let with_larger = count_if (fun counts -> List.nth counts 1 >= 1) ways in
          agree right (size ways) "the ways to pay";
          agree (whole_coefficient n (Quotient (x_to c, [ (one_less 1 1, 1); (one_less 1 c, 1) ]))) with_larger
            "the ways to pay with a larger coin at least";
          promise
            (List.sort compare (List.map (fun counts -> List.nth counts 1) ways) = range 0 (n / c))
            "one way for each number of the larger coin, from none to as many as go into n";
          wholes right [ ("none_forgotten", with_larger) ]
      | "squared_geometric", [ a; n ] ->
          let right = whole_answer n in
          let single = whole_coefficient n (Quotient ([ 1 ], [ (one_less a 1, 1) ])) in
          promise (right = times (n + 1) (power a n)) "(n + 1) a^n";
          promise (right = times (n + 1) single) "n + 1 times the coefficient of 1 / (1 - a x)";
          wholes right [ ("factor_forgotten", single); ("index_not_raised", times n single) ]
      | "three_coins", [ n ] ->
          let right = whole_answer n in
          let ways = payments ([ 1; 2; 5 ], n) in
          let fives = List.sort_uniq compare (List.map (fun counts -> List.nth counts 2) ways) in
          let with_fives j = count_if (fun counts -> List.nth counts 2 = j) ways in
          let without_last =
            match shape with
            | Quotient (top, factors) -> whole_coefficient n (Quotient (top, List.filteri (fun i _ -> i < size factors - 1) factors))
            | _ -> failwith "a fraction was expected"
          in
          agree right (size ways) "the ways to pay";
          agree without_last (size (payments ([ 1; 2 ], n))) "the ways to pay without the largest coin";
          promise
            (fives = range 0 (n / 5) && size fives <= 7 && List.for_all (fun j -> with_fives j = ((n - (5 * j)) / 2) + 1) fives)
            "for each number of fives, the numbers of twos that go into what is left";
          let one_fewer = List.fold_left (fun total j -> total + with_fives j - 1) 0 fives in
          agree
            (right - whole_coefficient n (Quotient ([ 1 ], [ (one_less 1 1, 1); (one_less 1 5, 1) ])))
            one_fewer "one way fewer for every number of fives";
          wholes right [ ("largest_factor_forgotten", without_last); ("ones_forgotten", one_fewer) ]
      | "rational_recurrence", [ p; q; c; d; n ] ->
          let right = whole_answer n in
          let kept = recurrence c d (-p) (-q) n in
          agree right (recurrence c d p q n) "the recurrence a_n = p a_(n-1) + q a_(n-2)";
          agree
            (whole_coefficient n (Quotient ((if d = 0 then [ c ] else [ c; d ]), [ ([ 1; p; q ], 1) ])))
            kept "the recurrence with the signs kept";
          wholes right [ ("numerator_ignored", whole_coefficient n (Quotient ([ c ], [ ([ 1; -p; -q ], 1) ]))); ("signs_kept", kept) ]
      | "bounded_cube", [ m; n ] ->
          let right = whole_answer n in
          let unbounded = whole_coefficient n (Quotient ([ 1 ], [ (one_less 1 1, 3) ])) in
          let all = rows_adding (3, n, n) in
          let above place = count_if (fun row -> List.nth row place > m) all in
          let two_above = count_if (fun row -> count_if (fun number -> number > m) row = 2) all in
          let corrected_once = size all - above 0 - above 1 - above 2 in
          agree right (size (rows_adding (3, m, n))) "the triples from 0 to m";
          agree unbounded (size all) "the triples from 0 on";
          agree
            (whole_coefficient n (Quotient (one_less 3 (m + 1), [ (one_less 1 1, 3) ])))
            corrected_once "the triples with one correction";
          promise (above 0 = above 1 && above 1 = above 2) "as many triples with each of the numbers above m";
          promise (List.for_all (fun row -> List.exists (fun number -> number <= m) row) all) "no triple has all three above m";
          promise (right = corrected_once + two_above) "all, less those with one above m, plus those with two";
          promise
            (size all = pascal (n + 2) 2
            && above 0 = (if n >= m + 1 then pascal (n - m + 1) 2 else 0)
            && two_above = if n >= (2 * m) + 2 then 3 * pascal (n - (2 * m)) 2 else 0)
            "the binomial coefficients of the three counts";
          wholes right [ ("unbounded", unbounded); ("one_correction_only", corrected_once) ]
      | _ -> failwith ("unknown kind " ^ k))

(* The mistakes of a form that leave the answer of a question as it is, so
   that the engine does not list them. signs_kept is not here: where it
   comes to the right answer follows no simple rule, and the start-up count
   pins it. *)
let unchanged k values =
  match (k, values) with
  | "geometric_coefficient", [ a; n ] ->
      (if a > 0 || n mod 2 = 0 then [ "sign_dropped" ] else []) @ if a = 2 && n = 2 then [ "power_as_product" ] else []
  | "power_coefficient", [ exponent; n ] -> if n = exponent then [ "wrong_lower_index" ] else []
  | "bounded_square", [ m; n ] -> if n <= m then [ "unbounded" ] else []
  | "bounded_cube", [ m; n ] ->
      (if n <= m then [ "unbounded" ] else []) @ if n <= (2 * m) + 1 then [ "one_correction_only" ] else []
  | "rational_recurrence", [ p; q; _; d; n ] ->
      if d = 0 || (p = 1 && q = -1 && n = 3) || (p = 2 && q = -2 && n = 4) then [ "numerator_ignored" ] else []
  | _ -> []

(* ---- Reading a question ---- *)

(* The pattern of a prompt is the whole sentence, with a group wherever a
   number stands. A number is written without a sign and without a leading
   zero; a 1 before x and a power of 1 are not written at all. *)
let words = Str.quote
let a_number = "\\([1-9][0-9]*\\)"
let a_sign = "\\([-+]\\)"

(* The groups of a pattern that fits the whole text: the first is the power
   of x asked for, the second the function. *)
let groups count pattern text =
  if Str.string_match (Str.regexp pattern) text 0 && Str.match_end () = String.length text then
    Array.init (count + 1) (fun n -> match Str.matched_group n text with found -> Some found | exception Not_found -> None)
  else failwith "the wording is not the expected one"

let sentence ?(of_series = true) written =
  words "Find the coefficient of [`x^{" ^ a_number ^ words "}`] in "
  ^ (if of_series then words "the power series of " else "")
  ^ words "[`" ^ "\\(" ^ written ^ "\\)" ^ words "`]."

(* The bracketed polynomial 1 + x + ... + x^m: written out in full up to
   x^3, with dots from x^4 on. *)
let bounded_row =
  "\\(" ^ words "1 + x + x^2" ^ "\\|" ^ words "1 + x + x^2 + x^3" ^ "\\|"
  ^ words "1 + x + x^2 + \\cdots + x^{" ^ a_number ^ words "}" ^ "\\)"

let patterns =
  [ ("geometric_coefficient", (4, sentence (words "\\frac{1}{1 " ^ a_sign ^ " " ^ a_number ^ words "x}")));
    ("power_coefficient", (3, sentence (words "\\frac{1}{(1 - x)^{" ^ a_number ^ words "}}")));
    ("shifted_coefficient", (4, sentence (words "\\frac{x" ^ "\\(" ^ words "^{" ^ a_number ^ words "}" ^ "\\)?" ^ words "}{(1 - x)^2}")));
    ("exponential_coefficient", (3, sentence (words "e^{" ^ a_number ^ words "x}")));
    ("two_geometric", (4, sentence (words "\\frac{1}{(1 - " ^ a_number ^ "?" ^ words "x)(1 - " ^ a_number ^ words "x)}")));
    ("bounded_square", (4, sentence ~of_series:false (words "\\left(" ^ bounded_row ^ words "\\right)^2")));
    ("two_coins", (3, sentence (words "\\frac{1}{(1 - x)(1 - x^{" ^ a_number ^ words "})}")));
    ("squared_geometric", (3, sentence (words "\\frac{1}{(1 - " ^ a_number ^ words "x)^2}")));
    ("three_coins", (2, sentence (words "\\frac{1}{(1 - x)(1 - x^2)(1 - x^5)}")));
    ( "rational_recurrence",
      ( 9,
        sentence
          (words "\\frac{" ^ a_number ^ "\\( " ^ a_sign ^ " " ^ a_number ^ "?x\\)?" ^ words "}{1 - " ^ a_number ^ "?x " ^ a_sign ^ " "
         ^ a_number ^ "?" ^ words "x^2}") ) );
    ("bounded_cube", (4, sentence ~of_series:false (words "\\left(" ^ bounded_row ^ words "\\right)^3"))) ]

(* The numbers of a question, read from its prompt alone, with the power of
   x asked for last; and the function as its LaTeX says. *)
let read k prompt =
  let count, pattern = match List.assoc_opt k patterns with Some found -> found | None -> failwith ("unknown kind " ^ k) in
  let found = groups count pattern prompt in
  let number at = match found.(at) with Some text -> int_of_string text | None -> failwith "a number is missing" in
  (* a number before x: left out where it is 1, and never written as 1 *)
  let before_x at =
    match found.(at) with None -> 1 | Some "1" -> failwith "a 1 written before x" | Some text -> int_of_string text
  in
  let minus at = match found.(at) with Some "-" -> true | Some "+" -> false | _ -> failwith "a sign is missing" in
  (* the largest power of the bracketed polynomial *)
  let bound () =
    match (found.(3), found.(4)) with
    | Some "1 + x + x^2", None -> 2
    | Some "1 + x + x^2 + x^3", None -> 3
    | Some _, Some m when int_of_string m >= 4 -> int_of_string m
    | _ -> failwith "the dots of the bracketed polynomial stand for no term"
  in
  let n = number 1 in
  let values =
    match k with
    | "geometric_coefficient" ->
        let a = number 4 in
        if a = 1 then failwith "a 1 written before x";
        [ (if minus 3 then a else -a); n ]
    | "power_coefficient" | "exponential_coefficient" | "two_coins" | "squared_geometric" ->
        if number 3 = 1 then failwith "a 1 written out";
        [ number 3; n ]
    | "shifted_coefficient" ->
        let j = match found.(3) with None -> 1 | Some _ -> number 4 in
        if j = 1 && found.(3) <> None then failwith "a power of 1 written out";
        [ j; n ]
    | "two_geometric" -> [ before_x 3; before_x 4; n ]
    | "bounded_square" | "bounded_cube" -> [ bound (); n ]
    | "three_coins" -> [ n ]
    | "rational_recurrence" ->
        let d = match found.(4) with None -> 0 | Some _ -> if minus 5 then -before_x 6 else before_x 6 in
        let q = if minus 8 then before_x 9 else -before_x 9 in
        [ before_x 7; q; number 3; d; n ]
    | _ -> failwith ("unknown kind " ^ k)
  in
  let written = match found.(2) with Some text -> text | None -> failwith "the function is missing" in
  (values, function_of written)

(* The right answer of a question and the answers of the mistakes of its
   form, found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let k = kind q in
  let values, written = read k q.Rhema_engine.prompt in
  if written <> shape_of k values then failwith "the function read from the LaTeX is not the one its numbers stand for";
  note k values;
  answers_of (k, values)

(* ---- The working of this file, tried on examples ---- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  let wholes list = Array.of_list (List.map of_whole list) in
  (* whole numbers and fractions *)
  expect "sums and products that fit" (plus 3 (-5) = -2 && times (-4) 6 = -24 && times 0 max_int = 0);
  expect "a sum or a product that does not fit is refused"
    (refused (fun () -> plus max_int 1)
    && refused (fun () -> plus min_int (-1))
    && refused (fun () -> times max_int 2)
    && refused (fun () -> times (1 lsl 40) (1 lsl 40))
    && refused (fun () -> times min_int (-1)));
  expect "fractions in lowest terms"
    (fraction 6 (-4) = fraction (-3) 2 && (fraction 6 (-4)).bottom = 2 && fraction 0 5 = zero && of_whole 3 = fraction 9 3);
  expect "a division by zero is refused" (refused (fun () -> fraction 1 0) && refused (fun () -> over one zero));
  expect "the four operations"
    (sum (fraction 1 2) (fraction 1 3) = fraction 5 6
    && difference (fraction 1 2) (fraction 1 3) = fraction 1 6
    && product (fraction 2 3) (fraction 9 4) = fraction 3 2
    && over (fraction 2 3) (fraction 4 9) = fraction 3 2
    && negative (fraction 1 2) = fraction (-1) 2
    && size_of (fraction (-7) 3) = fraction 7 3);
  expect "the order of fractions"
    (less (fraction 1 3) (fraction 1 2) && (not (less (fraction 1 2) (fraction 1 2))) && less (of_whole (-1)) zero);
  expect "fractions as they are shown" (shown (fraction 4 3) = "4/3" && shown (of_whole (-12)) = "-12");
  expect "powers and factorials"
    (power 2 10 = 1024 && power (-3) 3 = -27 && power 7 0 = 1 && List.map factorial (range 0 6) = [ 1; 1; 2; 6; 24; 120; 720 ]);
  expect "a power that does not fit is refused" (refused (fun () -> power 10 19) && refused (fun () -> power 2 (-1)));
  expect "Pascal's triangle"
    (List.map (pascal 6) (range 0 6) = [ 1; 6; 15; 20; 15; 6; 1 ] && pascal 14 4 = 1001 && pascal 5 7 = 0 && pascal 0 0 = 1);
  (* what WeBWorK tells apart *)
  expect "a whole answer and itself" (not (told_apart (of_whole 2000) (of_whole 2000)));
  expect "a whole answer and its neighbour"
    (told_apart (of_whole 2000) (of_whole 2001) && told_apart (of_whole 16) (of_whole 15) && told_apart (of_whole 256) (of_whole 255));
  expect "a whole answer and a neighbour too near"
    ((not (told_apart (of_whole 512) (of_whole 511)))
    && (not (told_apart (of_whole 500) (of_whole 501)))
    && told_apart (of_whole 499) (of_whole 500));
  expect "a whole answer 0 and another number" (told_apart zero one && told_apart zero (fraction 1 1000));
  expect "a fraction and a number within 1% of it"
    ((not (told_apart (fraction 201 2) (fraction 202 2)))
    && told_apart (fraction 201 2) (fraction 204 2)
    && told_apart (fraction 4 3) (fraction 1 3));
  (* series *)
  expect "the series of a polynomial" (series_of 3 [ 1; -2 ] = wholes [ 1; -2; 0; 0 ] && series_of 1 [ 1; 2; 3 ] = wholes [ 1; 2 ]);
  expect "a product of series"
    (multiplied (series_of 4 [ 1; 1 ]) (series_of 4 [ 1; -1; 1 ]) = wholes [ 1; 0; 0; 1; 0 ]
    && multiplied (series_of 2 [ 1; 2; 3 ]) (series_of 2 [ 4; 5; 6 ]) = wholes [ 4; 13; 28 ]);
  expect "series cut off at different powers are refused" (refused (fun () -> multiplied (series_of 2 [ 1 ]) (series_of 3 [ 1 ])));
  expect "the reciprocal of 1 - x" (reciprocal (series_of 5 [ 1; -1 ]) = wholes [ 1; 1; 1; 1; 1; 1 ]);
  expect "the reciprocal of 1 - x - x^2 gives the Fibonacci numbers"
    (reciprocal (series_of 9 [ 1; -1; -1 ]) = wholes [ 1; 1; 2; 3; 5; 8; 13; 21; 34; 55 ]);
  expect "the reciprocal of 1 + x^2" (reciprocal (series_of 6 [ 1; 0; 1 ]) = wholes [ 1; 0; -1; 0; 1; 0; -1 ]);
  expect "a reciprocal of a series whose constant is not 1 is refused"
    (refused (fun () -> reciprocal (series_of 3 [ 2; 1 ])) && refused (fun () -> reciprocal (series_of 3 [ 0; 1 ])));
  expect "a reciprocal of a reciprocal"
    (List.for_all
       (fun polynomial -> reciprocal (reciprocal (series_of 12 polynomial)) = series_of 12 polynomial)
       [ [ 1; -3 ]; [ 1; 2; -5 ]; [ 1; 0; 0; 0; 0; -1 ]; [ 1; -1; 1; -1 ] ]);
  expect "powers of series"
    (raised (series_of 5 [ 1; 1 ]) 5 = wholes (List.map (pascal 5) (range 0 5))
    && raised (series_of 3 [ 1; 1; 1 ]) 0 = wholes [ 1; 0; 0; 0 ]
    && raised (series_of 6 [ 1; 1; 1 ]) 3 = wholes [ 1; 3; 6; 7; 6; 3; 1 ]);
  expect "the series of e^x and of e^(2x)"
    (exponential 4 1 = [| one; one; fraction 1 2; fraction 1 6; fraction 1 24 |]
    && exponential 3 2 = [| one; of_whole 2; of_whole 2; fraction 4 3 |]
    && exponential ~divided:false 3 2 = wholes [ 1; 2; 4; 8 ]);
  expect "e^(a x) times e^(b x) is e^((a + b) x)"
    (List.for_all
       (fun (a, b) -> multiplied (exponential 8 a) (exponential 8 b) = exponential 8 (a + b))
       [ (1, 1); (2, 3); (5, -5); (-2, 4) ]);
  (* the function as it is printed *)
  expect "numbers and powers as they are written"
    (written_number "305" = 305 && refused (fun () -> written_number "05") && refused (fun () -> written_number "")
    && refused (fun () -> written_number "-3") && written_power "" = 1 && written_power "^2" = 2 && written_power "^{12}" = 12
    && refused (fun () -> written_power "^{1}") && refused (fun () -> written_power "^1") && refused (fun () -> written_power "^12")
    && refused (fun () -> written_power "2") && refused (fun () -> written_power "^{}"));
  expect "terms"
    (term_of "7" = (7, 0) && term_of "x" = (1, 1) && term_of "3x" = (3, 1) && term_of "x^2" = (1, 2) && term_of "12x^{10}" = (12, 10));
  expect "terms that are not written so are refused"
    (List.for_all (fun text -> refused (fun () -> term_of text)) [ "1x"; "x^{1}"; ""; "0x"; "x2"; "2y"; "x^{0}"; "3x^1"; "-2x" ]);
  expect "polynomials"
    (polynomial_of "1" = [ 1 ] && polynomial_of "1 - 2x" = [ 1; -2 ] && polynomial_of "1 + 3x" = [ 1; 3 ]
    && polynomial_of "x^{4}" = [ 0; 0; 0; 0; 1 ] && polynomial_of "3 - x" = [ 3; -1 ] && polynomial_of "1 - x - 2x^2" = [ 1; -1; -2 ]
    && polynomial_of "1 - 3x + x^2" = [ 1; -3; 1 ] && polynomial_of "1 - x^{5}" = [ 1; 0; 0; 0; 0; -1 ] && polynomial_of "2x" = [ 0; 2 ]);
  expect "polynomials with dots"
    (polynomial_of "1 + x + x^2 + \\cdots + x^{6}" = ones 7
    && polynomial_of "1 + x + x^2 + \\cdots + x^{4}" = ones 5
    && polynomial_of "1 + x + x^2 + x^3" = ones 4);
  expect "polynomials that are not written so are refused"
    (List.for_all
       (fun text -> refused (fun () -> polynomial_of text))
       [ ""; " - x"; "1 +  x"; "1 + "; "x + 1"; "1 + x + x"; "1 + x + x^2 + \\cdots + x^{2}"; "1 + x + x^2 + \\cdots + x^{3}";
         "1 + x + x^2 + \\cdots"; "1 + x^2 + \\cdots + x^{6}"; "1 + 2x + \\cdots + x^{6}"; "1 + x + x^2 - \\cdots + x^{6}";
         "1 + x + x^2 + \\cdots - x^{6}"; "1 + x + x^2 + \\cdots + 2x^{6}"; "1 + x + x^2 + \\cdots + \\cdots + x^{6}"; "1-x"; "1 - 1x" ]);
  expect "what stands in braces"
    (braced "{ab{c}d}e" 0 = ("ab{c}d", 8)
    && braced "x{}" 1 = ("", 3)
    && refused (fun () -> braced "{ab" 0)
    && refused (fun () -> braced "ab" 0));
  expect "factors"
    (factors_of "1 + 2x" = [ ([ 1; 2 ], 1) ]
    && factors_of "(1 - x)^{3}" = [ ([ 1; -1 ], 3) ]
    && factors_of "(1 - 2x)^2" = [ ([ 1; -2 ], 2) ]
    && factors_of "(1 - x)(1 - x^2)(1 - x^5)" = [ ([ 1; -1 ], 1); ([ 1; 0; -1 ], 1); ([ 1; 0; 0; 0; 0; -1 ], 1) ]
    && factors_of "(1 - x)^2(1 - 3x)" = [ ([ 1; -1 ], 2); ([ 1; -3 ], 1) ]);
  expect "factors that are not written so are refused"
    (List.for_all
       (fun text -> refused (fun () -> factors_of text))
       [ ""; "(1 - x"; "(1 - x)^{1}"; "(1 - x)2"; "(1 - x) (1 - 2x)"; "(1 - x)x"; "()" ]);
  expect "functions"
    (function_of "\\frac{1}{1 + 2x}" = Quotient ([ 1 ], [ ([ 1; 2 ], 1) ])
    && function_of "\\frac{x^{3}}{(1 - x)^2}" = Quotient ([ 0; 0; 0; 1 ], [ ([ 1; -1 ], 2) ])
    && function_of "\\frac{3 - 2x}{1 - 3x + x^2}" = Quotient ([ 3; -2 ], [ ([ 1; -3; 1 ], 1) ])
    && function_of "e^{5x}" = Exponential [ 0; 5 ]
    && function_of "\\left(1 + x + x^2 + \\cdots + x^{4}\\right)^3" = Raised (ones 5, 3)
    && function_of "\\left(1 + x + x^2\\right)^2" = Raised (ones 3, 2));
  expect "functions that are not written so are refused"
    (List.for_all
       (fun text -> refused (fun () -> function_of text))
       [ ""; "\\frac{1}{1 - x}x"; "\\frac{1}"; "\\frac{1}{1 - x"; "e^{2x}+"; "e^2x"; "\\left(1 + x\\right)"; "\\left(1 + x)^2";
         "\\left(1 + x\\right)^{1}"; "1 - x"; "\\sin{x}" ]);
  (* the series of whole functions, against expansions known otherwise *)
  let coefficients order shape = Array.to_list (series order shape) in
  expect "1 / (1 - 2x)" (coefficients 5 (function_of "\\frac{1}{1 - 2x}") = List.map of_whole [ 1; 2; 4; 8; 16; 32 ]);
  expect "1 / (1 + 3x)" (coefficients 3 (function_of "\\frac{1}{1 + 3x}") = List.map of_whole [ 1; -3; 9; -27 ]);
  expect "1 / (1 - x)^3 gives the triangular numbers"
    (coefficients 5 (function_of "\\frac{1}{(1 - x)^{3}}") = List.map of_whole [ 1; 3; 6; 10; 15; 21 ]);
  expect "x^2 / (1 - x)^2" (coefficients 5 (function_of "\\frac{x^{2}}{(1 - x)^2}") = List.map of_whole [ 0; 0; 1; 2; 3; 4 ]);
  expect "(1 + x) / (1 - x - x^2) gives the Lucas-like numbers 1, 2, 3, 5, 8"
    (coefficients 4 (function_of "\\frac{1 + x}{1 - x - x^2}") = List.map of_whole [ 1; 2; 3; 5; 8 ]);
  expect "1 / ((1 - x)(1 - 2x)) gives 2^(n + 1) - 1"
    (coefficients 5 (function_of "\\frac{1}{(1 - x)(1 - 2x)}") = List.map of_whole [ 1; 3; 7; 15; 31; 63 ]);
  expect "the ways to change up to 10 with coins of 1, 2 and 5"
    (coefficients 10 (function_of "\\frac{1}{(1 - x)(1 - x^2)(1 - x^5)}") = List.map of_whole [ 1; 1; 2; 2; 3; 4; 5; 6; 7; 8; 10 ]);
  expect "(1 + x + x^2)^2" (coefficients 4 (function_of "\\left(1 + x + x^2\\right)^2") = List.map of_whole [ 1; 2; 3; 2; 1 ]);
  expect "e to another polynomial is refused"
    (refused (fun () -> series 3 (Exponential [ 1; 2 ])) && refused (fun () -> series 3 (Exponential [ 0; 0; 1 ])));
  expect "a coefficient that is not whole is refused"
    (refused (fun () -> whole_coefficient 3 (Exponential [ 0; 2 ])) && whole_coefficient 2 (Exponential [ 0; 2 ]) = 2);
  (* counting *)
  expect "rows written out"
    (rows_adding (2, 2, 3) = [ [ 1; 2 ]; [ 2; 1 ] ]
    && size (rows_adding (3, 2, 3)) = 7
    && rows_adding (2, 3, 7) = []
    && rows_adding (0, 5, 0) = [ [] ]);
  expect "rows counted one number at a time"
    (rows_from_zero 2 4 = 5 && rows_from_zero 3 4 = 15 && rows_from_zero 0 0 = 1 && rows_from_zero 0 2 = 0
    && List.for_all
         (fun (count, total) -> rows_from_zero count total = size (rows_adding (count, total, total)))
         [ (1, 6); (2, 9); (3, 7); (4, 5) ]);
  expect "ways to pay"
    (payments ([ 1; 2 ], 4) = [ [ 0; 2 ]; [ 2; 1 ]; [ 4; 0 ] ]
    && size (payments ([ 1; 2; 5 ], 10)) = 10
    && size (payments ([ 2; 5 ], 3)) = 0
    && size (payments ([ 1; 5 ], 12)) = 3);
  expect "coins out of reach are refused" (refused (fun () -> payments ([ 0; 1 ], 3)) && refused (fun () -> payments ([ 1 ], 41)));
  expect "the recurrence run"
    (List.map (recurrence 1 0 1 1) (range 0 6) = [ 1; 1; 2; 3; 5; 8; 13 ]
    && List.map (recurrence 2 3 2 (-1)) (range 0 4) = [ 2; 7; 12; 17; 22 ]
    && recurrence 3 (-1) (-2) 2 3 = -54);
  expect "polynomials built"
    (x_to 0 = [ 1 ] && x_to 3 = [ 0; 0; 0; 1 ] && one_less 4 1 = [ 1; -4 ] && one_less 1 5 = [ 1; 0; 0; 0; 0; -1 ]
    && ones 3 = [ 1; 1; 1 ]);
  (* every choice of numbers the grammar offers: the answer is found, every
     mistake that changes it is far enough from it for WeBWorK, and the
     mistakes that leave it as it is are the ones this file says *)
  let kept_right = ref 0 and choices = ref 0 in
  List.iter
    (fun (k, rows) ->
      List.iter
        (fun values ->
          incr choices;
          let name = Printf.sprintf "%s with %s" k (numbers values) in
          match answers_of (k, values) with
          | exception Failure message -> fail (Printf.sprintf "%s: %s" name message)
          | right, slips ->
              if k <> "exponential_coefficient" && not (is_whole right) then fail (name ^ ": the answer is not a whole number");
              List.iter
                (fun (mistake, slip) ->
                  if slip <> right && not (told_apart right slip) then
                    fail (Printf.sprintf "%s: %s gives %s, too close to the answer %s" name mistake (shown slip) (shown right));
                  if mistake = "signs_kept" then begin
                    if slip = right then incr kept_right
                  end
                  else if (slip = right) <> List.mem mistake (unchanged k values) then
                    fail (Printf.sprintf "%s: %s gives %s, and the answer is %s" name mistake (shown slip) (shown right)))
                slips)
        rows)
    offered;
  expect "the number of choices offered" (!choices = 30 + 32 + 40 + 16 + 30 + 49 + 100 + 15 + 21 + 945 + 40);
  expect "signs_kept comes to the right answer in 24 questions" (!kept_right = 24);
  (* the promise of the header: the answer of e^(a x) is a fraction, whole
     for two questions only *)
  expect "the whole answers of e^(a x)"
    (List.filter (fun values -> is_whole (fst (answers_of ("exponential_coefficient", values)))) (List.assoc "exponential_coefficient" offered)
    = [ [ 2; 2 ]; [ 4; 2 ] ])

(* A number added to every seed, to try other questions. *)
let seed_offset = 0
let questions_at cost = if cost = 1 then 4000 else if cost = 2 then 8000 else 30000

let () =
  trials ();
  let base = load_file "generating_functions.rhm" in
  let prices =
    [ ("geometric_coefficient", 1); ("power_coefficient", 1); ("shifted_coefficient", 1); ("exponential_coefficient", 1);
      ("two_geometric", 2); ("bounded_square", 2); ("two_coins", 2); ("squared_geometric", 2); ("three_coins", 3);
      ("rational_recurrence", 3); ("bounded_cube", 3) ]
  in
  (* the description of each mistake, word for word *)
  let described =
    [ ("sign_dropped", "drops the minus sign of the number that x is multiplied by");
      ("power_as_product", "multiplies the number by n, where its n-th power is meant");
      ("wrong_lower_index", "chooses k of the n + k - 1, where k - 1 are to be chosen");
      ("one_not_taken", "chooses from n + k, without taking 1 off");
      ("shift_ignored", "ignores the power of x on top");
      ("shift_added", "adds the power of x on top to n, where it is to be taken off");
      ("factorial_forgotten", "leaves out the factorial underneath");
      ("power_forgotten", "does not raise the number to the power");
      ("coefficients_multiplied", "multiplies the coefficients of the two series");
      ("coefficients_added", "adds the coefficients of the two series");
      ("unbounded", "takes each factor to go on for ever, as 1 / (1 - x) does");
      ("one_correction_only", "takes off the ways with one factor too large, and does not put back those with two");
      ("none_forgotten", "forgets the way that uses none of the larger coins");
      ("factor_forgotten", "leaves out the factor n + 1");
      ("index_not_raised", "multiplies by n, where n + 1 is meant");
      ("largest_factor_forgotten", "leaves out the last factor underneath");
      ("ones_forgotten", "counts one way too few for every number of the largest coin");
      ("numerator_ignored", "ignores the term with x on top");
      ("signs_kept", "uses the numbers of the denominator with the signs they have there") ]
  in
  if size described <> 19 then fail "the header promises nineteen mistakes";
  let value_of = function
    | Rhema_engine.Num n -> Some (fraction n.Rhema_number.numerator n.Rhema_number.denominator)
    | _ -> None
  in
  let seen = Hashtbl.create 16 and made = Hashtbl.create 32 and left_out = Hashtbl.create 32 in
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
          match (value_of q.Rhema_engine.answer, q.Rhema_engine.answers) with
          | None, _ | _, ([] | _ :: _ :: _) -> fail (Printf.sprintf "%s: one number was expected as the answer of %S" k p)
          | Some got, [ only ] -> (
              if value_of only <> Some got then fail (Printf.sprintf "%s: the answer is not the one blank's, for %S" k p);
              (* every answer but that of e^(a x) is a whole number *)
              if k <> "exponential_coefficient" && not (is_whole got) then
                fail (Printf.sprintf "%s: the answer %s is not a whole number, for %S" k (shown got) p);
              match expected q with
              | exception e -> fail (Printf.sprintf "%s: %s for %S" k (Printexc.to_string e) p)
              | want, slips ->
                  if got <> want then fail (Printf.sprintf "%s: answer %s, recomputed %s, for %S" k (shown got) (shown want) p);
                  (* a mistake that comes to the right answer is not listed;
                     every other one is, in the order of the declarations *)
                  let changing = List.filter (fun (_, slip) -> slip <> want) slips in
                  List.iter
                    (fun (name, slip) ->
                      if slip = want then Hashtbl.replace left_out (name, k) ()
                      else if
                        (* a marker must not take the mistake for the answer *)
                        not (told_apart want slip)
                      then
                        fail (Printf.sprintf "%s: %s gives %s, too close to the answer %s, for %S" k name (shown slip) (shown want) p))
                    slips;
                  let listed = q.Rhema_engine.mistakes in
                  let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) listed in
                  if names <> List.map fst changing then
                    fail
                      (Printf.sprintf "%s: the mistakes listed are [%s], not [%s], for %S" k (String.concat ", " names)
                         (String.concat ", " (List.map fst changing))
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
                          match value_of value with
                          | Some wrong ->
                              if wrong <> slip then
                                fail
                                  (Printf.sprintf "%s: %s gives %s, recomputed %s, for %S" k m.mistake (shown wrong) (shown slip) p);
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
  let on_forms =
    [ ("sign_dropped", "geometric_coefficient"); ("power_as_product", "geometric_coefficient");
      ("wrong_lower_index", "power_coefficient"); ("one_not_taken", "power_coefficient"); ("shift_ignored", "shifted_coefficient");
      ("shift_added", "shifted_coefficient"); ("factorial_forgotten", "exponential_coefficient");
      ("power_forgotten", "exponential_coefficient"); ("coefficients_multiplied", "two_geometric");
      ("coefficients_added", "two_geometric"); ("unbounded", "bounded_square"); ("none_forgotten", "two_coins");
      ("factor_forgotten", "squared_geometric"); ("index_not_raised", "squared_geometric");
      ("largest_factor_forgotten", "three_coins"); ("ones_forgotten", "three_coins"); ("numerator_ignored", "rational_recurrence");
      ("signs_kept", "rational_recurrence"); ("unbounded", "bounded_cube"); ("one_correction_only", "bounded_cube") ]
  in
  List.iter
    (fun (mistake, k) -> if not (Hashtbl.mem made (mistake, k)) then fail (Printf.sprintf "%s never listed on %s" mistake k))
    on_forms;
  Hashtbl.iter
    (fun (mistake, k) () -> if not (List.mem (mistake, k) on_forms) then fail (Printf.sprintf "%s listed on %s" mistake k))
    made;
  (* and left out, where it comes to the right answer, on these forms alone *)
  let sometimes_right =
    [ ("sign_dropped", "geometric_coefficient"); ("power_as_product", "geometric_coefficient");
      ("wrong_lower_index", "power_coefficient"); ("unbounded", "bounded_square"); ("numerator_ignored", "rational_recurrence");
      ("signs_kept", "rational_recurrence"); ("unbounded", "bounded_cube"); ("one_correction_only", "bounded_cube") ]
  in
  List.iter
    (fun (mistake, k) ->
      if not (Hashtbl.mem left_out (mistake, k)) then fail (Printf.sprintf "%s never came to the right answer on %s" mistake k))
    sometimes_right;
  Hashtbl.iter
    (fun (mistake, k) () ->
      if not (List.mem (mistake, k) sometimes_right) then fail (Printf.sprintf "%s came to the right answer on %s" mistake k))
    left_out;
  (* every choice the grammar offers came up, and nothing else *)
  List.iter
    (fun (label, choices) ->
      List.iter
        (fun what -> if not (Hashtbl.mem asked (label, what)) then fail (label ^ ": never asked with " ^ numbers what))
        choices)
    offered;
  let offered_set = Hashtbl.create 2048 in
  List.iter (fun (label, choices) -> List.iter (fun what -> Hashtbl.replace offered_set (label, what) ()) choices) offered;
  Hashtbl.iter
    (fun (label, what) () ->
      if not (List.mem_assoc label offered) then fail ("nothing is known of what is offered for " ^ label)
      else if not (Hashtbl.mem offered_set (label, what)) then fail (label ^ ": asked with " ^ numbers what))
    asked;
  if !failures = 0 then print_endline "Rhema generating_functions tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d generating_functions test(s) failed." !failures);
    exit 1
  end
