(* Independent checks for inverse_trig.rhm. Every question is matched against
   the whole sentence of its form, the numbers are read back from the LaTeX
   of that sentence (whole numbers, fractions, square roots and multiples of
   pi), and the answer is found again here with the floating-point functions
   of the machine: the inverse function itself, the printed expression
   evaluated as it stands, a numerical derivative of the printed function,
   Simpson's rule on the printed integrand. Never by the right-angled
   triangle the grammar takes its ratios from, nor by a double-angle, a
   half-angle or an addition formula, nor by an antiderivative. What is found
   must agree with the engine's exact answer to nine places.

   The working, form by form:

     arcsine_value, arccosine_value, arctangent_value
                     the number inside the brackets is read (a fraction with
                     a root above or below, a root, 0 or 1, with or without
                     a minus sign) and the inverse function of the machine
                     applied to it
     composite_ratio the printed fraction is read, the inverse function
                     applied to it, and the outer function applied to that
                     angle
     back_in_range   the printed multiple of pi is read, the function applied
                     to it and the inverse function applied to that value.
                     (Only here the comparison is to seven places: the
                     inverse sine is steep at the end of its range.) The
                     printed angle must lie outside the range of the inverse
                     function, and its tangent must have a value
     double_angle    the outer function of twice the angle that the inverse
                     function gives
     half_angle      the tangent of half the angle that the inverse function
                     gives
     tangent_of_sum  the tangent of the sum, or the difference, of the two
                     arctangents; the tangent must have a value there, and
                     the two angles of a difference must differ
     sine_of_sum, cosine_of_sum
                     the sine or the cosine of the sum of the two angles that
                     the inverse functions give; the two must not add up to
                     a right angle
     arctangent_slope
                     the printed function arctan(kx) is differenced about
                     the printed place with four steps, each half the one
                     before, and the central differences, whose error is a
                     series in even powers of the step, are extrapolated to
                     a step of nothing
     arcsine_slope, arccosine_slope
                     the same differencing of the inverse function of the
                     machine, with steps that stay well inside the distance
                     from the printed place to 1
     arctangent_integral, arcsine_integral
                     the printed integrand, k / (A + x^2) or
                     k / sqrt(A - x^2), is integrated between the printed
                     limits by Simpson's rule with 1024 and with 2048
                     pieces, which must agree, and the two are extrapolated.
                     For the arcsine the limits must lie strictly inside
                     the root of A on either side

   How an answer is written. A value of a function, a slope and a tangent
   are fractions (a `Num`, not `plain`). An angle asked for is a `plain`
   formula, a fraction in front of pi (or pi alone, or either with a minus
   sign): a whole number of twelfths of pi, as the header promises, which is
   not 0 and lies in the range of its inverse function, from -6 to 6
   twelfths for the arcsine, from 0 to 12 for the arccosine and from -5 to 5
   for the arctangent. An integral is a plain fraction in front of pi. No
   answer of any form is 0, and no multiple of pi is worth 1000 or more,
   since WeBWorK grades a formula to one part in a thousand.

   The mistakes are worked out from what their descriptions say the student
   does, with the same functions:

     odd_assumed     minus the arccosine of the number without its sign.
                     Listed for the arccosine of every negative number; for
                     -1 it comes to 0, which is written as the plain number
                     0 and is listed there, and there alone
     co_function     the angle is read off the other function for the number
                     without its sign (the arccosine for an arcsine, the
                     arcsine for an arccosine, the arctangent of 1 over the
                     number for an arctangent), and the sign is then dealt
                     with as it should be (minus the angle; pi less the
                     angle for the arccosine). Not listed at the ends 0, 1
                     and -1 of the arcsine and the arccosine, and absent
                     where it is right, at a quarter of pi: for root 2 over
                     2 and for the tangent 1, with either sign
     functions_cancelled
                     the printed number inside, for a ratio; the printed
                     angle itself, for an angle out of range
     ratio_inverted  1 over the right answer; listed for an outer tangent
                     alone
     half_turn_taken the printed angle less pi. Listed exactly where that
                     lies in the range of the inverse function and is not
                     the right answer: it is right for every tangent whose
                     angle is less than 3 pi / 2, and for the arccosine at
                     3 pi / 2
     doubled_outside twice the outer function of the angle itself
     chain_factor_forgotten
                     the slope of the arctangent, differenced, at k times
                     the place
     inside_not_squared
                     k times the slope of the arctangent, differenced, at
                     the place itself
     sign_lost       the slope of the arccosine without its sign; not listed
                     for the arcsine
     root_forgotten  the square of the slope found, with the sign of the
                     slope
     tangents_added  the sum, or the difference, of the two printed tangents
     denominator_sign
                     that sum or difference over 1 with the other sign in
                     front of the product; not listed for a difference of
                     two tangents whose product is 1, where there would be
                     nothing to divide by
     halved_outside  half the tangent of the whole angle
     values_added    the sum of the two sines, or of the two cosines
     sum_formula_sign
                     the sine or the cosine of the difference of the two
                     angles
     scale_forgotten k times the growth of arctan(x / a) between the limits,
                     with a the root of the printed A
     scale_wrongly_used
                     k / a times the growth of arcsin(x / a) between the
                     limits

   Each form must list exactly its mistakes, in the order of the
   declarations, with these values, written as their kind requires, each
   described word for word as the grammar declares it, and each more than 1%
   away from the right answer (where the right answer is a whole number, as
   a tangent of a sum can be, a different number, more than 0.2% away). As
   the comments promise, doubling outside and adding the values are listed
   whatever their size, and each must come up with a value above 1.

   Besides the answers: every kind comes up at its price and at no other and
   spends its budget; the grammar's own budget gives a question of price 2;
   a budget outside 1 to 3 gives no question; every question has one blank.
   What each form is asked with is pinned: every choice the grammar offers
   must come up, and nothing else. That is each number of the table of
   principal values with either sign; each ratio of the six triangles of the
   header (3, 4, 5; 5, 12, 13; 8, 15, 17; 7, 24, 25; 20, 21, 29; 9, 40, 41)
   seen from either acute angle, under the inverse function that goes with
   it; an outer function that the inverse does not undo; the twelfths of pi
   from 7 to 23 that are out of range and neither pi nor, for the tangent,
   3 pi / 2; every pair of the tangents 1/3, 1/2, 2, 3, 4 and 5 that is not
   turned away; every pair of angles that do not add up to a right angle;
   every integrand with each of its pairs of limits. Those choices and the
   descriptions are the only things taken from the grammar. The working of
   this file is itself tried first on numbers, integrals and slopes that are
   known. The weights are not looked at. *)

module F = Rhema_formula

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

(* Two numbers that are the same to nine places of the larger; two numbers
   that are both nothing are the same too (the smallest answer of the
   grammar that is not 0 is more than a thousandth in size). *)
let within places a b =
  let gap = Float.abs (a -. b) in
  gap <= places *. Float.max (Float.abs a) (Float.abs b) || gap <= 1e-12

let near = within 1e-9

(* The same to seven places: for the inverse of a value at the very end of
   its range. *)
let roughly = within 1e-7

let range first last = List.init (max 0 (last - first + 1)) (fun i -> first + i)

(* The pi of this file. *)
let pi = 4.0 *. atan 1.0

(* ---- The functions --------------------------------------------------------- *)

(* The three functions, by the names they are printed with, and their
   inverses. *)
let direct name =
  match name with "sin" -> sin | "cos" -> cos | "tan" -> tan | _ -> failwith ("an unknown function: " ^ name)

let inverse name x =
  match name with
  | "sin" | "cos" ->
      if not (Float.abs x <= 1.0) then failwith "an inverse sine or cosine of a number beyond 1";
      if name = "sin" then asin x else acos x
  | "tan" -> atan x
  | _ -> failwith ("an unknown function: " ^ name)

(* The words of a kind: arcsine_value, sine_of_sum. *)
let in_full name =
  match name with "sin" -> "sine" | "cos" -> "cosine" | "tan" -> "tangent" | _ -> failwith ("an unknown function: " ^ name)

(* Whether an angle lies in the range of the inverse function: from -pi/2 to
   pi/2 for the arcsine, from 0 to pi for the arccosine, and strictly
   between -pi/2 and pi/2 for the arctangent. *)
let in_range name angle =
  let slack = 1e-9 in
  match name with
  | "sin" -> angle >= -.(pi /. 2.0) -. slack && angle <= (pi /. 2.0) +. slack
  | "cos" -> angle >= -.slack && angle <= pi +. slack
  | "tan" -> Float.abs angle < (pi /. 2.0) -. slack
  | _ -> failwith ("an unknown function: " ^ name)

(* The same ranges in twelfths of pi, the ends counted in. *)
let twelfths_of name =
  match name with "sin" -> (-6, 6) | "cos" -> (0, 12) | "tan" -> (-5, 5) | _ -> failwith ("an unknown function: " ^ name)

(* ---- A number read from LaTeX ---------------------------------------------- *)

(* A whole number, \pi, \sqrt{..} and \frac{..}{..}, written one after the
   other for a product (2\sqrt{3}, 7 \pi), with a minus sign in front or
   not. Anything else, or anything left over, is refused. *)
let latex_value text =
  let length = String.length text in
  let refuse () = failwith (Printf.sprintf "%S is not a number this file can read" text) in
  let at = ref 0 in
  let ahead s =
    let l = String.length s in
    !at + l <= length && String.sub text !at l = s
  in
  let take s =
    if ahead s then begin
      at := !at + String.length s;
      true
    end
    else false
  in
  let expect s = if not (take s) then refuse () in
  let digit () = !at < length && text.[!at] >= '0' && text.[!at] <= '9' in
  let rec signed () =
    let minus = take "-" in
    let size = product () in
    if minus then -.size else size
  and product () =
    let rec further so_far =
      let back = !at in
      ignore (take " ");
      if digit () || ahead "\\" then further (so_far *. factor ())
      else begin
        at := back;
        so_far
      end
    in
    further (factor ())
  and factor () =
    if take "\\pi" then pi
    else if take "\\sqrt{" then begin
      let under = signed () in
      expect "}";
      if under < 0.0 then refuse ();
      sqrt under
    end
    else if take "\\frac{" then begin
      let above = signed () in
      expect "}{";
      let below = signed () in
      expect "}";
      if below = 0.0 then refuse ();
      above /. below
    end
    else begin
      let start = !at in
      while digit () do
        incr at
      done;
      if !at = start || (!at - start > 1 && text.[start] = '0') then refuse ();
      float_of_string (String.sub text start (!at - start))
    end
  in
  let value = signed () in
  if !at <> length then refuse ();
  value

(* ---- Integrals and slopes -------------------------------------------------- *)

let simpson f low high pieces =
  let width = (high -. low) /. float_of_int pieces in
  let total = ref (f low +. f high) in
  for i = 1 to pieces - 1 do
    total := !total +. ((if i land 1 = 1 then 4.0 else 2.0) *. f (low +. (float_of_int i *. width)))
  done;
  !total *. width /. 3.0

(* The integral between two limits: Simpson's rule with 1024 and with 2048
   pieces, which must agree; its error falls sixteenfold from the one to the
   other, and the two are extrapolated on that. *)
let integral f low high =
  if not (low < high) then failwith "the limits of an integral are not in order";
  let coarse = simpson f low high 1024 and fine = simpson f low high 2048 in
  if not (Float.abs (fine -. coarse) <= 1e-8 *. Float.abs fine) then failwith "Simpson's rule has not settled on an integral";
  fine +. ((fine -. coarse) /. 15.0)

(* The slope of a function at a place, where the function is smooth as far
   as `reach` on either side (and beyond, off the line of the numbers):
   central differences with the steps reach / 16, 32, 64 and 128, whose
   error is a series in even powers of the step, extrapolated to a step of
   nothing (Richardson's scheme). The last two extrapolations must agree. *)
let slope f x reach =
  if not (reach > 0.0) then failwith "a slope at a place where the function is not smooth";
  let levels = 4 in
  let table =
    Array.init levels (fun level ->
        let step = reach /. float_of_int (16 lsl level) in
        (f (x +. step) -. f (x -. step)) /. (2.0 *. step))
  in
  for column = 1 to levels - 1 do
    let gain = (4.0 ** float_of_int column) -. 1.0 in
    for level = levels - 1 downto column do
      table.(level) <- table.(level) +. ((table.(level) -. table.(level - 1)) /. gain)
    done
  done;
  if not (near table.(levels - 1) table.(levels - 2)) then failwith "the differences have not settled on a slope";
  table.(levels - 1)

(* ---- How an answer is written ---------------------------------------------- *)

type written =
  | Fraction of Rhema_number.t  (* a number: whole or a fraction *)
  | Pi_times of Rhema_number.t
      (* one fraction in front of pi, or pi alone, with a minus sign or
         without: the fraction, with that sign *)
  | Other

(* An answer of the engine: what it comes to, whether it is graded with the
   functions switched off, and how it is written. *)
type given = { number : float; plain : bool; written : written }

let written_of formula =
  let front c = Rhema_number.compare c Rhema_number.zero > 0 && not (Rhema_number.equal c (Rhema_number.of_int 1)) in
  let multiple_of_pi = function
    | F.Pi -> Some (Rhema_number.of_int 1)
    | F.Multiply (F.Constant c, F.Pi) when front c -> Some c
    | _ -> None
  in
  match formula with
  | F.Negate inner -> ( match multiple_of_pi inner with Some c -> Pi_times (Rhema_number.negate c) | None -> Other)
  | formula -> ( match multiple_of_pi formula with Some c -> Pi_times c | None -> Other)

let given value =
  let inner plain = function
    | Rhema_engine.Num n -> { number = Rhema_number.to_float n; plain; written = Fraction n }
    | Rhema_engine.Formula f -> { number = F.evaluate_with (fun _ -> None) f; plain; written = written_of f }
    | other -> failwith ("not a number: " ^ Rhema_engine.describe_value other)
  in
  match value with Rhema_engine.Plain value -> inner true value | value -> inner false value

(* How an answer must be written. *)
type shape =
  | Rational  (* a fraction or a whole number, not plain *)
  | Times_pi  (* a plain formula, a fraction in front of pi *)
  | Twelfths of int * int
      (* such a formula that is a whole number of twelfths of pi, not 0,
         from the first number of twelfths to the second *)
  | Plain_nothing  (* the plain number 0: a mistaken angle that is none *)

(* A mistaken angle is a whole number of twelfths too, of any size that a
   question can give. *)
let any_twelfths = Twelfths (-24, 24)

(* What is wrong with an answer of the engine that should come to `value`
   and be written in a shape; nothing when it is as it should be. *)
let objections ?(loose = false) got value shape =
  let said = ref [] in
  let say message = said := message :: !said in
  if not ((if loose then roughly else near) got.number value) then
    say (Printf.sprintf "comes to %.12g, found here %.12g" got.number value);
  (match (shape, got.written) with
  | Rational, Fraction _ when not got.plain -> ()
  | Rational, _ -> say "is not a fraction"
  | Times_pi, Pi_times _ when got.plain -> ()
  | Times_pi, _ -> say "is not a plain fraction in front of pi"
  | Twelfths (low, high), Pi_times c when got.plain ->
      let count = Rhema_number.multiply c (Rhema_number.of_int 12) in
      if not (Rhema_number.is_integer count) then say "is not a whole number of twelfths of pi"
      else begin
        let count = count.Rhema_number.numerator in
        if count = 0 then say "is the angle 0";
        if count < low || count > high then say (Printf.sprintf "is %d twelfths of pi, outside the range from %d to %d" count low high)
      end
  | Twelfths _, _ -> say "is not a plain fraction in front of pi"
  | Plain_nothing, Fraction n when got.plain && Rhema_number.is_zero n -> ()
  | Plain_nothing, _ -> say "is not the plain number 0");
  List.rev !said

(* Whether WeBWorK, which grades to one part in a thousand, tells a mistaken
   answer from the right one: it is more than 1% away. A right answer that
   is a whole number is graded more tightly by the engine (no other whole
   number passes), so there a different number is enough, more than 0.2%
   away below 1000. *)
let told_apart ~whole right slip =
  if whole then (not (near slip right)) && (Float.abs right >= 1000.0 || Float.abs (slip -. right) > 0.002 *. Float.abs right)
  else Float.abs (slip -. right) > 0.01 *. Float.abs right

(* ---- Reading a question ---------------------------------------------------- *)

(* The pattern of a prompt is the whole sentence, with a group wherever a
   number or a name stands. A whole number is written without a sign and
   without a leading zero. *)
let words = Str.quote
let a_number = "\\([1-9][0-9]*\\)"
let one_of choices = "\\(" ^ String.concat "\\|" (List.map Str.quote choices) ^ "\\)"
let a_function = one_of [ "sin"; "cos"; "tan" ]
let bare_fraction = Str.quote {|\frac{|} ^ "[1-9][0-9]*" ^ Str.quote "}{" ^ "[1-9][0-9]*" ^ Str.quote "}"

(* A ratio of two sides. *)
let a_fraction = "\\(" ^ bare_fraction ^ "\\)"

(* A tangent: a fraction or a whole number. *)
let a_ratio = "\\(" ^ bare_fraction ^ "\\|[1-9][0-9]*\\)"

(* An angle: a multiple of pi over a whole number. *)
let an_angle = "\\(" ^ Str.quote {|\frac{|} ^ "[1-9][0-9]*" ^ Str.quote {| \pi}{|} ^ "[1-9][0-9]*" ^ Str.quote "}" ^ "\\)"

(* What stands in a pair of brackets or as a limit: read afterwards by
   latex_value, which refuses what is not a number, and pinned word for word
   by the choices at the end. *)
let anything = "\\(.*\\)"

let groups_of count pattern text =
  if Str.string_match (Str.regexp (pattern ^ "$")) text 0 && Str.match_end () = String.length text then
    Some (List.init count (fun n -> Str.matched_group (n + 1) text))
  else None

let exact = {| Give the exact value, with [`\pi`] written as pi where it is needed.|}

(* ---- What was generated ---------------------------------------------------- *)

(* What each form was asked with, to compare at the end with the choices the
   grammar offers: none may be missing and none may be new. *)
let noted : (string * string, unit) Hashtbl.t = Hashtbl.create 1024

let note label what = Hashtbl.replace noted (label, what) ()

(* An angle as it is noted: to six places. *)
let angle_noted angle = Printf.sprintf "%.6f" angle

(* ---- The answers, form by form --------------------------------------------- *)

(* The right answer found here, how it must be written, whether it is
   compared to seven places only, and the answer of each mistake that the
   question must list, in the order of the declarations. *)
type expected = { want : float; shape : shape; loose : bool; slips : (string * float * shape) list }

(* A mistake that comes to the right answer is not listed by the engine:
   it is taken out here, and where that happened is noted, to be pinned. *)
let unless_right label what want slips =
  List.filter
    (fun (_, value, _) ->
      if near value want then begin
        note label what;
        false
      end
      else true)
    slips

let expected (q : Rhema_engine.question) =
  let k = kind q and p = q.Rhema_engine.prompt in
  let read count parts =
    match groups_of count (String.concat "" parts) p with
    | Some values -> values
    | None -> failwith "the wording is not the expected one"
  in
  let real = float_of_int in
  match k with
  | "arcsine_value" | "arccosine_value" | "arctangent_value" -> (
      match read 2 [ words {|Find [`\arc|}; a_function; words {|\left(|}; anything; words {|\right)`].|}; words exact ] with
      | [ name; inside ] ->
          if k <> "arc" ^ in_full name ^ "_value" then failwith "the function asked is not that of the kind";
          note (k ^ ": of") inside;
          let x = latex_value inside in
          let size = Float.abs x in
          let want = inverse name x in
          (* the ends of the arcsine and the arccosine, where the grammar
             does not list the angle of the other function *)
          let at_an_end = name <> "tan" && (size = 0.0 || near size 1.0) in
          (* minus the arccosine of the number without its sign: for -1 that
             is the angle 0, written as the plain number *)
          let odd =
            if name = "cos" && x < 0.0 then begin
              let taken_as_odd = -.acos size in
              if Float.abs taken_as_odd < 1e-9 then begin
                note (k ^ ": taken to be odd, it is 0") inside;
                [ ("odd_assumed", taken_as_odd, Plain_nothing) ]
              end
              else [ ("odd_assumed", taken_as_odd, any_twelfths) ]
            end
            else []
          in
          let other =
            if at_an_end then []
            else
              let read_off = match name with "sin" -> acos size | "cos" -> asin size | _ -> atan (1.0 /. size) in
              let with_sign =
                if x >= 0.0 then read_off else if name = "cos" then pi -. read_off else -.read_off
              in
              unless_right (k ^ ": the other function gives the same angle") inside want [ ("co_function", with_sign, any_twelfths) ]
          in
          let low, high = twelfths_of name in
          { want; shape = Twelfths (low, high); loose = false; slips = odd @ other }
      | _ -> assert false)
  | "composite_ratio" -> (
      match read 3 [ words {|Find [`\|}; a_function; words {|\left(\arc|}; a_function; words " "; a_fraction; words {|\right)`].|} ] with
      | [ outer; inner; ratio ] ->
          if outer = inner then failwith "the outer function is the one that the inverse undoes";
          note (k ^ ": asked") (String.concat " " [ outer; "arc" ^ inner; ratio ]);
          let x = latex_value ratio in
          let want = direct outer (inverse inner x) in
          { want;
            shape = Rational;
            loose = false;
            slips = ("functions_cancelled", x, Rational) :: (if outer = "tan" then [ ("ratio_inverted", 1.0 /. want, Rational) ] else []) }
      | _ -> assert false)
  | "back_in_range" -> (
      match
        read 3
          [ words {|Find [`\arc|}; a_function; words {|\left(\|}; a_function; words " "; an_angle; words {|\right)`].|}; words exact ]
      with
      | [ name; inner; printed ] ->
          if inner <> name then failwith "the inverse function is not that of the function inside";
          let asked = name ^ " " ^ printed in
          note (k ^ ": asked") asked;
          let angle = latex_value printed in
          if in_range name angle then failwith "the angle is in the range of the inverse function already";
          if name = "tan" && Float.abs (cos angle) < 1e-9 then failwith "the tangent has no value at the angle";
          let want = inverse name (direct name angle) in
          let half_turn_off = angle -. pi in
          let half_turn =
            if in_range name half_turn_off then
              unless_right (k ^ ": half a turn off is right") asked want [ ("half_turn_taken", half_turn_off, any_twelfths) ]
            else []
          in
          let low, high = twelfths_of name in
          { want; shape = Twelfths (low, high); loose = true; slips = ("functions_cancelled", angle, any_twelfths) :: half_turn }
      | _ -> assert false)
  | "double_angle" -> (
      match read 3 [ words {|Find [`\|}; a_function; words {|\left(2 \arc|}; a_function; words " "; a_fraction; words {|\right)`].|} ] with
      | [ outer; inner; ratio ] ->
          note (k ^ ": asked") (String.concat " " [ outer; "arc" ^ inner; ratio ]);
          let angle = inverse inner (latex_value ratio) in
          let doubled = 2.0 *. direct outer angle in
          (* listed whatever its size, as the comments promise *)
          if outer <> "tan" && doubled > 1.0 then note (k ^ ": the doubled value is more than 1") (outer ^ " arc" ^ inner);
          { want = direct outer (2.0 *. angle); shape = Rational; loose = false; slips = [ ("doubled_outside", doubled, Rational) ] }
      | _ -> assert false)
  | "arctangent_slope" -> (
      match
        read 2 [ words {|Find the slope of the graph of [`y = \arctan(|}; a_number; words {|x)`] at [`x = |}; a_number; words "`]." ]
      with
      | [ factor; place ] ->
          note (k ^ ": asked") (factor ^ " " ^ place);
          let factor = real (int_of_string factor) and place = real (int_of_string place) in
          (* arctan(kx) is smooth at least as far as 1 from any place *)
          { want = slope (fun x -> atan (factor *. x)) place 1.0;
            shape = Rational;
            loose = false;
            slips =
              [ ("chain_factor_forgotten", slope atan (factor *. place) 1.0, Rational);
                ("inside_not_squared", factor *. slope atan place 1.0, Rational) ] }
      | _ -> assert false)
  | "arcsine_slope" | "arccosine_slope" -> (
      match
        read 2 [ words {|Find the slope of the graph of [`y = \arc|}; one_of [ "sin"; "cos" ]; words {| x`] at [`x = |}; a_fraction; words "`]." ]
      with
      | [ name; place ] ->
          if k <> "arc" ^ in_full name ^ "_slope" then failwith "the function asked is not that of the kind";
          note (k ^ ": at") place;
          let place = latex_value place in
          if not (place > 0.0 && place < 1.0) then failwith "the place is not strictly between 0 and 1";
          let want = slope (inverse name) place (1.0 -. place) in
          let squared = if want < 0.0 then -.(want *. want) else want *. want in
          { want;
            shape = Rational;
            loose = false;
            slips = (if name = "cos" then [ ("sign_lost", Float.abs want, Rational) ] else []) @ [ ("root_forgotten", squared, Rational) ] }
      | _ -> assert false)
  | "tangent_of_sum" -> (
      match
        read 3
          [ words {|Find [`\tan\left(\arctan |}; a_ratio; words " "; one_of [ "+"; "-" ]; words {| \arctan |}; a_ratio; words {|\right)`].|} ]
      with
      | [ first; sign; second ] ->
          let asked = String.concat " " [ first; sign; second ] in
          note (k ^ ": asked") asked;
          let a = latex_value first and b = latex_value second in
          let plus = sign = "+" in
          let s = atan a and t = if plus then atan b else -.atan b in
          if Float.abs (cos (s +. t)) < 1e-9 then failwith "the tangent of the sum has no value";
          if Float.abs (s +. t) < 1e-9 then failwith "the two angles of the difference are the same";
          let above = if plus then a +. b else a -. b in
          (* the sign underneath that belongs to the other of the two *)
          let below = if plus then 1.0 +. (a *. b) else 1.0 -. (a *. b) in
          let wrong_sign =
            if Float.abs below < 1e-9 then begin
              note (k ^ ": nothing to divide by with the wrong sign") asked;
              []
            end
            else [ ("denominator_sign", above /. below, Rational) ]
          in
          { want = tan (s +. t); shape = Rational; loose = false; slips = ("tangents_added", above, Rational) :: wrong_sign }
      | _ -> assert false)
  | "half_angle" -> (
      match read 2 [ words {|Find [`\tan\left(\frac{1}{2} \arc|}; a_function; words " "; a_fraction; words {|\right)`].|} ] with
      | [ inner; ratio ] ->
          note (k ^ ": asked") ("arc" ^ inner ^ " " ^ ratio);
          let angle = inverse inner (latex_value ratio) in
          { want = tan (angle /. 2.0); shape = Rational; loose = false; slips = [ ("halved_outside", tan angle /. 2.0, Rational) ] }
      | _ -> assert false)
  | "sine_of_sum" | "cosine_of_sum" -> (
      match
        read 5
          [ words {|Find [`\|}; one_of [ "sin"; "cos" ]; words {|\left(\arc|}; a_function; words " "; a_fraction; words {| + \arc|};
            a_function; words " "; a_fraction; words {|\right)`].|} ]
      with
      | [ outer; first; first_ratio; second; second_ratio ] ->
          if k <> in_full outer ^ "_of_sum" then failwith "the function asked is not that of the kind";
          note (k ^ ": first") ("arc" ^ first ^ " " ^ first_ratio);
          note (k ^ ": second") ("arc" ^ second ^ " " ^ second_ratio);
          let s = inverse first (latex_value first_ratio) and t = inverse second (latex_value second_ratio) in
          note (k ^ ": angles") (angle_noted s ^ " " ^ angle_noted t);
          if Float.abs (s +. t -. (pi /. 2.0)) < 1e-9 then failwith "the two angles add up to a right angle";
          let added = direct outer s +. direct outer t in
          (* listed whatever its size, as the comments promise *)
          if added > 1.0 then note (k ^ ": the values added come to more than 1") "seen";
          { want = direct outer (s +. t);
            shape = Rational;
            loose = false;
            slips = [ ("values_added", added, Rational); ("sum_formula_sign", direct outer (s -. t), Rational) ] }
      | _ -> assert false)
  | "arctangent_integral" -> (
      match
        read 4
          [ words {|Evaluate [`\int_{|}; anything; words "}^{"; anything; words {|} \frac{|}; a_number; words "}{"; a_number;
            words {| + x^2} \, dx`].|}; words exact ]
      with
      | [ low; high; above; constant ] ->
          note (k ^ ": asked") (String.concat " | " [ low; high; above; constant ]);
          let low = latex_value low and high = latex_value high in
          let above = real (int_of_string above) and constant = real (int_of_string constant) in
          let a = sqrt constant in
          { want = integral (fun x -> above /. (constant +. (x *. x))) low high;
            shape = Times_pi;
            loose = false;
            slips = [ ("scale_forgotten", above *. (atan (high /. a) -. atan (low /. a)), Times_pi) ] }
      | _ -> assert false)
  | "arcsine_integral" -> (
      match
        read 4
          [ words {|Evaluate [`\int_{|}; anything; words "}^{"; anything; words {|} \frac{|}; a_number; words {|}{\sqrt{|}; a_number;
            words {| - x^2}} \, dx`].|}; words exact ]
      with
      | [ low; high; above; constant ] ->
          note (k ^ ": asked") (String.concat " | " [ low; high; above; constant ]);
          let low = latex_value low and high = latex_value high in
          let above = real (int_of_string above) and constant = real (int_of_string constant) in
          let a = sqrt constant in
          if not (low > -.a && high < a) then failwith "the limits do not lie strictly inside the root of the constant";
          { want = integral (fun x -> above /. sqrt (constant -. (x *. x))) low high;
            shape = Times_pi;
            loose = false;
            slips = [ ("scale_wrongly_used", above /. a *. (asin (high /. a) -. asin (low /. a)), Times_pi) ] }
      | _ -> assert false)
  | _ -> failwith "an unknown kind"

(* ---- The working of this file, tried on what is known ---------------------- *)

let check_working () =
  let try_number what found wanted =
    if not (near found wanted) then fail (Printf.sprintf "the working: %s is %.12g, found %.12g" what wanted found)
  in
  let refused what work =
    match work () with exception Failure _ -> () | _ -> fail ("the working: " ^ what ^ " is not refused")
  in
  try_number "the pi of this file" pi 3.14159265358979;
  (* numbers read *)
  List.iter
    (fun (text, wanted) -> try_number ("the number " ^ text) (latex_value text) wanted)
    [ ("0", 0.0); ("12", 12.0); ("-1", -1.0); ({|\frac{3}{5}|}, 0.6); ({|-\frac{1}{2}|}, -0.5);
      ({|\frac{\sqrt{3}}{2}|}, 0.866025403784439); ({|-\frac{\sqrt{2}}{2}|}, -0.707106781186548);
      ({|\frac{1}{\sqrt{3}}|}, 0.577350269189626); ({|\sqrt{3}|}, 1.73205080756888); ({|2\sqrt{3}|}, 3.46410161513775);
      ({|\frac{7 \pi}{12}|}, 1.83259571459405); ({|\frac{3 \pi}{2}|}, 4.71238898038469); ({|\pi|}, pi) ];
  List.iter
    (fun text -> refused ("the number " ^ text) (fun () -> latex_value text))
    [ ""; "x"; "01"; "3 "; " 3"; "--1"; "1.5"; {|\frac{1}{0}|}; {|\frac{1}{2|}; {|\sin 2|}; {|\sqrt{-3}|}; {|\frac{1}{2}}|}; "3 x" ];
  (* the functions *)
  try_number "the arcsine of a half" (inverse "sin" 0.5) (pi /. 6.0);
  try_number "the arccosine of minus a half" (inverse "cos" (-0.5)) (2.0 *. pi /. 3.0);
  try_number "the arctangent of minus 1" (inverse "tan" (-1.0)) (-.pi /. 4.0);
  try_number "the tangent of the arcsine of 3/5" (direct "tan" (inverse "sin" 0.6)) 0.75;
  refused "an arcsine of 5/4" (fun () -> inverse "sin" 1.25);
  refused "an arccosine of -5/4" (fun () -> inverse "cos" (-1.25));
  List.iter
    (fun (name, twelfths, inside) ->
      if in_range name (float_of_int twelfths *. pi /. 12.0) <> inside then
        fail (Printf.sprintf "the working: whether %d twelfths of pi is in the range of the inverse of %s" twelfths name);
      let low, high = twelfths_of name in
      if (twelfths >= low && twelfths <= high) <> inside then
        fail (Printf.sprintf "the working: the range of the inverse of %s in twelfths, at %d" name twelfths))
    [ ("sin", -7, false); ("sin", -6, true); ("sin", 0, true); ("sin", 6, true); ("sin", 7, false); ("cos", -1, false);
      ("cos", 0, true); ("cos", 12, true); ("cos", 13, false); ("tan", -6, false); ("tan", -5, true); ("tan", 5, true);
      ("tan", 6, false) ];
  (* integrals *)
  try_number "the integral of x^2 from 0 to 3" (integral (fun x -> x *. x) 0.0 3.0) 9.0;
  try_number "the integral of the cosine over a quarter turn" (integral cos 0.0 (pi /. 2.0)) 1.0;
  try_number "the integral of exp from -1 to 1" (integral exp (-1.0) 1.0) (exp 1.0 -. exp (-1.0));
  try_number "the integral of 1/x from 1 to 3" (integral (fun x -> 1.0 /. x) 1.0 3.0) (log 3.0);
  refused "an integral with its limits out of order" (fun () -> integral cos 1.0 0.0);
  refused "an integral up to a place where the integrand has no bound" (fun () -> integral (fun x -> 1.0 /. sqrt x) 0.0 1.0);
  (* slopes *)
  try_number "the slope of the sine at 0" (slope sin 0.0 1.0) 1.0;
  try_number "the slope of x^3 at 2" (slope (fun x -> x *. x *. x) 2.0 1.0) 12.0;
  try_number "the slope of exp at 1" (slope exp 1.0 1.0) (exp 1.0);
  try_number "the slope of the square root at 4" (slope sqrt 4.0 4.0) 0.25;
  try_number "the slope of 1/x at 1/5" (slope (fun x -> 1.0 /. x) 0.2 0.2) (-25.0);
  refused "a slope with nothing to either side" (fun () -> slope sin 0.0 0.0);
  refused "a slope at a corner" (fun () -> slope Float.abs 0.001 1.0);
  (* how a formula is read *)
  let number n d = F.Constant (Rhema_number.make n d) in
  List.iter
    (fun (what, formula, wanted) -> if written_of formula <> wanted then fail ("the working: how " ^ what ^ " is read"))
    [ ("pi", F.Pi, Pi_times (Rhema_number.of_int 1));
      ("-pi", F.Negate F.Pi, Pi_times (Rhema_number.of_int (-1)));
      ("3/4 pi", F.Multiply (number 3 4, F.Pi), Pi_times (Rhema_number.make 3 4));
      ("-(1/12 pi)", F.Negate (F.Multiply (number 1 12, F.Pi)), Pi_times (Rhema_number.make (-1) 12));
      ("1 pi", F.Multiply (number 1 1, F.Pi), Other);
      ("-3/4 pi", F.Multiply (number (-3) 4, F.Pi), Other);
      ("pi 3", F.Multiply (F.Pi, number 3 1), Other);
      ("3 pi / 4", F.Divide (F.Multiply (number 3 1, F.Pi), number 4 1), Other);
      ("pi + pi", F.Add (F.Pi, F.Pi), Other);
      ("3/4", number 3 4, Other);
      ("0", number 0 1, Other) ];
  (* how an answer is compared *)
  let plain_pi n d = { number = float_of_int n /. float_of_int d *. pi; plain = true; written = Pi_times (Rhema_number.make n d) } in
  let fraction n d = { number = float_of_int n /. float_of_int d; plain = false; written = Fraction (Rhema_number.make n d) } in
  List.iter
    (fun (what, got, value, shape, sound) ->
      if (objections got value shape = []) <> sound then fail ("the working: how " ^ what ^ " is compared"))
    [ ("a fraction", fraction 7 25, 0.28, Rational, true);
      ("a whole number", fraction (-1) 1, -1.0, Rational, true);
      ("another fraction", fraction 7 25, 0.29, Rational, false);
      ("a plain fraction", { (fraction 7 25) with plain = true }, 0.28, Rational, false);
      ("a multiple of pi for a fraction", plain_pi 1 4, pi /. 4.0, Rational, false);
      ("a multiple of pi", plain_pi 1 30, pi /. 30.0, Times_pi, true);
      ("a multiple of pi that is not plain", { (plain_pi 1 30) with plain = false }, pi /. 30.0, Times_pi, false);
      ("a fraction for a multiple of pi", fraction 7 25, 0.28, Times_pi, false);
      ("an angle", plain_pi (-5) 12, -5.0 *. pi /. 12.0, Twelfths (-6, 6), true);
      ("an angle at the end of its range", plain_pi 1 1, pi, Twelfths (0, 12), true);
      ("an angle below its range", plain_pi (-1) 12, -.pi /. 12.0, Twelfths (0, 12), false);
      ("an angle above its range", plain_pi 1 2, pi /. 2.0, Twelfths (-5, 5), false);
      ("an angle in twenty-fourths", plain_pi 1 24, pi /. 24.0, Twelfths (-6, 6), false);
      ("an angle in fifths", plain_pi 1 5, pi /. 5.0, Twelfths (-6, 6), false);
      ("the angle 0", plain_pi 0 1, 0.0, Twelfths (-6, 6), false);
      ("the plain number 0", { (fraction 0 1) with plain = true }, 0.0, Plain_nothing, true);
      ("the number 0 that is not plain", fraction 0 1, 0.0, Plain_nothing, false);
      ("a plain number that is not 0", { (fraction 1 2) with plain = true }, 0.5, Plain_nothing, false);
      ("a multiple of pi for the plain number 0", plain_pi 1 12, pi /. 12.0, Plain_nothing, false) ];
  if objections ~loose:true (fraction 1 2) 0.50000001 Rational <> [] || objections (fraction 1 2) 0.50000001 Rational = [] then
    fail "the working: how an answer is compared to seven places";
  (* how a mistake is told from the right answer *)
  List.iter
    (fun (what, whole, right, slip, sound) ->
      if told_apart ~whole right slip <> sound then fail ("the working: whether " ^ what ^ " is told apart"))
    [ ("a fraction 2% away", false, 0.5, 0.51, true);
      ("a fraction half a percent away", false, 0.5, 0.5025, false);
      ("a fraction and itself", false, 0.5, 0.5, false);
      ("a whole number and one half a percent away", true, 7.0, 7.035, true);
      ("a whole number and one a thousandth away", true, 7.0, 7.007, false);
      ("a whole number and itself", true, 7.0, 7.0, false) ]

(* ---- The choices the grammar offers ---------------------------------------- *)

let rec gcd a b = if b = 0 then abs a else gcd b (a mod b)

(* A fraction as LaTeX prints it, in lowest terms. *)
let fraction above below =
  let common = gcd above below in
  Printf.sprintf {|\frac{%d}{%d}|} (above / common) (below / common)

(* The right-angled triangles of the header, each seen from either of its
   acute angles: the side opposite the angle, the side next to it and the
   longest side. *)
let seen_from_an_angle =
  List.concat_map
    (fun (shorter, longer, longest) -> [ (shorter, longer, longest); (longer, shorter, longest) ])
    [ (3, 4, 5); (5, 12, 13); (8, 15, 17); (7, 24, 25); (20, 21, 29); (9, 40, 41) ]

(* The ratio that names such an angle under each inverse function. *)
let ratio_under name (opposite, adjacent, longest) =
  match name with
  | "sin" -> fraction opposite longest
  | "cos" -> fraction adjacent longest
  | _ -> fraction opposite adjacent

let functions = [ "sin"; "cos"; "tan" ]

(* An angle named by each inverse function in turn. *)
let named_angles = List.concat_map (fun name -> List.map (fun sides -> "arc" ^ name ^ " " ^ ratio_under name sides) seen_from_an_angle) functions

(* The table of principal values. *)
let table_of_sines = [ {|\frac{1}{2}|}; {|\frac{\sqrt{2}}{2}|}; {|\frac{\sqrt{3}}{2}|} ]
let table_of_tangents = [ {|\frac{1}{\sqrt{3}}|}; "1"; {|\sqrt{3}|} ]
let with_either_sign = List.concat_map (fun inside -> [ inside; "-" ^ inside ])

(* The twelfths of pi out of the range of each inverse function. *)
let out_of_range name =
  match name with
  | "sin" -> List.filter (fun m -> m <> 12) (range 7 23)
  | "cos" -> range 13 23
  | _ -> List.filter (fun m -> m <> 12 && m <> 18) (range 7 23)

let angle_asked name m =
  let common = gcd m 12 in
  Printf.sprintf {|%s \frac{%d \pi}{%d}|} name (m / common) (12 / common)

(* The tangents of a sum or a difference: above, below, and as printed. *)
let tangents = [ (1, 3); (1, 2); (2, 1); (3, 1); (4, 1); (5, 1) ]
let tangent_printed (above, below) = if below = 1 then string_of_int above else fraction above below

let pairs_of_tangents keep =
  List.concat_map
    (fun first ->
      List.concat_map
        (fun second ->
          List.filter_map
            (fun sign -> if keep first sign second then Some (String.concat " " [ tangent_printed first; sign; tangent_printed second ]) else None)
            [ "+"; "-" ])
        tangents)
    tangents

let product_is_one (a, b) (c, d) = a * c = b * d

(* The limits and the numbers of the two integrals. *)
let arctangent_integrals =
  List.concat_map
    (fun a ->
      let whole = string_of_int a in
      let high = whole ^ {|\sqrt{3}|} in
      List.concat_map
        (fun k ->
          List.map
            (fun (low, high) -> String.concat " | " [ low; high; string_of_int k; string_of_int (a * a) ])
            [ ("0", whole); ("0", high); (whole, high) ])
        (range 1 6))
    (range 2 6)

let arcsine_integrals =
  List.concat_map
    (fun b ->
      let whole = string_of_int b in
      let high = (if b = 1 then "" else whole) ^ {|\sqrt{3}|} in
      List.concat_map
        (fun k ->
          List.map
            (fun (low, high) -> String.concat " | " [ low; high; string_of_int k; string_of_int (4 * b * b) ])
            [ ("0", whole); ("0", high); ("-" ^ whole, whole); (whole, high) ])
        (range 1 6))
    (range 1 5)

let offered =
  [ ("arcsine_value: of", with_either_sign (table_of_sines @ [ "1" ]));
    ("arccosine_value: of", with_either_sign table_of_sines @ [ "0"; "-1" ]);
    ("arctangent_value: of", with_either_sign table_of_tangents);
    ("arccosine_value: taken to be odd, it is 0", [ "-1" ]);
    ("arcsine_value: the other function gives the same angle", with_either_sign [ {|\frac{\sqrt{2}}{2}|} ]);
    ("arccosine_value: the other function gives the same angle", with_either_sign [ {|\frac{\sqrt{2}}{2}|} ]);
    ("arctangent_value: the other function gives the same angle", [ "1"; "-1" ]);
    ( "composite_ratio: asked",
      List.concat_map
        (fun outer ->
          List.concat_map
            (fun inner ->
              if outer = inner then []
              else List.map (fun sides -> String.concat " " [ outer; "arc" ^ inner; ratio_under inner sides ]) seen_from_an_angle)
            functions)
        functions );
    ("back_in_range: asked", List.concat_map (fun name -> List.map (angle_asked name) (out_of_range name)) functions);
    ( "back_in_range: half a turn off is right",
      angle_asked "cos" 18 :: List.map (angle_asked "tan") (List.filter (fun m -> m < 18) (out_of_range "tan")) );
    ( "double_angle: asked",
      List.concat_map
        (fun (outer, inner) -> List.map (fun sides -> String.concat " " [ outer; "arc" ^ inner; ratio_under inner sides ]) seen_from_an_angle)
        [ ("sin", "sin"); ("cos", "cos"); ("cos", "sin"); ("tan", "tan") ] );
    ("double_angle: the doubled value is more than 1", [ "sin arcsin"; "cos arccos"; "cos arcsin" ]);
    ( "arctangent_slope: asked",
      List.concat_map (fun k -> List.map (fun c -> string_of_int k ^ " " ^ string_of_int c) (range 1 5)) (range 2 7) );
    ("arcsine_slope: at", List.map (ratio_under "sin") seen_from_an_angle);
    ("arccosine_slope: at", List.map (ratio_under "sin") seen_from_an_angle);
    ( "tangent_of_sum: asked",
      pairs_of_tangents (fun first sign second -> if sign = "+" then not (product_is_one first second) else first <> second) );
    ( "tangent_of_sum: nothing to divide by with the wrong sign",
      pairs_of_tangents (fun first sign second -> sign = "-" && product_is_one first second) );
    ("half_angle: asked", named_angles);
    ("arctangent_integral: asked", arctangent_integrals);
    ("arcsine_integral: asked", arcsine_integrals) ]
  @ List.concat_map
      (fun k ->
        [ (k ^ ": first", named_angles);
          (k ^ ": second", named_angles);
          ( k ^ ": angles",
            List.concat_map
              (fun (o, a, _) ->
                List.filter_map
                  (fun (p, q, _) ->
                    (* not the two acute angles of one triangle *)
                    if o = q && a = p then None
                    else Some (angle_noted (atan2 (float_of_int o) (float_of_int a)) ^ " " ^ angle_noted (atan2 (float_of_int p) (float_of_int q))))
                  seen_from_an_angle)
              seen_from_an_angle );
          (k ^ ": the values added come to more than 1", [ "seen" ]) ])
      [ "sine_of_sum"; "cosine_of_sum" ]

let questions_at cost = match cost with 1 -> 3000 | 2 -> 5000 | _ -> 12000

let () =
  check_working ();
  let base = load_file "inverse_trig.rhm" in
  let prices =
    [ ("arcsine_value", 1); ("arccosine_value", 1); ("arctangent_value", 1); ("composite_ratio", 1); ("back_in_range", 2);
      ("double_angle", 2); ("arctangent_slope", 2); ("arcsine_slope", 2); ("arccosine_slope", 2); ("tangent_of_sum", 2);
      ("half_angle", 3); ("sine_of_sum", 3); ("cosine_of_sum", 3); ("arctangent_integral", 3); ("arcsine_integral", 3) ]
  in
  (* the description of each mistake, word for word, in the order of the
     declarations *)
  let described =
    [ ("odd_assumed", "takes the arccosine to be odd, like the arcsine");
      ("co_function", "reads the angle off the other function, the sine for the cosine or one tangent for the other");
      ("functions_cancelled", "cancels the function against an inverse that is not its own, and gives what stands inside");
      ("ratio_inverted", "turns the ratio of the two sides over");
      ("half_turn_taken", "takes half a turn off the angle, which is right for the tangent alone");
      ("doubled_outside", "doubles the value instead of the angle");
      ("chain_factor_forgotten", "leaves out the factor that the chain rule gives");
      ("inside_not_squared", "squares x alone, not the whole of what stands inside");
      ("sign_lost", "leaves out the minus sign of the derivative of the arccosine");
      ("root_forgotten", "leaves out the square root");
      ("tangents_added", "adds or takes away the two tangents, with nothing underneath");
      ("denominator_sign", "takes the wrong sign underneath");
      ("halved_outside", "halves the tangent instead of the angle");
      ("values_added", "adds the two sines, or the two cosines");
      ("sum_formula_sign", "takes the sign that belongs to the formula for a difference");
      ("scale_forgotten", "leaves out the factor 1/a in front of the arctangent");
      ("scale_wrongly_used", "puts a factor 1/a in front of the arcsine, as for the arctangent") ]
  in
  if List.length described <> 17 then fail "the header counts seventeen mistakes";
  let seen = Hashtbl.create 16 and made = Hashtbl.create 32 in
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
          let wrong what = fail (Printf.sprintf "%s: %s, for %S with the answer %s" k what p q.Rhema_engine.answer_text) in
          Hashtbl.replace seen k ();
          if List.assoc_opt k prices <> Some cost then fail (Printf.sprintf "%s at cost %d" k cost);
          if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
          match q.Rhema_engine.answers with
          | [ answer ] -> (
              match (given answer, expected q) with
              | exception Failure message -> wrong message
              | got, { want; shape; loose; slips } ->
                  List.iter (fun objection -> wrong ("the answer " ^ objection)) (objections ~loose got want shape);
                  if Float.abs want < 1e-9 then wrong "the answer found is 0";
                  (* WeBWorK grades a formula to one part in a thousand *)
                  let small_enough shape (written : given) =
                    match shape with Times_pi | Twelfths _ -> Float.abs written.number < 1000.0 | Rational | Plain_nothing -> true
                  in
                  if not (small_enough shape got) then wrong "an answer with pi is worth 1000 or more";
                  let whole = match got.written with Fraction n -> Rhema_number.is_integer n | _ -> false in
                  (* exactly the mistakes of the form, in order *)
                  let listed = q.Rhema_engine.mistakes in
                  let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) listed in
                  let expected_names = List.map (fun (name, _, _) -> name) slips in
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
                      match (m.mistaken_answers, List.find_opt (fun (name, _, _) -> name = m.mistake) slips) with
                      | Some [ value ], Some (_, slip, slip_shape) -> (
                          match given value with
                          | exception Failure message -> wrong (m.mistake ^ ": " ^ message)
                          | mistaken ->
                              List.iter (fun objection -> wrong (m.mistake ^ " " ^ objection)) (objections mistaken slip slip_shape);
                              if not (small_enough slip_shape mistaken) then wrong (m.mistake ^ " gives an answer with pi worth 1000 or more");
                              (* nor may a marker with a tolerance of one part
                                 in a thousand take it for the right answer *)
                              if not (told_apart ~whole want slip) then
                                wrong (Printf.sprintf "%s gives %.12g, too near the answer %.12g" m.mistake slip want))
                      | _, None -> ()
                      | _, Some _ -> wrong (m.mistake ^ " does not give one answer"))
                    listed)
          | _ -> wrong "the question does not have one blank")
    done
  done;
  List.iter (fun (k, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) prices;
  Hashtbl.iter (fun k () -> if not (List.mem_assoc k prices) then fail ("a kind the header does not list: " ^ k)) seen;
  List.iter
    (fun (mistake, k) -> if not (Hashtbl.mem made (mistake, k)) then fail (Printf.sprintf "%s never listed on %s" mistake k))
    [ ("odd_assumed", "arccosine_value"); ("co_function", "arcsine_value"); ("co_function", "arccosine_value");
      ("co_function", "arctangent_value"); ("functions_cancelled", "composite_ratio"); ("functions_cancelled", "back_in_range");
      ("ratio_inverted", "composite_ratio"); ("half_turn_taken", "back_in_range"); ("doubled_outside", "double_angle");
      ("chain_factor_forgotten", "arctangent_slope"); ("inside_not_squared", "arctangent_slope"); ("sign_lost", "arccosine_slope");
      ("root_forgotten", "arcsine_slope"); ("root_forgotten", "arccosine_slope"); ("tangents_added", "tangent_of_sum");
      ("denominator_sign", "tangent_of_sum"); ("halved_outside", "half_angle"); ("values_added", "sine_of_sum");
      ("values_added", "cosine_of_sum"); ("sum_formula_sign", "sine_of_sum"); ("sum_formula_sign", "cosine_of_sum");
      ("scale_forgotten", "arctangent_integral"); ("scale_wrongly_used", "arcsine_integral") ];
  List.iter
    (fun (mistake, _) ->
      if not (Hashtbl.fold (fun (name, _) () found -> found || name = mistake) made false) then fail (mistake ^ " is never listed"))
    described;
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
  if !failures = 0 then print_endline "Rhema inverse_trig tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d inverse_trig test(s) failed." !failures);
    exit 1
  end
