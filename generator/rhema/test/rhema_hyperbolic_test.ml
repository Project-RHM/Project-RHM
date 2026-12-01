(* Independent checks for hyperbolic.rhm. Every question is matched against
   the whole sentence of its form, the numbers are read back from it, and
   the answer is found again here in floating point, never by the fractions
   in k the grammar works with: sinh, cosh and tanh are this file's own,
   written out with the exponential function, and everything else is a
   search, a difference or a sum over them. A value found here must agree
   with the engine's exact fraction to nine places.

   The working, form by form:

     sinh_value, cosh_value, tanh_value
                     the function is evaluated at the logarithm of the
                     printed number
     cosh_from_sinh  the equation c^2 - s^2 = 1 is solved for c, by
                     bisection among the numbers that are not negative,
                     since cosh never is; and x is searched for with
                     sinh x the printed value, by bisection, and cosh x
                     evaluated. The two must give one number
     sinh_from_cosh  the same equation is solved for the size of s, and the
                     sign is that of x, which the sentence gives; and x is
                     searched for with cosh x the printed value on the
                     printed side of 0, and sinh x evaluated. The two must
                     give one number
     arsinh_log, arcosh_log, artanh_log
                     x is searched for, by bisection, with the function of
                     x the printed value (for cosh among the x that are not
                     negative, where the inverse takes its values), and the
                     answer is e^x. The engine's own answer is tried as
                     well: the function of its logarithm must be the
                     printed value
     cosh_double, sinh_double
                     x is searched for with sinh x the printed value, and
                     the function is evaluated at 2x
     equation        a sinh x - b cosh x - c, with the printed a, b and c,
                     is scanned from -12 to 12 for changes of sign; there
                     must be one, the solution is found there by bisection
                     and the answer is its exponential. The equation is
                     also written in u = e^x, (a - b) u^2 - 2 c u - (a + b)
                     = 0, and solved as a quadratic: it must have one
                     positive root, which must be the number found by the
                     scan, and one negative root, which is no exponential,
                     so that the equation has one solution as the sentence
                     says. The engine's own answer is tried as well: its
                     logarithm must satisfy the printed equation
     sinh_derivative, cosh_derivative
                     the slope of the printed f at the logarithm of the
                     printed number, by central differences with steps of
                     0.2, 0.1, ... 0.0125, extrapolated (Richardson)
     sinh_integral, cosh_integral
                     the printed integrand is integrated from 0 to the
                     logarithm of the printed number by Simpson's rule
     catenary_length the square root of 1 + y'^2 is integrated by Simpson's
                     rule between the printed ends, y' being the slope of
                     the printed curve by central differences

   The mistakes are worked out from what their descriptions say the student
   does, in the same way:

     half_forgotten      the difference of e^x and e^(-x) for sinh, their
                         sum for cosh, the quotient of the two for tanh:
                         that last is tanh itself, so tanh lists nothing
     root_sign           the student gives cosh x the sign of the printed
                         sinh x, and takes the positive root for sinh x
                         whatever the side of 0 that x is on. Both are right
                         for a positive x and wrong for a negative one
     log_not_halved      the inverse of tanh is half a logarithm, so
                         without the half the student's ln k is twice the
                         inverse: k is e^(2x) for the x searched for, which
                         must also be (1 + t) / (1 - t) for the printed t.
                         The inverses of sinh and cosh have no half
     osborn_sign         1 - 2 s^2 with the printed s, for cosh 2x
     doubled             2 s with the printed s, for sinh 2x
     small_term_dropped  each function is half of e^x, so the student's
                         equation is (a - b) e^x / 2 = c; it gives a number
                         only where c is positive, and nothing otherwise
     circular_sign       the sign is that of the circular functions, found
                         here numerically: the slope of cos is minus sin
                         and that of sin is plus cos; the integral of sin
                         between two limits is minus the difference of cos
                         and that of cos plus the difference of sin. The
                         student's answer is the right one with that sign,
                         so it is listed for the slope of cosh and the
                         integral of sinh alone
     chain_factor_lost   a derivative: the slope of the outer function,
                         sinh or cosh by itself, at a times the logarithm.
                         An integral: the student's antiderivative of
                         sinh(a x) is cosh(a x) undivided, and its
                         difference between the limits is the integral of
                         the outer function from 0 to a times the
                         logarithm, by Simpson's rule. With a = 1 both are
                         right
     lower_limit_dropped the antiderivative at the upper limit alone:
                         cosh(a x) / a for sinh(a x) and sinh(a x) / a for
                         cosh(a x), which are first tried here (the slope
                         must be the integrand and the difference between
                         the limits the integral found). For cosh the
                         antiderivative is 0 at 0 and the student is right
     one_left_out        the square root of y'^2 alone is integrated

   A mistake that comes to the right answer on a question must not be
   listed there, and every other one must be: each form lists exactly its
   mistakes, in the order of the declarations, with these values, each a
   `plain` number more than 1% away from the right answer (WeBWorK compares
   to one part in a thousand), and each described word for word as the
   grammar declares it.

   Besides the answers: every answer is one `plain` whole number or
   fraction, as the header promises, and none is a number printed in its
   question; every kind comes up at its price and at no other and spends
   its budget; the grammar's own budget gives a question of price 2; a
   budget outside 1 to 3 gives no question. What each form is asked with is
   pinned: every choice the grammar offers must come up, and nothing else.
   Where a form prints a fraction and not the number it is built from, the
   number is found here first (the x with that sinh or cosh, searched for,
   and its exponential, which must be whole, or for a double argument one
   of the fractions p / q of the inverses; for the equation the two roots
   of the quadratic in e^x, k and -r, with the leading coefficient 1 that
   the grammar's comment gives it). The promises of the comments are checked
   on the way: k is greater than 1 and a fraction in lowest terms, a printed
   fraction is in lowest terms, cosh x is positive and sinh x has the sign
   of x, the catenary is y = c cosh(x / c) from 0 to c ln k with one c. The
   working of this file is itself tried first on functions with known
   slopes, integrals and lengths and on equations with no solution or two.
   Those choices and the descriptions are the only things taken from the
   grammar. The weights are not looked at. *)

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

(* Two numbers that are the same to nine places of the larger. *)
let near a b = Float.abs (a -. b) <= 1e-9 *. Float.max (Float.abs a) (Float.abs b)

let range first last = List.init (max 0 (last - first + 1)) (fun i -> first + i)

(* All the numbers of a list must be one number, which is given. *)
let the_one what = function
  | [] -> failwith ("nothing found for " ^ what)
  | first :: rest ->
      if not (List.for_all (near first) rest) then failwith (what ^ " does not come to one number, whichever way it is found");
      first

(* ---- The three functions, and the tools ------------------------------------ *)

(* The functions of this file, by their definitions. They hide those of the
   standard library, which are used only to try these. *)
let sinh x = (exp x -. exp (-.x)) /. 2.0
let cosh x = (exp x +. exp (-.x)) /. 2.0
let tanh x = (exp x -. exp (-.x)) /. (exp x +. exp (-.x))

(* The place between two others at which a function is zero, when it has
   one sign at the first and the other at the second: by bisection. *)
let root f low high =
  let below = f low < 0.0 in
  if not (f low *. f high < 0.0) then failwith "a search between two places with no change of sign";
  let low = ref low and high = ref high in
  for _ = 1 to 100 do
    let half_way = 0.5 *. (!low +. !high) in
    if f half_way < 0.0 = below then low := half_way else high := half_way
  done;
  0.5 *. (!low +. !high)

(* The slope of a function at a place: central differences with steps of
   0.2, 0.1, ... 0.0125, whose error is a series in even powers of the step,
   extrapolated to no step at all (Richardson's scheme: each column removes
   one more power). *)
let slope f x =
  let levels = 5 in
  let table =
    Array.init levels (fun level ->
        let step = 0.2 /. float_of_int (1 lsl level) in
        (f (x +. step) -. f (x -. step)) /. (2.0 *. step))
  in
  for column = 1 to levels - 1 do
    let gain = (4.0 ** float_of_int column) -. 1.0 in
    for level = levels - 1 downto column do
      table.(level) <- table.(level) +. ((table.(level) -. table.(level - 1)) /. gain)
    done
  done;
  table.(levels - 1)

(* Simpson's rule, on 2000 strips. *)
let integrate f low high =
  let strips = 2000 in
  let width = (high -. low) /. float_of_int strips in
  let total = ref (f low +. f high) in
  for i = 1 to strips - 1 do
    total := !total +. ((if i mod 2 = 1 then 4.0 else 2.0) *. f (low +. (float_of_int i *. width)))
  done;
  width *. !total /. 3.0

(* The length of a curve y(x) between two ends: `under` makes of the square
   of the slope what stands under the root, which is 1 more for a length. *)
let length_with under y low high =
  integrate
    (fun x ->
      let steepness = slope y x in
      sqrt (under (steepness *. steepness)))
    low high

let curve_length = length_with (fun square -> 1.0 +. square)

(* The whole number that a number found here is. *)
let whole_of what value =
  let nearest = Float.round value in
  if not (Float.abs (value -. nearest) <= 1e-7) then failwith (Printf.sprintf "%s is %.12g, not a whole number" what value);
  int_of_float nearest

(* A number found here as a fraction in lowest terms, with a denominator of
   20 at most: the first denominator that makes it whole. *)
let as_quotient what value =
  match List.find_opt (fun q -> Float.abs ((value *. float_of_int q) -. Float.round (value *. float_of_int q)) <= 1e-7) (range 1 20) with
  | Some q -> Printf.sprintf "%d/%d" (int_of_float (Float.round (value *. float_of_int q))) q
  | None -> failwith (Printf.sprintf "%s is %.12g, not a fraction with a small denominator" what value)

(* The x at which a function, growing from one end of a stretch to the
   other, takes a value. *)
let inverse_at f value low high = root (fun x -> f x -. value) low high

(* The solution of a sinh x - b cosh x = c, as e^x, and the root of the
   equation in e^x that is no exponential. The equation must have one
   solution: the left-hand side less the right is scanned for changes of
   sign, and the quadratic (a - b) u^2 - 2 c u - (a + b) = 0 in u = e^x must
   have one positive root, the number found by the scan, and one negative. *)
let exponential_solution a b c =
  let g x = (a *. sinh x) -. (b *. cosh x) -. c in
  let step = 1.0 /. 64.0 and reach = 12 * 64 in
  let crossings = ref [] in
  for i = -reach to reach - 1 do
    let low = float_of_int i *. step and high = float_of_int (i + 1) *. step in
    if g low = 0.0 || g low *. g high < 0.0 then crossings := (low, high) :: !crossings
  done;
  let scanned =
    match !crossings with
    | [ (low, high) ] -> if g low = 0.0 then exp low else exp (root g low high)
    | [] -> failwith "the equation has no solution between -12 and 12"
    | _ -> failwith "the equation has more than one solution"
  in
  let leading = a -. b and last = -.(a +. b) in
  if leading = 0.0 then failwith "the equation is not a quadratic in e^x";
  let under = (c *. c) -. (leading *. last) in
  if not (under > 0.0) then failwith "the quadratic in e^x does not have two roots";
  let one = (c +. sqrt under) /. leading and other = (c -. sqrt under) /. leading in
  let larger = Float.max one other and smaller = Float.min one other in
  if not (larger > 0.0 && smaller < 0.0) then failwith "the quadratic in e^x does not have one positive root and one negative";
  (the_one "the solution" [ scanned; larger ], smaller)

(* The sign that the circular functions give: of the slope of sin or cos
   against the other function, and of its integral between two limits
   against the difference of the other function there. *)
let circular_slope_sign circular other =
  let sign = slope circular 1.0 /. other 1.0 in
  if not (near (Float.abs sign) 1.0) then failwith "the slope of a circular function is not the other one";
  Float.round sign

let circular_integral_sign circular other =
  let sign = integrate circular 0.25 1.0 /. (other 1.0 -. other 0.25) in
  if not (near (Float.abs sign) 1.0) then failwith "the integral of a circular function is not the other one";
  Float.round sign

(* ---- Reading a question ---------------------------------------------------- *)

(* The pattern of a prompt is the whole sentence, with a group wherever a
   number or one of two signs stands. *)
let words = Str.quote
let a_number = "\\([1-9][0-9]*\\)"

(* A whole number with its sign: the right-hand side of the equation. *)
let a_signed_number = "\\(0\\|-?[1-9][0-9]*\\)"

(* A factor in front of a function or of x: nothing where it is 1. *)
let a_factor = "\\([0-9]*\\)"

(* A fraction as the engine writes one in LaTeX: three groups, the sign, the
   numerator and the denominator. *)
let a_fraction = "\\(-?\\)" ^ words {|\frac{|} ^ a_number ^ words "}{" ^ a_number ^ words "}"

let groups_of count pattern text =
  if Str.string_match (Str.regexp (pattern ^ "$")) text 0 && Str.match_end () = String.length text then
    Some (List.init count (fun n -> Str.matched_group (n + 1) text))
  else None

let rec greatest_common_divisor a b = if b = 0 then abs a else greatest_common_divisor b (a mod b)

(* What a printed fraction is worth. It must be in lowest terms and not a
   whole number. *)
let fraction_value sign numerator denominator =
  let numerator = int_of_string numerator and denominator = int_of_string denominator in
  if denominator < 2 || greatest_common_divisor numerator denominator <> 1 then failwith "a printed fraction is not in lowest terms";
  (if sign = "-" then -1.0 else 1.0) *. float_of_int numerator /. float_of_int denominator

(* A printed factor: nothing is 1, and 1 is never printed. *)
let factor_value = function
  | "" -> 1
  | text ->
      if text.[0] = '0' || text = "1" then failwith "a factor is printed as 0 or 1, or with a leading zero";
      int_of_string text

(* ---- What was generated ---------------------------------------------------- *)

(* What each form was asked with, to compare at the end with the choices the
   grammar offers: none may be missing and none may be new. *)
let noted : (string * string, unit) Hashtbl.t = Hashtbl.create 1024

let note label what = Hashtbl.replace noted (label, what) ()
let note_int label value = note label (string_of_int value)
let numbers values = String.concat " " (List.map string_of_int values)

(* ---- The answers, form by form --------------------------------------------- *)

(* The right answer found here; the answer of each mistake of the form that
   does not come to the right one, in the order of the declarations; the
   numbers printed in the question; and what the engine's own answer must
   satisfy besides being the answer found here. *)
type expected = {
  want : float;
  slips : (string * float) list;
  printed : float list;
  holds : (string * (float -> bool)) list;
}

(* The mistakes that show: one that gives nothing, or the right answer, is
   left out. *)
let showing want candidates =
  List.filter_map
    (fun (name, value) -> match value with Some slip when not (near slip want) -> Some (name, slip) | _ -> None)
    candidates

let function_named = function
  | "sinh" -> sinh
  | "cosh" -> cosh
  | "tanh" -> tanh
  | _ -> failwith "an unknown function"

(* The function a kind is about: its first four letters, or those after the
   two of an inverse. *)
let subject k = if String.length k > 6 && String.sub k 0 2 = "ar" then String.sub k 2 4 else String.sub k 0 4

let expected_of k p =
  let read count pattern =
    match groups_of count (String.concat "" pattern) p with
    | Some values -> values
    | None -> failwith "the wording is not the expected one"
  in
  let real = float_of_int in
  let answer want candidates printed = { want; slips = showing want candidates; printed; holds = [] } in
  match k with
  | "sinh_value" | "cosh_value" | "tanh_value" -> (
      let name = subject k in
      match read 1 [ words ("Find [`\\" ^ name ^ {|\left(\ln |}); a_number; words {|\right)`] as a fraction.|} ] with
      | [ number ] ->
          let number = int_of_string number in
          note_int (k ^ ": number") number;
          if number < 2 then failwith "the number is not greater than 1";
          let x = log (real number) in
          let difference = exp x -. exp (-.x) and sum = exp x +. exp (-.x) in
          (* without the half of the definition *)
          let slip = match name with "sinh" -> difference | "cosh" -> sum | _ -> difference /. sum in
          answer (function_named name x) [ ("half_forgotten", Some slip) ] [ real number ]
      | _ -> assert false)
  | "cosh_from_sinh" -> (
      match read 3 [ words {|[`\sinh x = |}; a_fraction; words {|`]. Find [`\cosh x`].|} ] with
      | [ sign; numerator; denominator ] ->
          let s = fraction_value sign numerator denominator in
          (* cosh is never negative *)
          let by_identity = root (fun c -> (c *. c) -. (s *. s) -. 1.0) 0.0 (Float.abs s +. 1.0) in
          let x = inverse_at sinh s (-10.0) 10.0 in
          if x > 0.0 <> (s > 0.0) then failwith "sinh x does not have the sign of x";
          note (k ^ ": e^|x| and the side of 0")
            (Printf.sprintf "%d %s" (whole_of "e^|x|" (exp (Float.abs x))) (if x > 0.0 then ">" else "<"));
          let want = the_one "cosh x" [ by_identity; cosh x ] in
          if not (want > 0.0) then failwith "cosh x is not positive";
          (* the student gives the root the sign of sinh x *)
          answer want [ ("root_sign", Some (Float.copy_sign want s)) ] [ s ]
      | _ -> assert false)
  | "sinh_from_cosh" -> (
      match
        read 4
          [ words {|[`\cosh x = |}; a_fraction; words "`] and [`x "; "\\([<>]\\)"; words {| 0`]. Find [`\sinh x`].|} ]
      with
      | [ sign; numerator; denominator; side ] ->
          let c = fraction_value sign numerator denominator in
          if not (c > 1.0) then failwith "no x away from 0 has this cosh";
          let size = root (fun s -> (c *. c) -. (s *. s) -. 1.0) 0.0 c in
          let side_sign = if side = ">" then 1.0 else -1.0 in
          let x = side_sign *. inverse_at cosh c 0.0 10.0 in
          note (k ^ ": e^|x| and the side of 0") (Printf.sprintf "%d %s" (whole_of "e^|x|" (exp (Float.abs x))) side);
          let want = the_one "sinh x" [ side_sign *. size; sinh x ] in
          if want > 0.0 <> (x > 0.0) then failwith "sinh x does not have the sign of x";
          (* the student takes the positive root, wherever x is *)
          answer want [ ("root_sign", Some size) ] [ c ]
      | _ -> assert false)
  | "arsinh_log" | "arcosh_log" | "artanh_log" -> (
      let name = subject k in
      match
        read 3
          [ words ("[`\\" ^ name ^ {|^{-1}\left(|}); a_fraction; words {|\right) = \ln k`] for a number [`k`]. Find [`k`].|} ]
      with
      | [ sign; numerator; denominator ] ->
          let given = fraction_value sign numerator denominator in
          let f = function_named name in
          (* the inverse of cosh takes the values that are not negative; tanh
             is as good as 1 from 20 on *)
          let x = inverse_at f given (if name = "cosh" then 0.0 else -20.0) 20.0 in
          let want = exp x in
          if not (want > 1.0) then failwith "k is not greater than 1";
          note (k ^ ": k") (as_quotient "k" want);
          (* the inverse of tanh is half a logarithm: without the half, ln k
             is twice the inverse *)
          let slip =
            if name = "tanh" then Some (the_one "the mistaken k" [ exp (2.0 *. x); (1.0 +. given) /. (1.0 -. given) ]) else None
          in
          { (answer want [ ("log_not_halved", slip) ] [ given ]) with
            holds = [ ("the function of its logarithm is not the printed value", fun k -> k > 0.0 && near (f (log k)) given) ] }
      | _ -> assert false)
  | "cosh_double" | "sinh_double" -> (
      let name = subject k in
      match read 3 [ words {|[`\sinh x = |}; a_fraction; words ("`]. Find [`\\" ^ name ^ " 2x`].") ] with
      | [ sign; numerator; denominator ] ->
          let s = fraction_value sign numerator denominator in
          let x = inverse_at sinh s (-10.0) 10.0 in
          note (k ^ ": e^x") (as_quotient "e^x" (exp x));
          let want = function_named name (2.0 *. x) in
          let candidates =
            if name = "cosh" then [ ("osborn_sign", Some (1.0 -. (2.0 *. s *. s))); ("doubled", None) ]
            else [ ("osborn_sign", None); ("doubled", Some (2.0 *. s)) ]
          in
          answer want candidates [ s ]
      | _ -> assert false)
  | "equation" -> (
      match
        read 3
          [ words "The equation [`"; a_number; words {|\sinh x - |}; a_factor; words {|\cosh x = |}; a_signed_number;
            words {|`] has one solution, [`x = \ln k`]. Find [`k`].|} ]
      with
      | [ a; b; c ] ->
          let a = real (int_of_string a) and b = real (factor_value b) and c = real (int_of_string c) in
          let want, other_root = exponential_solution a b c in
          (* the quadratic in e^x as the grammar's comment has it *)
          if a -. b <> 2.0 then failwith "the quadratic in e^x does not have the leading coefficient 1";
          note (k ^ ": the roots k and -r") (numbers [ whole_of "the solution" want; whole_of "the other root" (-.other_root) ]);
          (* each function half of e^x: (a - b) e^x / 2 = c *)
          let dropped = 2.0 *. c /. (a -. b) in
          { (answer want [ ("small_term_dropped", if dropped > 0.0 then Some dropped else None) ] [ a; b; c ]) with
            holds =
              [ ( "its logarithm does not satisfy the equation",
                  fun k ->
                    k > 0.0
                    &&
                    let x = log k in
                    Float.abs ((a *. sinh x) -. (b *. cosh x) -. c) <= 1e-9 *. a *. cosh x ) ] }
      | _ -> assert false)
  | "sinh_derivative" | "cosh_derivative" -> (
      let name = subject k in
      match read 2 [ words ("Let [`f(x) = \\" ^ name ^ " "); a_factor; words {|x`]. Find [`f'(\ln |}; a_number; words ")`]." ] with
      | [ a; number ] ->
          let a = factor_value a and number = int_of_string number in
          note (k ^ ": factor and number") (numbers [ a; number ]);
          let outer = function_named name in
          let at = log (real number) in
          let want = slope (fun x -> outer (real a *. x)) at in
          let sign = if name = "sinh" then circular_slope_sign sin cos else circular_slope_sign cos sin in
          answer want
            [ ("circular_sign", Some (sign *. want)); ("chain_factor_lost", Some (slope outer (real a *. at))) ]
            [ real a; real number ]
      | _ -> assert false)
  | "sinh_integral" | "cosh_integral" -> (
      let name = subject k in
      match read 2 [ words {|Find [`\int_{0}^{\ln |}; a_number; words ("} \\" ^ name ^ " "); a_factor; words {|x \, dx`].|} ] with
      | [ number; a ] ->
          let a = factor_value a and number = int_of_string number in
          note (k ^ ": factor and number") (numbers [ a; number ]);
          let outer = function_named name in
          let integrand x = outer (real a *. x) in
          let upper = log (real number) in
          let want = integrate integrand 0.0 upper in
          let sign = if name = "sinh" then circular_integral_sign sin cos else circular_integral_sign cos sin in
          (* the antiderivative: the other function, divided by the factor *)
          let other = if name = "sinh" then cosh else sinh in
          let antiderivative x = other (real a *. x) /. real a in
          if
            not
              (List.for_all (fun x -> near (slope antiderivative x) (integrand x)) [ 0.3; upper ]
              && near (antiderivative upper -. antiderivative 0.0) want)
          then failwith "the antiderivative tried here is not one";
          answer want
            [ ("circular_sign", Some (sign *. want));
              ("chain_factor_lost", Some (integrate outer 0.0 (real a *. upper)));
              ("lower_limit_dropped", Some (antiderivative upper)) ]
            [ real a; real number ]
      | _ -> assert false)
  | "catenary_length" ->
      let c, number =
        match
          groups_of 1 (words {|Find the length of the curve [`y = \cosh x`] from [`x = 0`] to [`x = \ln |} ^ a_number ^ words "`].") p
        with
        | Some [ number ] -> (1, int_of_string number)
        | _ -> (
            match
              read 4
                [ words "Find the length of the curve [`y = "; a_number; words {|\cosh\left(\frac{x}{|}; a_number;
                  words {|}\right)`] from [`x = 0`] to [`x = |}; a_number; words {|\ln |}; a_number; words "`]." ]
            with
            | [ outside; inside; reach; number ] ->
                if not (outside = inside && inside = reach && outside <> "1") then
                  failwith "the curve is not c cosh(x / c) from 0 to c ln k with one c, or a factor 1 is printed";
                (int_of_string outside, int_of_string number)
            | _ -> assert false)
      in
      note (k ^ ": factor and number") (numbers [ c; number ]);
      let y x = real c *. cosh (x /. real c) in
      let reach = real c *. log (real number) in
      answer (curve_length y 0.0 reach) [ ("one_left_out", Some (length_with (fun square -> square) y 0.0 reach)) ] [ real c; real number ]
  | _ -> failwith "an unknown kind"

(* A question comes up many times, and its working is done once. *)
let worked : (string, (expected, string) result) Hashtbl.t = Hashtbl.create 512

let expected (q : Rhema_engine.question) =
  let k = kind q and p = q.Rhema_engine.prompt in
  let key = k ^ "\n" ^ p in
  let result =
    match Hashtbl.find_opt worked key with
    | Some result -> result
    | None ->
        let result = match expected_of k p with found -> Ok found | exception Failure message -> Error message in
        Hashtbl.replace worked key result;
        result
  in
  match result with Ok found -> found | Error message -> failwith message

(* An answer of the engine: a `plain` whole number or fraction. *)
let plain_number = function
  | Rhema_engine.Plain (Rhema_engine.Num n) -> Rhema_number.to_float n
  | other -> failwith ("is not a plain number: " ^ Rhema_engine.describe_value other)

(* ---- The working of this file, tried on what is known ---------------------- *)

let check_working () =
  let try_number what found wanted =
    if not (near found wanted) then fail (Printf.sprintf "the working: %s is %.12g, found %.12g" what wanted found)
  in
  let refused what work =
    match work () with exception Failure _ -> () | _ -> fail ("the working: " ^ what ^ " is not refused")
  in
  List.iter
    (fun x ->
      try_number (Printf.sprintf "sinh %g" x) (sinh x) (Stdlib.sinh x);
      try_number (Printf.sprintf "cosh %g" x) (cosh x) (Stdlib.cosh x);
      try_number (Printf.sprintf "tanh %g" x) (tanh x) (Stdlib.tanh x))
    [ -2.5; -0.3; 0.0; 0.7; 3.1 ];
  try_number "the root of x^2 - 2" (root (fun x -> (x *. x) -. 2.0) 0.0 2.0) (sqrt 2.0);
  try_number "the slope of x^3 at 2" (slope (fun x -> x *. x *. x) 2.0) 12.0;
  try_number "the slope of e^(3x) at 1.6" (slope (fun x -> exp (3.0 *. x)) 1.6) (3.0 *. exp 4.8);
  try_number "the slope of sin at 0.5" (slope sin 0.5) (cos 0.5);
  try_number "the integral of x^2 from 0 to 3" (integrate (fun x -> x *. x) 0.0 3.0) 9.0;
  try_number "the integral of e^(2x) from 0 to 2.2" (integrate (fun x -> exp (2.0 *. x)) 0.0 2.2) ((exp 4.4 -. 1.0) /. 2.0);
  try_number "the integral of sqrt(x) from 1 to 4" (integrate sqrt 1.0 4.0) (14.0 /. 3.0);
  (* a line that rises 3 in 4 is 5 long; a quarter of the circle of radius
     2, taken from its top to 30 degrees short of its side *)
  try_number "the length of a line" (curve_length (fun x -> 0.75 *. x) 0.0 4.0) 5.0;
  try_number "the length of an arc of a circle" (curve_length (fun x -> sqrt (4.0 -. (x *. x))) 0.0 (sqrt 3.0)) (8.0 *. atan 1.0 /. 3.0);
  try_number "the rise of a line, for a length without the 1" (length_with (fun square -> square) (fun x -> 0.75 *. x) 0.0 4.0) 3.0;
  try_number "the sign of the slope of sin" (circular_slope_sign sin cos) 1.0;
  try_number "the sign of the slope of cos" (circular_slope_sign cos sin) (-1.0);
  try_number "the sign of the integral of sin" (circular_integral_sign sin cos) (-1.0);
  try_number "the sign of the integral of cos" (circular_integral_sign cos sin) 1.0;
  refused "sin as its own slope" (fun () -> circular_slope_sign sin sin);
  (* the inverse of tanh as half a logarithm *)
  List.iter
    (fun t -> try_number (Printf.sprintf "tanh of half the logarithm for %g" t) (tanh (0.5 *. log ((1.0 +. t) /. (1.0 -. t)))) t)
    [ 0.1; 0.6; 0.95 ];
  (* 3 sinh x - cosh x = c is u^2 - c u - 2 = 0 in u = e^x: the roots 2
     and -1 for c = 1, the roots 4 and -1 / 2 for c = 7 / 2. cosh x = 2 has
     two solutions, cosh x = 1 / 2 none, and sinh x - cosh x = 1 none: it
     says -e^(-x) = 1 *)
  (match exponential_solution 3.0 1.0 1.0 with
  | solution, other ->
      try_number "the solution of 3 sinh x - cosh x = 1" solution 2.0;
      try_number "the other root of 3 sinh x - cosh x = 1" other (-1.0)
  | exception Failure message -> fail ("the working: 3 sinh x - cosh x = 1: " ^ message));
  (match exponential_solution 3.0 1.0 3.5 with
  | solution, other ->
      try_number "the solution of 3 sinh x - cosh x = 7 / 2" solution 4.0;
      try_number "the other root of 3 sinh x - cosh x = 7 / 2" other (-0.5)
  | exception Failure message -> fail ("the working: 3 sinh x - cosh x = 7 / 2: " ^ message));
  refused "an equation with two solutions" (fun () -> exponential_solution 0.0 (-1.0) 2.0);
  refused "an equation with no solution" (fun () -> exponential_solution 0.0 (-1.0) 0.5);
  refused "an equation that is not a quadratic" (fun () -> exponential_solution 1.0 1.0 1.0);
  refused "an equation with two solutions close together" (fun () -> exponential_solution 0.0 (-1.0) 1.00001);
  refused "a search with no change of sign" (fun () -> root (fun x -> (x *. x) +. 1.0) 0.0 1.0);
  refused "an inverse of cosh below 1" (fun () -> inverse_at cosh 0.5 0.0 10.0);
  refused "an inverse of tanh above 1" (fun () -> inverse_at tanh 1.5 (-20.0) 20.0);
  refused "numbers that are not one number" (fun () -> the_one "a trial" [ 1.0; 1.0; 1.001 ]);
  if whole_of "a trial" 3.00000000001 <> 3 then fail "the working: a whole number is not read";
  refused "a half as a whole number" (fun () -> whole_of "a trial" 2.5);
  if as_quotient "a trial" 2.25 <> "9/4" || as_quotient "a trial" 3.0 <> "3/1" then fail "the working: a fraction is not found again";
  refused "a square root as a fraction" (fun () -> as_quotient "a trial" (sqrt 2.0));
  (* how a sentence is read *)
  if fraction_value "-" "40" "9" <> -40.0 /. 9.0 || fraction_value "" "5" "4" <> 1.25 then fail "the working: a fraction is not read";
  refused "a fraction not in lowest terms" (fun () -> fraction_value "" "6" "4");
  refused "a whole number as a fraction" (fun () -> fraction_value "" "6" "1");
  if factor_value "" <> 1 || factor_value "12" <> 12 then fail "the working: a factor is not read";
  refused "a factor 1 that is printed" (fun () -> factor_value "1");
  refused "a factor with a leading zero" (fun () -> factor_value "02");
  List.iter
    (fun (k, name) -> if subject k <> name then fail ("the working: the function of " ^ k))
    [ ("sinh_value", "sinh"); ("arcosh_log", "cosh"); ("artanh_log", "tanh"); ("cosh_from_sinh", "cosh"); ("sinh_integral", "sinh") ];
  (* a sentence is matched as a whole, and each form refuses another's *)
  List.iter
    (fun (k, sentence, sound) ->
      match expected_of k sentence with
      | _ -> if not sound then fail ("the working: a sentence that is not that of " ^ k ^ " is read: " ^ sentence)
      | exception Failure message -> if sound then fail (Printf.sprintf "the working: %s, %s: %s" k sentence message))
    [ ("sinh_value", {|Find [`\sinh\left(\ln 3\right)`] as a fraction.|}, true);
      ("cosh_value", {|Find [`\sinh\left(\ln 3\right)`] as a fraction.|}, false);
      ("sinh_value", {|Find [`\sinh\left(\ln 3\right)`] as a fraction. |}, false);
      ("sinh_value", {|Find [`\sinh\left(\ln 1\right)`] as a fraction.|}, false);
      ("cosh_from_sinh", {|[`\sinh x = \frac{6}{8}`]. Find [`\cosh x`].|}, false);
      ("sinh_from_cosh", {|[`\cosh x = \frac{3}{4}`] and [`x > 0`]. Find [`\sinh x`].|}, false);
      ("arcosh_log", {|[`\cosh^{-1}\left(\frac{3}{4}\right) = \ln k`] for a number [`k`]. Find [`k`].|}, false);
      ("artanh_log", {|[`\tanh^{-1}\left(\frac{5}{4}\right) = \ln k`] for a number [`k`]. Find [`k`].|}, false);
      ("arsinh_log", {|[`\sinh^{-1}\left(-\frac{3}{4}\right) = \ln k`] for a number [`k`]. Find [`k`].|}, false);
      ("equation", {|The equation [`3\sinh x - 1\cosh x = 1`] has one solution, [`x = \ln k`]. Find [`k`].|}, false);
      ("equation", {|The equation [`6\sinh x - 2\cosh x = 2`] has one solution, [`x = \ln k`]. Find [`k`].|}, false);
      ("sinh_derivative", {|Let [`f(x) = \sinh 1x`]. Find [`f'(\ln 3)`].|}, false);
      ("catenary_length", {|Find the length of the curve [`y = 2\cosh\left(\frac{x}{3}\right)`] from [`x = 0`] to [`x = 2\ln 3`].|}, false);
      ("catenary_length", {|Find the length of the curve [`y = 1\cosh\left(\frac{x}{1}\right)`] from [`x = 0`] to [`x = 1\ln 3`].|}, false) ];
  (* what was noted on the way belongs to no question *)
  Hashtbl.reset noted

(* ---- The choices the grammar offers ---------------------------------------- *)

let ints = List.map string_of_int
let pairs firsts seconds = List.concat_map (fun first -> List.map (fun second -> numbers [ first; second ]) seconds) firsts

(* The fractions p / q greater than 1 in lowest terms, p of 2 to 9 and q of
   1 to 4. *)
let quotients =
  List.concat_map
    (fun p ->
      List.filter_map
        (fun q -> if q < p && greatest_common_divisor p q = 1 then Some (Printf.sprintf "%d/%d" p q) else None)
        (range 1 4))
    (range 2 9)

let offered =
  List.map (fun k -> (k ^ ": number", ints (range 2 12))) [ "sinh_value"; "cosh_value"; "tanh_value" ]
  @ List.map
      (fun k ->
        ( k ^ ": e^|x| and the side of 0",
          List.concat_map (fun number -> [ Printf.sprintf "%d >" number; Printf.sprintf "%d <" number ]) (range 2 9) ))
      [ "cosh_from_sinh"; "sinh_from_cosh" ]
  @ List.map (fun k -> (k ^ ": k", quotients)) [ "arsinh_log"; "arcosh_log"; "artanh_log" ]
  @ List.map (fun k -> (k ^ ": e^x", quotients)) [ "cosh_double"; "sinh_double" ]
  @ [ ("equation: the roots k and -r", pairs (range 2 7) (range 1 5)) ]
  @ List.map (fun k -> (k ^ ": factor and number", pairs (range 1 3) (range 2 6))) [ "sinh_derivative"; "cosh_derivative" ]
  @ List.map (fun k -> (k ^ ": factor and number", pairs (range 1 2) (range 2 9))) [ "sinh_integral"; "cosh_integral" ]
  @ [ ("catenary_length: factor and number", pairs (range 1 4) (range 2 9)) ]

let questions_at_each_budget = 5000
let seed_offset = 0

let () =
  check_working ();
  let base = load_file "hyperbolic.rhm" in
  let prices =
    [ ("sinh_value", 1); ("cosh_value", 1); ("tanh_value", 1); ("cosh_from_sinh", 1); ("sinh_from_cosh", 1);
      ("arsinh_log", 2); ("arcosh_log", 2); ("artanh_log", 2); ("cosh_double", 2); ("sinh_double", 2); ("equation", 2);
      ("sinh_derivative", 3); ("cosh_derivative", 3); ("sinh_integral", 3); ("cosh_integral", 3); ("catenary_length", 3) ]
  in
  (* the description of each mistake, word for word, in the order of the
     declarations *)
  let described =
    [ ("half_forgotten", "leaves out the half in the definition, and gives the sum or the difference of the two exponentials");
      ("root_sign", "takes the wrong sign for the square root: cosh x is never negative, and sinh x has the sign of x");
      ("log_not_halved", "leaves out the half in front of the logarithm in the inverse of tanh");
      ("osborn_sign", "uses the formula for cos 2x as it stands, 1 - 2 sin^2 x, where the product of two sinh changes the sign");
      ("doubled", "doubles the value, as if sinh 2x were 2 sinh x");
      ("small_term_dropped", "leaves e^(-x) out of both functions, so that each is taken to be half of e^x");
      ("circular_sign", "gives the minus sign that the derivative of cos and the integral of sin have, where cosh and sinh have none");
      ( "chain_factor_lost",
        "leaves out the factor of the inner function: a derivative is not multiplied by it, an integral not divided" );
      ("lower_limit_dropped", "leaves out the lower limit, where cosh 0 is 1 and not 0");
      ("one_left_out", "leaves the 1 out under the root of the length, and so integrates sinh where cosh belongs") ]
  in
  let seen = Hashtbl.create 16 and made = Hashtbl.create 16 in
  (* a budget below the lowest or above the highest is refused *)
  List.iter
    (fun cost ->
      match Rhema_check.with_initial base "cost" cost with
      | Error _ -> ()
      | Ok spec ->
          for seed = 0 to 19 do
            Random.init (seed_offset + seed);
            match Rhema_engine.generate spec with
            | exception Rhema_engine.Generation_error _ -> ()
            | q -> fail (Printf.sprintf "budget %d gave a question: %s" cost q.Rhema_engine.prompt)
          done)
    [ -1; 0; 4; 5; 6; 9 ];
  (* the grammar as it is written, with the budget it sets itself, gives a
     question of price 2 *)
  for seed = 0 to 19 do
    Random.init (seed_offset + seed);
    match Rhema_engine.generate base with
    | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "the grammar's own budget, seed %d: %s" seed m)
    | q ->
        if List.assoc_opt (kind q) prices <> Some 2 || Rhema_engine.consumption q.Rhema_engine.tree "cost" <> 2 then
          fail (Printf.sprintf "the grammar's own budget gave %s, not a question of price 2" (kind q))
  done;
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at_each_budget - 1 do
      Random.init (seed_offset + seed + (100000 * cost));
      match Rhema_engine.generate spec with
      | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "cost %d seed %d: %s" cost seed m)
      | q -> (
          let k = kind q and p = q.Rhema_engine.prompt in
          let wrong what = fail (Printf.sprintf "%s: %s, for %S with the answer %s" k what p q.Rhema_engine.answer_text) in
          Hashtbl.replace seen k ();
          if List.assoc_opt k prices <> Some cost then fail (Printf.sprintf "%s at cost %d" k cost);
          if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
          match q.Rhema_engine.answers with
          | [ answer ] -> (
              match (plain_number answer, expected q) with
              | exception Failure message -> wrong message
              | got, { want; slips; printed; holds } ->
                  if not (near got want) then wrong (Printf.sprintf "the answer comes to %.12g, found here %.12g" got want);
                  List.iter (fun (objection, sound) -> if not (sound got) then wrong ("the answer: " ^ objection)) holds;
                  if List.exists (near want) printed then wrong "the answer is a number printed in the question";
                  (* exactly the mistakes of the form that show, in order *)
                  let listed = q.Rhema_engine.mistakes in
                  let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) listed in
                  let expected_names = List.map fst slips in
                  if names <> expected_names then
                    wrong
                      (Printf.sprintf "the mistakes listed are [%s], not [%s]" (String.concat ", " names)
                         (String.concat ", " expected_names));
                  List.iter
                    (fun (m : Rhema_engine.mistaken) ->
                      Hashtbl.replace made (m.mistake, k) ();
                      (* each mistake is described as itself, not as another *)
                      (match List.assoc_opt m.mistake described with
                      | Some said ->
                          if m.description <> said then fail (Printf.sprintf "%s is described as %S" m.mistake m.description)
                      | None -> fail ("an unknown mistake is listed: " ^ m.mistake));
                      match (m.mistaken_answers, List.assoc_opt m.mistake slips) with
                      | Some [ value ], Some slip -> (
                          match plain_number value with
                          | exception Failure message -> wrong (m.mistake ^ " " ^ message)
                          | mistaken ->
                              if not (near mistaken slip) then
                                wrong (Printf.sprintf "%s comes to %.12g, found here %.12g" m.mistake mistaken slip);
                              (* nor may a marker with a tolerance of one part
                                 in a thousand take it for the right answer *)
                              if not (Float.abs (slip -. want) > 0.01 *. Float.abs want) then
                                wrong (Printf.sprintf "%s gives %.12g, within 1%% of the answer %.12g" m.mistake slip want))
                      | _, None -> ()
                      | _, Some _ -> wrong (m.mistake ^ " does not give one answer"))
                    listed)
          | _ -> wrong "the question does not have one blank")
    done
  done;
  List.iter (fun (k, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) prices;
  Hashtbl.iter (fun k () -> if not (List.mem_assoc k prices) then fail ("a kind the header does not list: " ^ k)) seen;
  (* each mistake shows on the forms it belongs to (and, by the lists above,
     on no other) *)
  List.iter
    (fun (mistake, k) -> if not (Hashtbl.mem made (mistake, k)) then fail (Printf.sprintf "%s never listed on %s" mistake k))
    [ ("half_forgotten", "sinh_value"); ("half_forgotten", "cosh_value"); ("root_sign", "cosh_from_sinh");
      ("root_sign", "sinh_from_cosh"); ("log_not_halved", "artanh_log"); ("osborn_sign", "cosh_double");
      ("doubled", "sinh_double"); ("small_term_dropped", "equation"); ("circular_sign", "cosh_derivative");
      ("circular_sign", "sinh_integral"); ("chain_factor_lost", "sinh_derivative"); ("chain_factor_lost", "cosh_derivative");
      ("chain_factor_lost", "sinh_integral"); ("chain_factor_lost", "cosh_integral"); ("lower_limit_dropped", "sinh_integral");
      ("one_left_out", "catenary_length") ];
  Hashtbl.iter
    (fun (mistake, k) () ->
      if
        List.mem (mistake, k)
          [ ("half_forgotten", "tanh_value"); ("log_not_halved", "arsinh_log"); ("log_not_halved", "arcosh_log");
            ("circular_sign", "sinh_derivative"); ("circular_sign", "cosh_integral"); ("lower_limit_dropped", "cosh_integral") ]
      then fail (Printf.sprintf "%s is listed on %s, where it is no mistake" mistake k))
    made;
  (* every choice the grammar offers came up, and nothing else *)
  List.iter
    (fun (label, choices) ->
      List.iter (fun what -> if not (Hashtbl.mem noted (label, what)) then fail (label ^ ": never asked with " ^ what)) choices)
    offered;
  Hashtbl.iter
    (fun (label, what) () ->
      match List.assoc_opt label offered with
      | None -> fail (Printf.sprintf "%s, which is not expected of any question: asked with %s" label what)
      | Some choices -> if not (List.mem what choices) then fail (label ^ ": asked with " ^ what))
    noted;
  if !failures = 0 then print_endline "Rhema hyperbolic tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d hyperbolic test(s) failed." !failures);
    exit 1
  end
