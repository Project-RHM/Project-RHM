(* Independent checks for quadratic_residues.rhm. Every question is matched
   against the whole sentence of its form, the numbers are read back from it
   as they are printed, and the answer is found again by brute force over the
   residues: the squares modulo a prime are the numbers x * x for x = 1, ...,
   p - 1, written out; a congruence is solved by trying every x; a power is
   found by multiplying again and again. Nothing here uses Euler's criterion,
   the law of quadratic reciprocity, the rules for -1 and for 2, the count
   (p - 1) / 2, the rule for the square roots of 1 or the roots r and p - r
   that the grammar works with; where the grammar's comments promise one of
   these, it is tried against the brute force as the promise it is.

   other_root            every x from 0 to p - 1 is tried in x^2 = a: there
                         are two solutions, the number given is one of them
                         (as the prompt says), and the other is the answer.
                         The two add up to p, as the comment promises.
   symbol_product        the number N whose symbol is asked is a^i b^j for
                         one pair of powers i, j from 1 to 2, found by
                         trying the four; its symbol is 1 if N leaves the
                         remainder of one of the squares written out, and -1
                         if not. The two symbols the prompt states are found
                         in the same way and must be as stated; and the
                         symbol of the product is the product of the symbols,
                         as the comment promises.
   square_count          the numbers from 1 to p - 1 that stand in the list
                         of the squares are counted. They are half of them.
   smaller_root          every x from 1 to p - 1 is tried in x^2 = a: there
                         are two solutions and the smaller is the answer. As
                         the comment promises, its square is larger than p
                         and a is not the square of a whole number.
   squares_in_list       the five numbers (all different, from 2 to p - 1)
                         that stand in the list of the squares are counted.
   minus_one_primes,     the primes of the five (all different) are counted
   two_primes            in whose list of squares p - 1, or 2, stands. As the
                         comment promises, these are the primes that leave 1
                         on division by 4, or 1 or 7 on division by 8.
   reciprocity           the symbol of p modulo q from the squares modulo q
                         written out; the symbol of q modulo p that the
                         prompt states is found from the squares modulo p and
                         must be as stated. As the comment promises, the two
                         are equal unless both primes leave 3 on division by
                         4, and opposite then.
   criterion_value       a is multiplied by itself as many times as the
                         prompt says, reduced each time. The power printed is
                         half of p - 1, and the answer is 1 where a stands in
                         the list of the squares and p - 1 where it does not,
                         as the comment promises.
   quadratic_congruence  every x from 0 to p - 1 is tried in the congruence
                         as it is printed: there are two solutions, neither
                         of them 0, and the smaller is the answer. A middle
                         coefficient of 1 is not written out. The solutions
                         do not add up to p, and with the sign of the middle
                         coefficient changed they would be p - s and p - r,
                         as the comment promises.
   roots_of_one          every x from 0 to n - 1 is tried in x^2 = 1, and the
                         solutions are counted. As the comments promise, n
                         is not above 2000, has an odd prime in it and is not
                         a prime (by trial division); and, tried at start-up
                         for every number up to 2000, the count is the
                         product of the counts modulo the powers of the
                         primes in n, each counted by trying every x too.
   root_by_power         a is multiplied by itself as many times as the
                         prompt says, reduced each time. What the prompt
                         states is checked: the prime leaves 3 on division by
                         4, and the power it names of every square modulo the
                         prime is a square root of that square; the power is
                         a quarter of p + 1. The number given is a square
                         other than 1, and the answer is one of its two
                         square roots.

   Every modulus that is called a prime is tried by trial division.

   At start-up the working of this file is tried on examples, and each count
   against a second one that works in another way: the list of the squares
   against the search for a root of each number, the power by repeated
   multiplication against the power by repeated squaring, the factors against
   their product. The promises of the grammar's comments are tried there for
   every prime from 7 to 67, beyond the questions that happen to be drawn.

   The mistakes are found again from what their descriptions say the student
   does. inverse_given: the number that multiplied by the given solution
   leaves 1, found by trying every number; it does not apply where that is
   the given solution itself (1 and p - 1), and it is the right answer where
   the square of the given solution is p - 1. exponents_ignored: the product
   of the two stated symbols, once each; the right answer where the powers
   that are 2 stand on symbols that are 1. symbols_added: the stated symbols
   added, each as many times as its power says. zero_counted: the numbers
   from 0 to p - 1 that are the square of some number from 0 to p - 1 are
   counted. larger_given: the larger of the two solutions found.
   perfect_squares_only: the numbers of the list that are k * k for a whole
   number k are counted; the right answer where the list has no other
   squares. nonsquares_counted: the numbers of the list that stand not in
   the list of the squares. rule_inverted: the primes of the list for which
   the number is not a square. other_rule: the primes of the list for which
   the other number (2 for -1, -1 for 2) is a square; the right answer where
   the two counts agree. sign_forgotten: the stated symbol, where both
   primes leave 3 on division by 4; it does not apply elsewhere.
   always_flipped: the stated symbol with its sign changed, where one of the
   primes leaves 1 on division by 4; it does not apply elsewhere.
   fermat_assumed: the power p - 1 of the number, by repeated multiplication,
   which is 1; the right answer where the number is a square. sign_of_b:
   every x is tried in the congruence with the sign of the middle
   coefficient changed, and the smaller solution is given. two_always: 2;
   the right answer where there are two solutions. repeats_counted: n is
   split into primes by trial division, and a factor 2 is taken for every
   odd prime of the list, repeated ones too, times the number of square
   roots of 1 modulo the power of 2 in n (by trying every x); the right
   answer where no odd prime is repeated. two_as_prime: a factor 2 for every
   different prime that divides n, 2 among them; the right answer where n is
   odd or divisible by 4 and not by 8. exponent_doubled: the number is
   multiplied by itself twice as many times, which gives the number back.
   other_root_given: every x is tried in x^2 = a, and the solution that is
   not the answer is given.

   A mistake that comes to the right answer is not listed, and one that does
   not apply is not listed; the others are listed in the order of their
   declarations, each described word for word as the grammar declares it.
   Where each mistake is listed, where it is the right answer and where it
   does not apply is pinned kind by kind.

   Every answer is a whole number (a symbol is 1 or -1, a count may be 0),
   and the engine writes a whole number so that WeBWorK takes no other whole
   number for it; so a mistaken answer need only be another number and,
   below 1000, more than 0.2% away. No answer is above 66.

   For every question: there is one blank, the context is Numeric, the answer
   is one whole number, and the prompt is the text of the question. Every
   kind must come up at its price and at no other, the budget must be spent,
   the grammar's own budget must give a question of price 2, and a budget
   outside 1 to 3 must give no question.

   What each form is asked with is pinned: every choice must come up, and
   nothing else. other_root has every prime from 7 to 67 with every solution
   from 1 to p - 1; symbol_product every prime from 11 to 67 with every two
   different numbers of 2, 3, 5, 6, 7 in either order, and every two numbers
   with every two powers from 1 to 2; square_count every prime from 7 to 67;
   smaller_root every prime from 7 to 31 with every solution up to
   (p - 1) / 2 whose square is larger than p; squares_in_list the primes 11
   to 23 with every number from 2 to p - 1 at each of the five places;
   minus_one_primes and two_primes every prime from 7 to 67 at each of the
   five places; reciprocity every two different primes from 7 to 67 in
   either order; criterion_value every prime from 7 to 31 with every number
   from 2 to p - 2; quadratic_congruence every prime from 7 to 31 with every
   smaller solution from 1 to p - 2, with every middle and every last
   coefficient from 1 to p - 1, with solutions less than a third of the
   prime apart, less than two thirds and more, and for the primes 7 and 11
   every two solutions that do not add up to the prime (the 1372 pairs of
   all the primes are too many to wait for); roots_of_one every number
   2^e 3^a 5^b 7^c 11^d up to 2000 with e up to 3, a up to 2, the other
   powers up to 1 and an odd prime in it, the primes 3, 5, 7 and 11
   themselves left out; root_by_power the primes from 7 to 59 that leave 3
   on division by 4, with every square but 1. The weights of the forms are
   not pinned. *)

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
let numbers values = String.concat " " (List.map string_of_int values)
let all_different list = size (List.sort_uniq compare list) = size list

(* A list is made once for each number it is asked of, and kept. *)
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

(* ---- Arithmetic by brute force ---- *)

(* The remainder of a number, never negative. *)
let residue n modulus =
  if modulus < 1 then failwith "a modulus that is not positive";
  ((n mod modulus) + modulus) mod modulus

(* A prime has no divisor from 2 to the number before it. *)
let is_prime n = n >= 2 && List.for_all (fun divisor -> n mod divisor <> 0) (range 2 (n - 1))

let a_prime p = if not (is_prime p) then failwith (Printf.sprintf "%d is called a prime and is not one" p)

(* The squares modulo p, written out: x * x for x = 1, ..., p - 1, each
   remainder once. *)
let squares =
  remembered (fun p ->
      if p < 2 || p > 100 then failwith "a modulus out of reach";
      List.sort_uniq compare (List.map (fun x -> x * x mod p) (range 1 (p - 1))))

(* A number is a square modulo the prime p when its remainder stands in that
   list; a multiple of p does not, since no x * x there leaves 0. *)
let is_square a p = List.mem (residue a p) (squares p)

(* The Legendre symbol, for an odd prime and a number that is not a multiple
   of it. *)
let legendre a p =
  if p = 2 || not (is_prime p) then failwith (Printf.sprintf "a symbol modulo %d, which is not an odd prime" p);
  if residue a p = 0 then failwith (Printf.sprintf "the symbol of %d, a multiple of the prime %d" a p);
  if is_square a p then 1 else -1

(* A power modulo a number: the base is multiplied in once for each unit of
   the exponent, and the product reduced each time. *)
let power base exponent modulus =
  if exponent < 0 || exponent > 200 then failwith "a power out of reach";
  let product = ref (residue 1 modulus) in
  for _step = 1 to exponent do
    product := residue (!product * base) modulus
  done;
  !product

(* A power of whole numbers. *)
let rec raised base exponent = if exponent <= 0 then 1 else base * raised base (exponent - 1)

(* The numbers from 0 to n - 1 at which an expression is a multiple of n. *)
let solutions expression n = List.filter (fun x -> residue (expression x) n = 0) (range 0 (n - 1))

(* The primes a number is the product of, repeated ones too, by trial
   division from 2 upwards. *)
let factors n =
  if n < 1 then failwith "a number that is not positive";
  let rec split n divisor = if n = 1 then [] else if n mod divisor = 0 then divisor :: split (n / divisor) divisor else split n (divisor + 1) in
  split n 2

(* The number of square roots of 1 modulo n, by trying every x. *)
let roots_of_one =
  remembered (fun n ->
      if n < 1 || n > 5000 then failwith "a modulus out of reach";
      size (solutions (fun x -> (x * x) - 1) n))

let is_perfect_square n = List.exists (fun k -> k * k = n) (range 0 n)

(* ---- Reading a question ---- *)

(* The pattern of a prompt is the whole sentence, with a group wherever a
   number stands. A number is written without a sign and without a leading
   zero, and no form prints a number 0 of its own; a symbol is 1 or -1. *)
let words = Str.quote
let a_number = "\\([1-9][0-9]*\\)"
let a_symbol = "\\(1\\|-1\\)"
let five_numbers = String.concat ", " (List.init 5 (fun _ -> a_number))

let fields count pattern text =
  if Str.string_match (Str.regexp pattern) text 0 && Str.match_end () = String.length text then
    List.init count (fun n -> try Str.matched_group (n + 1) text with Not_found -> "")
  else failwith "the wording is not the expected one"

let numbers_of count pattern text = List.map int_of_string (fields count pattern text)

(* ---- What each form was asked with ---- *)

let noted : (string * string, unit) Hashtbl.t = Hashtbl.create 4096
let note topic choice = Hashtbl.replace noted (topic, choice) ()

(* The primes of the grammar, as its comments give them. *)
let primes_offered = List.filter is_prime (range 7 67)
let primes_to_31 = List.filter (fun p -> p <= 31) primes_offered
let list_primes = List.filter (fun p -> 11 <= p && p <= 23) primes_offered
let power_primes = List.filter (fun p -> p mod 4 = 3 && p <= 59) primes_offered
let symbol_numbers = [ 2; 3; 5; 6; 7 ]

(* How far apart two solutions are: 1 for less than a third of the prime, 2
   for less than two thirds, 3 for more. *)
let third_of_distance p = function
  | [ smaller; larger ] -> if 3 * (larger - smaller) < p then 1 else if 3 * (larger - smaller) < 2 * p then 2 else 3
  | _ -> failwith "two solutions were expected"

(* ---- The answer of each form, found again ---- *)

(* The right answer of a question and what each mistake its form is open to
   gives, in the order of the declarations, all found again from the prompt.
   A mistake that does not apply to the question gives nothing. *)
let expected (q : Rhema_engine.question) =
  let text = q.Rhema_engine.prompt in
  let k = kind q in
  match k with
  | "other_root" -> (
      match
        numbers_of 4
          (words "The number [`" ^ a_number ^ words "`] is one solution of [`x^2 \\equiv " ^ a_number ^ words " \\pmod{" ^ a_number
          ^ words "}`]. Find the other solution among [`0, 1, \\ldots, " ^ a_number ^ words "`].")
          text
      with
      | [ given; a; p; last ] -> (
          a_prime p;
          if last <> p - 1 then failwith "the numbers to look among do not end at p - 1";
          if given > p - 1 || a > p - 1 then failwith "a number is not reduced";
          (* what the prompt says of the number given *)
          if residue ((given * given) - a) p <> 0 then failwith "the number given is not a solution";
          match solutions (fun x -> (x * x) - a) p with
          | [ first; second ] when first = given || second = given ->
              let other = if first = given then second else first in
              (* the promise of the comment *)
              if given + other <> p then failwith "the two solutions do not add up to the prime";
              let inverse =
                match List.filter (fun x -> residue (given * x) p = 1) (range 0 (p - 1)) with
                | [ x ] -> x
                | _ -> failwith "the number given has not one inverse"
              in
              note "other_root: prime and solution given" (numbers [ p; given ]);
              (other, [ ("inverse_given", if inverse = given then None else Some inverse) ])
          | _ -> failwith "there are not two solutions, the number given among them")
      | _ -> failwith "four numbers were expected")
  | "symbol_product" -> (
      let symbol = words "\\left(\\frac{" ^ a_number ^ words "}{" ^ a_number ^ words "}\\right)" in
      match
        numbers_of 8
          (words "The Legendre symbols [`" ^ symbol ^ words " = " ^ a_symbol ^ words "`] and [`" ^ symbol ^ words " = " ^ a_symbol
          ^ words "`] are known. Find [`" ^ symbol ^ words "`].")
          text
      with
      | [ a; p; s; b; second_p; t; product; third_p ] -> (
          if second_p <> p || third_p <> p then failwith "the prime is not the same in the three symbols";
          a_prime p;
          if a = b then failwith "the two numbers are the same";
          (* what the prompt says of the two symbols *)
          if legendre a p <> s then failwith "the first symbol is not as stated";
          if legendre b p <> t then failwith "the second symbol is not as stated";
          let powers =
            List.concat_map
              (fun i -> List.filter_map (fun j -> if raised a i * raised b j = product then Some (i, j) else None) [ 1; 2 ])
              [ 1; 2 ]
          in
          match powers with
          | [ (i, j) ] ->
              let want = legendre product p in
              (* the promise of the comment *)
              if want <> raised s i * raised t j then failwith "the symbol of the product is not the product of the symbols";
              let added = List.fold_left ( + ) 0 (List.init i (fun _ -> s) @ List.init j (fun _ -> t)) in
              note "symbol_product: prime and numbers" (numbers [ p; a; b ]);
              note "symbol_product: numbers and powers" (numbers [ a; b; i; j ]);
              (want, [ ("exponents_ignored", Some (s * t)); ("symbols_added", Some added) ])
          | _ -> failwith "the number is not a product of powers 1 or 2 of the two numbers, in one way")
      | _ -> failwith "eight numbers were expected")
  | "square_count" -> (
      match
        numbers_of 2
          (words "How many of the numbers [`1, 2, \\ldots, " ^ a_number ^ words "`] are squares modulo the prime [`" ^ a_number ^ words "`]?")
          text
      with
      | [ last; p ] ->
          a_prime p;
          if last <> p - 1 then failwith "the numbers do not end at p - 1";
          let count = count_if (fun a -> is_square a p) (range 1 (p - 1)) in
          (* the promise of the comment *)
          if 2 * count <> p - 1 then failwith "the squares are not half of the numbers";
          let with_zero = count_if (fun a -> List.exists (fun x -> x * x mod p = a) (range 0 (p - 1))) (range 0 (p - 1)) in
          note "square_count: prime" (string_of_int p);
          (count, [ ("zero_counted", Some with_zero) ])
      | _ -> failwith "two numbers were expected")
  | "smaller_root" -> (
      match
        numbers_of 3
          (words "Find the smaller of the two solutions of [`x^2 \\equiv " ^ a_number ^ words " \\pmod{" ^ a_number
          ^ words "}`] among [`1, 2, \\ldots, " ^ a_number ^ words "`].")
          text
      with
      | [ a; p; last ] -> (
          a_prime p;
          if last <> p - 1 then failwith "the numbers to look among do not end at p - 1";
          if a > p - 1 then failwith "the number is not reduced";
          match List.filter (fun x -> x >= 1) (solutions (fun x -> (x * x) - a) p) with
          | [ smaller; larger ] ->
              (* the promises of the comment *)
              if smaller * smaller <= p then failwith "the square of the solution is not larger than the prime";
              if is_perfect_square a then failwith "the number is the square of a whole number";
              note "smaller_root: prime and solution" (numbers [ p; smaller ]);
              (smaller, [ ("larger_given", Some larger) ])
          | _ -> failwith "there are not two solutions")
      | _ -> failwith "three numbers were expected")
  | "squares_in_list" -> (
      match
        numbers_of 6
          (words "How many of the numbers [`" ^ five_numbers ^ words "`] are squares modulo the prime [`" ^ a_number ^ words "`]?")
          text
      with
      | [ a; b; c; d; e; p ] ->
          let list = [ a; b; c; d; e ] in
          a_prime p;
          if not (all_different list) then failwith "a number stands twice in the list";
          if List.exists (fun n -> n < 2 || n > p - 1) list then failwith "a number of the list is not from 2 to p - 1";
          let count = count_if (fun n -> is_square n p) list in
          List.iteri (fun place n -> note "squares_in_list: prime, place and number" (numbers [ p; place + 1; n ])) list;
          ( count,
            [ ("perfect_squares_only", Some (count_if is_perfect_square list));
              ("nonsquares_counted", Some (count_if (fun n -> not (is_square n p)) list)) ] )
      | _ -> failwith "six numbers were expected")
  | "minus_one_primes" | "two_primes" -> (
      match
        fields 6
          (words "For how many of the primes [`" ^ five_numbers ^ words "`] is [`" ^ "\\(-1\\|2\\)" ^ words "`] a square modulo the prime?")
          text
      with
      | [ a; b; c; d; e; what ] ->
          let list = List.map int_of_string [ a; b; c; d; e ] in
          List.iter a_prime list;
          if not (all_different list) then failwith "a prime stands twice in the list";
          if (k = "minus_one_primes") <> (what = "-1") then failwith "the number asked about is not that of the kind";
          let asked = int_of_string what in
          let other = if asked = -1 then 2 else -1 in
          let count = count_if (fun p -> is_square asked p) list in
          (* the promises of the comment *)
          List.iter
            (fun p ->
              if is_square (-1) p <> (p mod 4 = 1) then failwith "-1 is not a square exactly for a prime that leaves 1 on division by 4";
              if is_square 2 p <> (p mod 8 = 1 || p mod 8 = 7) then
                failwith "2 is not a square exactly for a prime that leaves 1 or 7 on division by 8")
            list;
          List.iteri (fun place p -> note (k ^ ": place and prime") (numbers [ place + 1; p ])) list;
          ( count,
            [ ("rule_inverted", Some (count_if (fun p -> not (is_square asked p)) list));
              ("other_rule", Some (count_if (fun p -> is_square other p) list)) ] )
      | _ -> failwith "five primes and a number were expected")
  | "reciprocity" -> (
      let symbol = words "\\left(\\frac{" ^ a_number ^ words "}{" ^ a_number ^ words "}\\right)" in
      match
        numbers_of 7
          (words "The primes [`" ^ a_number ^ words "`] and [`" ^ a_number ^ words "`] have [`" ^ symbol ^ words " = " ^ a_symbol
          ^ words "`]. Use the law of quadratic reciprocity to find [`" ^ symbol ^ words "`].")
          text
      with
      | [ p; q; upper; lower; known; asked_upper; asked_lower ] ->
          a_prime p;
          a_prime q;
          if p = q then failwith "the two primes are the same";
          if upper <> q || lower <> p then failwith "the symbol stated is not that of the second prime modulo the first";
          if asked_upper <> p || asked_lower <> q then failwith "the symbol asked is not that of the first prime modulo the second";
          (* what the prompt says of the symbol *)
          if legendre q p <> known then failwith "the symbol is not as stated";
          let want = legendre p q in
          let both = p mod 4 = 3 && q mod 4 = 3 in
          (* the promise of the comment *)
          if want <> if both then -known else known then failwith "the law of quadratic reciprocity does not hold";
          note "reciprocity: primes" (numbers [ p; q ]);
          (want, [ ("sign_forgotten", if both then Some known else None); ("always_flipped", if both then None else Some (-known)) ])
      | _ -> failwith "seven numbers were expected")
  | "criterion_value" -> (
      match
        numbers_of 4
          (words "Find the number among [`0, 1, \\ldots, " ^ a_number ^ words "`] that [`" ^ a_number ^ words "^{" ^ a_number
          ^ words "}`] is congruent to modulo the prime [`" ^ a_number ^ words "`].")
          text
      with
      | [ last; a; exponent; p ] ->
          a_prime p;
          if last <> p - 1 then failwith "the numbers to look among do not end at p - 1";
          if 2 * exponent <> p - 1 then failwith "the power is not half of p - 1";
          let want = power a exponent p in
          (* the promise of the comment *)
          if want <> if is_square a p then 1 else p - 1 then failwith "the power is not 1 for a square and p - 1 for another number";
          note "criterion_value: prime and number" (numbers [ p; a ]);
          (want, [ ("fermat_assumed", Some (power a (p - 1) p)) ])
      | _ -> failwith "four numbers were expected")
  | "quadratic_congruence" -> (
      match
        fields 4
          (words "Find the smaller of the two solutions of [`x^2 + " ^ a_number ^ "?" ^ words "x + " ^ a_number ^ words " \\equiv 0 \\pmod{"
          ^ a_number ^ words "}`] among [`0, 1, \\ldots, " ^ a_number ^ words "`].")
          text
      with
      | [ middle; last_coefficient; p; last ] -> (
          if middle = "1" then failwith "a middle coefficient of 1 is written out";
          let middle = if middle = "" then 1 else int_of_string middle in
          let last_coefficient = int_of_string last_coefficient and p = int_of_string p and last = int_of_string last in
          a_prime p;
          if last <> p - 1 then failwith "the numbers to look among do not end at p - 1";
          if middle > p - 1 || last_coefficient > p - 1 then failwith "a coefficient is not reduced";
          match
            ( solutions (fun x -> (x * x) + (middle * x) + last_coefficient) p,
              solutions (fun x -> (x * x) - (middle * x) + last_coefficient) p )
          with
          | [ smaller; larger ], [ wrong_smaller; wrong_larger ] ->
              (* the promises of the comment *)
              if smaller = 0 then failwith "0 is a solution";
              if smaller + larger = p then failwith "the solutions add up to the prime";
              if wrong_smaller <> p - larger || wrong_larger <> p - smaller then
                failwith "with the sign of the middle coefficient wrong the solutions are not p - s and p - r";
              note "quadratic_congruence: prime and smaller solution" (numbers [ p; smaller ]);
              note "quadratic_congruence: prime and third of the distance" (numbers [ p; third_of_distance p [ smaller; larger ] ]);
              note "quadratic_congruence: prime and middle coefficient" (numbers [ p; middle ]);
              note "quadratic_congruence: prime and last coefficient" (numbers [ p; last_coefficient ]);
              if p <= 11 then note "quadratic_congruence: prime and solutions" (numbers [ p; smaller; larger ]);
              (smaller, [ ("larger_given", Some larger); ("sign_of_b", Some wrong_smaller) ])
          | _ -> failwith "there are not two solutions, with either sign of the middle coefficient")
      | _ -> failwith "four numbers were expected")
  | "roots_of_one" -> (
      match
        numbers_of 2
          (words "How many solutions has [`x^2 \\equiv 1 \\pmod{" ^ a_number ^ words "}`] among [`0, 1, \\ldots, " ^ a_number ^ words "`]?")
          text
      with
      | [ n; last ] ->
          if last <> n - 1 then failwith "the numbers to look among do not end at n - 1";
          let primes = factors n in
          let odd_primes = List.filter (fun prime -> prime <> 2) primes in
          (* the promises of the comments *)
          if n > 2000 then failwith "the number is above 2000";
          if odd_primes = [] then failwith "the number has no odd prime in it";
          if is_prime n then failwith "the number is a prime, not a composite number";
          let two_part = raised 2 (count_if (fun prime -> prime = 2) primes) in
          let want = roots_of_one n in
          note "roots_of_one: number" (string_of_int n);
          ( want,
            [ ("two_always", Some 2); ("repeats_counted", Some (raised 2 (size odd_primes) * roots_of_one two_part));
              ("two_as_prime", Some (raised 2 (size (List.sort_uniq compare primes)))) ] )
      | _ -> failwith "two numbers were expected")
  | "root_by_power" -> (
      match
        numbers_of 5
          (words "The prime [`" ^ a_number
          ^ words "`] leaves [`3`] on division by [`4`], so for a square [`a`] modulo it the power [`a^{"
          ^ a_number
          ^ words "}`] is a square root of [`a`]. Find the number among [`0, 1, \\ldots, "
          ^ a_number ^ words "`] that [`" ^ a_number ^ words "^{" ^ a_number ^ words "}`] is congruent to.")
          text
      with
      | [ p; exponent; last; a; again ] -> (
          a_prime p;
          if last <> p - 1 then failwith "the numbers to look among do not end at p - 1";
          if again <> exponent then failwith "the power asked is not the power named";
          (* what the prompt says of the prime and of the power *)
          if p mod 4 <> 3 then failwith "the prime does not leave 3 on division by 4";
          if 4 * exponent <> p + 1 then failwith "the power is not a quarter of p + 1";
          List.iter
            (fun square ->
              let root = power square exponent p in
              if root * root mod p <> square then failwith "the power named is not a square root of every square")
            (squares p);
          (* the promise of the comment on the number *)
          if a > p - 1 || a = 1 || not (is_square a p) then failwith "the number is not a square other than 1";
          let want = power a exponent p in
          match List.filter (fun x -> x <> want) (solutions (fun x -> (x * x) - a) p) with
          | [ other ] ->
              let doubled = power a (2 * exponent) p in
              (* what the description of the mistake says *)
              if doubled <> a then failwith "twice the power does not give the number back";
              note "root_by_power: prime and number" (numbers [ p; a ]);
              (want, [ ("exponent_doubled", Some doubled); ("other_root_given", Some other) ])
          | _ -> failwith "the answer is not one of two square roots of the number")
      | _ -> failwith "five numbers were expected")
  | k -> failwith ("unknown kind " ^ k)

(* ---- The kinds, their prices and their mistakes ---- *)

(* Each kind with its price and, in the order of the declarations, the
   mistakes it is open to; with each mistake, what it comes to in one
   question or another. *)
let listed = "listed"
let right_answer = "the right answer"
let no_use = "does not apply"

let kinds =
  [ ("other_root", 1, [ ("inverse_given", [ listed; right_answer; no_use ]) ]);
    ("symbol_product", 1, [ ("exponents_ignored", [ listed; right_answer ]); ("symbols_added", [ listed ]) ]);
    ("square_count", 1, [ ("zero_counted", [ listed ]) ]);
    ("smaller_root", 2, [ ("larger_given", [ listed ]) ]);
    ("squares_in_list", 2, [ ("perfect_squares_only", [ listed; right_answer ]); ("nonsquares_counted", [ listed ]) ]);
    ("minus_one_primes", 2, [ ("rule_inverted", [ listed ]); ("other_rule", [ listed; right_answer ]) ]);
    ("two_primes", 2, [ ("rule_inverted", [ listed ]); ("other_rule", [ listed; right_answer ]) ]);
    ("reciprocity", 2, [ ("sign_forgotten", [ listed; no_use ]); ("always_flipped", [ listed; no_use ]) ]);
    ("criterion_value", 2, [ ("fermat_assumed", [ listed; right_answer ]) ]);
    ("quadratic_congruence", 3, [ ("larger_given", [ listed ]); ("sign_of_b", [ listed ]) ]);
    ( "roots_of_one",
      3,
      [ ("two_always", [ listed; right_answer ]); ("repeats_counted", [ listed; right_answer ]); ("two_as_prime", [ listed; right_answer ]) ] );
    ("root_by_power", 3, [ ("exponent_doubled", [ listed ]); ("other_root_given", [ listed ]) ]) ]

let lookup k = List.find_opt (fun (name, _, _) -> name = k) kinds

(* The description of each mistake, word for word, in the order of the
   declarations. *)
let said =
  [ ("inverse_given", "gives the inverse of the root, not its negative");
    ("exponents_ignored", "multiplies the two symbols once each, whatever the powers");
    ("symbols_added", "adds the symbols where they are to be multiplied");
    ("zero_counted", "counts 0 among the squares");
    ("larger_given", "gives the larger of the two solutions");
    ("perfect_squares_only", "counts only the perfect squares of whole numbers");
    ("nonsquares_counted", "counts the numbers that are not squares");
    ("rule_inverted", "turns the rule round, and counts the other primes");
    ("other_rule", "uses the rule that belongs to the other number");
    ("sign_forgotten", "takes the two symbols to be equal, though both primes leave 3 on division by 4");
    ("always_flipped", "changes the sign, though one of the primes leaves 1 on division by 4");
    ("fermat_assumed", "gives 1, as Fermat's theorem does for the power p - 1");
    ("sign_of_b", "takes the sum of the solutions to be the middle coefficient, without the minus sign");
    ("two_always", "says two, as for a prime");
    ("repeats_counted", "counts a prime once for each time it divides the number");
    ("two_as_prime", "counts 2 as one more prime, like the odd ones");
    ("exponent_doubled", "uses the power (p + 1) / 2, which gives the number back");
    ("other_root_given", "gives the other square root") ]

let declared_order = List.map fst said

(* ---- The working of this file, tried on examples ---- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  let every list condition = List.for_all condition list in
  (* the arithmetic *)
  expect "remainders" (residue 17 5 = 2 && residue (-1) 7 = 6 && residue (-14) 7 = 0 && residue 0 3 = 0);
  expect "a modulus of 0 is refused" (refused (fun () -> residue 3 0));
  expect "the primes up to 70"
    (List.filter is_prime (range (-3) 70) = [ 2; 3; 5; 7; 11; 13; 17; 19; 23; 29; 31; 37; 41; 43; 47; 53; 59; 61; 67 ]);
  expect "the primes of the grammar"
    (primes_offered = [ 7; 11; 13; 17; 19; 23; 29; 31; 37; 41; 43; 47; 53; 59; 61; 67 ]
    && primes_to_31 = [ 7; 11; 13; 17; 19; 23; 29; 31 ]
    && list_primes = [ 11; 13; 17; 19; 23 ]
    && power_primes = [ 7; 11; 19; 23; 31; 43; 47; 59 ]);
  expect "a number that is not a prime is refused" (refused (fun () -> a_prime 49) && not (refused (fun () -> a_prime 47)));
  expect "the squares modulo 7, 11 and 13"
    (squares 7 = [ 1; 2; 4 ] && squares 11 = [ 1; 3; 4; 5; 9 ] && squares 13 = [ 1; 3; 4; 9; 10; 12 ]);
  expect "a modulus out of reach is refused" (refused (fun () -> squares 101) && refused (fun () -> squares 1));
  expect "squares and other numbers"
    (is_square 2 7 && is_square 9 7 && is_square (-3) 7 && (not (is_square 3 7)) && (not (is_square 0 7)) && not (is_square 14 7));
  expect "some symbols" (legendre 2 7 = 1 && legendre 3 7 = -1 && legendre (-1) 13 = 1 && legendre (-1) 7 = -1 && legendre 72 41 = 1);
  expect "a symbol of a multiple of the prime, or modulo another number, is refused"
    (refused (fun () -> legendre 14 7) && refused (fun () -> legendre 3 9) && refused (fun () -> legendre 3 2));
  expect "some powers" (power 2 10 1000 = 24 && power 3 0 7 = 1 && power 5 3 13 = 8 && power 7 12 47 = 17 && power 4 1 1 = 0);
  expect "a power out of reach is refused" (refused (fun () -> power 2 (-1) 7) && refused (fun () -> power 2 201 7));
  expect "powers of whole numbers" (raised 2 5 = 32 && raised 7 0 = 1 && raised (-1) 3 = -1 && raised (-1) 2 = 1);
  expect "solutions by trying"
    (solutions (fun x -> (x * x) - 1) 8 = [ 1; 3; 5; 7 ]
    && solutions (fun x -> (x * x) + (6 * x) + 5) 11 = [ 6; 10 ]
    && solutions (fun x -> (x * x) - 3) 7 = []
    && solutions (fun _ -> 0) 3 = [ 0; 1; 2 ]);
  expect "factors" (factors 360 = [ 2; 2; 2; 3; 3; 5 ] && factors 1 = [] && factors 97 = [ 97 ] && factors 1980 = [ 2; 2; 3; 3; 5; 11 ]);
  expect "a number below 1 has no factors" (refused (fun () -> factors 0));
  expect "the factors of a number are primes and give it back"
    (every (range 1 2000) (fun n ->
         let primes = factors n in
         every primes is_prime && List.fold_left ( * ) 1 primes = n && List.sort compare primes = primes));
  expect "perfect squares"
    (List.filter is_perfect_square (range 0 30) = [ 0; 1; 4; 9; 16; 25 ]);
  expect "numbers that are all different" (all_different [ 3; 1; 2 ] && (not (all_different [ 3; 1; 3 ])) && all_different []);
  expect "the square roots of 1" (List.map roots_of_one [ 1; 2; 3; 4; 8; 12; 15; 16; 24; 105 ] = [ 1; 1; 2; 2; 4; 4; 4; 4; 8; 8 ]);
  (* the power by repeated multiplication against the power by repeated
     squaring *)
  let rec by_squaring base exponent modulus =
    if exponent = 0 then 1 mod modulus
    else
      let half = by_squaring base (exponent / 2) modulus in
      let square = half * half mod modulus in
      if exponent mod 2 = 1 then square * base mod modulus else square
  in
  expect "the powers, found twice"
    (every [ 7; 12; 31; 59; 67 ] (fun modulus ->
         every (range 0 (modulus - 1)) (fun base -> every (range 0 70) (fun exponent -> power base exponent modulus = by_squaring base exponent modulus))));
  (* what WeBWorK tells apart *)
  expect "a whole answer and itself" (not (told_apart 16 16));
  expect "a whole answer and another" (told_apart 16 15 && told_apart 1 (-1) && told_apart 0 1 && told_apart 66 65 && told_apart 2000 2001);
  expect "a whole answer and a neighbour too near" (not (told_apart 512 511));
  (* the promises of the grammar's comments, for every prime it uses *)
  List.iter
    (fun p ->
      let name what = Printf.sprintf "%s modulo %d" what p in
      let numbers = range 1 (p - 1) in
      (* the list of the squares against the search for a root of each number *)
      expect (name "the squares, found twice")
        (every (range 0 (p - 1)) (fun a -> is_square a p = List.exists (fun x -> x * x mod p = a) numbers));
      expect (name "half of the numbers are squares") (2 * count_if (fun a -> is_square a p) numbers = p - 1);
      expect (name "the two solutions r and p - r")
        (every numbers (fun r -> solutions (fun x -> (x * x) - (r * r)) p = List.sort compare [ r; p - r ]));
      expect (name "a number that is not a square has no root")
        (every numbers (fun a -> is_square a p || solutions (fun x -> (x * x) - a) p = []));
      expect (name "the symbol of a product")
        (every numbers (fun a -> every numbers (fun b -> legendre (a * b) p = legendre a p * legendre b p)));
      expect (name "Euler's criterion")
        (every numbers (fun a -> power a ((p - 1) / 2) p = if is_square a p then 1 else p - 1));
      expect (name "Fermat's theorem") (every numbers (fun a -> power a (p - 1) p = 1));
      expect (name "the rule for -1") (is_square (-1) p = (p mod 4 = 1));
      expect (name "the rule for 2") (is_square 2 p = (p mod 8 = 1 || p mod 8 = 7));
      List.iter
        (fun q ->
          if q <> p then
            expect
              (Printf.sprintf "the law of quadratic reciprocity for %d and %d" p q)
              (legendre p q = if p mod 4 = 3 && q mod 4 = 3 then -legendre q p else legendre q p))
        primes_offered;
      if p mod 4 = 3 then begin
        expect (name "the power (p + 1) / 4 of a square is a square root of it")
          (every (squares p) (fun a ->
               let root = power a ((p + 1) / 4) p in
               root * root mod p = a && is_square root p));
        expect (name "the power (p + 1) / 2 of a square is the square") (every (squares p) (fun a -> power a ((p + 1) / 2) p = a))
      end;
      (* the inverse of a number is the number itself for 1 and p - 1 alone,
         and its negative where its square is p - 1 *)
      expect (name "numbers that are their own inverses") (List.filter (fun r -> r * r mod p = 1) numbers = [ 1; p - 1 ]))
    primes_offered;
  (* the square roots of 1: two modulo a power of an odd prime, one modulo
     2, two modulo 4, four modulo a higher power of 2, and the counts
     multiplied for numbers without common factors *)
  List.iter
    (fun prime ->
      let rec powers_of value = if value > 2000 then [] else value :: powers_of (value * prime) in
      List.iter (fun value -> expect (Printf.sprintf "the square roots of 1 modulo %d" value) (roots_of_one value = 2)) (powers_of prime))
    [ 3; 5; 7; 11 ];
  expect "the square roots of 1 modulo the powers of 2"
    (List.map roots_of_one [ 1; 2; 4; 8; 16; 32; 64; 1024 ] = [ 1; 1; 2; 4; 4; 4; 4; 4 ]);
  expect "the square roots of 1 modulo a product"
    (every (range 1 2000) (fun n ->
         let primes = factors n in
         let parts = List.map (fun prime -> raised prime (count_if (fun other -> other = prime) primes)) (List.sort_uniq compare primes) in
         roots_of_one n = List.fold_left (fun product part -> product * roots_of_one part) 1 parts))

(* A number added to every seed, to try other questions. *)
let seed_offset = 0

(* Enough questions for the rarest choice that is pinned to come up some
   fifteen times on average: a solution of other_root modulo 67, a pair of
   primes of reciprocity, a pair of solutions of quadratic_congruence modulo
   11. *)
let questions_at cost = if cost = 1 then 40000 else if cost = 2 then 24000 else 26000

let examine k bearing text (q : Rhema_engine.question) =
  if q.Rhema_engine.context <> "Numeric" then fail (Printf.sprintf "%s in context %s" k q.Rhema_engine.context);
  match (whole q.Rhema_engine.answer, q.Rhema_engine.answers) with
  | None, _ | _, ([] | _ :: _ :: _) -> fail (Printf.sprintf "%s: one whole number was expected as the answer of %S" k text)
  | Some got, [ only ] -> (
      if whole only <> Some got then fail (Printf.sprintf "%s: the answer is not the one blank's, for %S" k text);
      match expected q with
      | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m text)
      | exception e -> fail (Printf.sprintf "%s: %s, for %S" k (Printexc.to_string e) text)
      | want, slips ->
          if got <> want then fail (Printf.sprintf "%s: answer %d, worked out %d, for %S" k got want text);
          if List.map fst slips <> bearing then fail (Printf.sprintf "%s: the mistakes worked out are not those that bear on it" k);
          List.iter
            (fun (name, slip) ->
              note
                (Printf.sprintf "%s: %s" k name)
                (match slip with None -> no_use | Some value when value = want -> right_answer | Some _ -> listed))
            slips;
          (* a mistake that comes to the right answer, or that does not apply,
             is not one here *)
          let slips = List.filter_map (fun (name, slip) -> match slip with Some value when value <> want -> Some (name, value) | _ -> None) slips in
          List.iter
            (fun (name, slip) ->
              if not (told_apart want slip) then
                fail (Printf.sprintf "%s: %s, worked out %d, is too near the answer %d, for %S" k name slip want text))
            slips;
          let due = List.map fst slips in
          let given = q.Rhema_engine.mistakes in
          let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) given in
          if names <> due then
            fail
              (Printf.sprintf "%s: the mistakes listed are [%s], not [%s], for %S" k (String.concat ", " names) (String.concat ", " due) text);
          List.iter
            (fun (m : Rhema_engine.mistaken) ->
              (match List.assoc_opt m.mistake said with
              | Some description ->
                  if m.description <> description then fail (Printf.sprintf "%s is described as %S, not %S" m.mistake m.description description)
              | None -> fail ("a mistake the header does not name: " ^ m.mistake));
              match m.mistaken_answers with
              | Some [ value ] -> (
                  match whole value with
                  | None -> fail (Printf.sprintf "%s: %s does not give a whole number, for %S" k m.mistake text)
                  | Some wrong -> (
                      if not (told_apart got wrong) then
                        fail (Printf.sprintf "%s: %s gives %d, too near the answer %d, for %S" k m.mistake wrong got text);
                      match List.assoc_opt m.mistake slips with
                      | Some slip when wrong <> slip ->
                          fail (Printf.sprintf "%s: %s gives %d, worked out %d, for %S" k m.mistake wrong slip text)
                      | _ -> ()))
              | _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake text))
            given)

let () =
  trials ();
  if size said <> 18 then fail "the header speaks of eighteen mistakes";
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
  let base = load_file "quadratic_residues.rhm" in
  let seen = Hashtbl.create 16 in
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at cost - 1 do
      Random.init (seed + seed_offset + (100000 * cost));
      match Rhema_engine.generate spec with
      | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "cost %d seed %d: %s" cost seed m)
      | q -> (
          let k = kind q and text = q.Rhema_engine.prompt in
          Hashtbl.replace seen k ();
          if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
          (match Rhema_engine.attribute q.Rhema_engine.tree "text" with
          | Rhema_engine.Text t when t = text -> ()
          | _ -> fail (Printf.sprintf "%s: the prompt is not the text of the question, for %S" k text));
          match lookup k with
          | None -> fail ("a kind the header does not list: " ^ k)
          | Some (_, price, bearing) ->
              if price <> cost then fail (Printf.sprintf "%s at cost %d" k cost) else examine k (List.map fst bearing) text q)
    done
  done;
  List.iter (fun (k, _, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) kinds;
  (* Every choice the grammar offers is taken at least once, and no other. *)
  let each firsts seconds = List.concat_map (fun first -> List.map (fun second -> first @ second) seconds) firsts in
  let alone values = List.map (fun value -> [ value ]) values in
  let with_prime primes others = List.concat_map (fun p -> List.map (fun other -> p :: other) (others p)) primes in
  let two_different values = List.filter (fun pair -> all_different pair) (each (alone values) (alone values)) in
  let two_solutions p = List.filter (function [ r; s ] -> r < s && r + s <> p | _ -> false) (each (alone (range 1 (p - 1))) (alone (range 1 (p - 1)))) in
  let coefficients choose p = List.sort_uniq compare (List.map (fun pair -> [ choose p pair ]) (two_solutions p)) in
  let one_number =
    List.filter
      (fun n -> n <= 2000 && not (is_prime n))
      (List.concat_map
         (fun twos ->
           List.concat_map
             (fun threes ->
               List.concat_map
                 (fun others -> if threes = 1 && others = 1 then [] else [ twos * threes * others ])
                 [ 1; 5; 7; 11; 35; 55; 77; 385 ])
             [ 1; 3; 9 ])
         [ 1; 2; 4; 8 ])
  in
  let choices =
    List.map
      (fun (topic, offered) -> (topic, List.map numbers offered))
      [ ("other_root: prime and solution given", with_prime primes_offered (fun p -> alone (range 1 (p - 1))));
        ("symbol_product: prime and numbers", with_prime (List.filter (fun p -> p <> 7) primes_offered) (fun _ -> two_different symbol_numbers));
        ("symbol_product: numbers and powers", each (two_different symbol_numbers) (each (alone [ 1; 2 ]) (alone [ 1; 2 ])));
        ("square_count: prime", alone primes_offered);
        ( "smaller_root: prime and solution",
          with_prime primes_to_31 (fun p -> alone (List.filter (fun r -> r * r > p) (range 1 ((p - 1) / 2)))) );
        ("squares_in_list: prime, place and number", with_prime list_primes (fun p -> each (alone (range 1 5)) (alone (range 2 (p - 1)))));
        ("minus_one_primes: place and prime", each (alone (range 1 5)) (alone primes_offered));
        ("two_primes: place and prime", each (alone (range 1 5)) (alone primes_offered));
        ("reciprocity: primes", two_different primes_offered);
        ("criterion_value: prime and number", with_prime primes_to_31 (fun p -> alone (range 2 (p - 2))));
        ("quadratic_congruence: prime and smaller solution", with_prime primes_to_31 (fun p -> alone (range 1 (p - 2))));
        ( "quadratic_congruence: prime and third of the distance",
          with_prime primes_to_31 (fun p -> List.sort_uniq compare (List.map (fun pair -> [ third_of_distance p pair ]) (two_solutions p))) );
        ( "quadratic_congruence: prime and middle coefficient",
          with_prime primes_to_31 (coefficients (fun p pair -> residue (-List.fold_left ( + ) 0 pair) p)) );
        ( "quadratic_congruence: prime and last coefficient",
          with_prime primes_to_31 (coefficients (fun p pair -> residue (List.fold_left ( * ) 1 pair) p)) );
        ("quadratic_congruence: prime and solutions", with_prime [ 7; 11 ] two_solutions);
        ("roots_of_one: number", alone one_number);
        ("root_by_power: prime and number", with_prime power_primes (fun p -> alone (List.filter (fun a -> a <> 1) (squares p)))) ]
    @ List.concat_map (fun (k, _, bearing) -> List.map (fun (name, becomes) -> (Printf.sprintf "%s: %s" k name, becomes)) bearing) kinds
  in
  let offered = Hashtbl.create 4096 in
  List.iter
    (fun (topic, list) ->
      List.iter
        (fun choice ->
          Hashtbl.replace offered (topic, choice) ();
          if not (Hashtbl.mem noted (topic, choice)) then fail (Printf.sprintf "never generated: %s %s" topic choice))
        list)
    choices;
  Hashtbl.iter
    (fun (topic, choice) () ->
      if not (List.mem_assoc topic choices) then fail ("nothing is said of: " ^ topic)
      else if not (Hashtbl.mem offered (topic, choice)) then fail (Printf.sprintf "not offered: %s %s" topic choice))
    noted;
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
  if !failures = 0 then print_endline "Rhema quadratic_residues tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d quadratic_residues test(s) failed." !failures);
    exit 1
  end
