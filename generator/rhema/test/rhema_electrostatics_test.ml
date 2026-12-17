(* Independent checks for electrostatics.rhm. Nothing here uses the
   grammar's formulas: no 90 q1 q2 / r^2, no 9000 q / r^2 or 9000 q / r, no
   1000 F / q, no ratio m^2, no 1000 V / d, no a s from the square roots of
   the charges and no speed set before the voltage is written anywhere.
   Every question is matched against the whole sentence of its form, each
   number in the sentence is read from its place together with its unit
   (the constant of Coulomb's law too, as it is printed, 9 times 10 to the
   9), every quantity is put into SI units by a table of what each unit is
   worth (a microcoulomb is a millionth of a coulomb, a centimetre a
   hundredth of a metre, a millimetre a thousandth, a millinewton a
   thousandth of a newton, a milligram a millionth of a kilogram), and the
   answer is found again from the physics, in exact fractions, and put back
   into the unit the question asks for:

   - charges lie at points of a line, and the push of one on another is
     Coulomb's law with the constant read from the question, along the line
     from the one to the other, with its sign; pushes on one charge are
     added with their signs. Where the question does not say where the
     charges lie, two different places are tried, and both must give the
     same answer;
   - a field is the push on a small test charge over that charge, for two
     test charges, which must agree;
   - a potential is the work done on each coulomb of a test charge brought
     in from far away against the field: the field is integrated
     numerically (Simpson's rule on lengths that double, out to two to the
     sixty times the distance), and the answer is the fraction of least
     denominator within a hundred millionth of what that gives;
   - between two plates the potential falls steadily from the one plate to
     the other; the field is the fall of the potential over a middle part
     of the gap, over the length of that part. The force on a charge there
     is found twice: as the charge times the field, and as the steady force
     whose work across the gap is the energy the charge gains, its charge
     times the voltage;
   - a speed gained is the one at which the kinetic energy is the work the
     field has done, the charge times the voltage: found by bisection, then
     the fraction of least denominator near it, which must make the two
     energies the very same;
   - the point where a field is zero is found by bisection on the line
     between the two charges, then the fraction of least denominator near
     it, at which the two fields must be the very same.

   What a question does not state (where two charges that are moved lie,
   how large they are, the constant of the law) is given two different
   values, and both must lead to the same answer. The engine's answer must
   be the very fraction found. Form by form:

   - coulomb_force: the push of one charge on the other. The mistake
     not_squared works the same push with a law that divides by the
     distance, not by its square; centimetres_kept takes the distance in
     centimetres as metres.
   - field_of_charge: the push on a test charge over it. The mistake
     not_squared divides by the distance, not its square, as above.
   - field_from_force: the push over the charge. The mistake
     prefixes_ignored takes the millinewtons as newtons and the
     microcoulombs as coulombs.
   - moved_apart, moved_closer: charges (two sizes, two constants, two
     distances) are chosen that push with the force given, and the push of
     the same charges at the new distance is found. The mistake not_squared
     does the same with the law that divides by the distance alone;
     direction_reversed with a law in which the push grows as the square
     of the distance.
   - potential_of_charge: the integral of the field, as above. The mistake
     squared_distance gives what the field is there.
   - field_between_plates, force_between_plates: as above. The mistake
     millimetres_kept takes the gap in millimetres as metres; voltage_used
     takes the field to be the voltage, and is listed for the force alone
     (for the field it would be the voltage the question prints).
   - net_force: the pushes of the two outer charges on the middle one, with
     their signs, added. The mistake forces_added adds their sizes; and
     not_squared adds them, with their signs, with the law that divides by
     the distance alone; it is listed where those pushes do not cancel and
     nowhere else. The promises: the two pushes are never equal, the two
     distances are never equal, no listed mistake is within 1% of the
     answer, and no two listed mistakes give one number.
   - zero_field_point: the bisection, as above. The mistake other_charge
     gives the distance from the other charge; not_rooted balances the two
     fields with the distances unsquared, which is the equation solved
     where the square root of the ratio of the charges is not taken. The
     promise: the two charges are different.
   - speed_gained: the bisection, as above. The mistake square_given gives
     the square of the speed; energy_given the energy gained, in
     microjoules. The promises: the mass is a multiple of twice the charge,
     the voltage is whole, and a charge of 1 microcoulomb with a mass of 2
     milligrams is not asked.

   Every charge is positive; every answer is a whole number or a fraction,
   and positive. No question has its answer printed in it as a number (the
   constant of the law counts as the one number 9 000 000 000). A unit is
   in the singular after the number 1 and in the plural after any other
   number.

   Besides the answers: the mistakes that bear on a question are listed, in
   the order of their declarations, each with the value found here,
   described in the words of the header's list, and far enough from the
   right answer for WeBWorK's grading (one part in a thousand) not to take
   it for right: more than 1% away, or, where the right answer is a whole
   number, which the engine has graded more tightly, a different number
   more than 0.2% away below 1000; a mistake that comes to the right answer
   or that is not listed for the question's numbers is left out, and no
   other; no two mistakes that are listed on a question give one number;
   each of the twelve mistakes is listed on some question of each kind it
   bears on. That distance is not left to the questions that happen to be
   drawn: every combination of numbers of every form is worked through, the
   number of combinations that are asked and that are turned away is fixed
   for each kind, with the number on which each mistake is listed. Each
   kind appears at its price alone and spends its budget; a budget outside
   1..3 gives no question; the budget the grammar sets itself is the middle
   price; and the numbers each form is asked with are exactly those its
   combinations give, none missing and none more, and so are the sets of
   mistakes that its questions list (a net force whose unsquared pushes
   cancel comes up, without not_squared) and, for the net force, questions
   whose sum of the pushes is within 2% of the answer (those near the bound
   of 1% are asked). The ranges and the descriptions are the only things
   taken from the grammar. The weights are not looked at.

   The working of this file is itself tried first: the fractions, the
   reading of a sentence, and the physics against textbook cases whose
   answers are known. *)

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

let ints first last = List.init (last - first + 1) (fun n -> first + n)
let by step first last = List.map (fun n -> step * n) (ints first last)

(* ---- Exact fractions -------------------------------------------------------- *)

(* A product of whole numbers that must not run over. *)
let mul a b =
  let p = a * b in
  if a <> 0 && (p / a <> b || (a = -1 && b = min_int)) then failwith "a product too large for a whole number";
  p

let rec gcd a b = if b = 0 then abs a else gcd b (a mod b)

(* A fraction in lowest terms with a positive denominator. *)
type fraction = { top : int; bottom : int }

let fraction n d =
  if d = 0 then failwith "a fraction over 0";
  let g = gcd n d * if d < 0 then -1 else 1 in
  { top = n / g; bottom = d / g }

let of_int n = fraction n 1
let nothing = of_int 0
let one = of_int 1

(* The sum over the least common denominator, and the product with the
   factors that cancel taken out first, so that nothing runs over that need
   not. *)
let plus a b =
  let g = gcd a.bottom b.bottom in
  let common = mul (a.bottom / g) b.bottom in
  fraction (mul a.top (common / a.bottom) + mul b.top (common / b.bottom)) common

let negate a = { a with top = -a.top }
let minus a b = plus a (negate b)

let times a b =
  let g1 = gcd a.top b.bottom and g2 = gcd b.top a.bottom in
  let g1 = if g1 = 0 then 1 else g1 and g2 = if g2 = 0 then 1 else g2 in
  fraction (mul (a.top / g1) (b.top / g2)) (mul (a.bottom / g2) (b.bottom / g1))

let over a b = if b.top = 0 then failwith "a division by nothing" else times a (fraction b.bottom b.top)
let positive a = a.top > 0
let less a b = positive (minus b a)
let is_whole a = a.bottom = 1
let worth a = float_of_int a.top /. float_of_int a.bottom
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom
let size_of a = if a.top < 0 then negate a else a
let half = fraction 1 2

(* The one value that several workings give, which must agree. *)
let agreed what = function
  | [] -> failwith ("no working for " ^ what)
  | first :: rest ->
      if List.for_all (fun value -> value = first) rest then first else failwith (what ^ " depends on what the question does not state")

(* The one x for which a quantity that grows steadily with x is nothing: the
   quantity is looked at for x = 0 and x = 1, and the x found is put back. *)
let solve what quantity =
  let at_nothing = quantity nothing and at_one = quantity one in
  let slope = minus at_one at_nothing in
  if slope.top = 0 then failwith ("no one value solves " ^ what);
  let x = over (negate at_nothing) slope in
  if quantity x <> nothing then failwith ("the value found does not solve " ^ what);
  if quantity (of_int 2) <> plus at_nothing (plus slope slope) then failwith (what ^ " does not grow steadily");
  x

(* The fraction of least denominator (up to 10000) within a hundred
   millionth of a number found numerically. *)
let identified what x =
  let tolerance = 1e-8 *. Float.max 1.0 (Float.abs x) in
  let rec go d =
    if d > 10000 then failwith (Printf.sprintf "no fraction near %.12g for %s" x what)
    else
      let n = Float.round (x *. float_of_int d) in
      if Float.abs (x -. (n /. float_of_int d)) <= tolerance then fraction (int_of_float n) d else go (d + 1)
  in
  go 1

(* The x between lo and hi at which f, that changes its sign once there,
   is nothing, by halving the interval. *)
let bisect f lo hi =
  let below = f lo < 0.0 in
  if below = (f hi < 0.0) then failwith "a bisection without a change of sign";
  let rec go lo hi n =
    let mid = (lo +. hi) /. 2.0 in
    if n = 0 || mid = lo || mid = hi then mid else if (f mid < 0.0) = below then go mid hi (n - 1) else go lo mid (n - 1)
  in
  go lo hi 400

(* Simpson's rule for f on [a, b] with an even number of parts. *)
let simpson f a b parts =
  let h = (b -. a) /. float_of_int parts in
  let sum = ref (f a +. f b) in
  for i = 1 to parts - 1 do
    sum := !sum +. ((if i mod 2 = 1 then 4.0 else 2.0) *. f (a +. (float_of_int i *. h)))
  done;
  !sum *. h /. 3.0

(* The integral of f from a out to far away: lengths that double, out to
   two to the sixty times a. *)
let integral_to_far f a =
  let rec go start n acc = if n = 0 then acc else go (2.0 *. start) (n - 1) (acc +. simpson f start (2.0 *. start) 256) in
  go a 60 0.0

(* ---- Units --------------------------------------------------------------------- *)

(* What each unit is worth in SI units. *)
let units =
  [ ("coulombs", one); ("microcoulombs", fraction 1 1000000); ("metres", one); ("centimetres", fraction 1 100); ("millimetres", fraction 1 1000);
    ("newtons", one); ("millinewtons", fraction 1 1000); ("volts", one); ("kilograms", one); ("milligrams", fraction 1 1000000); ("joules", one);
    ("microjoules", fraction 1 1000000); ("newtons per coulomb", one); ("volts per metre", one); ("metres per second", one) ]

let worth_of unit = match List.assoc_opt unit units with Some w -> w | None -> failwith ("an unknown unit: " ^ unit)

(* A number in a unit, in SI units; and an SI quantity in a unit. *)
let si unit n = times n (worth_of unit)
let in_unit unit q = over q (worth_of unit)

(* ---- The physics ---------------------------------------------------------------- *)

(* How a push falls off with the distance: Coulomb's law divides by the
   square of the distance. The laws of the mistakes divide by the distance
   alone, or let the push grow as the square of the distance. *)
type law = Inverse_square | Inverse | Growing

let falling law r = match law with Inverse_square -> over one (times r r) | Inverse -> over one r | Growing -> times r r

(* The push of a charge at one point of a line on a charge at another, along
   the line: positive where it points the way the line runs. *)
let push ?(law = Inverse_square) ~k (q_from, x_from) (q_on, x_on) =
  let gap = minus x_on x_from in
  if gap.top = 0 then failwith "two charges at one point";
  let size = times k (times q_from (times q_on (falling law (size_of gap)))) in
  if positive gap then size else negate size

(* The size of the push between two charges a distance apart, laid out at
   two different places of the line, which must agree. *)
let push_apart ?(law = Inverse_square) ~k q1 q2 r =
  agreed "the push between two charges"
    (List.map (fun start -> size_of (push ~law ~k (q1, start) (q2, plus start r))) [ nothing; fraction 3 7 ])

(* The field of a charge at a distance: the push on a test charge over that
   charge, for two test charges. *)
let field_of ?(law = Inverse_square) ~k q r =
  agreed "the field of a charge"
    (List.map (fun test -> over (size_of (push ~law ~k (q, nothing) (test, r))) test) [ fraction 1 1000000000; fraction 3 1000000000 ])

(* The potential of a charge at a distance: the work on each coulomb of a
   test charge brought in from far away against the field, integrated
   numerically; then the exact fraction near it. *)
let potential_of ~k q r =
  (* Coulomb's field of the charge, in floating point, s metres away *)
  let field s = worth k *. worth q /. (s *. s) in
  identified "the potential" (integral_to_far field (worth r))

(* The field between two plates a gap apart at a voltage: the potential
   falls steadily from the one plate to the other, and the field is its
   fall over the middle half of the gap, over the length of that half. *)
let plates_field ~volts ~gap =
  let potential x = times volts (minus one (over x gap)) in
  let early = times gap (fraction 1 4) and late = times gap (fraction 3 4) in
  over (minus (potential early) (potential late)) (minus late early)

(* The force of that field on a charge: the charge times the field, and the
   steady force whose work across the gap is the charge times the voltage,
   which must agree. *)
let plates_force ~volts ~gap ~charge =
  let by_field = times charge (plates_field ~volts ~gap) in
  let by_work = solve "the work across the gap" (fun force -> minus (times force gap) (times charge volts)) in
  agreed "the force between the plates" [ by_field; by_work ]

(* The speed at which the kinetic energy is the work q V of the field: by
   bisection, then the exact fraction near it, which must give the two
   energies the very same. *)
let speed_gained ~mass ~charge ~volts =
  let work = times charge volts in
  let kinetic v = times half (times mass (times v v)) in
  let gap v = (0.5 *. worth mass *. v *. v) -. worth work in
  let v = identified "the speed" (bisect gap 0.0 1e7) in
  if kinetic v <> work then failwith ("no exact speed gives the energy: " ^ show v);
  v

(* The point between two charges a distance apart at which their fields
   are the very same size: by bisection, then the exact fraction near it. *)
let zero_point ~k ~first ~second ~apart =
  let field x = (worth k *. worth first /. (x *. x)) -. (worth k *. worth second /. ((worth apart -. x) *. (worth apart -. x))) in
  let d = worth apart in
  let x = identified "the point of zero field" (bisect field (d *. 1e-9) (d *. (1.0 -. 1e-9))) in
  if not (positive x && less x apart) then failwith "the point is not between the charges";
  if field_of ~k first x <> field_of ~k second (minus apart x) then failwith ("the fields do not cancel at " ^ show x);
  x

(* ---- A question that is not to be asked ---------------------------------------- *)

(* Numbers that a form promises not to be asked with. *)
exception Turned_away of string

let turn_away reason = raise (Turned_away reason)

(* The numbers of a question as they stand, none of which is to be the
   answer. *)
let not_printed what right printed = if List.mem right printed then turn_away (what ^ " stands in the question")

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when string_of_int n = text && n >= 0 -> n
  | _ -> failwith ("not a whole number: " ^ text)

(* A number as LaTeX writes it: a whole number, or \frac{a}{b} for a
   fraction in lowest terms that is not whole. *)
let latex_number text =
  let prefix = "\\frac{" in
  let n = String.length prefix in
  if String.length text > n && String.sub text 0 n = prefix then
    match Scanf.sscanf text "\\frac{%d}{%d}%!" (fun t b -> (t, b)) with
    | t, b ->
        let value = fraction t b in
        if Printf.sprintf "\\frac{%d}{%d}" t b <> text || value.top <> t || value.bottom <> b || b = 1 || t <= 0 then
          failwith ("not a fraction in lowest terms: " ^ text);
        value
    | exception _ -> failwith ("not a fraction: " ^ text)
  else of_int (integer text)

(* A sentence is written here with # where a whole number stands that is not
   below zero, with ~ where a number written in LaTeX stands, with @ where a
   number is written as a whole number times a power of ten (two places),
   and with * where a unit may take the s of its plural. What stands in the
   places of a prompt that is the sentence from end to end. *)
let fields sentence prompt =
  let buffer = Buffer.create 256 and count = ref 0 in
  let literal = Buffer.create 64 in
  let flush () =
    Buffer.add_string buffer (Str.quote (Buffer.contents literal));
    Buffer.clear literal
  in
  let field places pattern =
    flush ();
    count := !count + places;
    Buffer.add_string buffer pattern
  in
  String.iter
    (fun c ->
      match c with
      | '#' -> field 1 "\\([0-9]+\\)"
      | '~' -> field 1 "\\([0-9]+\\|\\\\frac{[0-9]+}{[0-9]+}\\)"
      | '@' -> field 2 ("\\([0-9]+\\)" ^ Str.quote " \\times 10^{" ^ "\\([0-9]+\\)" ^ Str.quote "}")
      | '*' ->
          flush ();
          Buffer.add_string buffer "s?"
      | c -> Buffer.add_char literal c)
    sentence;
  flush ();
  if Str.string_match (Str.regexp (Buffer.contents buffer)) prompt 0 && Str.match_end () = String.length prompt then
    List.init !count (fun n -> Str.matched_group (n + 1) prompt)
  else failwith "the wording is not the expected one"

(* A whole number times a power of ten. *)
let power_of_ten mantissa exponent =
  let rec go n acc = if n = 0 then acc else go (n - 1) (mul acc 10) in
  of_int (go (integer exponent) (integer mantissa))

(* The units that are counted, in the singular and in the plural. *)
let counted_units =
  [ ("microcoulomb", "microcoulombs"); ("centimetre", "centimetres"); ("millimetre", "millimetres"); ("metre", "metres"); ("millinewton", "millinewtons");
    ("newton", "newtons"); ("volt", "volts"); ("milligram", "milligrams") ]

(* Whether every counted unit after a number of a prompt is in the singular
   after the number 1 and in the plural after any other, and in the plural
   after two numbers joined by "and". The constant of the law, a number of
   newton square metres per square coulomb, is a compound unit and is
   passed over. *)
let units_agree prompt =
  let pattern = Str.regexp "\\[`\\([^`]*\\)`\\] \\([a-z]+\\)" in
  let joined = "`] and " in
  let rec go from =
    match Str.search_forward pattern prompt from with
    | exception Not_found -> true
    | start ->
        let number = Str.matched_group 1 prompt and word = Str.matched_group 2 prompt and next = Str.match_end () in
        let compound = String.contains number '\\' && word = "newton" in
        let n = String.length joined in
        let paired = start >= n && String.sub prompt (start - n) n = joined in
        let singular = List.exists (fun (s, _) -> s = word) counted_units and plural = List.exists (fun (_, p) -> p = word) counted_units in
        let agrees = if paired then not singular else not ((singular && number <> "1") || (plural && number = "1")) in
        (compound || agrees) && go next
  in
  go 0

(* What each form is asked with: the values that the questions drawn show,
   and those that every combination of the grammar's numbers gives. *)
let drawn : (string, string list) Hashtbl.t = Hashtbl.create 64
let offered : (string, string list) Hashtbl.t = Hashtbl.create 64
let into = ref drawn

let note topic choice =
  let table = !into in
  let so_far = Option.value ~default:[] (Hashtbl.find_opt table topic) in
  if not (List.mem choice so_far) then Hashtbl.replace table topic (choice :: so_far)

let note_number topic n = note topic (string_of_int n)
let note_fraction topic a = note topic (show a)
let note_sort k a = note (k ^ ": the answer is") (if is_whole a then "a whole number" else "a fraction")

(* Whether WeBWorK, which grades to one part in a thousand, tells a mistaken
   answer from the right one: it is more than 1% away. A right answer that
   is a whole number is graded more tightly by the engine (no other whole
   number passes), so there a different number is enough, more than 0.2%
   away below 1000. *)
let told_apart ~whole right slip =
  let near = Float.abs (slip -. right) <= 1e-9 *. Float.max 1.0 (Float.abs right) in
  if whole then (not near) && (Float.abs right >= 1000.0 || Float.abs (slip -. right) > 0.002 *. Float.abs right)
  else Float.abs (slip -. right) > 0.01 *. Float.abs right

(* ---- The sentences ------------------------------------------------------------ *)

let coulomb = " Take the constant of Coulomb's law to be [`@`] newton square metres per square coulomb."

let force_sentence = "Two small charges of [`#`] and [`#`] microcoulombs are [`#`] centimetre* apart." ^ coulomb ^ " Find the force between them, in newtons."

let field_sentence = "Find the strength of the electric field [`#`] metres from a small charge of [`#`] microcoulomb*, in newtons per coulomb." ^ coulomb

let measured_sentence =
  "A charge of [`#`] microcoulombs feels a force of [`#`] millinewton* in an electric field. Find the strength of the field, in newtons per coulomb."

let moved_start = "Two small charges push each other apart with a force of [`#`] newtons. They are moved until they are "
let moved_end = " Find the force between them now, in newtons."
let apart_sentence = moved_start ^ "[`#`] times as far apart as before." ^ moved_end
let closer_sentence = moved_start ^ "[`~`] as far apart as before." ^ moved_end

let potential_sentence =
  "Find the electric potential [`#`] metres from a small charge of [`#`] microcoulomb*, in volts, taking the potential to be zero far away." ^ coulomb

let plates_start = "Two flat metal plates [`#`] millimetres apart are held at a voltage of [`#`] volts. "
let plates_field_sentence = plates_start ^ "Find the strength of the field between them, in volts per metre."
let plates_force_sentence = plates_start ^ "Find the force of the field between them on a charge of [`#`] microcoulomb*, in millinewtons."

let net_sentence =
  "Three small charges lie on a straight line: [`#`] microcoulomb*, then [`#`] centimetre* to the right of it [`#`] microcoulomb*, then [`#`] centimetre* further to the right [`#`] microcoulomb*."
  ^ coulomb ^ " Find the size of the net force on the middle charge, in newtons."

let zero_sentence =
  "Two small charges of [`#`] and [`#`] microcoulombs are [`#`] centimetres apart. How far from the charge of [`#`] microcoulomb*, on the line between them, is the electric field zero? Give the answer in centimetres."

let speed_sentence =
  "A small particle of mass [`#`] milligrams carries a charge of [`#`] microcoulomb*. It starts at rest and is pushed by an electric field across a voltage of [`#`] volts in empty space. Find its speed at the end, in metres per second."

(* The constant of the law as the question prints it. *)
let the_constant = of_int 9000000000

let constant_read mantissa exponent =
  let k = power_of_ten mantissa exponent in
  if k <> the_constant then failwith ("the constant of the law is printed as " ^ show k);
  k

let charge_si n = si "microcoulombs" (of_int n)

(* ---- Price 1 ---------------------------------------------------------------- *)

(* The right answer and what each mistake makes of it (nothing, where the
   mistake does not bear on the numbers). *)
let work_force ~k ~first ~second ~apart =
  let force ?law unit = in_unit "newtons" (push_apart ?law ~k (charge_si first) (charge_si second) (si unit (of_int apart))) in
  let right = force "centimetres" in
  not_printed "the force" right [ of_int first; of_int second; of_int apart; k ];
  (right, [ ("not_squared", Some (force ~law:Inverse "centimetres")); ("centimetres_kept", Some (force "metres")) ])

let consider_force ~k ~first ~second ~apart =
  let found = work_force ~k ~first ~second ~apart in
  note_number "coulomb_force: first charge" first;
  note_number "coulomb_force: second charge" second;
  note_number "coulomb_force: distance" apart;
  note_sort "coulomb_force" (fst found);
  found

let examine_force prompt =
  match fields force_sentence prompt with
  | [ first; second; apart; m; e ] -> consider_force ~k:(constant_read m e) ~first:(integer first) ~second:(integer second) ~apart:(integer apart)
  | _ -> failwith "five fields were expected"

let work_field ~k ~away ~charge =
  let field ?law () = in_unit "newtons per coulomb" (field_of ?law ~k (charge_si charge) (si "metres" (of_int away))) in
  let right = field () in
  not_printed "the field" right [ of_int away; of_int charge; k ];
  (right, [ ("not_squared", Some (field ~law:Inverse ())) ])

let consider_field ~k ~away ~charge =
  let found = work_field ~k ~away ~charge in
  note_number "field_of_charge: distance" away;
  note_number "field_of_charge: charge" charge;
  note_sort "field_of_charge" (fst found);
  found

let examine_field prompt =
  match fields field_sentence prompt with
  | [ away; charge; m; e ] -> consider_field ~k:(constant_read m e) ~away:(integer away) ~charge:(integer charge)
  | _ -> failwith "four fields were expected"

let work_measured ~charge ~force =
  if charge = force then turn_away "the force has as many millinewtons as the charge has microcoulombs";
  let field force_unit charge_unit = in_unit "newtons per coulomb" (over (si force_unit (of_int force)) (si charge_unit (of_int charge))) in
  let right = field "millinewtons" "microcoulombs" in
  not_printed "the field" right [ of_int charge; of_int force ];
  (right, [ ("prefixes_ignored", Some (field "newtons" "coulombs")) ])

let consider_measured ~charge ~force =
  let found = work_measured ~charge ~force in
  note_number "field_from_force: charge" charge;
  note_number "field_from_force: force" force;
  note_sort "field_from_force" (fst found);
  found

let examine_measured prompt =
  match fields measured_sentence prompt with
  | [ charge; force ] -> consider_measured ~charge:(integer charge) ~force:(integer force)
  | _ -> failwith "two fields were expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

(* Two charges that push with a force at some distance, under a law: the
   constant, the first charge and the distance are chosen, and the second
   charge is the one that gives the force. The push of the same charges at
   a distance so many times the first; for two such choices, which must
   agree. *)
let moved_push ~law ~force ~ratio =
  agreed "the push after the move"
    (List.map
       (fun (k, q1, r0) ->
         let q2 = solve "the second charge" (fun q2 -> minus (push_apart ~law ~k q1 q2 r0) force) in
         push_apart ~law ~k q1 q2 (times ratio r0))
       [ (the_constant, fraction 1 1000000, fraction 1 10); (one, of_int 3, fraction 7 3) ])

let work_moved ~force ~ratio ~printed_ratio =
  let force = si "newtons" (of_int force) in
  let after law = in_unit "newtons" (moved_push ~law ~force ~ratio) in
  let right = after Inverse_square in
  not_printed "the force after the move" right [ in_unit "newtons" force; printed_ratio ];
  (right, [ ("not_squared", Some (after Inverse)); ("direction_reversed", Some (after Growing)) ])

let consider_moved k ~force ~ratio ~printed_ratio =
  let found = work_moved ~force ~ratio ~printed_ratio in
  note_number (k ^ ": force") force;
  note_fraction (k ^ ": ratio of the distances") ratio;
  note_sort k (fst found);
  found

let examine_moved k prompt =
  let closer = k = "moved_closer" in
  match fields (if closer then closer_sentence else apart_sentence) prompt with
  | [ force; ratio ] ->
      let ratio = if closer then latex_number ratio else of_int (integer ratio) in
      if closer = not (less ratio one) then failwith "the ratio of the distances is not the way the kind says";
      consider_moved k ~force:(integer force) ~ratio ~printed_ratio:ratio
  | _ -> failwith "two fields were expected"

let work_potential ~k ~away ~charge =
  let q = charge_si charge and r = si "metres" (of_int away) in
  let right = in_unit "volts" (potential_of ~k q r) in
  not_printed "the potential" right [ of_int away; of_int charge; k ];
  (* the field there, in place of the potential *)
  (right, [ ("squared_distance", Some (in_unit "newtons per coulomb" (field_of ~k q r))) ])

let consider_potential ~k ~away ~charge =
  let found = work_potential ~k ~away ~charge in
  note_number "potential_of_charge: distance" away;
  note_number "potential_of_charge: charge" charge;
  note_sort "potential_of_charge" (fst found);
  found

let examine_potential prompt =
  match fields potential_sentence prompt with
  | [ away; charge; m; e ] -> consider_potential ~k:(constant_read m e) ~away:(integer away) ~charge:(integer charge)
  | _ -> failwith "four fields were expected"

let work_plates ~gap ~volts ~charge =
  let v = si "volts" (of_int volts) in
  match charge with
  | None ->
      let field unit = in_unit "volts per metre" (plates_field ~volts:v ~gap:(si unit (of_int gap))) in
      let right = field "millimetres" in
      not_printed "the field" right [ of_int gap; of_int volts ];
      (right, [ ("millimetres_kept", Some (field "metres")); ("voltage_used", None) ])
  | Some charge ->
      let q = charge_si charge in
      let force unit = in_unit "millinewtons" (plates_force ~volts:v ~gap:(si unit (of_int gap)) ~charge:q) in
      let right = force "millimetres" in
      not_printed "the force" right [ of_int gap; of_int volts; of_int charge ];
      (* the voltage taken for the field *)
      (right, [ ("millimetres_kept", Some (force "metres")); ("voltage_used", Some (in_unit "millinewtons" (times q v))) ])

let consider_plates k ~gap ~volts ~charge =
  let found = work_plates ~gap ~volts ~charge in
  note_number (k ^ ": gap") gap;
  note_number (k ^ ": voltage") volts;
  (match charge with Some c -> note_number (k ^ ": charge") c | None -> ());
  note_sort k (fst found);
  found

let examine_plates k prompt =
  if k = "field_between_plates" then
    match fields plates_field_sentence prompt with
    | [ gap; volts ] -> consider_plates k ~gap:(integer gap) ~volts:(integer volts) ~charge:None
    | _ -> failwith "two fields were expected"
  else
    match fields plates_force_sentence prompt with
    | [ gap; volts; charge ] -> consider_plates k ~gap:(integer gap) ~volts:(integer volts) ~charge:(Some (integer charge))
    | _ -> failwith "three fields were expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

(* The pushes of the two outer charges on the middle one, laid out from the
   left, under a law, with their signs. *)
let pushes_on_middle ~law ~k ~left ~middle ~right ~near ~far =
  let x_middle = si "centimetres" (of_int near) in
  let x_right = plus x_middle (si "centimetres" (of_int far)) in
  let on_middle = (charge_si middle, x_middle) in
  (push ~law ~k (charge_si left, nothing) on_middle, push ~law ~k (charge_si right, x_right) on_middle)

let work_net ~k ~left ~middle ~right ~near ~far =
  let from_left, from_right = pushes_on_middle ~law:Inverse_square ~k ~left ~middle ~right ~near ~far in
  if size_of from_left = size_of from_right then turn_away "the two pushes are equal";
  if near = far then turn_away "the two distances are equal";
  let net = in_unit "newtons" (size_of (plus from_left from_right)) in
  not_printed "the net force" net [ of_int left; of_int middle; of_int right; of_int near; of_int far; k ];
  let added = in_unit "newtons" (plus (size_of from_left) (size_of from_right)) in
  let wrong_left, wrong_right = pushes_on_middle ~law:Inverse ~k ~left ~middle ~right ~near ~far in
  let unsquared = in_unit "newtons" (size_of (plus wrong_left wrong_right)) in
  let unsquared = if unsquared = nothing then None else Some unsquared in
  let within_one_per_cent slip = Float.abs (worth slip -. worth net) <= 0.01 *. worth net in
  if within_one_per_cent added then turn_away "the sum of the pushes is within 1% of the answer";
  (match unsquared with
   | Some u when within_one_per_cent u || u = added -> turn_away "the unsquared pushes are near the answer or the sum"
   | _ -> ());
  (net, [ ("not_squared", unsquared); ("forces_added", Some added) ])

let consider_net ~k ~left ~middle ~right ~near ~far =
  let found = work_net ~k ~left ~middle ~right ~near ~far in
  note_number "net_force: left charge" left;
  note_number "net_force: middle charge" middle;
  note_number "net_force: right charge" right;
  note_number "net_force: near distance" near;
  note_number "net_force: far distance" far;
  (* questions near the bound of 1% are asked *)
  (match found with
   | net, [ _; ("forces_added", Some added) ] ->
       note "net_force: the sum of the pushes is within 2% of the answer" (if Float.abs (worth added -. worth net) <= 0.02 *. worth net then "yes" else "no")
   | _ -> failwith "the mistakes of the net force");
  note_sort "net_force" (fst found);
  found

let examine_net prompt =
  match fields net_sentence prompt with
  | [ left; near; middle; far; right; m; e ] ->
      consider_net ~k:(constant_read m e) ~left:(integer left) ~middle:(integer middle) ~right:(integer right) ~near:(integer near) ~far:(integer far)
  | _ -> failwith "seven fields were expected"

(* The constant of the law for a question that does not print it: any will
   do, and two are tried. *)
let some_constants = [ the_constant; of_int 7 ]

let work_zero ~first ~second ~apart =
  if first = second then turn_away "the two charges are equal";
  let q1 = charge_si first and q2 = charge_si second and d = si "centimetres" (of_int apart) in
  let x = agreed "the point of zero field" (List.map (fun k -> zero_point ~k ~first:q1 ~second:q2 ~apart:d) some_constants) in
  let right = in_unit "centimetres" x in
  not_printed "the distance" right [ of_int first; of_int second; of_int apart ];
  (* the two fields balanced with the distances unsquared: q1 / x = q2 / (d - x) *)
  let unrooted = solve "the unsquared balance" (fun x -> minus (times q1 (minus d x)) (times q2 x)) in
  (right, [ ("other_charge", Some (in_unit "centimetres" (minus d x))); ("not_rooted", Some (in_unit "centimetres" unrooted)) ])

(* The ratio of the square roots of the charges, in lowest terms. *)
let root_ratio first second =
  let r = fraction first second in
  let root n =
    match List.find_opt (fun s -> s * s = n) (ints 1 n) with Some s -> s | None -> failwith "the ratio of the charges is not a square"
  in
  fraction (root r.top) (root r.bottom)

let consider_zero ~first ~second ~apart =
  let found = work_zero ~first ~second ~apart in
  note_number "zero_field_point: first charge" first;
  note_number "zero_field_point: second charge" second;
  note_number "zero_field_point: distance" apart;
  note_fraction "zero_field_point: ratio of the roots of the charges" (root_ratio first second);
  note_fraction "zero_field_point: answer" (fst found);
  note_sort "zero_field_point" (fst found);
  found

let examine_zero prompt =
  match fields zero_sentence prompt with
  | [ first; second; apart; again ] ->
      if again <> first then failwith "the distance is asked from a charge that is not the first";
      consider_zero ~first:(integer first) ~second:(integer second) ~apart:(integer apart)
  | _ -> failwith "four fields were expected"

let work_speed ~mass ~charge ~volts =
  if not (positive (of_int charge)) then failwith "a charge that is not positive";
  if mass mod (2 * charge) <> 0 then failwith "the mass is not a multiple of twice the charge";
  if mass = 2 && charge = 1 then turn_away "a charge of 1 microcoulomb has a mass of 2 milligrams";
  let q = charge_si charge and v = si "volts" (of_int volts) in
  let speed = in_unit "metres per second" (speed_gained ~mass:(si "milligrams" (of_int mass)) ~charge:q ~volts:v) in
  not_printed "the speed" speed [ of_int mass; of_int charge; of_int volts ];
  (speed, [ ("square_given", Some (times speed speed)); ("energy_given", Some (in_unit "microjoules" (times q v))) ])

let consider_speed ~mass ~charge ~volts =
  let found = work_speed ~mass ~charge ~volts in
  note_number "speed_gained: mass" mass;
  note_number "speed_gained: charge" charge;
  note_number "speed_gained: voltage" volts;
  note_number "speed_gained: mass over twice the charge" (mass / (2 * charge));
  note_fraction "speed_gained: speed" (fst found);
  note_sort "speed_gained" (fst found);
  found

let examine_speed prompt =
  match fields speed_sentence prompt with
  | [ mass; charge; volts ] -> consider_speed ~mass:(integer mass) ~charge:(integer charge) ~volts:(integer volts)
  | _ -> failwith "three fields were expected"

let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match
    match kind q with
    | "coulomb_force" -> examine_force prompt
    | "field_of_charge" -> examine_field prompt
    | "field_from_force" -> examine_measured prompt
    | ("moved_apart" | "moved_closer") as k -> examine_moved k prompt
    | "potential_of_charge" -> examine_potential prompt
    | ("field_between_plates" | "force_between_plates") as k -> examine_plates k prompt
    | "net_force" -> examine_net prompt
    | "zero_field_point" -> examine_zero prompt
    | "speed_gained" -> examine_speed prompt
    | k -> failwith ("unknown kind " ^ k)
  with
  | found -> found
  | exception Turned_away reason -> failwith ("this is asked although " ^ reason)

(* ---- Every combination of numbers ------------------------------------------- *)

(* Every combination of numbers of each kind, as the question would print
   them, worked out (and noted among the values offered), or turned away. *)
let combinations () =
  let each list rest = List.concat_map rest list in
  let k = the_constant in
  [ ( "coulomb_force",
      each (ints 1 10) (fun first ->
          each (ints 1 10) (fun second -> each (ints 1 30) (fun apart -> [ (fun () -> consider_force ~k ~first ~second ~apart) ]))) );
    ("field_of_charge", each (ints 1 20) (fun charge -> each (ints 2 10) (fun away -> [ (fun () -> consider_field ~k ~away ~charge) ])));
    ("field_from_force", each (ints 1 50) (fun force -> each (ints 2 20) (fun charge -> [ (fun () -> consider_measured ~charge ~force) ])));
    ( "moved_apart",
      each (by 2 1 30) (fun force ->
          each (ints 2 5) (fun m -> [ (fun () -> consider_moved "moved_apart" ~force ~ratio:(of_int m) ~printed_ratio:(of_int m)) ])) );
    ( "moved_closer",
      each (by 2 1 30) (fun force ->
          each (ints 2 5) (fun m -> [ (fun () -> consider_moved "moved_closer" ~force ~ratio:(fraction 1 m) ~printed_ratio:(fraction 1 m)) ])) );
    ("potential_of_charge", each (ints 1 20) (fun charge -> each (ints 2 10) (fun away -> [ (fun () -> consider_potential ~k ~away ~charge) ])));
    ( "field_between_plates",
      each (by 10 1 50) (fun volts -> each (ints 2 20) (fun gap -> [ (fun () -> consider_plates "field_between_plates" ~gap ~volts ~charge:None) ])) );
    ( "force_between_plates",
      each (by 10 1 50) (fun volts ->
          each (ints 2 20) (fun gap ->
              each (ints 1 10) (fun charge -> [ (fun () -> consider_plates "force_between_plates" ~gap ~volts ~charge:(Some charge)) ]))) );
    ( "net_force",
      each (ints 1 10) (fun left ->
          each (ints 1 10) (fun middle ->
              each (ints 1 10) (fun right ->
                  each (ints 1 10) (fun near -> each (ints 1 10) (fun far -> [ (fun () -> consider_net ~k ~left ~middle ~right ~near ~far) ]))))) );
    ( "zero_field_point",
      each (ints 1 4) (fun a ->
          each (ints 1 4) (fun b ->
              each (ints 1 5) (fun p ->
                  each (ints 1 10) (fun s -> [ (fun () -> consider_zero ~first:(a * a * p) ~second:(b * b * p) ~apart:((a + b) * s)) ])))) );
    ( "speed_gained",
      each (ints 2 30) (fun fast ->
          each (ints 1 10) (fun charge ->
              each (ints 1 5) (fun per -> [ (fun () -> consider_speed ~mass:(2 * charge * per) ~charge ~volts:(per * fast * fast)) ]))) ) ]

(* How many combinations of each kind are asked and how many are turned
   away, and on how many of those asked each mistake that bears on the kind
   is listed. *)
let combinations_counted =
  [ ("coulomb_force", (2981, 19, [ 2981; 2981 ])); ("field_of_charge", (180, 0, [ 180 ])); ("field_from_force", (931, 19, [ 931 ]));
    ("moved_apart", (119, 1, [ 119; 119 ])); ("moved_closer", (120, 0, [ 120; 120 ])); ("potential_of_charge", (180, 0, [ 180 ]));
    ("field_between_plates", (950, 0, [ 950; 0 ])); ("force_between_plates", (9022, 478, [ 9022; 9022 ]));
    ("net_force", (88170, 11830, [ 86418; 88170 ])); ("zero_field_point", (539, 261, [ 539; 539 ])); ("speed_gained", (1349, 101, [ 1349; 1349 ])) ]

(* The mistakes of a working that are listed with their values: those that
   bear on the numbers and do not come to the right answer. *)
let listed_of right slips = List.filter_map (fun (name, slip) -> match slip with Some slip when slip <> right -> Some (name, slip) | _ -> None) slips

(* Two mistakes that are listed with one value, if there are any. *)
let sharing right slips =
  let rec go = function
    | [] -> None
    | (name, slip) :: rest -> (
        match List.find_opt (fun (_, other) -> other = slip) rest with Some (other, _) -> Some (name, other, slip) | None -> go rest)
  in
  go (listed_of right slips)

(* Which mistakes a question of a kind lists. *)
let note_listed k (right, slips) = note (k ^ ": the mistakes listed") (String.concat ", " (List.map fst (listed_of right slips)))

(* Each mistake of each combination that is asked is far enough from the
   right answer, unless it is the right answer. *)
let sweep () =
  into := offered;
  List.iter
    (fun (k, workings) ->
      let asked = ref 0 and turned = ref 0 and times_listed = ref [] in
      List.iter
        (fun working ->
          match working () with
          | exception Turned_away _ -> incr turned
          | exception Failure m -> fail (Printf.sprintf "%s: a combination of its numbers fails: %s" k m)
          | (right, slips) as found ->
              incr asked;
              note_listed k found;
              if not (positive right) then fail (Printf.sprintf "%s: a combination of its numbers has the answer %s" k (show right));
              (match sharing right slips with
               | Some (name, other, slip) -> fail (Printf.sprintf "%s: with some combination of its numbers %s and %s both give %s" k name other (show slip))
               | None -> ());
              let listed = listed_of right slips in
              if !times_listed = [] then times_listed := List.map (fun (name, _) -> (name, ref 0)) slips;
              List.iter
                (fun (name, slip) ->
                  (match List.assoc_opt name !times_listed with Some count -> incr count | None -> fail (k ^ ": its workings do not name the same mistakes"));
                  if not (positive slip && told_apart ~whole:(is_whole right) (worth right) (worth slip)) then
                    fail (Printf.sprintf "%s: with some combination of its numbers %s gives %s, too near the answer %s" k name (show slip) (show right)))
                listed)
        workings;
      let counts = List.map (fun (_, count) -> !count) !times_listed in
      if List.assoc_opt k combinations_counted <> Some (!asked, !turned, counts) then
        fail
          (Printf.sprintf "%s: %d combinations of its numbers are asked and %d are turned away, and its mistakes are listed on [%s] of them" k !asked !turned
             (String.concat "; " (List.map string_of_int counts))))
    (combinations ());
  into := drawn

(* ---- The engine's answer ------------------------------------------------------ *)

(* The fraction that a value is: every answer of this grammar is a number. *)
let reading = function
  | Rhema_engine.Num n -> fraction n.Rhema_number.numerator n.Rhema_number.denominator
  | other -> failwith ("an answer of an unexpected type: " ^ Rhema_engine.describe_value other)

(* ---- The working of this file, tried on examples --------------------------- *)

let trials () =
  let check what got want = if got <> want then fail (Printf.sprintf "trial %s: %s, not %s" what (show got) (show want)) in
  let refused what f = match f () with exception Failure _ -> () | _ -> fail ("trial " ^ what ^ ": not refused") in
  (* fractions *)
  check "a sum" (plus (fraction 1 6) (fraction 1 10)) (fraction 4 15);
  check "a product" (times (fraction 2 3) (fraction 9 4)) (fraction 3 2);
  check "a quotient" (over (fraction 2 3) (fraction 4 9)) (fraction 3 2);
  refused "a product that runs over" (fun () -> times (of_int max_int) (of_int 3));
  check "a solution" (solve "3x - 2" (fun x -> minus (times (of_int 3) x) (of_int 2))) (fraction 2 3);
  refused "no solution" (fun () -> solve "1" (fun _ -> one));
  refused "an equation that does not grow steadily" (fun () -> solve "x^2 - 1" (fun x -> minus (times x x) one));
  check "a fraction identified" (identified "a seventh" (90000.0 /. 7.0)) (fraction 90000 7);
  refused "a number that is no fraction" (fun () -> identified "pi" Float.pi);
  if Float.abs (bisect (fun x -> (x *. x) -. 2.0) 0.0 2.0 -. Float.sqrt 2.0) > 1e-12 then fail "trial: the bisection";
  if Float.abs (integral_to_far (fun s -> 1.0 /. (s *. s)) 4.0 -. 0.25) > 1e-10 then fail "trial: the integral out to far away";
  (* units *)
  check "microcoulombs" (si "microcoulombs" (of_int 5)) (fraction 1 200000);
  check "millinewtons" (in_unit "millinewtons" (fraction 3 100)) (of_int 30);
  check "a constant printed" (power_of_ten "9" "9") the_constant;
  (* two charges of 1 microcoulomb 1 metre apart: 9 millinewtons *)
  check "Coulomb's law" (push_apart ~k:the_constant (fraction 1 1000000) (fraction 1 1000000) one) (fraction 9 1000);
  check "a push with its sign" (push ~k:one (one, of_int 2) (one, nothing)) (fraction (-1) 4);
  (* 2 and 8 microcoulombs 25 centimetres apart: 2.304 newtons *)
  check "Coulomb's law in centimetres" (fst (work_force ~k:the_constant ~first:2 ~second:8 ~apart:25)) (fraction 288 125);
  (* 1 microcoulomb at 3 metres: 1000 newtons per coulomb, 3000 volts *)
  check "a field" (field_of ~k:the_constant (fraction 1 1000000) (of_int 3)) (of_int 1000);
  check "a potential" (potential_of ~k:the_constant (fraction 1 1000000) (of_int 3)) (of_int 3000);
  (* twice as far apart: a quarter of the force *)
  check "a move" (moved_push ~law:Inverse_square ~force:(of_int 16) ~ratio:(of_int 2)) (of_int 4);
  (* 100 volts across 5 millimetres: 20000 volts per metre; 2 microcoulombs: 40 millinewtons *)
  check "the field of plates" (plates_field ~volts:(of_int 100) ~gap:(fraction 1 200)) (of_int 20000);
  check "the force of plates" (plates_force ~volts:(of_int 100) ~gap:(fraction 1 200) ~charge:(fraction 2 1000000)) (fraction 1 25);
  (* 1 and 4 microcoulombs 3 centimetres apart: 1 centimetre from the first *)
  check "the point of zero field" (zero_point ~k:the_constant ~first:one ~second:(of_int 4) ~apart:(fraction 3 100)) (fraction 1 100);
  (* 2 microcoulombs, 4 milligrams, 100 volts: 10 metres per second *)
  check "a speed" (speed_gained ~mass:(fraction 4 1000000) ~charge:(fraction 2 1000000) ~volts:(of_int 100)) (of_int 10);
  refused "a speed that is no fraction" (fun () -> speed_gained ~mass:one ~charge:one ~volts:one);
  (* charges of 3, 1 and 1 microcoulombs, 1 and 2 centimetres apart: 270 - 22.5
     newtons; added, 292.5; unsquared, 2.7 - 0.45 *)
  (match work_net ~k:the_constant ~left:3 ~middle:1 ~right:1 ~near:1 ~far:2 with
   | net, [ ("not_squared", Some unsquared); ("forces_added", Some added) ] ->
       check "the net force" net (fraction 495 2);
       check "the forces added" added (fraction 585 2);
       check "the unsquared forces" unsquared (fraction 9 4)
   | _ -> fail "trial: the net force");
  (* reading *)
  check "a LaTeX fraction" (latex_number "\\frac{1}{3}") (fraction 1 3);
  refused "a fraction not in lowest terms" (fun () -> latex_number "\\frac{2}{4}");
  refused "a whole number as a fraction" (fun () -> latex_number "\\frac{3}{1}");
  refused "a number with a sign" (fun () -> of_int (integer "+3"));
  (match fields "a [`#`] metre* b [`~`] c [`@`] d." "a [`1`] metre b [`\\frac{1}{2}`] c [`9 \\times 10^{9}`] d." with
   | [ "1"; "\\frac{1}{2}"; "9"; "9" ] -> ()
   | _ -> fail "trial: a sentence read");
  refused "a sentence with more after it" (fun () -> fields "a [`#`] b." "a [`1`] b. c");
  if not (units_agree "of [`1`] microcoulomb and [`2`] volts, [`9 \\times 10^{9}`] newton square metres") then fail "trial: units that agree";
  if not (units_agree "of [`2`] and [`1`] microcoulombs") then fail "trial: units of two numbers";
  if units_agree "of [`1`] microcoulombs" || units_agree "of [`3`] centimetre" || units_agree "of [`1`] and [`1`] microcoulomb" then
    fail "trial: units that do not agree"

(* ---- The questions ----------------------------------------------------------- *)

(* How many questions are generated at each budget. *)
let questions_at = function 1 -> 6000 | 2 -> 8000 | _ -> 6000
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ("not_squared", "divides by the distance, where its square is wanted"); ("centimetres_kept", "uses a distance in centimetres as if it were in metres");
    ("prefixes_ignored", "uses millinewtons and microcoulombs as if they were newtons and coulombs");
    ("direction_reversed", "lets the force grow as the charges move apart");
    ("squared_distance", "divides the potential by the square of the distance, as for a field");
    ("millimetres_kept", "uses a distance in millimetres as if it were in metres");
    ("voltage_used", "uses the voltage between the plates, where the field is wanted"); ("forces_added", "adds the two forces, though they push opposite ways");
    ("other_charge", "gives the distance from the other charge"); ("not_rooted", "does not take the square root of the ratio of the charges");
    ("square_given", "gives the square of the speed"); ("energy_given", "gives the energy that the charge gains, not its speed") ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* The kinds, their prices, the mistakes that bear on them, and the type of
   their answers (a whole number, or a number that is whole in some
   questions and a fraction in others). Every answer is positive. *)
type shape = Whole | Whole_or_fraction

let kinds =
  [ ("coulomb_force", 1, [ "not_squared"; "centimetres_kept" ], Whole_or_fraction); ("field_of_charge", 1, [ "not_squared" ], Whole_or_fraction);
    ("field_from_force", 1, [ "prefixes_ignored" ], Whole_or_fraction); ("moved_apart", 2, [ "not_squared"; "direction_reversed" ], Whole_or_fraction);
    ("moved_closer", 2, [ "not_squared"; "direction_reversed" ], Whole); ("potential_of_charge", 2, [ "squared_distance" ], Whole_or_fraction);
    ("field_between_plates", 2, [ "millimetres_kept"; "voltage_used" ], Whole_or_fraction);
    ("force_between_plates", 2, [ "millimetres_kept"; "voltage_used" ], Whole_or_fraction);
    ("net_force", 3, [ "not_squared"; "forces_added" ], Whole_or_fraction); ("zero_field_point", 3, [ "other_charge"; "not_rooted" ], Whole);
    ("speed_gained", 3, [ "square_given"; "energy_given" ], Whole) ]

(* The mistakes that are listed on some question of a kind: those that bear
   on it, less those that bear on it only for numbers that it never has. *)
let ever_listed = function
  | "field_between_plates" -> [ "millimetres_kept" ]
  | k -> ( match List.find_opt (fun (name, _, _, _) -> name = k) kinds with Some (_, _, bearing, _) -> bearing | None -> [])

let lookup k = List.find_opt (fun (name, _, _, _) -> name = k) kinds

(* The members of a list that are in another, in the order of the first. *)
let those_of all some = List.filter (fun name -> List.mem name some) all

(* The mistakes that some question of a kind has listed. *)
let listed : (string * string, unit) Hashtbl.t = Hashtbl.create 64

let examine k p (q : Rhema_engine.question) =
  let bearing, shape = match lookup k with Some (_, _, bearing, shape) -> (bearing, shape) | None -> ([], Whole) in
  if not (units_agree p) then fail (Printf.sprintf "%s: a unit is not in the number of its number, in %S" k p);
  match q.Rhema_engine.answers with
  | [] | _ :: _ :: _ -> fail (Printf.sprintf "%s: one answer was expected for %S" k p)
  | [ answer ] -> (
      match reading answer with
      | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
      | got -> (
          if q.Rhema_engine.answer <> answer then fail (Printf.sprintf "%s: the first answer is not the answer, for %S" k p);
          (match shape with
           | Whole -> if not (is_whole got) then fail (Printf.sprintf "%s: the answer %s is not a whole number, for %S" k (show got) p)
           | Whole_or_fraction -> ());
          if not (positive got) then fail (Printf.sprintf "%s: the answer %s is not a positive number, for %S" k (show got) p);
          match expected q with
          | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
          | (want, slips) as found ->
              note_listed k found;
              if got <> want then fail (Printf.sprintf "%s: answer %s, worked out %s, for %S" k (show got) (show want) p);
              if List.map fst slips <> bearing then fail (Printf.sprintf "%s: the mistakes worked out are not those that bear on it" k);
              (match sharing want slips with
               | Some (name, other, slip) -> fail (Printf.sprintf "%s: %s and %s both give %s, for %S" k name other (show slip) p)
               | None -> ());
              (* a mistake that is not one for these numbers, or that comes to
                 the right answer, is not one here *)
              let slips = listed_of want slips in
              List.iter
                (fun (name, slip) ->
                  if not (told_apart ~whole:(is_whole want) (worth want) (worth slip)) then
                    fail (Printf.sprintf "%s: %s, worked out %s, is too near the answer %s, for %S" k name (show slip) (show want) p))
                slips;
              let due = List.map fst slips in
              let made = q.Rhema_engine.mistakes in
              let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) made in
              List.iter (fun name -> Hashtbl.replace listed (k, name) ()) names;
              if names <> due then
                fail (Printf.sprintf "%s: the mistakes listed are [%s], not [%s], for %S" k (String.concat ", " names) (String.concat ", " due) p);
              List.iter
                (fun (m : Rhema_engine.mistaken) ->
                  (match List.assoc_opt m.mistake said with
                   | Some words -> if m.description <> words then fail (Printf.sprintf "%s is described as %S, not %S" m.mistake m.description words)
                   | None -> fail ("a mistake the header does not name: " ^ m.mistake));
                  match m.mistaken_answers with
                  | Some [ value ] -> (
                      match reading value with
                      | exception Failure message -> fail (Printf.sprintf "%s: %s: %s, for %S" k m.mistake message p)
                      | given -> (
                          if not (positive given) then fail (Printf.sprintf "%s: %s gives %s, which is not positive, for %S" k m.mistake (show given) p);
                          if not (told_apart ~whole:(is_whole got) (worth got) (worth given)) then
                            fail (Printf.sprintf "%s: %s gives %s, too near the answer %s, for %S" k m.mistake (show given) (show got) p);
                          match List.assoc_opt m.mistake slips with
                          | Some slip when given <> slip -> fail (Printf.sprintf "%s: %s gives %s, worked out %s, for %S" k m.mistake (show given) (show slip) p)
                          | _ -> ()))
                  | _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                made))

let () =
  trials ();
  sweep ();
  (* the mistakes that bear on a kind are in the order of their declarations *)
  List.iter
    (fun (k, _, bearing, _) -> if those_of declared_order bearing <> bearing then fail (k ^ ": its mistakes are not in the order of the header"))
    kinds;
  if List.length said <> 12 then fail "the header speaks of twelve mistakes";
  if List.length kinds <> 11 then fail "eleven kinds are expected";
  let base = load_file "electrostatics.rhm" in
  let seen = Hashtbl.create 32 and generated = Hashtbl.create 4 in
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at cost - 1 do
      Random.init (seed + seed_offset + (100000 * cost));
      match Rhema_engine.generate spec with
      | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "cost %d seed %d: %s" cost seed m)
      | q -> (
          let k = kind q and p = q.Rhema_engine.prompt in
          Hashtbl.replace seen k ();
          Hashtbl.replace generated cost (1 + Option.value ~default:0 (Hashtbl.find_opt generated cost));
          if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
          (match Rhema_engine.attribute q.Rhema_engine.tree "text" with
           | Rhema_engine.Text t when t = p -> ()
           | _ -> fail (Printf.sprintf "%s: the prompt is not the text of the question, for %S" k p));
          match lookup k with
          | None -> fail ("a kind the header does not list: " ^ k)
          | Some (_, price, _, _) -> if price <> cost then fail (Printf.sprintf "%s at cost %d" k cost) else examine k p q)
    done
  done;
  for cost = 1 to 3 do
    let count = Option.value ~default:0 (Hashtbl.find_opt generated cost) in
    if count < questions_at cost / 2 then fail (Printf.sprintf "only %d questions at cost %d" count cost)
  done;
  List.iter (fun (k, _, _, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) kinds;
  (* each mistake is listed on some question of each kind it can be listed on,
     and on no other *)
  List.iter
    (fun (k, _, bearing, _) ->
      List.iter
        (fun name ->
          let ever = List.mem name (ever_listed k) in
          if ever && not (Hashtbl.mem listed (k, name)) then fail (Printf.sprintf "%s: no question lists the mistake %s" k name);
          if (not ever) && Hashtbl.mem listed (k, name) then fail (Printf.sprintf "%s: a question lists the mistake %s" k name))
        bearing)
    kinds;
  List.iter
    (fun name -> if not (List.exists (fun (_, _, bearing, _) -> List.mem name bearing) kinds) then fail ("a mistake that bears on no kind: " ^ name))
    declared_order;
  (* Every value that the combinations of the grammar's numbers give is
     drawn at least once, and no other; a kind whose answer may be whole or
     a fraction has both. *)
  let sorted table = List.sort compare (Hashtbl.fold (fun topic _ acc -> topic :: acc) table []) in
  if sorted drawn <> sorted offered then fail "the questions drawn and the combinations speak of different things";
  Hashtbl.iter
    (fun topic choices ->
      let met = Option.value ~default:[] (Hashtbl.find_opt drawn topic) in
      List.iter (fun choice -> if not (List.mem choice met) then fail (Printf.sprintf "never generated: %s %s" topic choice)) choices;
      List.iter (fun choice -> if not (List.mem choice choices) then fail (Printf.sprintf "not offered: %s %s" topic choice)) met)
    offered;
  List.iter
    (fun (k, _, _, shape) ->
      let sorts = List.sort compare (Option.value ~default:[] (Hashtbl.find_opt offered (k ^ ": the answer is"))) in
      let want = match shape with Whole -> [ "a whole number" ] | Whole_or_fraction -> [ "a fraction"; "a whole number" ] in
      if sorts <> want then fail (k ^ ": its answers are not of the sorts expected"))
    kinds;
  (* the ranges the grammar offers, number by number *)
  let pinned topic values =
    let got = List.sort compare (Option.value ~default:[] (Hashtbl.find_opt offered topic)) in
    if got <> List.sort compare (List.map string_of_int values) then fail ("the values offered are not the grammar's: " ^ topic)
  in
  pinned "coulomb_force: first charge" (ints 1 10);
  pinned "coulomb_force: distance" (ints 1 30);
  pinned "field_of_charge: charge" (ints 1 20);
  pinned "field_of_charge: distance" (ints 2 10);
  pinned "field_from_force: force" (ints 1 50);
  pinned "field_from_force: charge" (ints 2 20);
  pinned "moved_apart: force" (by 2 1 30);
  pinned "potential_of_charge: charge" (ints 1 20);
  pinned "potential_of_charge: distance" (ints 2 10);
  pinned "force_between_plates: voltage" (by 10 1 50);
  pinned "force_between_plates: gap" (ints 2 20);
  pinned "force_between_plates: charge" (ints 1 10);
  pinned "net_force: far distance" (ints 1 10);
  pinned "speed_gained: speed" (ints 2 30);
  pinned "speed_gained: charge" (ints 1 10);
  pinned "speed_gained: mass over twice the charge" (ints 1 5);
  (* The grammar as it is written sets itself the budget 2 and gives a
     question of that price. *)
  for seed = 0 to 19 do
    Random.init seed;
    match Rhema_engine.generate base with
    | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "the grammar's own budget, seed %d: %s" seed m)
    | q -> (
        match lookup (kind q) with
        | Some (_, 2, _, _) when Rhema_engine.consumption q.Rhema_engine.tree "cost" = 2 -> ()
        | _ -> fail (Printf.sprintf "the grammar's own budget gave %s, not a question of price 2" (kind q)))
  done;
  (* A budget that no form is priced at gives no question. *)
  List.iter
    (fun cost ->
      for seed = 0 to 19 do
        Random.init seed;
        match Rhema_engine.generate (with_initial base "cost" cost) with
        | exception Rhema_engine.Generation_error _ -> ()
        | q -> fail (Printf.sprintf "budget %d gave a question: %s" cost q.Rhema_engine.prompt)
      done)
    [ 0; 4; 5; 6 ];
  if !failures = 0 then print_endline "Rhema electrostatics tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d electrostatics test(s) failed." !failures);
    exit 1
  end
