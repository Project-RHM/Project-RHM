(* Independent checks for electromagnetism.rhm. Nothing here uses the
   grammar's formulas: no b I L / 100, no b L v / 100, no N d / t, no ratio
   of turns, no I^2 R and no (B L)^2 v / R is written anywhere. Every
   question is matched against the whole sentence of its form, each number
   in the sentence is read from its place together with its unit, every
   quantity is put into SI units by a table of what each unit is worth
   (a millitesla is a thousandth of a tesla, a centimetre a hundredth of a
   metre, a kilovolt a thousand volts, a per cent a hundredth), and the
   answer is found again from the physics, in exact fractions, and put back
   into the unit the question asks for:

   - a force on a current is I times the cross product of the wire and the
     field, worked out with the wire and the field laid out as vectors; a
     wire at an angle is given the field with that sine, and the size of
     the cross product comes from the sizes of the two vectors and their
     dot product (whose square is fixed by the sine) alone;
   - the voltage across a moving rod is the dot product of v x B with the
     rod: the push of the field on each coulomb, taken along the rod;
   - the voltage of a coil is the change of the flux through each turn over
     a part of the time (the flux rises steadily, so any part of the time
     will do), added once for every turn;
   - every turn of a transformer sees the same changing flux in the core,
     so every turn has the same voltage: that of a turn of the primary
     coil, found by solving for the voltage which, added once for every
     turn, gives the voltage of the coil. The secondary coil's voltage is
     that voltage added once for each of its turns, and its turns are found
     by adding a turn at a time until the voltage of the coil is reached;
   - an ideal transformer gives out the power it takes in, and one of e
     per cent gives out e hundredths of it; a current is the one that,
     times its voltage, is that power, found by solving that equation;
   - a current round a circuit is the one with which the voltage round the
     loop, less the drop across the resistance, is nothing; the voltage of
     a rod on rails is also found from the flux through the circuit, whose
     area grows as the rod moves, and the two must agree;
   - the power lost in a cable is the drop of voltage along it times the
     current in it, the current being the one that carries the power sent
     at the voltage of the line, and the drop that of Ohm's law;
   - a rod that moves at a steady speed is pushed with a force whose power
     is the power the circuit turns to heat; that force must also be the
     force of the field on the rod's current.

   What a question does not state (in which directions the wire, the field
   and the motion lie, the voltage of a transformer given by its turns) is
   given two different values, and both must lead to the same answer. The
   engine's answer must be the very fraction found. Form by form:

   - wire_force: the force of a field at right angles to the wire. The
     mistake centimetres_kept puts the length into the working as metres.
   - secondary_voltage, secondary_turns: the voltage of a turn, as above.
     The mistake ratio_inverted makes the ratio of the secondary quantity
     to the primary one the ratio of the primary to the secondary for the
     other quantity, and solves that. The promises: the turns are tens,
     and each coil has a whole number of volts for every ten turns.
   - rod_voltage: v x B along the rod. The mistake centimetres_kept takes
     the rod's length as metres.
   - current_from_voltages, current_from_turns: the power balance, with
     two voltages of the primary coil where the turns are given. The
     mistake ratio_inverted sets the ratio of the currents to the ratio of
     the voltages, and is listed where the voltages are given and nowhere
     else; voltage_rule sets the ratio of the currents to that of the
     turns, and is listed where the turns are given and nowhere else.
   - coil_voltage: the flux change of a turn, added for every turn. The
     mistake turns_forgotten gives one turn's voltage; final_flux_used puts
     the final flux in place of its change. The promises: the flux starts
     at 1 to 20 milliwebers and rises by 1 to 20.
   - rod_current: the loop equation, the rod's voltage found both ways.
     The mistake emf_given gives that voltage in millivolts;
     centimetres_kept takes the rod's length as metres.
   - wire_at_angle: the size of the cross product from the sizes and the
     dot product. The mistake sine_forgotten lays the wire across the
     field.
   - current_with_efficiency: the power balance with the efficiency. The
     mistake efficiency_forgotten balances the powers as if it were
     ideal; efficiency_divided takes the power given out to be the power
     taken in over the efficiency. The promise: 50 to 95 per cent.
   - power_lost: the drop times the current. The mistake
     voltage_drop_given gives the drop in volts; line_voltage_used takes
     the drop to be the voltage of the line, so that the power lost is its
     square over the resistance, which is the right answer for one
     combination of numbers alone. The promise: the current is 2 to 50
     amperes.
   - rod_force: the power balance, the force of the field on the current
     as a second working. The mistake resistance_forgotten leaves the
     resistance out of Ohm's law, so that the current is taken to be as
     many amperes as the rod has volts. The promises: the field is a tenth
     to nine tenths of a tesla, the rod a tenth of a metre to a metre.

   No question has its answer printed in it as a number of the same unit
   (a current that is not changed, a voltage of the same number of volts
   on the two sides), and no transformer has one volt for each turn, with
   which the numbers of the turns and of the volts are the same on each
   coil and the answer stands in the question. A unit is in the singular
   after the number 1 and in the plural after any other number.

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
   price; and the numbers each form is asked with are exactly those the
   grammar offers, none missing and none more: each number by itself, and
   two of them together where a form has few enough pairs for all of them
   to come up. The ranges and the descriptions are the only things taken
   from the grammar. The weights are not looked at.

   The working of this file is itself tried first: the fractions, the
   vectors, the reading of a sentence, and the physics against textbook
   cases whose answers are known. *)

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

(* The whole number that a fraction is. *)
let whole what a = if is_whole a then a.top else failwith (what ^ " is not a whole number: " ^ show a)

(* The whole square root of a whole number, if it has one. *)
let whole_root n =
  if n < 0 then None
  else
    let r = int_of_float (Float.sqrt (float_of_int n)) in
    List.find_opt (fun r -> r >= 0 && r * r = n) [ r - 1; r; r + 1 ]

(* The square root of a fraction that is the square of one. *)
let root a =
  match (whole_root a.top, whole_root a.bottom) with
  | Some t, Some b -> fraction t b
  | _ -> failwith ("no exact square root of " ^ show a)

(* A thing added to itself so many times: half as many copies are added up
   and doubled, and one more copy is added where the count is odd. *)
let rec added_up count each =
  if count <= 0 then nothing
  else
    let half = added_up (count / 2) each in
    let twice = plus half half in
    if count mod 2 = 1 then plus twice each else twice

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

(* ---- Vectors ------------------------------------------------------------------ *)

type vector = { x : fraction; y : fraction; z : fraction }

let vector x y z = { x; y; z }
let scaled k v = { x = times k v.x; y = times k v.y; z = times k v.z }
let dot u v = plus (times u.x v.x) (plus (times u.y v.y) (times u.z v.z))
let cross u v = { x = minus (times u.y v.z) (times u.z v.y); y = minus (times u.z v.x) (times u.x v.z); z = minus (times u.x v.y) (times u.y v.x) }
let length v = root (dot v v)

(* Three directions at right angles to each other, as two frames: the axes
   themselves, and the axes turned about the third one by the angle whose
   cosine is 3/5. Each direction has size 1. *)
let frames =
  let f n d = fraction n d in
  [ (vector one nothing nothing, vector nothing one nothing, vector nothing nothing one);
    (vector (f 3 5) (f 4 5) nothing, vector (f (-4) 5) (f 3 5) nothing, vector nothing nothing one) ]

(* ---- Units --------------------------------------------------------------------- *)

(* What each unit is worth in SI units. *)
let units =
  [ ("tesla", one); ("millitesla", fraction 1 1000); ("metres", one); ("centimetres", fraction 1 100); ("amperes", one); ("milliamperes", fraction 1 1000);
    ("volts", one); ("millivolts", fraction 1 1000); ("kilovolts", of_int 1000); ("watts", one); ("kilowatts", of_int 1000); ("newtons", one);
    ("millinewtons", fraction 1 1000); ("webers", one); ("milliwebers", fraction 1 1000); ("seconds", one); ("milliseconds", fraction 1 1000); ("ohms", one);
    ("per cent", fraction 1 100) ]

let worth_of unit = match List.assoc_opt unit units with Some w -> w | None -> failwith ("an unknown unit: " ^ unit)

(* A number in a unit, in SI units; and an SI quantity in a unit. *)
let si unit n = times n (worth_of unit)
let in_unit unit q = over q (worth_of unit)

(* ---- The physics ---------------------------------------------------------------- *)

(* The force on a straight wire that carries a current along it, in a
   field: the size of I l x B. *)
let force_on ~current ~wire ~field = length (scaled current (cross wire field))

(* The force on a wire of some length across a field of some strength:
   the wire along one direction, the field along another at right angles;
   in every frame. *)
let force_across ~current ~long ~field =
  agreed "the force on the wire" (List.map (fun (a, b, _) -> force_on ~current ~wire:(scaled long a) ~field:(scaled field b)) frames)

(* The force on a wire at an angle to a field with a given sine. The size of
   l x B is found from |l|^2 |B|^2 - (l.B)^2, and the square of l.B from the
   square of the cosine, 1 less the square of the sine. *)
let force_at_angle ~current ~long ~field ~sine =
  if not (positive sine && less sine one) then failwith "a sine that is not between 0 and 1";
  let cosine_squared = minus one (times sine sine) in
  let wire = scaled long (vector one nothing nothing) in
  let sizes_squared = times (dot wire wire) (times field field) in
  let dot_squared = times sizes_squared cosine_squared in
  times current (root (minus sizes_squared dot_squared))

(* The voltage across a rod that moves through a field, the rod, its motion
   and the field at right angles to each other: the push v x B of the field
   on each coulomb, taken along the rod; in every frame. *)
let motional_voltage ~long ~speed ~field =
  agreed "the voltage across the rod"
    (List.map (fun (a, b, c) -> size_of (dot (cross (scaled speed b) (scaled field c)) (scaled long a))) frames)

(* The same voltage from the flux through a circuit that the rod closes:
   the area grows by the rod's length for every metre the rod moves, and
   the voltage is the change of the flux in a second. *)
let flux_voltage ~long ~speed ~field =
  let area_at t = plus (of_int 3) (times long (times speed t)) in
  let flux t = times field (area_at t) in
  over (minus (flux one) (flux nothing)) one

(* The current round a circuit of a voltage and a resistance: the one with
   which the voltage less the drop across the resistance is nothing. *)
let loop_current ~voltage ~resistance = solve "the loop" (fun current -> minus voltage (times current resistance))

(* The current that carries a power at a voltage. *)
let current_for ~power ~voltage = solve "the power" (fun current -> minus (times voltage current) power)

(* The voltage of a coil whose turns each see a flux that rises steadily from
   one value to another in a time: the change of a turn's flux over the
   middle half of the time, divided by that half, added once for each turn. *)
let coil_voltage ~turns ~before ~after ~time =
  let flux t = plus before (times (minus after before) (over t time)) in
  let early = times time (fraction 1 4) and late = times time (fraction 3 4) in
  let one_turn = over (minus (flux late) (flux early)) (minus late early) in
  (one_turn, added_up turns one_turn)

(* The voltage of each turn of a transformer: the one which, added once for
   every turn of a coil, gives the voltage of the coil. *)
let voltage_of_a_turn ~turns ~voltage = solve "the voltage of a turn" (fun each -> minus (added_up turns each) voltage)

(* How many turns give a voltage, each turn having the same voltage: turns
   are added one at a time until the voltage is reached. *)
let turns_for ~each ~voltage =
  if not (positive each) then failwith "a turn without a voltage";
  let rec go turns sum =
    if sum = voltage then turns else if less voltage sum || turns > 100000 then failwith "no whole number of turns gives the voltage" else go (turns + 1) (plus sum each)
  in
  go 0 nothing

(* ---- A question that is not to be asked ---------------------------------------- *)

(* Numbers that a form promises not to be asked with. *)
exception Turned_away of string

let turn_away reason = raise (Turned_away reason)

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
   below zero, with ~ where a number written in LaTeX stands, and with * where
   a unit may take the s of its plural. What stands in the places of a prompt
   that is the sentence from end to end. *)
let fields sentence prompt =
  let buffer = Buffer.create 256 and count = ref 0 in
  let literal = Buffer.create 64 in
  let flush () =
    Buffer.add_string buffer (Str.quote (Buffer.contents literal));
    Buffer.clear literal
  in
  let field pattern =
    flush ();
    incr count;
    Buffer.add_string buffer pattern
  in
  String.iter
    (fun c ->
      match c with
      | '#' -> field "\\([0-9]+\\)"
      | '~' -> field "\\([0-9]+\\|\\\\frac{[0-9]+}{[0-9]+}\\)"
      | '*' ->
          flush ();
          Buffer.add_string buffer "s?"
      | c -> Buffer.add_char literal c)
    sentence;
  flush ();
  if Str.string_match (Str.regexp (Buffer.contents buffer)) prompt 0 && Str.match_end () = String.length prompt then
    List.init !count (fun n -> Str.matched_group (n + 1) prompt)
  else failwith "the wording is not the expected one"

(* The units that are counted, in the singular and in the plural. *)
let counted_units =
  [ ("ampere", "amperes"); ("volt", "volts"); ("metre", "metres"); ("centimetre", "centimetres"); ("milliweber", "milliwebers"); ("millisecond", "milliseconds");
    ("ohm", "ohms"); ("kilovolt", "kilovolts"); ("kilowatt", "kilowatts"); ("turn", "turns") ]

(* Whether every counted unit after a number of a prompt is in the singular
   after the number 1 and in the plural after any other. *)
let units_agree prompt =
  let pattern = Str.regexp "\\[`\\([^`]*\\)`\\] \\([a-z]+\\)" in
  let rec go from =
    match Str.search_forward pattern prompt from with
    | exception Not_found -> true
    | _ ->
        let number = Str.matched_group 1 prompt and word = Str.matched_group 2 prompt and next = Str.match_end () in
        let singular = List.exists (fun (s, _) -> s = word) counted_units and plural = List.exists (fun (_, p) -> p = word) counted_units in
        (not ((singular && number <> "1") || (plural && number = "1"))) && go next
  in
  go 0

(* What was generated besides the kinds: each choice the grammar offers. *)
let noted : (string, string list) Hashtbl.t = Hashtbl.create 64

let note topic choice =
  let so_far = Option.value ~default:[] (Hashtbl.find_opt noted topic) in
  if not (List.mem choice so_far) then Hashtbl.replace noted topic (choice :: so_far)

let note_number topic n = note topic (string_of_int n)
let note_fraction topic a = note topic (show a)
let pair_name a b = Printf.sprintf "%s and %s" a b

(* Whether WeBWorK, which grades to one part in a thousand, tells a mistaken
   answer from the right one: it is more than 1% away. A right answer that
   is a whole number is graded more tightly by the engine (no other whole
   number passes), so there a different number is enough, more than 0.2%
   away below 1000. *)
let told_apart ~whole right slip =
  let near = Float.abs (slip -. right) <= 1e-9 *. Float.max 1.0 (Float.abs right) in
  if whole then (not near) && (Float.abs right >= 1000.0 || Float.abs (slip -. right) > 0.002 *. Float.abs right)
  else Float.abs (slip -. right) > 0.01 *. Float.abs right

(* The numbers of a question as they stand, none of which is to be the
   answer where it is of the answer's unit. *)
let not_printed what right printed = if List.mem right printed then turn_away (what ^ " stands in the question")

(* ---- Price 1 ---------------------------------------------------------------- *)

let wire_sentence =
  "A straight wire carries a current of [`#`] ampere* at right angles across a magnetic field of [`#`] millitesla. Find the force on [`#`] centimetres of the wire, in millinewtons."

(* The right answer and what each mistake makes of it (nothing, where the
   mistake does not bear on the numbers). *)
let work_wire ~current ~field ~long =
  let force length_unit = in_unit "millinewtons" (force_across ~current:(of_int current) ~long:(si length_unit (of_int long)) ~field:(si "millitesla" (of_int field))) in
  (force "centimetres", [ ("centimetres_kept", Some (force "metres")) ])

let examine_wire prompt =
  match fields wire_sentence prompt with
  | [ current; field; long ] ->
      let current = integer current and field = integer field and long = integer long in
      note_number "wire_force: current" current;
      note_number "wire_force: field" field;
      note_number "wire_force: length" long;
      work_wire ~current ~field ~long
  | _ -> failwith "three fields were expected"

let transformer_start = "The primary coil of an ideal transformer has [`#`] turns and is connected to an alternating voltage of [`#`] volt*. "

let voltage_sentence = transformer_start ^ "Its secondary coil has [`#`] turns. Find the voltage across the secondary coil, in volts."
let turns_sentence = transformer_start ^ "The voltage across its secondary coil is [`#`] volt*. How many turns has the secondary coil?"

(* The voltage of each turn, with the promises of the form: the turns are
   tens, each coil has a whole number of volts for every ten turns, and the
   two coils are not alike. *)
let turn_voltage ~primary_turns ~primary =
  if primary_turns mod 10 <> 0 then failwith "the primary turns are not tens";
  let each = voltage_of_a_turn ~turns:primary_turns ~voltage:(of_int primary) in
  if not (is_whole (added_up 10 each)) then failwith "the primary coil has no whole number of volts for every ten turns";
  if each = one then turn_away "each turn has one volt, so the turns and the volts are the same numbers";
  each

let ten_turns each = whole "the volts for ten turns" (added_up 10 each)

let work_secondary_voltage ~primary_turns ~primary ~secondary_turns =
  let each = turn_voltage ~primary_turns ~primary in
  if secondary_turns = primary_turns then turn_away "the two coils have as many turns";
  if secondary_turns mod 10 <> 0 then failwith "the secondary turns are not tens";
  let right = added_up secondary_turns each in
  not_printed "the voltage of the secondary coil" right [ of_int primary; of_int secondary_turns ];
  (* the ratio of the voltages is made the ratio of the turns turned over *)
  let inverted = solve "the inverted ratio" (fun v -> minus (over v (of_int primary)) (over (of_int primary_turns) (of_int secondary_turns))) in
  (right, [ ("ratio_inverted", Some inverted) ])

let work_secondary_turns ~primary_turns ~primary ~secondary =
  let each = turn_voltage ~primary_turns ~primary in
  let turns = turns_for ~each ~voltage:(of_int secondary) in
  if turns = primary_turns then turn_away "the two coils have as many turns";
  if turns mod 10 <> 0 then failwith "the secondary turns are not tens";
  not_printed "the turns of the secondary coil" (of_int turns) [ of_int primary_turns; of_int secondary ];
  let inverted = solve "the inverted ratio" (fun n -> minus (over n (of_int primary_turns)) (over (of_int primary) (of_int secondary))) in
  (of_int turns, [ ("ratio_inverted", Some inverted) ])

let note_transformer k ~primary_turns ~secondary_turns ~each =
  note_number (k ^ ": primary turns") primary_turns;
  note_number (k ^ ": secondary turns") secondary_turns;
  note_number (k ^ ": volts for every ten turns") (ten_turns each)

let examine_secondary_voltage prompt =
  match fields voltage_sentence prompt with
  | [ primary_turns; primary; secondary_turns ] -> (
      let primary_turns = integer primary_turns and primary = integer primary and secondary_turns = integer secondary_turns in
      match work_secondary_voltage ~primary_turns ~primary ~secondary_turns with
      | found ->
          note_transformer "secondary_voltage" ~primary_turns ~secondary_turns ~each:(turn_voltage ~primary_turns ~primary);
          found)
  | _ -> failwith "three fields were expected"

let examine_secondary_turns prompt =
  match fields turns_sentence prompt with
  | [ primary_turns; primary; secondary ] -> (
      let primary_turns = integer primary_turns and primary = integer primary and secondary = integer secondary in
      match work_secondary_turns ~primary_turns ~primary ~secondary with
      | (right, _) as found ->
          let each = turn_voltage ~primary_turns ~primary in
          note_transformer "secondary_turns" ~primary_turns ~secondary_turns:(whole "the turns" right) ~each;
          found)
  | _ -> failwith "three fields were expected"

let rod_sentence =
  "A metal rod [`#`] centimetres long moves at [`#`] metre* per second at right angles across a magnetic field of [`#`] millitesla, and at right angles to its own length. Find the voltage across the ends of the rod, in millivolts."

let work_rod ~long ~speed ~field =
  let voltage length_unit = in_unit "millivolts" (motional_voltage ~long:(si length_unit (of_int long)) ~speed:(of_int speed) ~field:(si "millitesla" (of_int field))) in
  (voltage "centimetres", [ ("centimetres_kept", Some (voltage "metres")) ])

let examine_rod prompt =
  match fields rod_sentence prompt with
  | [ long; speed; field ] ->
      let long = integer long and speed = integer speed and field = integer field in
      note_number "rod_voltage: length" long;
      note_number "rod_voltage: speed" speed;
      note_number "rod_voltage: field" field;
      work_rod ~long ~speed ~field
  | _ -> failwith "three fields were expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

let currents_start = "An ideal transformer takes a current of [`#`] ampere* in its primary coil. "
let currents_end = " Find the current in the secondary coil, in amperes."

let by_voltages_sentence =
  currents_start ^ "The voltage across the primary coil is [`#`] volts and that across the secondary coil is [`#`] volts." ^ currents_end

let by_turns_sentence = currents_start ^ "The primary coil has [`#`] turns and the secondary coil has [`#`] turns." ^ currents_end

(* The current of the secondary coil, by the power balance. *)
let balanced ~current ~primary ~secondary = current_for ~power:(times primary current) ~voltage:secondary

(* Some voltages that a primary coil might have, where only its turns are
   given. *)
let some_voltages = [ of_int 230; fraction 23 2 ]

let work_currents ~by_turns ~current ~primary ~secondary =
  if primary = secondary then turn_away "the two coils are alike";
  let current = of_int current and primary_n = of_int primary and secondary_n = of_int secondary in
  let right =
    if by_turns then
      agreed "the current of the secondary coil"
        (List.map
           (fun voltage ->
             let each = voltage_of_a_turn ~turns:primary ~voltage in
             balanced ~current ~primary:voltage ~secondary:(added_up secondary each))
           some_voltages)
    else balanced ~current ~primary:primary_n ~secondary:secondary_n
  in
  not_printed "the current of the primary coil" right [ current ];
  (* the ratio of the currents is made that of the voltages, or of the turns *)
  let as_given = solve "the ratio of the currents" (fun i -> minus (over i current) (over secondary_n primary_n)) in
  (right, [ ("ratio_inverted", if by_turns then None else Some as_given); ("voltage_rule", if by_turns then Some as_given else None) ])

let examine_currents k prompt =
  let by_turns = k = "current_from_turns" in
  match fields (if by_turns then by_turns_sentence else by_voltages_sentence) prompt with
  | [ current; primary; secondary ] ->
      let current = integer current and primary = integer primary and secondary = integer secondary in
      note_number (k ^ ": primary current") current;
      note_number (k ^ ": primary") primary;
      note_number (k ^ ": secondary") secondary;
      work_currents ~by_turns ~current ~primary ~secondary
  | _ -> failwith "three fields were expected"

let coil_sentence =
  "A coil of [`#`] turns lies in a magnetic field. The flux through each turn rises steadily from [`#`] milliweber* to [`#`] milliwebers in [`#`] millisecond*. Find the voltage induced in the coil, in volts."

let work_coil ~turns ~before ~after ~time =
  let before = si "milliwebers" (of_int before) and after = si "milliwebers" (of_int after) and time = si "milliseconds" (of_int time) in
  if not (less before after) then failwith "the flux does not rise";
  let one_turn, coil = coil_voltage ~turns ~before ~after ~time in
  (* the final flux in place of its change *)
  let final = added_up turns (over after time) in
  (in_unit "volts" coil, [ ("turns_forgotten", Some (in_unit "volts" one_turn)); ("final_flux_used", Some (in_unit "volts" final)) ])

let examine_coil prompt =
  match fields coil_sentence prompt with
  | [ turns; before; after; time ] ->
      let turns = integer turns and before = integer before and after = integer after and time = integer time in
      note_number "coil_voltage: turns" turns;
      note_number "coil_voltage: flux at the start" before;
      note_number "coil_voltage: rise of the flux" (after - before);
      note_number "coil_voltage: time" time;
      work_coil ~turns ~before ~after ~time
  | _ -> failwith "four fields were expected"

let circuit_sentence =
  "A metal rod [`#`] centimetres long slides at [`#`] metre* per second along two rails across a magnetic field of [`#`] millitesla. The field, the rod and its motion are at right angles to each other. The rails are joined by a resistance of [`#`] ohms, and the rod and the rails have no resistance. Find the current in the circuit, in milliamperes."

(* The voltage of a rod on rails, found from the field on its charges and
   from the flux through the circuit, which must agree. *)
let rod_on_rails ~long ~speed ~field =
  agreed "the voltage of the rod" [ motional_voltage ~long ~speed ~field; flux_voltage ~long ~speed ~field ]

let work_circuit ~long ~speed ~field ~resistance =
  let field = si "millitesla" (of_int field) and speed = of_int speed and resistance = of_int resistance in
  let current length_unit =
    let voltage = rod_on_rails ~long:(si length_unit (of_int long)) ~speed ~field in
    (voltage, in_unit "milliamperes" (loop_current ~voltage ~resistance))
  in
  let voltage, right = current "centimetres" in
  (right, [ ("centimetres_kept", Some (snd (current "metres"))); ("emf_given", Some (in_unit "millivolts" voltage)) ])

let examine_circuit prompt =
  match fields circuit_sentence prompt with
  | [ long; speed; field; resistance ] ->
      let long = integer long and speed = integer speed and field = integer field and resistance = integer resistance in
      note_number "rod_current: length" long;
      note_number "rod_current: speed" speed;
      note_number "rod_current: field" field;
      note_number "rod_current: resistance" resistance;
      work_circuit ~long ~speed ~field ~resistance
  | _ -> failwith "four fields were expected"

let angle_sentence =
  "A straight wire carries a current of [`#`] ampere* through a magnetic field of [`#`] millitesla. The sine of the angle between the wire and the field is [`~`]. Find the force on [`#`] metre* of the wire, in millinewtons."

let work_angle ~current ~field ~sine ~long =
  let current = of_int current and field = si "millitesla" (of_int field) and long = si "metres" (of_int long) in
  let right = in_unit "millinewtons" (force_at_angle ~current ~long ~field ~sine) in
  (right, [ ("sine_forgotten", Some (in_unit "millinewtons" (force_across ~current ~long ~field))) ])

let examine_angle prompt =
  match fields angle_sentence prompt with
  | [ current; field; sine; long ] ->
      let current = integer current and field = integer field and sine = latex_number sine and long = integer long in
      note_number "wire_at_angle: current" current;
      note_number "wire_at_angle: field" field;
      note_fraction "wire_at_angle: sine" sine;
      note_number "wire_at_angle: length" long;
      note "wire_at_angle: length and sine" (pair_name (string_of_int long) (show sine));
      work_angle ~current ~field ~sine ~long
  | _ -> failwith "four fields were expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

let efficiency_sentence =
  "A transformer takes a current of [`#`] ampere* from a supply of [`#`] volts, and its secondary coil gives [`#`] volts. The transformer is [`#`] per cent efficient. Find the current in the secondary coil, in amperes."

let work_efficiency ~current ~primary ~secondary ~share =
  if primary = secondary then turn_away "the secondary coil gives the voltage of the supply";
  let taken_in = times (si "volts" (of_int primary)) (si "amperes" (of_int current)) and efficiency = si "per cent" (of_int share) in
  let secondary_v = si "volts" (of_int secondary) in
  let right = in_unit "amperes" (current_for ~power:(times efficiency taken_in) ~voltage:secondary_v) in
  not_printed "the current of the primary coil" right [ of_int current ];
  ( right,
    [ ("efficiency_forgotten", Some (in_unit "amperes" (current_for ~power:taken_in ~voltage:secondary_v)));
      ("efficiency_divided", Some (in_unit "amperes" (current_for ~power:(over taken_in efficiency) ~voltage:secondary_v))) ] )

let examine_efficiency prompt =
  match fields efficiency_sentence prompt with
  | [ current; primary; secondary; share ] ->
      let current = integer current and primary = integer primary and secondary = integer secondary and share = integer share in
      note_number "current_with_efficiency: primary current" current;
      note_number "current_with_efficiency: supply" primary;
      note_number "current_with_efficiency: secondary" secondary;
      note_number "current_with_efficiency: efficiency" share;
      work_efficiency ~current ~primary ~secondary ~share
  | _ -> failwith "four fields were expected"

let cable_sentence =
  "A power station sends [`#`] kilowatts along a cable at [`#`] kilovolt*. The cable has a resistance of [`#`] ohm*. Find the power lost in the cable, in watts."

let work_cable ~sent ~line ~resistance =
  let sent = si "kilowatts" (of_int sent) and line = si "kilovolts" (of_int line) and resistance = si "ohms" (of_int resistance) in
  let current = current_for ~power:sent ~voltage:line in
  let drop = times current resistance in
  let lost = times drop current in
  if lost <> over (times drop drop) resistance then failwith "the power lost is not the square of the drop over the resistance";
  ( in_unit "watts" lost,
    [ ("voltage_drop_given", Some (in_unit "volts" drop)); ("line_voltage_used", Some (in_unit "watts" (over (times line line) resistance))) ] )

let line_current ~sent ~line = whole "the current of the line" (in_unit "amperes" (current_for ~power:(si "kilowatts" (of_int sent)) ~voltage:(si "kilovolts" (of_int line))))

let examine_cable prompt =
  match fields cable_sentence prompt with
  | [ sent; line; resistance ] ->
      let sent = integer sent and line = integer line and resistance = integer resistance in
      note_number "power_lost: current" (line_current ~sent ~line);
      note_number "power_lost: line" line;
      note_number "power_lost: resistance" resistance;
      work_cable ~sent ~line ~resistance
  | _ -> failwith "three fields were expected"

let pushed_sentence =
  "A metal rod [`~`] metre* long slides at a steady [`#`] metre* per second along two rails across a magnetic field of [`~`] tesla. The field, the rod and its motion are at right angles to each other. The rails are joined by a resistance of [`#`] ohms, and the rod and the rails have no resistance. Find the force that keeps the rod moving, in millinewtons."

(* The push that keeps the rod moving: its power, force times speed, is the
   power the circuit turns to heat; and it is the force of the field on the
   rod's current, which must agree. *)
let push ~long ~speed ~field ~current_of =
  let voltage = rod_on_rails ~long ~speed ~field in
  let current = current_of voltage in
  let heat = times voltage current in
  let by_power = solve "the power of the push" (fun force -> minus (times force speed) heat) in
  let by_field = force_across ~current ~long ~field in
  agreed "the push" [ by_power; by_field ]

let work_pushed ~long ~speed ~field ~resistance =
  let long = si "metres" long and speed = of_int speed and field = si "tesla" field and resistance = si "ohms" (of_int resistance) in
  let right = push ~long ~speed ~field ~current_of:(fun voltage -> loop_current ~voltage ~resistance) in
  (* the resistance left out: as many amperes as volts *)
  let without = push ~long ~speed ~field ~current_of:(fun voltage -> voltage) in
  (in_unit "millinewtons" right, [ ("resistance_forgotten", Some (in_unit "millinewtons" without)) ])

let examine_pushed prompt =
  match fields pushed_sentence prompt with
  | [ long; speed; field; resistance ] ->
      let long = latex_number long and speed = integer speed and field = latex_number field and resistance = integer resistance in
      note_fraction "rod_force: length" long;
      note_number "rod_force: speed" speed;
      note_fraction "rod_force: field" field;
      note_number "rod_force: resistance" resistance;
      note "rod_force: field and length" (pair_name (show field) (show long));
      work_pushed ~long ~speed ~field ~resistance
  | _ -> failwith "four fields were expected"

let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match
    match kind q with
    | "wire_force" -> examine_wire prompt
    | "secondary_voltage" -> examine_secondary_voltage prompt
    | "secondary_turns" -> examine_secondary_turns prompt
    | "rod_voltage" -> examine_rod prompt
    | ("current_from_voltages" | "current_from_turns") as k -> examine_currents k prompt
    | "coil_voltage" -> examine_coil prompt
    | "rod_current" -> examine_circuit prompt
    | "wire_at_angle" -> examine_angle prompt
    | "current_with_efficiency" -> examine_efficiency prompt
    | "power_lost" -> examine_cable prompt
    | "rod_force" -> examine_pushed prompt
    | k -> failwith ("unknown kind " ^ k)
  with
  | found -> found
  | exception Turned_away reason -> failwith ("this is asked although " ^ reason)

(* ---- Every combination of numbers ------------------------------------------- *)

(* Every combination of numbers of each kind, as a working that gives the
   right answer and the mistakes, or turns the combination away. *)
let combinations () =
  let each list rest = List.concat_map rest list in
  let tenths = List.map (fun n -> fraction n 10) in
  [ ( "wire_force",
      each (ints 1 20) (fun current -> each (by 10 1 50) (fun field -> each (by 5 1 20) (fun long -> [ (fun () -> work_wire ~current ~field ~long) ]))) );
    ( "secondary_voltage",
      each (by 10 1 60) (fun primary_turns ->
          each (by 10 1 60) (fun secondary_turns ->
              each (ints 1 12) (fun per_ten ->
                  [ (fun () -> work_secondary_voltage ~primary_turns ~primary:(primary_turns / 10 * per_ten) ~secondary_turns) ]))) );
    ( "secondary_turns",
      each (by 10 1 60) (fun primary_turns ->
          each (by 10 1 60) (fun secondary_turns ->
              each (ints 1 12) (fun per_ten ->
                  [ (fun () -> work_secondary_turns ~primary_turns ~primary:(primary_turns / 10 * per_ten) ~secondary:(secondary_turns / 10 * per_ten)) ]))) );
    ("rod_voltage", each (by 5 1 20) (fun long -> each (ints 1 20) (fun speed -> each (by 10 1 50) (fun field -> [ (fun () -> work_rod ~long ~speed ~field) ]))));
    ( "current_from_voltages",
      each (ints 1 10) (fun current ->
          each (by 10 1 60) (fun primary -> each (by 10 1 60) (fun secondary -> [ (fun () -> work_currents ~by_turns:false ~current ~primary ~secondary) ]))) );
    ( "current_from_turns",
      each (ints 1 10) (fun current ->
          each (by 10 1 60) (fun primary -> each (by 10 1 60) (fun secondary -> [ (fun () -> work_currents ~by_turns:true ~current ~primary ~secondary) ]))) );
    ( "coil_voltage",
      each (by 10 1 50) (fun turns ->
          each (ints 1 20) (fun before ->
              each (ints 1 20) (fun rise -> each (ints 1 50) (fun time -> [ (fun () -> work_coil ~turns ~before ~after:(before + rise) ~time) ])))) );
    ( "rod_current",
      each (by 5 1 20) (fun long ->
          each (ints 1 20) (fun speed ->
              each (by 10 1 50) (fun field -> each (ints 2 10) (fun resistance -> [ (fun () -> work_circuit ~long ~speed ~field ~resistance) ])))) );
    ( "wire_at_angle",
      each (ints 1 20) (fun current ->
          each (by 10 1 50) (fun field -> each (tenths (ints 1 9)) (fun sine -> each (ints 1 5) (fun long -> [ (fun () -> work_angle ~current ~field ~sine ~long) ])))) );
    ( "current_with_efficiency",
      each (ints 1 10) (fun current ->
          each (by 10 2 24) (fun primary ->
              each (by 5 1 48) (fun secondary -> each (by 5 10 19) (fun share -> [ (fun () -> work_efficiency ~current ~primary ~secondary ~share) ])))) );
    ( "power_lost",
      each (ints 2 50) (fun current ->
          each (ints 1 20) (fun line -> each (ints 1 20) (fun resistance -> [ (fun () -> work_cable ~sent:(current * line) ~line ~resistance) ]))) );
    ( "rod_force",
      each (tenths (ints 1 10)) (fun long ->
          each (ints 1 20) (fun speed ->
              each (tenths (ints 1 9)) (fun field -> each (ints 2 10) (fun resistance -> [ (fun () -> work_pushed ~long ~speed ~field ~resistance) ])))) ) ]

(* How many combinations of each kind are asked and how many are turned
   away, and on how many of those asked each mistake that bears on the kind
   is listed. *)
let combinations_counted =
  [ ("wire_force", (20000, 0, [ 20000 ])); ("secondary_voltage", (38940, 4260, [ 38940 ])); ("secondary_turns", (38940, 4260, [ 38940 ]));
    ("rod_voltage", (20000, 0, [ 20000 ])); ("current_from_voltages", (35400, 600, [ 35400; 0 ])); ("current_from_turns", (35400, 600, [ 0; 35400 ]));
    ("coil_voltage", (1000000, 0, [ 1000000; 1000000 ])); ("rod_current", (180000, 0, [ 180000; 180000 ])); ("wire_at_angle", (45000, 0, [ 45000 ]));
    ("current_with_efficiency", (107510, 2890, [ 107510; 107510 ])); ("power_lost", (19600, 0, [ 19600; 19599 ])); ("rod_force", (16200, 0, [ 16200 ])) ]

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

(* Each mistake of each combination that is asked is far enough from the
   right answer, unless it is the right answer. *)
let sweep () =
  List.iter
    (fun (k, workings) ->
      let asked = ref 0 and turned = ref 0 and times_listed = ref [] in
      List.iter
        (fun working ->
          match working () with
          | exception Turned_away _ -> incr turned
          | exception Failure m -> fail (Printf.sprintf "%s: a combination of its numbers fails: %s" k m)
          | right, slips ->
              incr asked;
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
    (combinations ())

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
  check "a root" (root (fraction 49 400)) (fraction 7 20);
  refused "a root of 2" (fun () -> root (of_int 2));
  refused "a product that runs over" (fun () -> times (of_int max_int) (of_int 3));
  check "a sum added up" (added_up 7 (fraction 3 7)) (of_int 3);
  check "a solution" (solve "3x - 2" (fun x -> minus (times (of_int 3) x) (of_int 2))) (fraction 2 3);
  refused "no solution" (fun () -> solve "1" (fun _ -> one));
  refused "an equation that does not grow steadily" (fun () -> solve "x^2 - 1" (fun x -> minus (times x x) one));
  (* vectors *)
  let i = vector one nothing nothing and j = vector nothing one nothing and k = vector nothing nothing one in
  if cross i j <> k || cross j k <> i || cross k i <> j then fail "trial: the cross products of the axes";
  check "a length" (length (vector (of_int 3) (of_int 4) (of_int 12))) (of_int 13);
  List.iter
    (fun (a, b, c) ->
      if dot a a <> one || dot b b <> one || dot c c <> one || dot a b <> nothing || dot b c <> nothing || dot a c <> nothing then fail "trial: a frame is not at right angles")
    frames;
  (* units *)
  check "millitesla" (si "millitesla" (of_int 250)) (fraction 1 4);
  check "kilovolts" (in_unit "kilovolts" (of_int 33000)) (of_int 33);
  (* physics: 2 A in 0.5 m of wire across 0.3 T is 0.3 N *)
  check "the force on a wire" (force_across ~current:(of_int 2) ~long:(fraction 1 2) ~field:(fraction 3 10)) (fraction 3 10);
  (* at 30 degrees, a sine of 1/2: half of it *)
  check "the force at an angle" (force_at_angle ~current:(of_int 2) ~long:(fraction 1 2) ~field:(fraction 3 10) ~sine:(fraction 1 2)) (fraction 3 20);
  (* the sine 3/5 with the field laid out at that angle *)
  check "the force at the angle whose sine is 3/5"
    (force_at_angle ~current:(of_int 5) ~long:(of_int 2) ~field:one ~sine:(fraction 3 5))
    (force_on ~current:(of_int 5) ~wire:(vector (of_int 2) nothing nothing) ~field:(vector (fraction 4 5) (fraction 3 5) nothing));
  (* a rod of 0.2 m at 5 m/s in 0.4 T has 0.4 V *)
  check "the voltage across a rod" (motional_voltage ~long:(fraction 1 5) ~speed:(of_int 5) ~field:(fraction 2 5)) (fraction 2 5);
  check "the voltage from the flux" (flux_voltage ~long:(fraction 1 5) ~speed:(of_int 5) ~field:(fraction 2 5)) (fraction 2 5);
  (* 100 turns, the flux rising by 0.02 Wb in 0.1 s: 20 V *)
  check "the voltage of a coil" (snd (coil_voltage ~turns:100 ~before:(fraction 1 100) ~after:(fraction 3 100) ~time:(fraction 1 10))) (of_int 20);
  (* 240 V on 1200 turns, 60 turns on the secondary: 12 V; and back *)
  let each = voltage_of_a_turn ~turns:1200 ~voltage:(of_int 240) in
  check "the voltage of a turn" each (fraction 1 5);
  check "the voltage of the secondary" (added_up 60 each) (of_int 12);
  if turns_for ~each ~voltage:(of_int 12) <> 60 then fail "trial: the turns of the secondary";
  refused "a voltage that no number of turns gives" (fun () -> turns_for ~each ~voltage:(fraction 1 2));
  (* 2 A at 240 V given out at 12 V: 40 A; and 80% of it: 32 A *)
  check "the power balance" (balanced ~current:(of_int 2) ~primary:(of_int 240) ~secondary:(of_int 12)) (of_int 40);
  check "the loop" (loop_current ~voltage:(of_int 6) ~resistance:(of_int 4)) (fraction 3 2);
  (* 10 kW at 1 kV in 5 ohms: 10 A, 50 V dropped, 500 W lost *)
  (match work_cable ~sent:10 ~line:1 ~resistance:5 with
   | lost, [ ("voltage_drop_given", Some drop); ("line_voltage_used", Some squared) ] ->
       check "the power lost" lost (of_int 500);
       check "the drop" drop (of_int 50);
       check "the line voltage squared" squared (of_int 200000)
   | _ -> fail "trial: the cable");
  (* a rod of 0.5 m at 2 m/s in 0.4 T, 2 ohms: 0.4 V, 0.2 A, a push of 0.04 N *)
  (match work_pushed ~long:(fraction 1 2) ~speed:2 ~field:(fraction 2 5) ~resistance:2 with
   | push, [ ("resistance_forgotten", Some without) ] ->
       check "the push" push (of_int 40);
       check "the push without the resistance" without (of_int 80)
   | _ -> fail "trial: the push");
  (* reading *)
  check "a LaTeX fraction" (latex_number "\\frac{3}{10}") (fraction 3 10);
  check "a LaTeX whole number" (latex_number "1") one;
  refused "a fraction not in lowest terms" (fun () -> latex_number "\\frac{2}{4}");
  refused "a whole number as a fraction" (fun () -> latex_number "\\frac{3}{1}");
  refused "a number with a sign" (fun () -> of_int (integer "+3"));
  (match fields "a [`#`] ampere* b [`~`] c." "a [`1`] ampere b [`\\frac{1}{2}`] c." with
   | [ "1"; "\\frac{1}{2}" ] -> ()
   | _ -> fail "trial: a sentence read");
  refused "a sentence with more after it" (fun () -> fields "a [`#`] b." "a [`1`] b. c");
  if not (units_agree "of [`1`] ampere and [`2`] volts in [`1`] metre") then fail "trial: units that agree";
  if units_agree "of [`1`] amperes" || units_agree "of [`3`] ohm" then fail "trial: units that do not agree"

(* ---- The questions ----------------------------------------------------------- *)

(* How many questions are generated at each budget. *)
let questions_at = function 1 -> 6000 | 2 -> 8000 | _ -> 6000
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ("centimetres_kept", "uses a length in centimetres as if it were in metres"); ("ratio_inverted", "turns the ratio over");
    ("voltage_rule", "uses the rule for the voltages, where the currents go the other way round"); ("turns_forgotten", "leaves out the number of turns of the coil");
    ("final_flux_used", "uses the final flux, not the change of the flux"); ("emf_given", "gives the voltage across the rod, not the current");
    ("sine_forgotten", "leaves out the sine of the angle"); ("efficiency_forgotten", "leaves out the efficiency");
    ("efficiency_divided", "divides by the efficiency, where it is to be multiplied by");
    ("voltage_drop_given", "gives the drop in voltage along the cable, not the power lost");
    ("line_voltage_used", "uses the voltage of the line, where the drop in voltage along the cable is wanted");
    ("resistance_forgotten", "leaves the resistance of the circuit out") ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* The kinds, their prices, the mistakes that bear on them, and the type of
   their answers (a whole number, or a number that is whole in some
   questions and a fraction in others). Every answer is positive. *)
type shape = Whole | Whole_or_fraction

let kinds =
  [ ("wire_force", 1, [ "centimetres_kept" ], Whole_or_fraction); ("secondary_voltage", 1, [ "ratio_inverted" ], Whole);
    ("secondary_turns", 1, [ "ratio_inverted" ], Whole); ("rod_voltage", 1, [ "centimetres_kept" ], Whole_or_fraction);
    ("current_from_voltages", 2, [ "ratio_inverted"; "voltage_rule" ], Whole_or_fraction);
    ("current_from_turns", 2, [ "ratio_inverted"; "voltage_rule" ], Whole_or_fraction);
    ("coil_voltage", 2, [ "turns_forgotten"; "final_flux_used" ], Whole_or_fraction);
    ("rod_current", 2, [ "centimetres_kept"; "emf_given" ], Whole_or_fraction); ("wire_at_angle", 2, [ "sine_forgotten" ], Whole);
    ("current_with_efficiency", 3, [ "efficiency_forgotten"; "efficiency_divided" ], Whole_or_fraction);
    ("power_lost", 3, [ "voltage_drop_given"; "line_voltage_used" ], Whole); ("rod_force", 3, [ "resistance_forgotten" ], Whole_or_fraction) ]

(* The mistakes that are listed on some question of a kind: those that bear
   on it, less those that bear on it only for numbers that it never has. *)
let ever_listed = function
  | "current_from_voltages" -> [ "ratio_inverted" ]
  | "current_from_turns" -> [ "voltage_rule" ]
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
           | Whole_or_fraction -> note (k ^ ": the answer is") (if is_whole got then "a whole number" else "a fraction"));
          if not (positive got) then fail (Printf.sprintf "%s: the answer %s is not a positive number, for %S" k (show got) p);
          match expected q with
          | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
          | want, slips ->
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
  if List.length kinds <> 12 then fail "twelve kinds are expected";
  let base = load_file "electromagnetism.rhm" in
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
  (* Every choice the grammar offers is taken at least once, and no other. *)
  let alone values = List.map string_of_int values in
  let shown values = List.map show values in
  let tenths list = List.map (fun n -> fraction n 10) list in
  let pairs firsts seconds = List.concat_map (fun a -> List.map (fun b -> pair_name a b) seconds) firsts in
  let sorts =
    List.filter_map
      (fun (k, _, _, shape) -> if shape = Whole_or_fraction then Some (k ^ ": the answer is", [ "a whole number"; "a fraction" ]) else None)
      kinds
  in
  let transformer k =
    [ (k ^ ": primary turns", alone (by 10 1 60)); (k ^ ": secondary turns", alone (by 10 1 60));
      (k ^ ": volts for every ten turns", alone (List.filter (fun n -> n <> 10) (ints 1 12))) ]
  in
  let currents k = [ (k ^ ": primary current", alone (ints 1 10)); (k ^ ": primary", alone (by 10 1 60)); (k ^ ": secondary", alone (by 10 1 60)) ] in
  let choices =
    [ ("wire_force: current", alone (ints 1 20)); ("wire_force: field", alone (by 10 1 50)); ("wire_force: length", alone (by 5 1 20)) ]
    @ transformer "secondary_voltage" @ transformer "secondary_turns"
    @ [ ("rod_voltage: length", alone (by 5 1 20)); ("rod_voltage: speed", alone (ints 1 20)); ("rod_voltage: field", alone (by 10 1 50)) ]
    @ currents "current_from_voltages" @ currents "current_from_turns"
    @ [ ("coil_voltage: turns", alone (by 10 1 50)); ("coil_voltage: flux at the start", alone (ints 1 20)); ("coil_voltage: rise of the flux", alone (ints 1 20));
        ("coil_voltage: time", alone (ints 1 50)); ("rod_current: length", alone (by 5 1 20)); ("rod_current: speed", alone (ints 1 20));
        ("rod_current: field", alone (by 10 1 50)); ("rod_current: resistance", alone (ints 2 10)); ("wire_at_angle: current", alone (ints 1 20));
        ("wire_at_angle: field", alone (by 10 1 50)); ("wire_at_angle: sine", shown (tenths (ints 1 9))); ("wire_at_angle: length", alone (ints 1 5));
        ("wire_at_angle: length and sine", pairs (alone (ints 1 5)) (shown (tenths (ints 1 9))));
        ("current_with_efficiency: primary current", alone (ints 1 10)); ("current_with_efficiency: supply", alone (by 10 2 24));
        ("current_with_efficiency: secondary", alone (by 5 1 48)); ("current_with_efficiency: efficiency", alone (by 5 10 19));
        ("power_lost: current", alone (ints 2 50)); ("power_lost: line", alone (ints 1 20)); ("power_lost: resistance", alone (ints 1 20));
        ("rod_force: length", shown (tenths (ints 1 10))); ("rod_force: speed", alone (ints 1 20)); ("rod_force: field", shown (tenths (ints 1 9)));
        ("rod_force: resistance", alone (ints 2 10)); ("rod_force: field and length", pairs (shown (tenths (ints 1 9))) (shown (tenths (ints 1 10)))) ]
    @ sorts
  in
  List.iter
    (fun (topic, offered) ->
      let met = Option.value ~default:[] (Hashtbl.find_opt noted topic) in
      List.iter (fun choice -> if not (List.mem choice met) then fail (Printf.sprintf "never generated: %s %s" topic choice)) offered;
      List.iter (fun choice -> if not (List.mem choice offered) then fail (Printf.sprintf "not offered: %s %s" topic choice)) met)
    choices;
  Hashtbl.iter (fun topic _ -> if not (List.mem_assoc topic choices) then fail ("nothing is said of: " ^ topic)) noted;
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
  if !failures = 0 then print_endline "Rhema electromagnetism tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d electromagnetism test(s) failed." !failures);
    exit 1
  end
