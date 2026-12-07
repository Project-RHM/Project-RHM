(* Independent checks for gas_laws.rhm. Nothing here uses the grammar's
   formulas, and in particular none of its proportions (p1 V1 = p2 V2,
   V1 / T1 = V2 / T2 and the like). Every question is matched against the
   whole sentence of its form, each number in the sentence is read from its
   place, and the answer is found again from one principle alone, in exact
   fractions: a body of gas at the pressure p that fills the room V at the
   temperature T, counted from absolute zero, holds the amount n = p V / T
   (the gas constant is taken as 1), and no gas is made or lost. The amount
   of every body of gas in the question is worked out, and the unknown is
   the number at which the amounts balance: the amount is tried at 0 and at
   1 of the unknown, the place where it reaches the amount wanted is found
   from those two, the amount there is seen to be the one wanted, and a
   little further it is seen to have moved on. What a question does not
   state (the temperature that stays the same, the pressure that is kept,
   the size of a flask) is given two different values, and both must lead to
   the same answer. Absolute zero is 273 degrees below zero on the Celsius
   scale. The engine's answer must be the very fraction found. Form by form:

   - boyle_volume, boyle_pressure: the amount of the gas before the change,
     at some temperature; the room in which that amount has the new
     pressure, or the pressure it has in the new room, at that temperature.
     The mistake direct_proportion keeps the volume over the pressure the
     same in place of the amount. The promise: the pressure, or the volume,
     that is changed is not the one the gas had.
   - volume_at_temperature, pressure_at_temperature: the amount before, at
     some pressure (or in some room); the room it fills, or the pressure it
     has, at the new temperature. The mistake celsius_used does the same
     with the degrees Celsius as they stand, as if they were counted from
     absolute zero; it is listed where both temperatures are above zero and
     nowhere else (a temperature below zero is no temperature of a gas, and
     the working refuses it). The mistake inverse_proportion keeps the size
     times the kelvin temperature the same. The promise: the two
     temperatures are different.
   - partial_pressure: the room of the vessel is found from the amount of
     the two gases together and their pressure, at some temperature; the
     pressure that the amount of oxygen has in that room is the answer, and
     with the pressure that the nitrogen alone has it must make up the
     pressure of the mixture. The mistake ratio_of_two gives the amount of
     oxygen over the amount of nitrogen of the pressure; it is listed where
     that is less than the whole pressure (the oxygen is the lesser gas)
     and nowhere else. The mistake equal_shares gives half the pressure.
     The promise: the two amounts are different. A unit is in the singular
     after 1 and nowhere else.
   - temperature_for_volume: the Celsius scale is looked through degree by
     degree, from one degree above absolute zero to 3000 degrees, for the
     temperature at which the amount of the gas fills the stated number of
     times its room at the same pressure; the amount that fills a room is
     seen to fall with every degree, so there is one such temperature. The
     mistake celsius_used looks through the degrees above zero with the
     degrees as they stand, and is listed where the gas is above zero; the
     mistake kelvin_given gives the temperature found counted from absolute
     zero. The answer is a whole number.
   - combined_law: the amount before; the room it fills at the new pressure
     and the new temperature. The mistake celsius_used as above, where both
     temperatures are above zero; the mistake temperature_ignored takes the
     new temperature to be the old one. The promises: the two temperatures
     are different, the two pressures are different, and the volume found
     is not the volume the gas had.
   - joined_vessels: the amounts in the two vessels, at some temperature,
     are added; the pressure that the sum has in the two rooms together is
     the answer, and it must be what the pressures of the two gases, each
     spread over both rooms, add up to. The mistakes give the mean of the
     two pressures and their sum. The promises: the two pressures are
     different, the two vessels are of different sizes, and the mean of the
     two pressures is more than one per cent away from the answer. All the
     7744 combinations of numbers are worked through here: 350 are turned
     away for the last reason alone, 8 of them at one per cent exactly, and
     none of those is asked, while combinations within 1.1 per cent are.
   - escaped_share: the amount in the flask before, and the amount that
     fits in it at the new temperature under the same pressure; what is
     missing, as a share of what was there, has left. The mistake
     celsius_used as above, where the temperatures are above zero; the
     mistake remaining_given gives the share that fits. Where half the air
     leaves the two shares are one, and that mistake is not listed: exactly
     there. The promise: the flask is warmed. The answer is a fraction
     between 0 and 1.
   - rising_bubble: the pressure at the depth is built up from the pressure
     of the air, metre by metre; the amount in the bubble there; the room
     that amount fills under the pressure of the air. The mistake
     direct_proportion keeps the volume over the pressure the same, and
     atmosphere_forgotten builds the pressure at the depth up from nothing.
     The air has 100 kilopascals and a metre of water adds 10. A unit is in
     the singular after 1 and nowhere else.

   The eight temperatures are -73, -23, 27, 77, 127, 177, 227 and 327
   degrees Celsius, which are 200 to 600 kelvin; the form with a volume
   that grows is asked with the six lowest.

   Besides the answers: the mistakes that bear on a question are listed, in
   the order of their declarations, each with the value found here,
   described in the words of the header's list, and far enough from the
   right answer for WeBWorK's grading (one part in a thousand) not to take
   it for right: more than 1% away, or, where the right answer is a whole
   number, which the engine has graded more tightly, a different number
   more than 0.2% away below 1000; a mistake that comes to the right answer
   or that is not listed for the question's numbers is left out, and no
   other; each of the eleven mistakes is listed on some question of each
   kind it bears on. That distance is not left to the questions that happen
   to be drawn: every combination of numbers of every form is worked
   through, the number of combinations that are asked and that are turned
   away is fixed for each kind, and each mistake of each is looked at. Each
   kind appears at its price alone and spends its budget; a budget outside
   1..3 gives no question; the budget the grammar sets itself is the middle
   price; and the numbers each form is asked with are exactly those the
   grammar offers, none missing and none more. The ranges and the
   descriptions are the only things taken from the grammar. The weights are
   not looked at.

   The working of this file is itself tried first: the fractions, the
   reading of a sentence, and the gas against textbook exercises whose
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

(* Two numbers that agree to one part in a thousand million, or to that much
   of a unit where they are small. *)
let same a b = Float.abs (a -. b) <= 1e-9 *. Float.max 1.0 (Float.max (Float.abs a) (Float.abs b))

(* ---- Exact fractions -------------------------------------------------------- *)

(* A fraction in lowest terms with a positive denominator. *)
type fraction = { top : int; bottom : int }

let rec gcd a b = if b = 0 then abs a else gcd b (a mod b)

let fraction n d =
  if d = 0 then failwith "a fraction over 0";
  let g = gcd n d * if d < 0 then -1 else 1 in
  { top = n / g; bottom = d / g }

let of_int n = fraction n 1
let nothing = of_int 0
let one = of_int 1
let plus a b = fraction ((a.top * b.bottom) + (b.top * a.bottom)) (a.bottom * b.bottom)
let minus a b = fraction ((a.top * b.bottom) - (b.top * a.bottom)) (a.bottom * b.bottom)
let times a b = fraction (a.top * b.top) (a.bottom * b.bottom)
let over a b = fraction (a.top * b.bottom) (a.bottom * b.top)
let positive a = a.top > 0
let less a b = positive (minus b a)
let size_of a = if a.top < 0 then minus nothing a else a
let is_whole a = a.bottom = 1
let worth a = float_of_int a.top /. float_of_int a.bottom
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom

(* By what part of the second number the first differs from it. *)
let apart a b = over (size_of (minus a b)) (size_of b)

(* The one value that several workings give, which must agree. *)
let agreed what = function
  | [] -> failwith ("no working for " ^ what)
  | first :: rest ->
      if List.for_all (fun value -> value = first) rest then first else failwith (what ^ " depends on what the question does not state")

(* ---- A question that is not to be asked ---------------------------------------- *)

(* Numbers that a form promises not to be asked with. *)
exception Turned_away of string

let turn_away reason = raise (Turned_away reason)

(* ---- A body of gas ------------------------------------------------------------- *)

(* A body of gas: its pressure, the room it fills, and how warm it is,
   counted from absolute zero. *)
type gas = { pressure : fraction; room : fraction; warmth : fraction }

(* The amount of gas in a body, the gas constant being taken as 1. Nothing
   is as cold as absolute zero, and no pressure or room is below nothing. *)
let amount gas =
  if not (positive gas.warmth) then failwith "a temperature that is not above absolute zero";
  if less gas.pressure nothing || less gas.room nothing then failwith "a pressure or a room below nothing";
  over (times gas.pressure gas.room) gas.warmth

(* The number at which a quantity that changes evenly with the number takes
   a value. The quantity is tried at 0 and at 1; the number found must give
   the value, and a step and half a step further the quantity must have
   moved on by as much as it does from 0 to 1, and by half as much. *)
let where_it_is quantity value =
  let at_nothing = quantity nothing in
  let step = minus (quantity one) at_nothing in
  if step = nothing then failwith "the quantity does not change with the number";
  let found = over (minus value at_nothing) step in
  if quantity found <> value then failwith "the number found does not give the value";
  let half = fraction 1 2 in
  if minus (quantity (plus found one)) value <> step || minus (quantity (plus found half)) value <> times step half then
    failwith "the quantity does not change evenly with the number";
  found

(* The room in which an amount of gas has a pressure, and the pressure that
   it has in a room, at a temperature. *)
let room_holding ~amount:held ~pressure ~warmth = where_it_is (fun room -> amount { pressure; room; warmth }) held
let pressure_holding ~amount:held ~room ~warmth = where_it_is (fun pressure -> amount { pressure; room; warmth }) held

(* The room that a body of gas fills when it is brought to another pressure
   and temperature, and the pressure that it has when it is brought into
   another room at another temperature: its amount is the same. *)
let room_after gas ~pressure ~warmth = room_holding ~amount:(amount gas) ~pressure ~warmth
let pressure_after gas ~room ~warmth = pressure_holding ~amount:(amount gas) ~room ~warmth

(* How a temperature in degrees Celsius is counted. Absolute zero is 273
   degrees below zero; the mistake is to take the degrees as they stand. *)
type scale = int -> fraction

let kelvin : scale = fun celsius -> of_int (celsius + 273)
let as_it_stands : scale = fun celsius -> of_int celsius
let all_above_zero = List.for_all (fun celsius -> celsius > 0)

(* What a question does not state, in two ways each: a temperature, a
   pressure, a room, and a flask by its pressure and its room. *)
let some_warmths = [ of_int 300; fraction 911 2 ]
let some_pressures = [ of_int 100; fraction 730 3 ]
let some_rooms = [ one; fraction 22 7 ]
let some_flasks = [ (of_int 100, one); (fraction 730 3, fraction 22 7) ]

(* What a size becomes when it is taken to grow as another quantity does
   (the size over the quantity is kept), and when it is taken to shrink as
   the other grows (the size times the quantity is kept). *)
let growing_with ~size ~from ~towards = where_it_is (fun changed -> over changed towards) (over size from)
let shrinking_with ~size ~from ~towards = where_it_is (fun changed -> times changed towards) (times size from)

(* The whole degrees of the Celsius scale that are looked through. *)
let coldest = -272
let hottest = 3000

(* The whole degrees at which the gas of a flask at a temperature fills so
   many times the room under the same pressure. The amount that fills the
   larger room falls with every degree, so it is the amount of the gas at
   one temperature at most. Each search is made once. *)
let temperatures_filling =
  let known = Hashtbl.create 32 in
  fun ~as_they_stand ~from ~times_as_large ->
    let scale = if as_they_stand then as_it_stands else kelvin in
    let search (pressure, room) =
      let held = amount { pressure; room; warmth = scale from } in
      let wider = times room (of_int times_as_large) in
      let rec go celsius before found =
        if celsius > hottest then List.rev found
        else if not (positive (scale celsius)) then go (celsius + 1) before found
        else begin
          let fills = amount { pressure; room = wider; warmth = scale celsius } in
          (match before with Some earlier when not (less fills earlier) -> failwith "the amount that fills a room does not fall as it is warmed" | _ -> ());
          go (celsius + 1) (Some fills) (if fills = held then celsius :: found else found)
        end
      in
      go coldest None []
    in
    let key = (as_they_stand, from, times_as_large) in
    match Hashtbl.find_opt known key with
    | Some found -> found
    | None ->
        let found = agreed "the temperature" (List.map search some_flasks) in
        Hashtbl.replace known key found;
        found

(* The pressure so many metres down in water: the pressure on the water,
   and so much more for every metre. *)
let pressure_down ~on_the_water ~per_metre ~metres =
  if metres < 0 then failwith "a depth below nothing";
  let rec go pressure left = if left = 0 then pressure else go (plus pressure per_metre) (left - 1) in
  go on_the_water metres

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

(* A sentence is written here with # where a whole number stands that is not
   below zero, and with @ where a temperature stands, which may be. The
   numbers of a prompt that is the sentence from end to end. *)
let numbers sentence prompt =
  let buffer = Buffer.create 256 and fields = ref 0 in
  let literal = Buffer.create 64 in
  let flush () =
    Buffer.add_string buffer (Str.quote (Buffer.contents literal));
    Buffer.clear literal
  in
  String.iter
    (fun c ->
      match c with
      | '#' ->
          flush ();
          incr fields;
          Buffer.add_string buffer "\\([0-9]+\\)"
      | '@' ->
          flush ();
          incr fields;
          Buffer.add_string buffer "\\(-?[0-9]+\\)"
      | c -> Buffer.add_char literal c)
    sentence;
  flush ();
  if Str.string_match (Str.regexp (Buffer.contents buffer)) prompt 0 && Str.match_end () = String.length prompt then
    List.init !fields (fun n -> integer (Str.matched_group (n + 1) prompt))
  else failwith "the wording is not the expected one"

(* The one of several wordings that a prompt has, by its name, and its
   numbers. *)
let one_wording wordings prompt =
  match
    List.filter_map (fun (name, sentence) -> match numbers sentence prompt with found -> Some (name, found) | exception Failure _ -> None) wordings
  with
  | [ found ] -> found
  | _ -> failwith "the wording is not one of those expected"

(* A unit after its number: in the singular after 1. *)
let unit_after ~plural name = if plural then name ^ "s" else name

(* What was generated besides the kinds: each choice the grammar offers. *)
let noted : (string, string list) Hashtbl.t = Hashtbl.create 64

let note topic choice =
  let so_far = Option.value ~default:[] (Hashtbl.find_opt noted topic) in
  if not (List.mem choice so_far) then Hashtbl.replace noted topic (choice :: so_far)

let note_number topic n = note topic (string_of_int n)
let pair_name a b = Printf.sprintf "%d and %d" a b

(* Whether WeBWorK, which grades to one part in a thousand, tells a mistaken
   answer from the right one: it is more than 1% away. A right answer that
   is a whole number is graded more tightly by the engine (no other whole
   number passes), so there a different number is enough, more than 0.2%
   away below 1000. *)
let told_apart ~whole right slip =
  if whole then (not (same slip right)) && (Float.abs right >= 1000.0 || Float.abs (slip -. right) > 0.002 *. Float.abs right)
  else Float.abs (slip -. right) > 0.01 *. Float.abs right

let ints first last = List.init (last - first + 1) (fun n -> first + n)

(* ---- What the forms are asked with ---------------------------------------------- *)

(* The eight temperatures in degrees Celsius; pressures in fifties of
   kilopascals; litres. *)
let temperatures_offered = [ -73; -23; 27; 77; 127; 177; 227; 327 ]
let fifties first last = List.map (fun n -> 50 * n) (ints first last)
let pressures_offered = fifties 2 12
let litres_offered = ints 2 12

(* ---- Price 1 ---------------------------------------------------------------- *)

let boyle_sentences =
  [ ( "boyle_volume",
      "A gas at a pressure of [`#`] kilopascals fills [`#`] litres. Its pressure is changed to [`#`] kilopascals. The temperature does not change. Find its new volume, in litres."
    );
    ( "boyle_pressure",
      "A gas at a pressure of [`#`] kilopascals fills [`#`] litres. Its volume is changed to [`#`] litres. The temperature does not change. Find its new pressure, in kilopascals."
    ) ]

(* The right answer and what each mistake makes of it (nothing, where the
   mistake is not one for these numbers). *)
let work_boyle k ~first ~room ~other =
  let before warmth = { pressure = of_int first; room = of_int room; warmth } in
  let changed = of_int other in
  if k = "boyle_volume" then begin
    if other = first then turn_away "the pressure is not changed";
    ( agreed "the volume" (List.map (fun warmth -> room_after (before warmth) ~pressure:changed ~warmth) some_warmths),
      (* the volume taken to grow as the pressure does *)
      [ ("direct_proportion", Some (growing_with ~size:(of_int room) ~from:(of_int first) ~towards:changed)) ] )
  end
  else begin
    if other = room then turn_away "the volume is not changed";
    ( agreed "the pressure" (List.map (fun warmth -> pressure_after (before warmth) ~room:changed ~warmth) some_warmths),
      (* the pressure taken to grow as the volume does *)
      [ ("direct_proportion", Some (growing_with ~size:(of_int first) ~from:(of_int room) ~towards:changed)) ] )
  end

let examine_boyle k prompt =
  match one_wording boyle_sentences prompt with
  | asked, [ first; room; other ] ->
      if asked <> k then failwith "the wording is that of the other kind";
      note_number (k ^ ": pressure") first;
      note_number (k ^ ": volume") room;
      note_number (k ^ if k = "boyle_volume" then ": new pressure" else ": new volume") other;
      work_boyle k ~first ~room ~other
  | _ -> failwith "three fields were expected"

let warmed_sentences =
  [ ( "volume_at_temperature",
      "A gas at [`@`] degrees Celsius fills [`#`] litres. Its temperature is changed to [`@`] degrees Celsius, and its pressure is kept the same. Find its new volume, in litres."
    );
    ( "pressure_at_temperature",
      "A gas at [`@`] degrees Celsius has a pressure of [`#`] kilopascals. Its temperature is changed to [`@`] degrees Celsius, and its volume is kept the same. Find its new pressure, in kilopascals."
    ) ]

let work_warmed k ~before ~size ~after =
  if before = after then turn_away "the temperature is not changed";
  let size = of_int size in
  let with_scale (scale : scale) =
    if k = "volume_at_temperature" then
      agreed "the volume"
        (List.map (fun pressure -> room_after { pressure; room = size; warmth = scale before } ~pressure ~warmth:(scale after)) some_pressures)
    else
      agreed "the pressure"
        (List.map (fun room -> pressure_after { pressure = size; room; warmth = scale before } ~room ~warmth:(scale after)) some_rooms)
  in
  ( with_scale kelvin,
    [ ("celsius_used", if all_above_zero [ before; after ] then Some (with_scale as_it_stands) else None);
      (* the gas taken to shrink, or its pressure to fall, as the kelvin
         temperature grows *)
      ("inverse_proportion", Some (shrinking_with ~size ~from:(kelvin before) ~towards:(kelvin after))) ] )

(* Whether the temperatures of a question are all above zero is looked for
   both ways. *)
let note_celsius k temperatures = note (k ^ ": the temperatures are") (if all_above_zero temperatures then "all above zero" else "not all above zero")

let examine_warmed k prompt =
  match one_wording warmed_sentences prompt with
  | asked, [ before; size; after ] ->
      if asked <> k then failwith "the wording is that of the other kind";
      note (k ^ ": temperatures") (pair_name before after);
      note_number (k ^ if k = "volume_at_temperature" then ": volume" else ": pressure") size;
      note_celsius k [ before; after ];
      work_warmed k ~before ~size ~after
  | _ -> failwith "three fields were expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

(* The four wordings of the mixture, by whether each amount is in the
   plural. *)
let mixture_sentences =
  List.concat_map
    (fun first ->
      List.map
        (fun second ->
          ( (first, second),
            Printf.sprintf
              "A vessel holds [`#`] %s of oxygen and [`#`] %s of nitrogen at a pressure of [`#`] kilopascals. Find the pressure that the oxygen alone would have in the vessel, in kilopascals."
              (unit_after ~plural:first "mole") (unit_after ~plural:second "mole") ))
        [ false; true ])
    [ false; true ]

let work_mixture ~own ~rest ~whole =
  if own = rest then turn_away "the two gases are of one amount";
  let whole = of_int whole in
  (* the room of the vessel from the two gases together, and the pressure
     of so many moles alone in it *)
  let alone moles =
    agreed "the pressure of one gas alone"
      (List.map
         (fun warmth ->
           let room = room_holding ~amount:(of_int (own + rest)) ~pressure:whole ~warmth in
           pressure_holding ~amount:(of_int moles) ~room ~warmth)
         some_warmths)
  in
  let right = alone own in
  if plus right (alone rest) <> whole then failwith "the pressures of the two gases alone do not make up the pressure of the mixture";
  (* one amount over the other, of the pressure *)
  let by_ratio = times whole (fraction own rest) in
  if less by_ratio whole <> (own < rest) then failwith "the ratio of the two gives less than the whole pressure elsewhere than where the oxygen is the lesser gas";
  (right, [ ("ratio_of_two", if own < rest then Some by_ratio else None); ("equal_shares", Some (over whole (of_int 2))) ])

let examine_mixture prompt =
  match one_wording mixture_sentences prompt with
  | plurals, [ own; rest; whole ] ->
      if plurals <> (own <> 1, rest <> 1) then failwith "a unit is not in the singular after 1 and there alone";
      note "partial_pressure: moles of oxygen and of nitrogen" (pair_name own rest);
      note_number "partial_pressure: pressure" whole;
      note "partial_pressure: one amount over the other gives"
        (if own > rest then "more than the whole pressure" else if rest = 2 * own then "half the pressure, as equal shares do" else "another part of the pressure");
      work_mixture ~own ~rest ~whole
  | _ -> failwith "three fields were expected"

let grown_sentence =
  "A gas at [`@`] degrees Celsius is warmed at a steady pressure until its volume is [`#`] times as large. Find its temperature then, in degrees Celsius."

let the_one_temperature ~as_they_stand ~from ~times_as_large =
  match temperatures_filling ~as_they_stand ~from ~times_as_large with
  | [ celsius ] -> celsius
  | found -> failwith (Printf.sprintf "the gas fills the room at %d temperatures of a whole number of degrees, not at one" (List.length found))

let work_grown ~cold ~times_as_large =
  if times_as_large < 2 then turn_away "the volume does not grow";
  let right = the_one_temperature ~as_they_stand:false ~from:cold ~times_as_large in
  if right <= cold then failwith "the gas is not warmed";
  ( of_int right,
    [ ("celsius_used", if all_above_zero [ cold ] then Some (of_int (the_one_temperature ~as_they_stand:true ~from:cold ~times_as_large)) else None);
      ("kelvin_given", Some (kelvin right)) ] )

let examine_grown prompt =
  match numbers grown_sentence prompt with
  | [ cold; times_as_large ] ->
      note "temperature_for_volume: temperature and times" (pair_name cold times_as_large);
      note_celsius "temperature_for_volume" [ cold ];
      work_grown ~cold ~times_as_large
  | _ -> failwith "two fields were expected"

let combined_sentence =
  "A gas at [`@`] degrees Celsius and a pressure of [`#`] kilopascals fills [`#`] litres. It is brought to [`@`] degrees Celsius and a pressure of [`#`] kilopascals. Find its new volume, in litres."

let work_combined ~before ~first ~room ~after ~second =
  if before = after then turn_away "the temperature is not changed";
  if first = second then turn_away "the pressure is not changed";
  let brought (scale : scale) ~towards =
    room_after { pressure = of_int first; room = of_int room; warmth = scale before } ~pressure:(of_int second) ~warmth:(scale towards)
  in
  let right = brought kelvin ~towards:after in
  if right = of_int room then turn_away "the volume is as it was";
  ( right,
    [ ("celsius_used", if all_above_zero [ before; after ] then Some (brought as_it_stands ~towards:after) else None);
      (* the gas taken to stay as warm as it was *)
      ("temperature_ignored", Some (brought kelvin ~towards:before)) ] )

let examine_combined prompt =
  match numbers combined_sentence prompt with
  | [ before; first; room; after; second ] ->
      note "combined_law: temperatures" (pair_name before after);
      note "combined_law: pressures" (pair_name first second);
      note_number "combined_law: volume" room;
      note_celsius "combined_law" [ before; after ];
      work_combined ~before ~first ~room ~after ~second
  | _ -> failwith "five fields were expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

let joined_sentence =
  "A vessel of [`#`] litres holds a gas at [`#`] kilopascals, and a vessel of [`#`] litres holds the same gas at [`#`] kilopascals, at the same temperature. A tap between them is opened. The temperature does not change. Find the pressure in the two vessels then, in kilopascals."

let mean_too_near = "the mean of the two pressures is within one per cent of the answer"

(* The mean of two pressures, and the pressure in two vessels that are
   joined. *)
let mean_of first second = over (of_int (first + second)) (of_int 2)

let joined_pressure ~room ~first ~space ~second =
  let both = of_int (room + space) in
  agreed "the pressure"
    (List.map
       (fun warmth ->
         let held pressure room = amount { pressure = of_int pressure; room = of_int room; warmth } in
         let one_gas = held first room and other_gas = held second space in
         let together = pressure_holding ~amount:(plus one_gas other_gas) ~room:both ~warmth in
         (* each gas spread over both rooms *)
         if plus (pressure_holding ~amount:one_gas ~room:both ~warmth) (pressure_holding ~amount:other_gas ~room:both ~warmth) <> together then
           failwith "the pressures of the two gases, each spread over both vessels, do not add up";
         together)
       some_warmths)

let work_joined ~room ~first ~space ~second =
  if first = second then turn_away "the two pressures are equal";
  if room = space then turn_away "the two vessels are of one size";
  let right = joined_pressure ~room ~first ~space ~second in
  let mean = mean_of first second in
  if not (less (fraction 1 100) (apart mean right)) then turn_away mean_too_near;
  (right, [ ("pressures_averaged", Some mean); ("pressures_added", Some (of_int (first + second))) ])

let examine_joined prompt =
  match numbers joined_sentence prompt with
  | [ room; first; space; second ] ->
      note "joined_vessels: volumes" (pair_name room space);
      note "joined_vessels: pressures" (pair_name first second);
      let found = work_joined ~room ~first ~space ~second in
      note "joined_vessels: the mean of the two pressures is away from the answer by"
        (if less (fraction 11 1000) (apart (mean_of first second) (fst found)) then "more than 1.1%" else "1.1% at most");
      found
  | _ -> failwith "four fields were expected"

let escaped_sentence =
  "An open flask of air at [`@`] degrees Celsius is warmed to [`@`] degrees Celsius. The pressure in it stays that of the air outside. What fraction of the air that was in the flask has left it?"

let work_escaped ~before ~after =
  if after <= before then turn_away "the flask is not warmed";
  (* the share of the air that leaves, and the share that stays *)
  let shares (scale : scale) =
    agreed "the share"
      (List.map
         (fun (pressure, room) ->
           let was = amount { pressure; room; warmth = scale before } and fits = amount { pressure; room; warmth = scale after } in
           (over (minus was fits) was, over fits was))
         some_flasks)
  in
  let left, stays = shares kelvin in
  if plus left stays <> one || not (positive left && positive stays) then failwith "the air that leaves and the air that stays are not the two parts of the air";
  (left, [ ("celsius_used", if all_above_zero [ before; after ] then Some (fst (shares as_it_stands)) else None); ("remaining_given", Some stays) ])

let examine_escaped prompt =
  match numbers escaped_sentence prompt with
  | [ before; after ] ->
      note "escaped_share: temperatures" (pair_name before after);
      note_celsius "escaped_share" [ before; after ];
      let ((left, _) as found) = work_escaped ~before ~after in
      note "escaped_share: the air that leaves is" (if left = fraction 1 2 then "half, as much as stays" else "another share");
      found
  | _ -> failwith "two fields were expected"

(* The two wordings of the bubble, by whether its size is in the plural. *)
let bubble_sentences =
  List.map
    (fun plural ->
      ( plural,
        Printf.sprintf
          "The pressure of the air on a lake is [`#`] kilopascals, and the pressure in the water grows by [`#`] kilopascals for every metre of depth. A bubble of [`#`] cubic %s forms [`#`] metres down and rises to the surface. The temperature does not change. Find its volume at the surface, in cubic centimetres."
          (unit_after ~plural "centimetre") ))
    [ false; true ]

let work_bubble ~air ~per_metre ~size ~depth =
  let air = of_int air and per_metre = of_int per_metre and size = of_int size in
  (* the bubble at the surface, with the pressure at its depth built up
     from the pressure that is taken to lie on the water *)
  let risen ~on_the_water =
    let deep = pressure_down ~on_the_water ~per_metre ~metres:depth in
    (deep, agreed "the volume" (List.map (fun warmth -> room_after { pressure = deep; room = size; warmth } ~pressure:air ~warmth) some_warmths))
  in
  let deep, right = risen ~on_the_water:air in
  ( right,
    [ (* the volume taken to grow as the pressure does, from the depth to the surface *)
      ("direct_proportion", Some (growing_with ~size ~from:deep ~towards:air)); ("atmosphere_forgotten", Some (snd (risen ~on_the_water:nothing))) ] )

let examine_bubble prompt =
  match one_wording bubble_sentences prompt with
  | plural, [ air; per_metre; size; depth ] ->
      if plural <> (size <> 1) then failwith "a unit is not in the singular after 1 and there alone";
      note_number "rising_bubble: pressure of the air" air;
      note_number "rising_bubble: pressure for every metre" per_metre;
      note "rising_bubble: size and depth" (pair_name size depth);
      work_bubble ~air ~per_metre ~size ~depth
  | _ -> failwith "four fields were expected"

(* The right answer of a question and what each mistake that bears on it
   makes of it (nothing, where it is not a mistake for the question's
   numbers), found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match
    match kind q with
    | ("boyle_volume" | "boyle_pressure") as k -> examine_boyle k prompt
    | ("volume_at_temperature" | "pressure_at_temperature") as k -> examine_warmed k prompt
    | "partial_pressure" -> examine_mixture prompt
    | "temperature_for_volume" -> examine_grown prompt
    | "combined_law" -> examine_combined prompt
    | "joined_vessels" -> examine_joined prompt
    | "escaped_share" -> examine_escaped prompt
    | "rising_bubble" -> examine_bubble prompt
    | k -> failwith ("unknown kind " ^ k)
  with
  | found -> found
  | exception Turned_away reason -> failwith ("this is asked although " ^ reason)

(* ---- Every combination of numbers ------------------------------------------- *)

(* Every combination of numbers of each kind, as a working that gives the
   right answer and the mistakes, or turns the combination away. *)
let combinations () =
  let each list rest = List.concat_map rest list in
  let boyle k others =
    ( k,
      each pressures_offered (fun first ->
          each litres_offered (fun room -> each others (fun other -> [ (fun () -> work_boyle k ~first ~room ~other) ]))) )
  in
  let warmed k sizes =
    ( k,
      each temperatures_offered (fun before ->
          each temperatures_offered (fun after -> each sizes (fun size -> [ (fun () -> work_warmed k ~before ~size ~after) ]))) )
  in
  [ boyle "boyle_volume" pressures_offered;
    boyle "boyle_pressure" litres_offered;
    warmed "volume_at_temperature" litres_offered;
    warmed "pressure_at_temperature" pressures_offered;
    ( "partial_pressure",
      each (ints 1 9) (fun own -> each (ints 1 9) (fun rest -> each pressures_offered (fun whole -> [ (fun () -> work_mixture ~own ~rest ~whole) ]))) );
    ( "temperature_for_volume",
      each [ -73; -23; 27; 77; 127; 177 ] (fun cold -> each [ 2; 3 ] (fun times_as_large -> [ (fun () -> work_grown ~cold ~times_as_large) ])) );
    ( "combined_law",
      each temperatures_offered (fun before ->
          each temperatures_offered (fun after ->
              each (fifties 2 8) (fun first ->
                  each (fifties 2 8) (fun second -> each litres_offered (fun room -> [ (fun () -> work_combined ~before ~first ~room ~after ~second) ]))))) );
    ( "joined_vessels",
      each pressures_offered (fun first ->
          each (ints 2 9) (fun room ->
              each pressures_offered (fun second -> each (ints 2 9) (fun space -> [ (fun () -> work_joined ~room ~first ~space ~second) ])))) );
    ( "escaped_share",
      each temperatures_offered (fun before -> each temperatures_offered (fun after -> [ (fun () -> work_escaped ~before ~after) ])) );
    ( "rising_bubble",
      each (ints 1 12) (fun size -> each (List.map (fun n -> 5 * n) (ints 1 12)) (fun depth -> [ (fun () -> work_bubble ~air:100 ~per_metre:10 ~size ~depth) ])) )
  ]

(* How many combinations of each kind are asked and how many are turned
   away. *)
let combinations_counted =
  [ ("boyle_volume", (1210, 121)); ("boyle_pressure", (1210, 121)); ("volume_at_temperature", (616, 88)); ("pressure_at_temperature", (616, 88));
    ("partial_pressure", (792, 99)); ("temperature_for_volume", (12, 0)); ("combined_law", (25190, 9306)); ("joined_vessels", (5810, 1934));
    ("escaped_share", (28, 36)); ("rising_bubble", (144, 0)) ]

(* Each mistake of each combination that is asked is far enough from the
   right answer, unless it is the right answer. *)
let sweep () =
  List.iter
    (fun (k, workings) ->
      let asked = ref 0 and turned = ref 0 in
      List.iter
        (fun working ->
          match working () with
          | exception Turned_away _ -> incr turned
          | exception Failure m -> fail (Printf.sprintf "%s: a combination of its numbers fails: %s" k m)
          | right, slips ->
              incr asked;
              if not (positive right) then fail (Printf.sprintf "%s: a combination of its numbers has the answer %s" k (show right));
              List.iter
                (fun (name, slip) ->
                  match slip with
                  | Some slip when slip <> right ->
                      if not (positive slip && told_apart ~whole:(is_whole right) (worth right) (worth slip)) then
                        fail (Printf.sprintf "%s: with some combination of its numbers %s gives %s, too near the answer %s" k name (show slip) (show right))
                  | _ -> ())
                slips)
        workings;
      if List.assoc_opt k combinations_counted <> Some (!asked, !turned) then
        fail (Printf.sprintf "%s: %d combinations of its numbers are asked and %d are turned away" k !asked !turned))
    (combinations ())

(* ---- The engine's answer ------------------------------------------------------ *)

(* The fraction that a value is: every answer of this grammar is a number. *)
let reading = function
  | Rhema_engine.Num n -> fraction n.Rhema_number.numerator n.Rhema_number.denominator
  | other -> failwith ("an answer of an unexpected type: " ^ Rhema_engine.describe_value other)

(* ---- The working of this file, tried on examples --------------------------- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  let turned work = match work () with _ -> false | exception Turned_away _ -> true in
  List.iter (fun text -> expect ("this number should be refused: " ^ text) (refused (fun () -> integer text))) [ "01"; ""; "+3"; "-0"; "3 "; "3.0"; "x" ];
  expect "a number is read" (integer "36" = 36 && integer "0" = 0 && integer "-73" = -73);
  expect "sameness" (same 0.0 1e-12 && same 2.4 (12.0 /. 5.0) && (not (same 100.0 100.001)) && not (same 0.0 0.001));
  (* fractions *)
  expect "fractions are in lowest terms" (fraction 6 (-4) = { top = -3; bottom = 2 } && fraction 0 5 = { top = 0; bottom = 1 });
  expect "a fraction over 0 is refused" (refused (fun () -> fraction 1 0));
  expect "the arithmetic of fractions"
    (plus (fraction 1 2) (fraction 1 3) = fraction 5 6
    && minus (fraction 1 2) (fraction 1 3) = fraction 1 6
    && times (fraction 2 3) (fraction 3 4) = fraction 1 2
    && over (fraction 2 3) (fraction 4 9) = fraction 3 2
    && size_of (fraction (-2) 3) = fraction 2 3
    && size_of (fraction 2 3) = fraction 2 3
    && positive (fraction 1 9)
    && (not (positive nothing))
    && (not (positive (fraction (-1) 9)))
    && less (fraction 1 3) (fraction 1 2)
    && (not (less (fraction 1 2) (fraction 1 2)))
    && is_whole (fraction 8 4)
    && (not (is_whole (fraction 8 3)))
    && worth (fraction 7 4) = 1.75
    && show (fraction 6 4) = "3/2"
    && show (fraction 6 3) = "2");
  expect "how far apart two numbers are" (apart (of_int 101) (of_int 100) = fraction 1 100 && apart (of_int 99) (of_int 100) = fraction 1 100);
  expect "workings that agree" (agreed "it" [ 3; 3; 3 ] = 3 && refused (fun () -> agreed "it" [ 3; 4 ]) && refused (fun () -> agreed "it" ([] : int list)));
  (* the amount of gas *)
  let body pressure room warmth = { pressure = of_int pressure; room = of_int room; warmth = of_int warmth } in
  expect "the amount of a gas" (amount (body 100 6 300) = of_int 2 && amount (body 100 6 400) = fraction 3 2 && amount (body 0 6 300) = nothing);
  expect "a gas at absolute zero, or below it, is refused" (refused (fun () -> amount (body 100 6 0)) && refused (fun () -> amount (body 100 6 (-73))));
  expect "a pressure or a room below nothing is refused" (refused (fun () -> amount (body (-1) 6 300)) && refused (fun () -> amount (body 1 (-6) 300)));
  (* solving *)
  expect "where a quantity takes a value"
    (where_it_is (fun x -> plus (times (of_int 3) x) (of_int 2)) (of_int 11) = of_int 3 && where_it_is (fun x -> over x (of_int 4)) (fraction 1 3) = fraction 4 3);
  expect "a quantity that does not change is refused" (refused (fun () -> where_it_is (fun _ -> of_int 3) (of_int 3)));
  expect "a quantity that does not change evenly is refused" (refused (fun () -> where_it_is (fun x -> times x x) (of_int 1)));
  expect "the room that holds an amount" (room_holding ~amount:(of_int 2) ~pressure:(of_int 100) ~warmth:(of_int 300) = of_int 6);
  expect "the pressure of an amount in a room" (pressure_holding ~amount:(of_int 2) ~room:(of_int 6) ~warmth:(of_int 300) = of_int 100);
  (* textbook exercises: 6 litres at 100 kilopascals are pressed to 300
     kilopascals; 6 litres at 27 degrees are warmed to 327 degrees; a tyre
     at 27 degrees and 200 kilopascals is warmed to 57 degrees *)
  expect "a gas pressed to three times the pressure" (room_after (body 100 6 300) ~pressure:(of_int 300) ~warmth:(of_int 300) = of_int 2);
  expect "a gas warmed to twice the kelvin temperature" (room_after (body 100 6 (27 + 273)) ~pressure:(of_int 100) ~warmth:(of_int (327 + 273)) = of_int 12);
  expect "a tyre that is warmed" (pressure_after (body 200 30 (27 + 273)) ~room:(of_int 30) ~warmth:(of_int (57 + 273)) = of_int 220);
  expect "a gas pressed and warmed" (room_after (body 100 6 300) ~pressure:(of_int 200) ~warmth:(of_int 400) = of_int 4);
  (* the scales *)
  expect "the eight temperatures are 200 to 600 kelvin"
    (List.map kelvin temperatures_offered = List.map of_int [ 200; 250; 300; 350; 400; 450; 500; 600 ]
    && List.map as_it_stands temperatures_offered = List.map of_int temperatures_offered);
  expect "temperatures above zero" (all_above_zero [ 27; 327 ] && (not (all_above_zero [ 27; -23 ])) && (not (all_above_zero [ 0 ])) && not (all_above_zero [ -73; -23 ]));
  (* proportions *)
  expect "a size that grows with another"
    (growing_with ~size:(of_int 6) ~from:(of_int 100) ~towards:(of_int 300) = of_int 18 && shrinking_with ~size:(of_int 6) ~from:(of_int 100) ~towards:(of_int 300) = of_int 2);
  (* the forms, on exercises whose answers are known *)
  expect "Boyle's law for a volume"
    (work_boyle "boyle_volume" ~first:300 ~room:2 ~other:150 = (of_int 4, [ ("direct_proportion", Some one) ])
    && work_boyle "boyle_volume" ~first:250 ~room:8 ~other:400 = (of_int 5, [ ("direct_proportion", Some (fraction 64 5)) ]));
  expect "Boyle's law for a pressure" (work_boyle "boyle_pressure" ~first:100 ~room:6 ~other:4 = (of_int 150, [ ("direct_proportion", Some (fraction 200 3)) ]));
  expect "a pressure or a volume that is not changed"
    (turned (fun () -> work_boyle "boyle_volume" ~first:300 ~room:2 ~other:300) && turned (fun () -> work_boyle "boyle_pressure" ~first:300 ~room:2 ~other:2));
  expect "a volume at another temperature"
    (work_warmed "volume_at_temperature" ~before:27 ~size:6 ~after:327 = (of_int 12, [ ("celsius_used", Some (fraction 218 3)); ("inverse_proportion", Some (of_int 3)) ])
    && work_warmed "volume_at_temperature" ~before:(-23) ~size:5 ~after:27 = (of_int 6, [ ("celsius_used", None); ("inverse_proportion", Some (fraction 25 6)) ])
    && work_warmed "volume_at_temperature" ~before:27 ~size:6 ~after:(-23) = (of_int 5, [ ("celsius_used", None); ("inverse_proportion", Some (fraction 36 5)) ]));
  expect "a pressure at another temperature"
    (work_warmed "pressure_at_temperature" ~before:127 ~size:200 ~after:327
    = (of_int 300, [ ("celsius_used", Some (fraction 65400 127)); ("inverse_proportion", Some (fraction 400 3)) ]));
  expect "a temperature that is not changed" (turned (fun () -> work_warmed "volume_at_temperature" ~before:27 ~size:6 ~after:27));
  expect "the Celsius degrees of a gas below zero are refused as they stand"
    (refused (fun () -> room_after { pressure = one; room = one; warmth = as_it_stands (-23) } ~pressure:one ~warmth:(as_it_stands 27)));
  expect "1 mole of oxygen and 3 of nitrogen at 400 kilopascals"
    (work_mixture ~own:1 ~rest:3 ~whole:400 = (of_int 100, [ ("ratio_of_two", Some (fraction 400 3)); ("equal_shares", Some (of_int 200)) ]));
  expect "3 moles of oxygen and 1 of nitrogen at 400 kilopascals"
    (work_mixture ~own:3 ~rest:1 ~whole:400 = (of_int 300, [ ("ratio_of_two", None); ("equal_shares", Some (of_int 200)) ]));
  expect "two gases of one amount" (turned (fun () -> work_mixture ~own:3 ~rest:3 ~whole:400));
  expect "a gas at 27 degrees fills twice the room at 327 degrees"
    (temperatures_filling ~as_they_stand:false ~from:27 ~times_as_large:2 = [ 327 ]
    && temperatures_filling ~as_they_stand:true ~from:27 ~times_as_large:2 = [ 54 ]
    && work_grown ~cold:27 ~times_as_large:2 = (of_int 327, [ ("celsius_used", Some (of_int 54)); ("kelvin_given", Some (of_int 600)) ]));
  expect "a gas at -73 degrees fills three times the room at 327 degrees"
    (work_grown ~cold:(-73) ~times_as_large:3 = (of_int 327, [ ("celsius_used", None); ("kelvin_given", Some (of_int 600)) ]));
  expect "a gas fills its own room at its own temperature alone" (temperatures_filling ~as_they_stand:false ~from:(-23) ~times_as_large:1 = [ -23 ]);
  expect "a temperature beyond the degrees looked through is not found" (temperatures_filling ~as_they_stand:false ~from:327 ~times_as_large:6 = []);
  expect "a volume that does not grow" (turned (fun () -> work_grown ~cold:27 ~times_as_large:1));
  expect "a gas pressed and warmed, from the question's numbers"
    (work_combined ~before:27 ~first:100 ~room:6 ~after:127 ~second:200
    = (of_int 4, [ ("celsius_used", Some (fraction 127 9)); ("temperature_ignored", Some (of_int 3)) ]));
  expect "a gas pressed and cooled below zero"
    (work_combined ~before:227 ~first:100 ~room:5 ~after:(-73) ~second:200 = (one, [ ("celsius_used", None); ("temperature_ignored", Some (fraction 5 2)) ]));
  expect "a gas pressed and warmed back into its volume" (turned (fun () -> work_combined ~before:27 ~first:100 ~room:6 ~after:327 ~second:200));
  expect "a gas that is only pressed, or only warmed"
    (turned (fun () -> work_combined ~before:27 ~first:100 ~room:6 ~after:27 ~second:200)
    && turned (fun () -> work_combined ~before:27 ~first:100 ~room:6 ~after:127 ~second:100));
  expect "2 litres at 150 kilopascals joined to 3 litres at 300"
    (work_joined ~room:2 ~first:150 ~space:3 ~second:300 = (of_int 240, [ ("pressures_averaged", Some (of_int 225)); ("pressures_added", Some (of_int 450)) ]));
  expect "an empty vessel joined to a full one" (joined_pressure ~room:1 ~first:0 ~space:1 ~second:300 = of_int 150);
  expect "two vessels that are alike are turned away"
    (turned (fun () -> work_joined ~room:2 ~first:150 ~space:2 ~second:300) && turned (fun () -> work_joined ~room:2 ~first:150 ~space:3 ~second:150));
  (* 200 kilopascals in 5 litres and 250 in 6: the pressure is 2500/11 and
     the mean 225, one per cent less exactly; 8 and 9 litres are nearer *)
  expect "a mean at one per cent exactly is turned away"
    (joined_pressure ~room:5 ~first:200 ~space:6 ~second:250 = fraction 2500 11
    && apart (mean_of 200 250) (fraction 2500 11) = fraction 1 100
    && (match work_joined ~room:5 ~first:200 ~space:6 ~second:250 with _ -> false | exception Turned_away reason -> reason = mean_too_near)
    && turned (fun () -> work_joined ~room:8 ~first:300 ~space:9 ~second:350));
  (* the combinations of the joined vessels that are turned away for the
     mean alone *)
  (let near = ref 0 and exactly = ref 0 in
   List.iter
     (fun first ->
       List.iter
         (fun room ->
           List.iter
             (fun second ->
               List.iter
                 (fun space ->
                   match work_joined ~room ~first ~space ~second with
                   | _ -> ()
                   | exception Turned_away reason when reason = mean_too_near ->
                       incr near;
                       if apart (mean_of first second) (joined_pressure ~room ~first ~space ~second) = fraction 1 100 then incr exactly
                   | exception Turned_away _ -> ())
                 (ints 2 9))
             pressures_offered)
         (ints 2 9))
     pressures_offered;
   expect (Printf.sprintf "350 pairs of vessels are turned away for the mean, 8 at one per cent exactly, not %d and %d" !near !exactly) (!near = 350 && !exactly = 8));
  expect "a flask warmed from 27 to 327 degrees loses half its air"
    (work_escaped ~before:27 ~after:327 = (fraction 1 2, [ ("celsius_used", Some (fraction 100 109)); ("remaining_given", Some (fraction 1 2)) ]));
  expect "a flask warmed from -23 to 77 degrees"
    (work_escaped ~before:(-23) ~after:77 = (fraction 2 7, [ ("celsius_used", None); ("remaining_given", Some (fraction 5 7)) ]));
  expect "a flask that is cooled, or left as it is" (turned (fun () -> work_escaped ~before:77 ~after:27) && turned (fun () -> work_escaped ~before:77 ~after:77));
  expect "the pressure under water"
    (pressure_down ~on_the_water:(of_int 100) ~per_metre:(of_int 10) ~metres:25 = of_int 350
    && pressure_down ~on_the_water:(of_int 100) ~per_metre:(of_int 10) ~metres:0 = of_int 100
    && pressure_down ~on_the_water:nothing ~per_metre:(of_int 10) ~metres:25 = of_int 250
    && refused (fun () -> pressure_down ~on_the_water:nothing ~per_metre:one ~metres:(-1)));
  expect "a bubble from 10 metres down is twice as large at the surface"
    (work_bubble ~air:100 ~per_metre:10 ~size:11 ~depth:10 = (of_int 22, [ ("direct_proportion", Some (fraction 11 2)); ("atmosphere_forgotten", Some (of_int 11)) ]));
  expect "a bubble from 45 metres down"
    (work_bubble ~air:100 ~per_metre:10 ~size:9 ~depth:45 = (fraction 99 2, [ ("direct_proportion", Some (fraction 18 11)); ("atmosphere_forgotten", Some (fraction 81 2)) ]));
  (* reading *)
  expect "the numbers of a sentence" (numbers "a [`#`] b [`@`] c [`@`]?" "a [`3`] b [`-12`] c [`7`]?" = [ 3; -12; 7 ]);
  List.iter
    (fun prompt -> expect ("this sentence should be refused: " ^ prompt) (refused (fun () -> numbers "a [`#`] b [`@`] c." prompt)))
    [ "a [`3`] b [`1`] c"; "a [`3`] b [`2`] c.."; "a [`3`] b [`02`] c."; "a [`3`] b [`x`] c."; " a [`3`] b [`2`] c."; "a [`-3`] b [`2`] c."; "a [`3`] b [`-0`] c.";
      "a [`3`] b [`2`] cx"; "a [`3`] b [`\\frac{1}{2}`] c." ];
  expect "one wording of several"
    (one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "b [`7`]." = ("that", [ 7 ])
    && refused (fun () -> one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "c [`7`].")
    && refused (fun () -> one_wording [ ("this", "a [`#`]."); ("that", "a [`#`].") ] "a [`7`]."));
  expect "a unit after its number" (unit_after ~plural:false "mole" = "mole" && unit_after ~plural:true "mole" = "moles");
  expect "the whole numbers between two" (ints 3 6 = [ 3; 4; 5; 6 ] && ints 4 4 = [ 4 ] && fifties 2 4 = [ 100; 150; 200 ]);
  expect "a pair is named" (pair_name (-73) 27 = "-73 and 27");
  (* what WeBWorK tells apart *)
  expect "1% away is not enough" (not (told_apart ~whole:false 100.0 101.0));
  expect "more than 1% away is" (told_apart ~whole:false 100.0 101.1 && told_apart ~whole:false 12.5 (-12.5));
  expect "a whole answer and another number" (told_apart ~whole:true 100.0 100.5 && told_apart ~whole:true 0.0 3.0);
  expect "a whole answer and a number too near" (not (told_apart ~whole:true 100.0 100.1));
  expect "a whole answer and itself" ((not (told_apart ~whole:true 2000.0 2000.0)) && not (told_apart ~whole:true 0.0 0.0));
  expect "a large whole answer and another number" (told_apart ~whole:true 2000.0 2001.0);
  (* answers as they are written *)
  expect "numbers are read"
    (reading (Rhema_engine.Num (Rhema_number.make 6 2)) = of_int 3 && reading (Rhema_engine.Num (Rhema_number.make 7 2)) = fraction 7 2);
  List.iter
    (fun (name, value) -> expect (name ^ " is refused") (refused (fun () -> reading value)))
    [ ("a text", Rhema_engine.Text "3"); ("a plain number", Rhema_engine.Plain (Rhema_engine.Num (Rhema_number.of_int 3))) ]

(* ---- The questions ----------------------------------------------------------- *)

(* How many questions are generated at each budget: enough at the last for
   the pairs of vessels whose mean is nearest to the answer to come up. *)
let questions_at = function 1 -> 8000 | 2 -> 8000 | _ -> 24000
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ("direct_proportion", "takes the volume to grow with the pressure, or the pressure with the volume");
    ("celsius_used", "uses the temperatures in degrees Celsius as they stand");
    ("inverse_proportion", "takes the gas to shrink, or its pressure to fall, as it is warmed");
    ("ratio_of_two", "divides the amount of one gas by the amount of the other"); ("equal_shares", "gives each gas an equal share of the pressure");
    ("kelvin_given", "gives the temperature in kelvin"); ("temperature_ignored", "leaves the change of temperature out");
    ("pressures_averaged", "takes the mean of the two pressures, whatever the volumes"); ("pressures_added", "adds the two pressures");
    ("remaining_given", "gives the share of the gas that stays"); ("atmosphere_forgotten", "leaves out the pressure of the air on the water") ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* The kinds, their prices, the mistakes that bear on them, and the type of
   their answers (a whole number, a fraction that is not whole, or a number
   that is whole in some questions and a fraction in others). Every answer
   is positive. *)
type shape = Whole | Fraction | Whole_or_fraction

let kinds =
  [ ("boyle_volume", 1, [ "direct_proportion" ], Whole_or_fraction); ("boyle_pressure", 1, [ "direct_proportion" ], Whole_or_fraction);
    ("volume_at_temperature", 1, [ "celsius_used"; "inverse_proportion" ], Whole_or_fraction);
    ("pressure_at_temperature", 1, [ "celsius_used"; "inverse_proportion" ], Whole_or_fraction);
    ("partial_pressure", 2, [ "ratio_of_two"; "equal_shares" ], Whole_or_fraction); ("temperature_for_volume", 2, [ "celsius_used"; "kelvin_given" ], Whole);
    ("combined_law", 2, [ "celsius_used"; "temperature_ignored" ], Whole_or_fraction);
    ("joined_vessels", 3, [ "pressures_averaged"; "pressures_added" ], Whole_or_fraction); ("escaped_share", 3, [ "celsius_used"; "remaining_given" ], Fraction);
    ("rising_bubble", 3, [ "direct_proportion"; "atmosphere_forgotten" ], Whole_or_fraction) ]

let lookup k = List.find_opt (fun (name, _, _, _) -> name = k) kinds

(* The members of a list that are in another, in the order of the first. *)
let those_of all some = List.filter (fun name -> List.mem name some) all

(* The mistakes that some question of a kind has listed. *)
let listed : (string * string, unit) Hashtbl.t = Hashtbl.create 64

let examine k p (q : Rhema_engine.question) =
  let bearing, shape = match lookup k with Some (_, _, bearing, shape) -> (bearing, shape) | None -> ([], Whole) in
  match q.Rhema_engine.answers with
  | [] | _ :: _ :: _ -> fail (Printf.sprintf "%s: one answer was expected for %S" k p)
  | [ answer ] -> (
      match reading answer with
      | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
      | got -> (
          if q.Rhema_engine.answer <> answer then fail (Printf.sprintf "%s: the first answer is not the answer, for %S" k p);
          (match shape with
           | Whole -> if not (is_whole got) then fail (Printf.sprintf "%s: the answer %s is not a whole number, for %S" k (show got) p)
           | Fraction -> if is_whole got || not (less got one) then fail (Printf.sprintf "%s: the answer %s is not a fraction below 1, for %S" k (show got) p)
           | Whole_or_fraction -> note (k ^ ": the answer is") (if is_whole got then "a whole number" else "a fraction"));
          if not (positive got) then fail (Printf.sprintf "%s: the answer %s is not a positive number, for %S" k (show got) p);
          match expected q with
          | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
          | want, slips ->
              if got <> want then fail (Printf.sprintf "%s: answer %s, worked out %s, for %S" k (show got) (show want) p);
              if List.map fst slips <> bearing then fail (Printf.sprintf "%s: the mistakes worked out are not those that bear on it" k);
              (* a mistake that is not one for these numbers, or that comes to
                 the right answer, is not one here *)
              let slips = List.filter_map (fun (name, slip) -> match slip with Some slip when slip <> want -> Some (name, slip) | _ -> None) slips in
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
  if List.length said <> 11 then fail "the header speaks of eleven mistakes";
  let base = load_file "gas_laws.rhm" in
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
  (* each mistake is listed on some question of each kind it bears on *)
  List.iter
    (fun (k, _, bearing, _) ->
      List.iter (fun name -> if not (Hashtbl.mem listed (k, name)) then fail (Printf.sprintf "%s: no question lists the mistake %s" k name)) bearing)
    kinds;
  List.iter
    (fun name -> if not (List.exists (fun (_, _, bearing, _) -> List.mem name bearing) kinds) then fail ("a mistake that bears on no kind: " ^ name))
    declared_order;
  (* Every choice the grammar offers is taken at least once, and no other. *)
  let alone values = List.map string_of_int values in
  let pairs firsts seconds allowed =
    List.concat_map (fun a -> List.filter_map (fun b -> if allowed a b then Some (pair_name a b) else None) seconds) firsts
  in
  let different a b = a <> b in
  let both_ways = [ "all above zero"; "not all above zero" ] in
  let temperatures k = [ (k ^ ": temperatures", pairs temperatures_offered temperatures_offered different); (k ^ ": the temperatures are", both_ways) ] in
  let sorts =
    List.filter_map
      (fun (k, _, _, shape) -> if shape = Whole_or_fraction then Some (k ^ ": the answer is", [ "a whole number"; "a fraction" ]) else None)
      kinds
  in
  let choices =
    [ ("boyle_volume: pressure", alone pressures_offered); ("boyle_volume: volume", alone litres_offered);
      ("boyle_volume: new pressure", alone pressures_offered); ("boyle_pressure: pressure", alone pressures_offered);
      ("boyle_pressure: volume", alone litres_offered); ("boyle_pressure: new volume", alone litres_offered) ]
    @ temperatures "volume_at_temperature"
    @ [ ("volume_at_temperature: volume", alone litres_offered) ]
    @ temperatures "pressure_at_temperature"
    @ [ ("pressure_at_temperature: pressure", alone pressures_offered);
        ("partial_pressure: moles of oxygen and of nitrogen", pairs (ints 1 9) (ints 1 9) different); ("partial_pressure: pressure", alone pressures_offered);
        ( "partial_pressure: one amount over the other gives",
          [ "more than the whole pressure"; "half the pressure, as equal shares do"; "another part of the pressure" ] );
        ("temperature_for_volume: temperature and times", pairs [ -73; -23; 27; 77; 127; 177 ] [ 2; 3 ] (fun _ _ -> true));
        ("temperature_for_volume: the temperatures are", both_ways) ]
    @ temperatures "combined_law"
    @ [ ("combined_law: pressures", pairs (fifties 2 8) (fifties 2 8) different); ("combined_law: volume", alone litres_offered);
        ("joined_vessels: volumes", pairs (ints 2 9) (ints 2 9) different); ("joined_vessels: pressures", pairs pressures_offered pressures_offered different);
        ("joined_vessels: the mean of the two pressures is away from the answer by", [ "more than 1.1%"; "1.1% at most" ]);
        ("escaped_share: temperatures", pairs temperatures_offered temperatures_offered (fun before after -> before < after));
        ("escaped_share: the temperatures are", both_ways); ("escaped_share: the air that leaves is", [ "half, as much as stays"; "another share" ]);
        ("rising_bubble: pressure of the air", [ "100" ]); ("rising_bubble: pressure for every metre", [ "10" ]);
        ("rising_bubble: size and depth", pairs (ints 1 12) (List.map (fun n -> 5 * n) (ints 1 12)) (fun _ _ -> true)) ]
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
  if !failures = 0 then print_endline "Rhema gas_laws tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d gas_laws test(s) failed." !failures);
    exit 1
  end
