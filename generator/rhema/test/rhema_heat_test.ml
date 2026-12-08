(* Independent checks for heat.rhm. Nothing here uses the grammar's
   formulas: neither F = 9 C / 5 + 32, nor the mean weighed by the masses,
   nor (M t - 80 m) / (M + m). Every question is matched against the whole
   sentence of its form, each number in the sentence is read from its place
   (the constants too: a specific heat capacity, a specific latent heat, the
   millionths a metal grows by, the two fixed points of the Fahrenheit
   scale, the 336 and the 4.2 of the drink), and the answer is found again
   from the physics, in exact fractions:

   - a body takes in, for every unit of its mass and every degree that it
     is warmed, its specific heat capacity; it gives that up when it cools.
     Where the masses and the degrees are whole the joules are counted out,
     one kilogram and one degree at a time;
   - melting or boiling a mass takes its specific latent heat for every
     unit of the mass;
   - no heat is made or lost: bodies that are put together come to the one
     temperature at which the heat they take in, all told, is nothing. That
     temperature is not taken from a formula: the heat taken in is tried at
     0 and at 1 degree, the place where it is nothing is found from those
     two, the heat there is seen to be nothing, and a little further it is
     seen to have moved on evenly;
   - a watt is a joule every second;
   - one unit is changed at a time: a thousand joules in a kilojoule, a
     thousand grams in a kilogram, sixty seconds in a minute, a thousand
     millimetres in a metre.

   What a question does not state (the specific heat capacity of the water
   that is mixed, the capacity that two bodies are wrongly taken to share)
   is given two different values, and both must lead to the same answer.
   The engine's answer must be the very fraction found. Form by form:

   - celsius_to_fahrenheit, fahrenheit_to_celsius: a scale is its two fixed
     points, where water freezes and where it boils: 0 and 100 on the
     Celsius scale, and the two numbers the question prints on the
     Fahrenheit scale. The reading is so much of the way from the one to the
     other; the answer is the reading on the other scale that is as much of
     the way. The mistakes are made in the two steps of a student's working,
     a change of the size of the degree and a move of the zero, which in
     the right order must give the answer found: offset_forgotten makes the
     first alone, offset_misplaced makes the two in the wrong order, and
     scale_upside_down changes the size of the degree the wrong way. Where
     the thermometer stands at the freezing point the last would come to
     the right answer, and nowhere else. The promises: every reading is
     whole on both scales; the thermometer does not stand at a fixed
     point, which the question prints (0 or 100 degrees Celsius, 32 or 212
     degrees Fahrenheit), so that all three mistakes are listed on every
     question.
   - heat_to_warm: the joules are counted out, a kilogram and a degree at a
     time, and changed into kilojoules. The mistake final_temperature_used
     counts the degrees from zero, and unit_not_changed stops at the joules.
   - temperature_reached: the temperature at which the body has taken in
     the heat that is given; the heat is counted out again up to it. The
     mistake rise_given gives the degrees between, and mass_forgotten warms
     one kilogram with the heat.
   - heat_for_change: the grams are changed into kilograms; the heat is the
     number of kilojoules that, shared over those kilograms, is the latent
     heat. The mistake grams_not_converted takes the grams for kilograms.
   - latent_heat_found: the grams are changed into kilograms; the latent
     heat is the number that, for those kilograms, makes up the heat given.
     The mistake grams_not_converted as above. The promise: it is a
     multiple of 20 from 60 to 400.
   - water_mixed: the temperature at which the warm water has given up what
     the cool water has taken in, whatever the specific heat capacity of
     water is. The mistake temperatures_averaged gives the mean of the two
     temperatures, and masses_swapped finds the same balance with the two
     masses exchanged. The promise: the two masses are different, for with
     equal masses the mean is the answer. With different masses the mean
     is more than one per cent away from the answer in every one of the
     1400 combinations of numbers (the nearest is 1/69 of the answer away),
     and combinations within 2 per cent are asked.
   - heater_time: the joules are counted out; the seconds in which a heater
     of so many joules a second gives them; the minutes. The mistake
     final_temperature_used counts the degrees from zero, and
     unit_not_changed stops at the seconds.
   - melt_and_warm: an account in joules: the heat that melts the ice, from
     the latent heat in kilojoules for every kilogram, and the heat that
     warms the water from the temperature of the ice, counted out; the sum
     is changed into kilojoules. The mistakes leave the one or the other
     heat out of the account, and units_mixed adds the number of joules of
     the one to the number of kilojoules of the other. The promise: the
     water ends at 75 degrees at most; at 80 degrees the two heats would
     be equal and the first two mistakes would give one number.
   - rail_growth: what the rail grows by for one degree, in metres, is so
     many millionths of its length; that is added up degree by degree and
     changed into millimetres. The mistake final_temperature_used adds up
     the degrees from zero, and unit_not_changed stops at the metres.
   - block_in_water: the temperature at which the block has given up what
     the water has taken in. The mistake temperatures_averaged gives the
     mean of the two temperatures, and capacities_ignored finds the same
     balance with one heat capacity for both bodies, whatever it is; the
     two would give one number where the block and the water have one
     mass, and nowhere else. The promises: the block and the water have
     different masses; the water ends at 80 degrees or less (at 80 degrees
     it is asked).
   - ice_in_water: an account in joules for grams: the water of the drink
     cools, the ice takes the heat that melts it, and the melted ice is
     warmed from the temperature of the ice; the temperature at which the
     account is even. The mistake melting_forgotten finds the same balance
     without the heat that melts, and meltwater_forgotten without warming
     the melted ice. The promise: the water ends above 0 degrees. All the
     314 combinations that are asked come up here.
   - kettle_efficiency: the joules the water takes in, counted out, over
     the joules the kettle uses, its power for every second. The mistake
     final_temperature_used counts the degrees from zero, and is listed
     where that gives a share below 1 and nowhere else (at 1 exactly it is
     not; questions of all three sorts come up); loss_given gives what is
     left of the energy, as a share of it. Where half the energy goes into
     the water the two shares are one, and that mistake is not listed:
     exactly there (two combinations of numbers, of which one at least
     comes up). The promises: the time is 10 to 120 seconds longer than the time
     in which the kettle gives just the heat the water takes in; the unit
     is in the singular after 1 kilogram and nowhere else. The answer is a
     fraction between 0 and 1.

   No prompt has a unit in the plural after the number 1.

   Besides the answers: the mistakes that bear on a question are listed, in
   the order of their declarations, each with the value found here,
   described in the words of the header's list, and far enough from the
   right answer for WeBWorK's grading (one part in a thousand) not to take
   it for right: more than 1% away, or, where the right answer is a whole
   number, which the engine has graded more tightly, a different number
   more than 0.2% away below 1000; a mistake that comes to the right answer
   or that is not listed for the question's numbers is left out, and no
   other; no two mistakes that are listed on a question give one number;
   each of the sixteen mistakes is listed on some question of each kind it
   bears on. That distance is not left to the
   questions that happen to be drawn: every combination of numbers of every
   form is worked through, the number of combinations that are asked and
   that are turned away is fixed for each kind, and each mistake of each is
   looked at. Each kind appears at its price alone and spends its budget; a
   budget outside 1..3 gives no question; the budget the grammar sets
   itself is the middle price; and the numbers each form is asked with are
   exactly those the grammar offers, none missing and none more. The
   ranges, the substances with their constants and the descriptions are the
   only things taken from the grammar, and the constants only to say what
   is offered: the working uses what the question prints. The weights are
   not looked at.

   The working of this file is itself tried first: the fractions, the
   reading of a sentence, and the heat against textbook exercises whose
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

(* The whole number that a fraction is. *)
let whole what a = if is_whole a then a.top else failwith (what ^ " is not a whole number: " ^ show a)

(* The one value that several workings give, which must agree. *)
let agreed what = function
  | [] -> failwith ("no working for " ^ what)
  | first :: rest ->
      if List.for_all (fun value -> value = first) rest then first else failwith (what ^ " depends on what the question does not state")

(* ---- A question that is not to be asked ---------------------------------------- *)

(* Numbers that a form promises not to be asked with. *)
exception Turned_away of string

let turn_away reason = raise (Turned_away reason)

(* ---- Units ----------------------------------------------------------------------- *)

(* One change of unit at a time. *)
let joules_in_a_kilojoule = of_int 1000
let grams_in_a_kilogram = of_int 1000
let seconds_in_a_minute = of_int 60
let millimetres_in_a_metre = of_int 1000
let kilojoules_of_joules joules = over joules joules_in_a_kilojoule
let joules_of_kilojoules kilojoules = times kilojoules joules_in_a_kilojoule
let kilograms_of_grams grams = over grams grams_in_a_kilogram
let minutes_of_seconds seconds = over seconds seconds_in_a_minute
let millimetres_of_metres metres = times metres millimetres_in_a_metre

(* ---- Solving ---------------------------------------------------------------------- *)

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

(* ---- Two scales of temperature ---------------------------------------------------- *)

(* A scale of temperature is its two fixed points: what it reads where water
   freezes and where water boils. *)
type scale = { freezing : fraction; boiling : fraction }

let celsius_scale = { freezing = nothing; boiling = of_int 100 }

(* How much of the way from the freezing point to the boiling point a
   reading is. *)
let of_the_way scale reading =
  if not (less scale.freezing scale.boiling) then failwith "a scale on which water does not boil above its freezing point";
  over (minus reading scale.freezing) (minus scale.boiling scale.freezing)

(* The reading on another scale that is as much of the way. *)
let on_the_scale ~from ~towards reading = where_it_is (of_the_way towards) (of_the_way from reading)

(* The two steps of a student's working between the Celsius scale and
   another: a number of Celsius degrees is so many degrees of the other
   scale, larger or smaller ones, and the zero of the other scale is not
   where water freezes. *)
let degrees_of_celsius scale number = times number (over (minus scale.boiling scale.freezing) (minus celsius_scale.boiling celsius_scale.freezing))
let celsius_of_degrees scale number = where_it_is (degrees_of_celsius scale) number
let from_its_zero scale number = plus number (minus scale.freezing celsius_scale.freezing)
let from_freezing scale number = where_it_is (from_its_zero scale) number

(* ---- Heat ------------------------------------------------------------------------- *)

(* A body that is warmed or cooled: its mass, and the joules that warm a
   unit of that mass by a degree. *)
type body = { mass : fraction; capacity : fraction }

let body_of mass capacity = { mass = of_int mass; capacity = of_int capacity }

(* The heat, in joules, that a body takes in when it goes from a temperature
   to another; it is below nothing when the body cools, which is the heat
   that it gives up. *)
let heat_taken body ~from ~towards =
  if not (positive body.mass && positive body.capacity) then failwith "a body without mass or without heat capacity";
  times (times body.mass body.capacity) (minus towards from)

(* The same for whole kilograms and whole degrees, counted out: for one
   kilogram and one degree at a time, the specific heat capacity. *)
let heat_counted_out ~kilograms ~capacity ~degrees =
  if kilograms < 0 || degrees < 0 || capacity <= 0 then failwith "a mass, a rise or a heat capacity below nothing";
  let joules = ref 0 in
  for _kilogram = 1 to kilograms do
    for _degree = 1 to degrees do
      joules := !joules + capacity
    done
  done;
  of_int !joules

(* The heat that melts or boils a mass: the number that, shared over the
   mass, is the specific latent heat. It is in the unit of the latent heat,
   for the unit of mass of the latent heat. *)
let heat_to_change ~mass ~latent =
  if not (positive mass) then failwith "no mass to melt or boil";
  where_it_is (fun heat -> over heat mass) latent

(* The temperature that bodies which are put together come to when no heat
   is lost: the one at which the heat they take in, all told, is nothing.
   Each body comes with the temperature it has. Heat that is taken in
   besides, to melt something, is part of the account. *)
let settles ?(besides = nothing) bodies =
  if bodies = [] then failwith "nothing is put together";
  where_it_is (fun reached -> List.fold_left (fun sum (body, from) -> plus sum (heat_taken body ~from ~towards:reached)) besides bodies) nothing

(* The seconds in which so many watts give so many joules: a watt is a joule
   every second. *)
let seconds_giving ~watts joules =
  if watts <= 0 then failwith "a heater without power";
  where_it_is (fun seconds -> times (of_int watts) seconds) joules

(* The mean of two temperatures. *)
let mean_of first second = over (of_int (first + second)) (of_int 2)

(* What a question does not state, in two ways: a specific heat capacity. *)
let some_capacities = [ of_int 4200; fraction 911 2 ]

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

(* A number written with a point, as 4.2 is. *)
let decimal text =
  match String.split_on_char '.' text with
  | [ units; rest ] when rest <> "" && String.for_all (fun c -> c >= '0' && c <= '9') rest && rest.[String.length rest - 1] <> '0' ->
      let scale = List.fold_left (fun power _ -> 10 * power) 1 (List.init (String.length rest) Fun.id) in
      plus (of_int (integer units)) (fraction (int_of_string rest) scale)
  | _ -> failwith ("not a number with a point: " ^ text)

(* A sentence is written here with # where a whole number stands that is not
   below zero, with @ where a temperature stands, which may be, and with ~
   where a number with a point stands. What stands in those places of a
   prompt that is the sentence from end to end. *)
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
      | '@' -> field "\\(-?[0-9]+\\)"
      | '~' -> field "\\([0-9]+\\.[0-9]+\\)"
      | c -> Buffer.add_char literal c)
    sentence;
  flush ();
  if Str.string_match (Str.regexp (Buffer.contents buffer)) prompt 0 && Str.match_end () = String.length prompt then
    List.init !count (fun n -> Str.matched_group (n + 1) prompt)
  else failwith "the wording is not the expected one"

(* The whole numbers of a prompt that is a sentence of whole numbers. *)
let numbers sentence prompt = List.map integer (fields sentence prompt)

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

(* Whether a prompt has a word in the plural after the number 1. *)
let plural_after_one prompt =
  let pattern = Str.regexp "\\[`-?1`\\] \\([a-z]+\\)" in
  let rec go from =
    match Str.search_forward pattern prompt from with
    | exception Not_found -> false
    | _ ->
        let word = Str.matched_group 1 prompt and next = Str.match_end () in
        word.[String.length word - 1] = 's' || go next
  in
  go 0

(* What was generated besides the kinds: each choice the grammar offers. *)
let noted : (string, string list) Hashtbl.t = Hashtbl.create 64

let note topic choice =
  let so_far = Option.value ~default:[] (Hashtbl.find_opt noted topic) in
  if not (List.mem choice so_far) then Hashtbl.replace noted topic (choice :: so_far)

let note_number topic n = note topic (string_of_int n)
let pair_name a b = Printf.sprintf "%d and %d" a b
let named name n = Printf.sprintf "%s with %d" name n

(* Whether WeBWorK, which grades to one part in a thousand, tells a mistaken
   answer from the right one: it is more than 1% away. A right answer that
   is a whole number is graded more tightly by the engine (no other whole
   number passes), so there a different number is enough, more than 0.2%
   away below 1000. *)
let told_apart ~whole right slip =
  if whole then (not (same slip right)) && (Float.abs right >= 1000.0 || Float.abs (slip -. right) > 0.002 *. Float.abs right)
  else Float.abs (slip -. right) > 0.01 *. Float.abs right

let ints first last = List.init (last - first + 1) (fun n -> first + n)
let by step first last = List.map (fun n -> step * n) (ints first last)

(* ---- What the forms are asked with ---------------------------------------------- *)

(* The substances with their specific heat capacities, in joules per
   kilogram per degree; the changes of state with the words for what is
   changed, the temperature it is said to have, the name and the value of
   the specific latent heat, in kilojoules per kilogram; the metals with the
   millionths of their length that they grow by for a degree. *)
let substances_offered = [ ("water", 4200); ("cooking oil", 2000); ("aluminium", 900); ("iron", 450); ("copper", 390); ("glass", 840) ]

let changes_offered =
  [ ("ice", ("melt", "ice at [`#`] degrees Celsius", "fusion of ice", Some 0, 336));
    ("water", ("boil away", "water at [`#`] degrees Celsius", "vaporisation of water", Some 100, 2260));
    ("lead", ("melt", "lead at its melting point", "fusion of lead", None, 25)) ]

let metals_offered = [ ("steel", 12); ("copper", 17); ("brass", 19); ("aluminium", 24) ]

(* The Celsius readings that the thermometer is drawn from, and those that
   are asked: the freezing point is not. The same on the Fahrenheit scale of
   the textbooks. *)
let celsius_drawn = by 5 (-4) 19
let celsius_offered = List.filter (fun reading -> reading <> 0) celsius_drawn
let fahrenheit_points = (32, 212)

let on_fahrenheit readings =
  let towards = { freezing = of_int (fst fahrenheit_points); boiling = of_int (snd fahrenheit_points) } in
  List.map (fun reading -> whole "a Fahrenheit reading" (on_the_scale ~from:celsius_scale ~towards (of_int reading))) readings

let fahrenheit_drawn = on_fahrenheit celsius_drawn
let fahrenheit_offered = on_fahrenheit celsius_offered

(* ---- Price 1 ---------------------------------------------------------------- *)

let scale_sentences =
  [ ( "celsius_to_fahrenheit",
      "On the Fahrenheit scale water freezes at [`#`] degrees and boils at [`#`] degrees. A thermometer reads [`@`] degrees Celsius. Find this temperature in degrees Fahrenheit."
    );
    ( "fahrenheit_to_celsius",
      "On the Fahrenheit scale water freezes at [`#`] degrees and boils at [`#`] degrees. A thermometer reads [`@`] degrees Fahrenheit. Find this temperature in degrees Celsius."
    ) ]

let at_a_fixed_point = "the thermometer stands at a fixed point, which the question prints"

(* The right answer and what each mistake makes of it (nothing, where the
   mistake is not one for these numbers). *)
let work_scales k ~freezing ~boiling ~reading =
  let other = { freezing = of_int freezing; boiling = of_int boiling } in
  let reading = of_int reading in
  let to_fahrenheit = k = "celsius_to_fahrenheit" in
  let way = of_the_way (if to_fahrenheit then celsius_scale else other) reading in
  if way = nothing || way = one then turn_away at_a_fixed_point;
  let right = if to_fahrenheit then on_the_scale ~from:celsius_scale ~towards:other reading else on_the_scale ~from:other ~towards:celsius_scale reading in
  (* the two steps of the working, in the right order *)
  let in_steps =
    if to_fahrenheit then from_its_zero other (degrees_of_celsius other reading) else celsius_of_degrees other (from_freezing other reading)
  in
  if in_steps <> right then failwith "the two steps of the working do not give the reading on the other scale";
  let slips =
    if to_fahrenheit then
      [ (* the degrees alone *)
        ("offset_forgotten", degrees_of_celsius other reading);
        (* the zero is moved first *)
        ("offset_misplaced", degrees_of_celsius other (from_its_zero other reading));
        (* the degrees are made smaller where they should be made larger *)
        ("scale_upside_down", from_its_zero other (celsius_of_degrees other reading)) ]
    else
      [ ("offset_forgotten", celsius_of_degrees other reading); ("offset_misplaced", from_freezing other (celsius_of_degrees other reading));
        ("scale_upside_down", degrees_of_celsius other (from_freezing other reading)) ]
  in
  (* away from the freezing point no mistake comes to the right answer *)
  List.iter (fun (name, slip) -> if slip = right then failwith (name ^ " comes to the right answer away from the freezing point")) slips;
  (right, List.map (fun (name, slip) -> (name, Some slip)) slips)

let examine_scales k prompt =
  match one_wording scale_sentences prompt with
  | asked, [ freezing; boiling; reading ] ->
      if asked <> k then failwith "the wording is that of the other kind";
      note_number "the scales: water freezes at" freezing;
      note_number "the scales: water boils at" boiling;
      note_number (k ^ ": reading") reading;
      work_scales k ~freezing ~boiling ~reading
  | _ -> failwith "three fields were expected"

(* The twelve wordings of the warming, by the kind and the substance. *)
let warming_sentences =
  List.concat_map
    (fun (stuff, _) ->
      [ ( ("heat_to_warm", stuff),
          Printf.sprintf
            "Find the heat needed to warm [`#`] kilograms of %s from [`#`] to [`#`] degrees Celsius, in kilojoules. The specific heat capacity of %s is [`#`] joules per kilogram per degree."
            stuff stuff );
        ( ("temperature_reached", stuff),
          Printf.sprintf
            "[`#`] joules of heat are given to [`#`] kilograms of %s at [`#`] degrees Celsius. Find the temperature that it reaches, in degrees Celsius. The specific heat capacity of %s is [`#`] joules per kilogram per degree."
            stuff stuff ) ])
    substances_offered

let work_warm ~mass ~capacity ~initial ~finish =
  if finish <= initial then failwith "the substance is not warmed";
  let joules degrees = heat_counted_out ~kilograms:mass ~capacity ~degrees in
  let needed = joules (finish - initial) in
  if needed <> heat_taken (body_of mass capacity) ~from:(of_int initial) ~towards:(of_int finish) then failwith "the heat counted out is not the heat taken in";
  ( kilojoules_of_joules needed,
    [ (* the degrees counted from zero *) ("final_temperature_used", Some (kilojoules_of_joules (joules finish))); ("unit_not_changed", Some needed) ] )

let work_reached ~given ~mass ~capacity ~initial =
  let reached_by body = where_it_is (fun reached -> heat_taken body ~from:(of_int initial) ~towards:reached) (of_int given) in
  let right = reached_by (body_of mass capacity) in
  let rise = minus right (of_int initial) in
  if not (positive rise) then failwith "the substance is not warmed";
  if is_whole rise && heat_counted_out ~kilograms:mass ~capacity ~degrees:rise.top <> of_int given then failwith "the heat counted out is not the heat given";
  (right, [ ("rise_given", Some rise); (* one kilogram is warmed with the heat *) ("mass_forgotten", Some (reached_by (body_of 1 capacity))) ])

let examine_warming k prompt =
  match one_wording warming_sentences prompt with
  | (asked, stuff), [ first; second; third; capacity ] ->
      if asked <> k then failwith "the wording is that of the other kind";
      note (k ^ ": substance") (named stuff capacity);
      let mass, initial, found =
        if k = "heat_to_warm" then begin
          note_number (k ^ ": rise") (third - second);
          (first, second, work_warm ~mass:first ~capacity ~initial:second ~finish:third)
        end
        else begin
          let ((right, _) as found) = work_reached ~given:first ~mass:second ~capacity ~initial:third in
          note_number (k ^ ": rise") (whole "the temperature reached" right - third);
          (second, third, found)
        end
      in
      note_number (k ^ ": mass") mass;
      note_number (k ^ ": temperature at first") initial;
      found
  | _ -> failwith "four fields were expected"

(* The three wordings of the change of state, by what is changed. *)
let change_sentences =
  List.map
    (fun (name, (change, subject, latent_name, _, _)) ->
      ( name,
        Printf.sprintf "Find the heat needed to %s [`#`] grams of %s, in kilojoules. The specific latent heat of %s is [`#`] kilojoules per kilogram." change subject
          latent_name ))
    changes_offered

let work_change ~grams ~latent =
  (* kilojoules, for a mass in the kilograms of the latent heat *)
  let needed mass = heat_to_change ~mass ~latent:(of_int latent) in
  (needed (kilograms_of_grams (of_int grams)), [ (* the grams taken for kilograms *) ("grams_not_converted", Some (needed (of_int grams))) ])

let examine_change prompt =
  let subject, grams, at, latent =
    match one_wording change_sentences prompt with
    | subject, [ grams; at; latent ] -> (subject, grams, Some at, latent)
    | subject, [ grams; latent ] -> (subject, grams, None, latent)
    | _ -> failwith "two or three fields were expected"
  in
  note "heat_for_change: what is changed"
    (Printf.sprintf "%s%s with %d" subject (match at with Some degrees -> Printf.sprintf " at %d degrees" degrees | None -> "") latent);
  note "heat_for_change: what and how many grams" (named subject grams);
  work_change ~grams ~latent

let latent_sentence =
  "It takes [`#`] kilojoules of heat to melt [`#`] grams of a solid that is at its melting point. Find the specific latent heat of fusion of the solid, in kilojoules per kilogram."

let work_latent ~given ~grams =
  (* the latent heat that, for the mass, makes up the heat given *)
  let found mass =
    let latent = where_it_is (fun latent -> times latent mass) (of_int given) in
    if heat_to_change ~mass ~latent <> of_int given then failwith "the latent heat found does not take the heat given";
    latent
  in
  (found (kilograms_of_grams (of_int grams)), [ ("grams_not_converted", Some (found (of_int grams))) ])

let examine_latent prompt =
  match numbers latent_sentence prompt with
  | [ given; grams ] ->
      note_number "latent_heat_found: grams" grams;
      let ((right, _) as found) = work_latent ~given ~grams in
      note_number "latent_heat_found: latent heat" (whole "the latent heat" right);
      found
  | _ -> failwith "two fields were expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

let mixed_sentence =
  "[`#`] kilograms of water at [`#`] degrees Celsius are mixed with [`#`] kilograms of water at [`#`] degrees Celsius. No heat is lost. Find the temperature of the mixture, in degrees Celsius."

let masses_equal = "the two masses are equal"
let mean_too_near = "the mean of the two temperatures is within one per cent of the answer, although the masses are different"

(* The temperature of water at two temperatures that is mixed, whatever the
   specific heat capacity of water is. It lies between the two. *)
let mixture ~cool ~low ~warm ~high =
  let reached =
    agreed "the temperature of the mixture"
      (List.map
         (fun capacity -> settles [ ({ mass = of_int cool; capacity }, of_int low); ({ mass = of_int warm; capacity }, of_int high) ])
         some_capacities)
  in
  if low < high && not (less (of_int low) reached && less reached (of_int high)) then failwith "the mixture is not between the two temperatures";
  reached

let work_mixed ~cool ~low ~warm ~high =
  if low >= high then failwith "the water named second is not the warmer";
  if cool = warm then turn_away masses_equal;
  let right = mixture ~cool ~low ~warm ~high in
  let mean = mean_of low high in
  if not (less (fraction 1 100) (apart mean right)) then failwith mean_too_near;
  (right, [ ("temperatures_averaged", Some mean); (* each temperature with the mass of the other water *) ("masses_swapped", Some (mixture ~cool:warm ~low ~warm:cool ~high)) ])

let examine_mixed prompt =
  match numbers mixed_sentence prompt with
  | [ cool; low; warm; high ] ->
      note "water_mixed: masses" (pair_name cool warm);
      note_number "water_mixed: temperature of the cool water" low;
      note_number "water_mixed: temperature of the warm water" high;
      let ((right, _) as found) = work_mixed ~cool ~low ~warm ~high in
      note "water_mixed: the mean of the two temperatures is away from the answer by"
        (if less (fraction 2 100) (apart (mean_of low high) right) then "more than 2%" else "2% at most");
      found
  | _ -> failwith "four fields were expected"

let heater_sentence =
  "A heater of [`#`] watts warms [`#`] kilograms of water from [`#`] to [`#`] degrees Celsius. No heat is lost. Find the time that this takes, in minutes, where the specific heat capacity of water is [`#`] joules per kilogram per degree."

let work_heater ~power ~mass ~initial ~finish ~capacity =
  if finish <= initial then failwith "the water is not warmed";
  let seconds degrees = seconds_giving ~watts:power (heat_counted_out ~kilograms:mass ~capacity ~degrees) in
  let taken = seconds (finish - initial) in
  ( minutes_of_seconds taken,
    [ (* the degrees counted from zero *) ("final_temperature_used", Some (minutes_of_seconds (seconds finish))); ("unit_not_changed", Some taken) ] )

let examine_heater prompt =
  match numbers heater_sentence prompt with
  | [ power; mass; initial; finish; capacity ] ->
      note_number "heater_time: power" power;
      note_number "heater_time: mass" mass;
      note_number "heater_time: temperature at first" initial;
      note_number "heater_time: rise" (finish - initial);
      note_number "heater_time: heat capacity of water" capacity;
      work_heater ~power ~mass ~initial ~finish ~capacity
  | _ -> failwith "five fields were expected"

let thaw_sentence =
  "Find the heat needed to turn [`#`] kilograms of ice at [`#`] degrees Celsius into water at [`#`] degrees Celsius, in kilojoules. The specific latent heat of fusion of ice is [`#`] kilojoules per kilogram, and the specific heat capacity of water is [`#`] joules per kilogram per degree."

let work_thaw ~mass ~ice_at ~finish ~latent ~capacity =
  if finish <= ice_at then failwith "the water is not warmed";
  (* the account, in joules: the melting, from kilojoules, and the warming *)
  let melting_in_kilojoules = heat_to_change ~mass:(of_int mass) ~latent:(of_int latent) in
  let melting = joules_of_kilojoules melting_in_kilojoules in
  let warming = heat_counted_out ~kilograms:mass ~capacity ~degrees:(finish - ice_at) in
  ( kilojoules_of_joules (plus melting warming),
    [ ("melting_forgotten", Some (kilojoules_of_joules warming)); ("warming_forgotten", Some (kilojoules_of_joules melting));
      (* the number of kilojoules of the one and the number of joules of the other *)
      ("units_mixed", Some (plus melting_in_kilojoules warming)) ] )

let examine_thaw prompt =
  match numbers thaw_sentence prompt with
  | [ mass; ice_at; finish; latent; capacity ] ->
      note_number "melt_and_warm: mass" mass;
      note_number "melt_and_warm: temperature of the ice" ice_at;
      note_number "melt_and_warm: temperature of the water" finish;
      note_number "melt_and_warm: latent heat" latent;
      note_number "melt_and_warm: heat capacity of water" capacity;
      work_thaw ~mass ~ice_at ~finish ~latent ~capacity
  | _ -> failwith "five fields were expected"

(* The four wordings of the rail, by its metal. *)
let rail_sentences =
  List.map
    (fun (metal, _) ->
      ( metal,
        Printf.sprintf
          "A rail of %s is [`#`] metres long at [`#`] degrees Celsius. For every degree that it is warmed, %s grows by [`#`] millionths of its length. Find how much longer the rail is at [`#`] degrees Celsius, in millimetres."
          metal metal ))
    metals_offered

let work_rail ~length ~initial ~millionths ~finish =
  if finish <= initial then failwith "the rail is not warmed";
  (* what the rail grows by for one degree, in metres, and for so many *)
  let for_a_degree = times (of_int length) (fraction millionths 1_000_000) in
  let grown degrees = List.fold_left (fun sum _ -> plus sum for_a_degree) nothing (ints 1 degrees) in
  let metres = grown (finish - initial) in
  ( millimetres_of_metres metres,
    [ (* the degrees counted from zero *) ("final_temperature_used", Some (millimetres_of_metres (grown finish))); ("unit_not_changed", Some metres) ] )

let examine_rail prompt =
  match one_wording rail_sentences prompt with
  | metal, [ length; initial; millionths; finish ] ->
      note "rail_growth: metal" (named metal millionths);
      note_number "rail_growth: length" length;
      note_number "rail_growth: temperature at first" initial;
      note_number "rail_growth: rise" (finish - initial);
      work_rail ~length ~initial ~millionths ~finish
  | _ -> failwith "four fields were expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

let block_sentence =
  "A block of [`#`] kilograms at [`#`] degrees Celsius is put into [`#`] kilograms of water at [`#`] degrees Celsius. The specific heat capacity of the block is [`#`] joules per kilogram per degree, and the specific heat capacity of water is [`#`] joules per kilogram per degree. No heat is lost. Find the temperature that the block and the water reach, in degrees Celsius."

(* The warmest that the water may end. *)
let warmest = 80
let same_mass = "the block and the water have the same mass"

let work_block ~heavy ~hot ~wet ~cold ~block_capacity ~water_capacity =
  if hot <= cold then failwith "the block is not hotter than the water";
  let reached ~block_capacity ~water_capacity =
    let found = settles [ ({ mass = of_int heavy; capacity = block_capacity }, of_int hot); ({ mass = of_int wet; capacity = water_capacity }, of_int cold) ] in
    if not (less (of_int cold) found && less found (of_int hot)) then failwith "the block and the water do not end between their two temperatures";
    found
  in
  let right = reached ~block_capacity:(of_int block_capacity) ~water_capacity:(of_int water_capacity) in
  let mean = mean_of hot cold in
  (* one heat capacity for both bodies, whatever it is *)
  let alike =
    agreed "the temperature with one heat capacity" (List.map (fun capacity -> reached ~block_capacity:capacity ~water_capacity:capacity) some_capacities)
  in
  if (alike = mean) <> (heavy = wet) then failwith "the two mistakes give one number elsewhere than where the two masses are equal, or not there";
  if heavy = wet then turn_away same_mass;
  if less (of_int warmest) right then turn_away "the water ends above 80 degrees";
  (right, [ ("temperatures_averaged", Some mean); ("capacities_ignored", Some alike) ])

let examine_block prompt =
  match numbers block_sentence prompt with
  | [ heavy; hot; wet; cold; block_capacity; water_capacity ] ->
      note "block_in_water: masses of the block and of the water" (pair_name heavy wet);
      note_number "block_in_water: temperature of the block" hot;
      note_number "block_in_water: temperature of the water" cold;
      note_number "block_in_water: heat capacity of the block" block_capacity;
      note_number "block_in_water: heat capacity of water" water_capacity;
      let ((right, _) as found) = work_block ~heavy ~hot ~wet ~cold ~block_capacity ~water_capacity in
      note "block_in_water: the water ends"
        (if right = of_int warmest then "at 80 degrees" else if less (of_int (warmest - 5)) right then "above 75 degrees" else "at 75 degrees or less");
      found
  | _ -> failwith "six fields were expected"

let drink_sentence =
  "[`#`] grams of ice at [`#`] degrees Celsius are put into [`#`] grams of water at [`#`] degrees Celsius, and all the ice melts. It takes [`#`] joules to melt a gram of ice and [`~`] joules to warm a gram of water by a degree. No heat is lost. Find the temperature of the water at the end, in degrees Celsius."

let work_drink ~ice ~ice_at ~wet ~warm ~to_melt ~to_warm =
  if warm <= ice_at then failwith "the drink is not warmer than the ice";
  (* the account, in joules, for grams: the drink that cools, the ice that
     is melted, and the melted ice that is warmed *)
  let drink = ({ mass = of_int wet; capacity = to_warm }, of_int warm) in
  let meltwater = ({ mass = of_int ice; capacity = to_warm }, of_int ice_at) in
  let melting = heat_to_change ~mass:(of_int ice) ~latent:(of_int to_melt) in
  let right = settles ~besides:melting [ drink; meltwater ] in
  if not (less (of_int ice_at) right) then turn_away "the water does not end above the temperature of the ice";
  if not (less right (of_int warm)) then failwith "the drink is not cooled by the ice";
  (right, [ ("melting_forgotten", Some (settles [ drink; meltwater ])); ("meltwater_forgotten", Some (settles ~besides:melting [ drink ])) ])

let examine_drink prompt =
  match fields drink_sentence prompt with
  | [ ice; ice_at; wet; warm; to_melt; to_warm ] ->
      let ice = integer ice and ice_at = integer ice_at and wet = integer wet and warm = integer warm and to_melt = integer to_melt in
      note_number "ice_in_water: temperature of the ice" ice_at;
      note_number "ice_in_water: joules to melt a gram" to_melt;
      note "ice_in_water: joules to warm a gram by a degree" to_warm;
      note "ice_in_water: ice, water and temperature" (Printf.sprintf "%d, %d, %d" ice wet warm);
      work_drink ~ice ~ice_at ~wet ~warm ~to_melt ~to_warm:(decimal to_warm)
  | _ -> failwith "six fields were expected"

(* The two wordings of the kettle, by whether its mass is in the plural. *)
let kettle_sentences =
  List.map
    (fun plural ->
      ( plural,
        Printf.sprintf
          "A kettle of [`#`] watts takes [`#`] seconds to warm [`#`] %s of water from [`#`] to [`#`] degrees Celsius, where the specific heat capacity of water is [`#`] joules per kilogram per degree. What fraction of the energy that the kettle uses goes into the water?"
          (unit_after ~plural "kilogram") ))
    [ false; true ]

(* The share that the degrees counted from zero give: the heat that would
   warm the water from 0 degrees over the energy the kettle uses. *)
let kettle_from_zero ~power ~taken ~mass ~finish ~capacity =
  over (heat_counted_out ~kilograms:mass ~capacity ~degrees:finish) (times (of_int power) (of_int taken))

(* The seconds in which a kettle gives just the heat that the water takes
   in. *)
let kettle_without_loss ~power ~mass ~initial ~finish ~capacity =
  seconds_giving ~watts:power (heat_counted_out ~kilograms:mass ~capacity ~degrees:(finish - initial))

let work_kettle ~power ~taken ~mass ~initial ~finish ~capacity =
  if finish <= initial then failwith "the water is not warmed";
  (* the joules the kettle uses, and those that go into the water *)
  let used = times (of_int power) (of_int taken) in
  let into degrees = heat_counted_out ~kilograms:mass ~capacity ~degrees in
  let taken_in = into (finish - initial) in
  if not (positive used && less taken_in used) then failwith "the kettle does not use more energy than the water takes in";
  let share = over taken_in used and lost = over (minus used taken_in) used in
  if plus share lost <> one then failwith "the energy that goes into the water and the energy that is lost are not the two parts of the energy";
  (* the degrees counted from zero: a mistake where that gives a share below 1 *)
  let from_zero = over (into finish) used in
  (share, [ ("final_temperature_used", if less from_zero one then Some from_zero else None); ("loss_given", Some lost) ])

let examine_kettle prompt =
  match one_wording kettle_sentences prompt with
  | plural, [ power; taken; mass; initial; finish; capacity ] ->
      if plural <> (mass <> 1) then failwith "a unit is not in the singular after 1 and there alone";
      note_number "kettle_efficiency: power" power;
      note_number "kettle_efficiency: mass" mass;
      note_number "kettle_efficiency: temperature at first" initial;
      note_number "kettle_efficiency: temperature at the end" finish;
      note_number "kettle_efficiency: heat capacity of water" capacity;
      note_number "kettle_efficiency: seconds more than without loss"
        (whole "the time over that of a kettle that loses nothing" (minus (of_int taken) (kettle_without_loss ~power ~mass ~initial ~finish ~capacity)));
      let ((share, _) as found) = work_kettle ~power ~taken ~mass ~initial ~finish ~capacity in
      (let from_zero = kettle_from_zero ~power ~taken ~mass ~finish ~capacity in
       note "kettle_efficiency: the degrees counted from zero give"
         (if less from_zero one then "a share below 1, which is listed" else if from_zero = one then "1 exactly, which is not listed" else "more than 1, which is not listed"));
      note "kettle_efficiency: the energy that goes into the water is" (if share = fraction 1 2 then "half, as much as is lost" else "another share");
      found
  | _ -> failwith "six fields were expected"

(* The right answer of a question and what each mistake that bears on it
   makes of it, found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match
    match kind q with
    | ("celsius_to_fahrenheit" | "fahrenheit_to_celsius") as k -> examine_scales k prompt
    | ("heat_to_warm" | "temperature_reached") as k -> examine_warming k prompt
    | "heat_for_change" -> examine_change prompt
    | "latent_heat_found" -> examine_latent prompt
    | "water_mixed" -> examine_mixed prompt
    | "heater_time" -> examine_heater prompt
    | "melt_and_warm" -> examine_thaw prompt
    | "rail_growth" -> examine_rail prompt
    | "block_in_water" -> examine_block prompt
    | "ice_in_water" -> examine_drink prompt
    | "kettle_efficiency" -> examine_kettle prompt
    | k -> failwith ("unknown kind " ^ k)
  with
  | found -> found
  | exception Turned_away reason -> failwith ("this is asked although " ^ reason)

(* ---- Every combination of numbers ------------------------------------------- *)

(* What the forms are asked with, besides the tables above. *)
let water = List.assoc "water" substances_offered
let ice_latent = match List.assoc "ice" changes_offered with _, _, _, _, latent -> latent
let block_capacities = [ 420; 840 ]
let heater_powers = [ 700; 1400; 2100; 3500 ]
let kettle_powers = [ 1050; 1400; 2100 ]
let drink_ices = by 10 1 5
let drink_waters = by 50 4 10
let drink_temperatures = by 5 4 12
let joules_to_warm_a_gram = fraction 42 10

(* Every combination of numbers of each kind, as a working that gives the
   right answer and the mistakes, or turns the combination away. *)
let combinations () =
  let each list rest = List.concat_map rest list in
  let freezing, boiling = fahrenheit_points in
  [ ("celsius_to_fahrenheit", each celsius_drawn (fun reading -> [ (fun () -> work_scales "celsius_to_fahrenheit" ~freezing ~boiling ~reading) ]));
    ("fahrenheit_to_celsius", each fahrenheit_drawn (fun reading -> [ (fun () -> work_scales "fahrenheit_to_celsius" ~freezing ~boiling ~reading) ]));
    ( "heat_to_warm",
      each substances_offered (fun (_, capacity) ->
          each (ints 2 10) (fun mass ->
              each (by 5 2 6) (fun initial -> each (by 5 1 12) (fun rise -> [ (fun () -> work_warm ~mass ~capacity ~initial ~finish:(initial + rise)) ])))) );
    ( "temperature_reached",
      each substances_offered (fun (_, capacity) ->
          each (ints 2 10) (fun mass ->
              each (by 5 2 6) (fun initial ->
                  each (by 5 1 12) (fun rise ->
                      let given = whole "the heat" (heat_counted_out ~kilograms:mass ~capacity ~degrees:rise) in
                      [ (fun () -> work_reached ~given ~mass ~capacity ~initial) ])))) );
    ( "heat_for_change",
      each changes_offered (fun (_, (_, _, _, _, latent)) -> each (by 50 1 19) (fun grams -> [ (fun () -> work_change ~grams ~latent) ])) );
    ( "latent_heat_found",
      each (by 50 1 19) (fun grams ->
          each (by 20 3 20) (fun latent ->
              let given = whole "the heat" (heat_to_change ~mass:(kilograms_of_grams (of_int grams)) ~latent:(of_int latent)) in
              [ (fun () -> work_latent ~given ~grams) ])) );
    ( "water_mixed",
      each (ints 2 9) (fun cool ->
          each (ints 2 9) (fun warm -> each (by 5 2 6) (fun low -> each (by 10 5 9) (fun high -> [ (fun () -> work_mixed ~cool ~low ~warm ~high) ])))) );
    ( "heater_time",
      each heater_powers (fun power ->
          each (ints 2 10) (fun mass ->
              each (by 5 2 5) (fun initial ->
                  each (by 5 2 12) (fun rise -> [ (fun () -> work_heater ~power ~mass ~initial ~finish:(initial + rise) ~capacity:water) ])))) );
    ( "melt_and_warm",
      each (ints 2 10) (fun mass -> each (by 5 2 15) (fun finish -> [ (fun () -> work_thaw ~mass ~ice_at:0 ~finish ~latent:ice_latent ~capacity:water) ])) );
    ( "rail_growth",
      each metals_offered (fun (_, millionths) ->
          each (by 10 1 10) (fun length ->
              each (by 5 1 4) (fun initial -> each (by 5 2 8) (fun rise -> [ (fun () -> work_rail ~length ~initial ~millionths ~finish:(initial + rise)) ])))) );
    ( "block_in_water",
      each block_capacities (fun block_capacity ->
          each (ints 2 9) (fun heavy ->
              each (by 50 2 6) (fun hot ->
                  each (ints 2 6) (fun wet ->
                      each (by 5 2 6) (fun cold -> [ (fun () -> work_block ~heavy ~hot ~wet ~cold ~block_capacity ~water_capacity:water) ]))))) );
    ( "ice_in_water",
      each drink_waters (fun wet ->
          each drink_ices (fun ice ->
              each drink_temperatures (fun warm ->
                  [ (fun () -> work_drink ~ice ~ice_at:0 ~wet ~warm ~to_melt:ice_latent ~to_warm:joules_to_warm_a_gram) ]))) );
    ( "kettle_efficiency",
      each kettle_powers (fun power ->
          each (ints 1 3) (fun mass ->
              each (by 5 2 5) (fun initial ->
                  each [ 80; 90; 100 ] (fun finish ->
                      each (by 10 1 12) (fun more ->
                          let taken =
                            whole "the time of the kettle" (plus (kettle_without_loss ~power ~mass ~initial ~finish ~capacity:water) (of_int more))
                          in
                          [ (fun () -> work_kettle ~power ~taken ~mass ~initial ~finish ~capacity:water) ]))))) ) ]

(* How many combinations of each kind are asked and how many are turned
   away. *)
let combinations_counted =
  [ ("celsius_to_fahrenheit", (23, 1)); ("fahrenheit_to_celsius", (23, 1)); ("heat_to_warm", (3240, 0)); ("temperature_reached", (3240, 0));
    ("heat_for_change", (57, 0)); ("latent_heat_found", (342, 0)); ("water_mixed", (1400, 200)); ("heater_time", (1584, 0)); ("melt_and_warm", (126, 0));
    ("rail_growth", (1120, 0)); ("block_in_water", (1501, 499)); ("ice_in_water", (314, 1)); ("kettle_efficiency", (1296, 0)) ]

(* The kinds whose numbers may be below zero: a temperature on a scale. *)
let may_be_below_zero k = k = "celsius_to_fahrenheit" || k = "fahrenheit_to_celsius"

(* Two mistakes that are listed with one value, if there are any: those that
   bear on the numbers and do not come to the right answer. *)
let sharing right slips =
  let listed = List.filter_map (fun (name, slip) -> match slip with Some slip when slip <> right -> Some (name, slip) | _ -> None) slips in
  let rec go = function
    | [] -> None
    | (name, slip) :: rest -> (
        match List.find_opt (fun (_, other) -> other = slip) rest with Some (other, _) -> Some (name, other, slip) | None -> go rest)
  in
  go listed

(* The combinations of the drink that are asked. *)
let drinks_asked = ref []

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
              if not (may_be_below_zero k || positive right) then fail (Printf.sprintf "%s: a combination of its numbers has the answer %s" k (show right));
              (match sharing right slips with
               | Some (name, other, slip) -> fail (Printf.sprintf "%s: with some combination of its numbers %s and %s both give %s" k name other (show slip))
               | None -> ());
              List.iter
                (fun (name, slip) ->
                  match slip with
                  | Some slip when slip <> right ->
                      if not ((may_be_below_zero k || positive slip) && told_apart ~whole:(is_whole right) (worth right) (worth slip)) then
                        fail (Printf.sprintf "%s: with some combination of its numbers %s gives %s, too near the answer %s" k name (show slip) (show right))
                  | _ -> ())
                slips)
        workings;
      if List.assoc_opt k combinations_counted <> Some (!asked, !turned) then
        fail (Printf.sprintf "%s: %d combinations of its numbers are asked and %d are turned away" k !asked !turned))
    (combinations ());
  List.iter
    (fun wet ->
      List.iter
        (fun ice ->
          List.iter
            (fun warm ->
              match work_drink ~ice ~ice_at:0 ~wet ~warm ~to_melt:ice_latent ~to_warm:joules_to_warm_a_gram with
              | _ -> drinks_asked := Printf.sprintf "%d, %d, %d" ice wet warm :: !drinks_asked
              | exception Turned_away _ -> ())
            drink_temperatures)
        drink_ices)
    drink_waters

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
  expect "a number is read" (integer "36" = 36 && integer "0" = 0 && integer "-20" = -20);
  expect "a number with a point is read" (decimal "4.2" = fraction 21 5 && decimal "0.25" = fraction 1 4 && decimal "12.05" = fraction 241 20);
  List.iter (fun text -> expect ("this number with a point should be refused: " ^ text) (refused (fun () -> decimal text))) [ "4"; "4."; ".2"; "4.20"; "4.2.1"; "4.x"; "04.2"; "" ];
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
  expect "the whole number that a fraction is" (whole "it" (fraction 8 4) = 2 && refused (fun () -> whole "it" (fraction 8 3)));
  expect "workings that agree" (agreed "it" [ 3; 3; 3 ] = 3 && refused (fun () -> agreed "it" [ 3; 4 ]) && refused (fun () -> agreed "it" ([] : int list)));
  (* units *)
  expect "one unit at a time"
    (kilojoules_of_joules (of_int 4200) = fraction 21 5
    && joules_of_kilojoules (fraction 21 5) = of_int 4200
    && kilograms_of_grams (of_int 250) = fraction 1 4
    && minutes_of_seconds (of_int 90) = fraction 3 2
    && millimetres_of_metres (fraction 3 500) = of_int 6);
  (* solving *)
  expect "where a quantity takes a value"
    (where_it_is (fun x -> plus (times (of_int 3) x) (of_int 2)) (of_int 11) = of_int 3 && where_it_is (fun x -> over x (of_int 4)) (fraction 1 3) = fraction 4 3);
  expect "a quantity that does not change is refused" (refused (fun () -> where_it_is (fun _ -> of_int 3) (of_int 3)));
  expect "a quantity that does not change evenly is refused" (refused (fun () -> where_it_is (fun x -> times x x) (of_int 1)));
  (* the two scales: body heat is 37 degrees Celsius and 98.6 degrees
     Fahrenheit, and the two scales read the same at 40 degrees below zero *)
  let fahrenheit = { freezing = of_int 32; boiling = of_int 212 } in
  let to_fahrenheit reading = on_the_scale ~from:celsius_scale ~towards:fahrenheit (of_int reading) in
  let to_celsius reading = on_the_scale ~from:fahrenheit ~towards:celsius_scale (of_int reading) in
  expect "the fixed points of the two scales"
    (to_fahrenheit 0 = of_int 32 && to_fahrenheit 100 = of_int 212 && to_celsius 32 = nothing && to_celsius 212 = of_int 100
    && of_the_way fahrenheit (of_int 122) = fraction 1 2);
  expect "body heat, and 40 degrees below zero"
    (to_fahrenheit 37 = fraction 493 5 && to_fahrenheit (-40) = of_int (-40) && to_celsius (-40) = of_int (-40) && to_celsius 50 = of_int 10);
  expect "a scale that does not rise is refused" (refused (fun () -> of_the_way { freezing = one; boiling = one } one));
  expect "the steps of a working between the scales"
    (degrees_of_celsius fahrenheit (of_int 100) = of_int 180
    && celsius_of_degrees fahrenheit (of_int 180) = of_int 100
    && from_its_zero fahrenheit (of_int 180) = of_int 212
    && from_freezing fahrenheit (of_int 212) = of_int 180);
  expect "the readings offered on the two scales"
    (List.length celsius_offered = 23 && List.hd celsius_offered = -20 && List.mem 95 celsius_offered
    && (not (List.mem 0 celsius_offered || List.mem 100 celsius_offered))
    && List.length fahrenheit_offered = 23 && List.hd fahrenheit_offered = -4 && List.mem 203 fahrenheit_offered
    && (not (List.mem 32 fahrenheit_offered || List.mem 212 fahrenheit_offered))
    && (not (List.mem 1 fahrenheit_offered || List.mem (-1) fahrenheit_offered))
    && List.length fahrenheit_drawn = 24 && List.mem 32 fahrenheit_drawn);
  expect "20 degrees Celsius"
    (work_scales "celsius_to_fahrenheit" ~freezing:32 ~boiling:212 ~reading:20
    = (of_int 68, [ ("offset_forgotten", Some (of_int 36)); ("offset_misplaced", Some (fraction 468 5)); ("scale_upside_down", Some (fraction 388 9)) ]));
  expect "68 degrees Fahrenheit"
    (work_scales "fahrenheit_to_celsius" ~freezing:32 ~boiling:212 ~reading:68
    = (of_int 20, [ ("offset_forgotten", Some (fraction 340 9)); ("offset_misplaced", Some (fraction 52 9)); ("scale_upside_down", Some (fraction 324 5)) ]));
  expect "the fixed points are turned away on both scales"
    (List.for_all
       (fun (k, reading) -> match work_scales k ~freezing:32 ~boiling:212 ~reading with _ -> false | exception Turned_away reason -> reason = at_a_fixed_point)
       [ ("celsius_to_fahrenheit", 0); ("celsius_to_fahrenheit", 100); ("fahrenheit_to_celsius", 32); ("fahrenheit_to_celsius", 212) ]);
  (* at the freezing point the scale upside down is right: the degrees of
     nothing are nothing on both scales *)
  expect "the scale upside down at the freezing point"
    (let fahrenheit = { freezing = of_int 32; boiling = of_int 212 } in
     from_its_zero fahrenheit (celsius_of_degrees fahrenheit nothing) = of_int 32 && degrees_of_celsius fahrenheit (from_freezing fahrenheit (of_int 32)) = nothing);
  expect "20 degrees below zero"
    (work_scales "celsius_to_fahrenheit" ~freezing:32 ~boiling:212 ~reading:(-20)
    = (of_int (-4), [ ("offset_forgotten", Some (of_int (-36))); ("offset_misplaced", Some (fraction 108 5)); ("scale_upside_down", Some (fraction 188 9)) ]));
  (* heat: 2 kilograms of water warmed by 50 degrees take 420 kilojoules *)
  expect "the heat that a body takes in"
    (heat_taken (body_of 2 4200) ~from:(of_int 20) ~towards:(of_int 70) = of_int 420000
    && heat_taken (body_of 2 4200) ~from:(of_int 70) ~towards:(of_int 20) = of_int (-420000)
    && heat_taken { mass = fraction 1 2; capacity = fraction 21 5 } ~from:nothing ~towards:(fraction 5 3) = fraction 7 2);
  expect "a body without mass is refused" (refused (fun () -> heat_taken (body_of 0 4200) ~from:nothing ~towards:one));
  expect "heat counted out"
    (heat_counted_out ~kilograms:2 ~capacity:4200 ~degrees:50 = of_int 420000
    && heat_counted_out ~kilograms:0 ~capacity:4200 ~degrees:50 = nothing
    && heat_counted_out ~kilograms:3 ~capacity:390 ~degrees:0 = nothing
    && refused (fun () -> heat_counted_out ~kilograms:(-1) ~capacity:4200 ~degrees:5)
    && refused (fun () -> heat_counted_out ~kilograms:1 ~capacity:4200 ~degrees:(-5)));
  expect "the heat that melts a mass"
    (heat_to_change ~mass:(of_int 2) ~latent:(of_int 336) = of_int 672
    && heat_to_change ~mass:(fraction 1 4) ~latent:(of_int 2260) = of_int 565
    && refused (fun () -> heat_to_change ~mass:nothing ~latent:(of_int 336)));
  (* a kilogram of water at 20 degrees and a kilogram at 80 come to 50; three
     kilograms at 20 and one at 80 come to 35 *)
  expect "bodies that are put together"
    (settles [ (body_of 1 4200, of_int 20); (body_of 1 4200, of_int 80) ] = of_int 50
    && settles [ (body_of 3 4200, of_int 20); (body_of 1 4200, of_int 80) ] = of_int 35
    && settles [ (body_of 1 420, of_int 100); (body_of 1 4200, of_int 12) ] = of_int 20
    && settles ~besides:(of_int 4200) [ (body_of 1 4200, of_int 20) ] = of_int 19
    && refused (fun () -> settles []));
  expect "a heater of 2000 watts gives 42000 joules in 21 seconds"
    (seconds_giving ~watts:2000 (of_int 42000) = of_int 21 && refused (fun () -> seconds_giving ~watts:0 (of_int 42000)));
  expect "the mean of two temperatures" (mean_of 20 80 = of_int 50 && mean_of 15 50 = fraction 65 2);
  (* the forms, on exercises whose answers are known *)
  expect "3 kilograms of water from 20 to 30 degrees"
    (work_warm ~mass:3 ~capacity:4200 ~initial:20 ~finish:30
    = (of_int 126, [ ("final_temperature_used", Some (of_int 378)); ("unit_not_changed", Some (of_int 126000)) ]));
  expect "2 kilograms of copper from 10 to 15 degrees"
    (work_warm ~mass:2 ~capacity:390 ~initial:10 ~finish:15
    = (fraction 39 10, [ ("final_temperature_used", Some (fraction 117 10)); ("unit_not_changed", Some (of_int 3900)) ]));
  expect "a substance that is not warmed is refused" (refused (fun () -> work_warm ~mass:3 ~capacity:4200 ~initial:20 ~finish:20));
  expect "180000 joules given to 10 kilograms of aluminium at 15 degrees"
    (work_reached ~given:180000 ~mass:10 ~capacity:900 ~initial:15 = (of_int 35, [ ("rise_given", Some (of_int 20)); ("mass_forgotten", Some (of_int 215)) ]));
  expect "no heat given is refused" (refused (fun () -> work_reached ~given:0 ~mass:10 ~capacity:900 ~initial:15));
  expect "650 grams of lead are melted" (work_change ~grams:650 ~latent:25 = (fraction 65 4, [ ("grams_not_converted", Some (of_int 16250)) ]));
  expect "900 grams of water are boiled away" (work_change ~grams:900 ~latent:2260 = (of_int 2034, [ ("grams_not_converted", Some (of_int 2034000)) ]));
  expect "160 kilojoules melt 500 grams" (work_latent ~given:160 ~grams:500 = (of_int 320, [ ("grams_not_converted", Some (fraction 8 25)) ]));
  expect "3 kilograms of water at 20 degrees and 4 kilograms at 80"
    (work_mixed ~cool:3 ~low:20 ~warm:4 ~high:80 = (fraction 380 7, [ ("temperatures_averaged", Some (of_int 50)); ("masses_swapped", Some (fraction 320 7)) ]));
  expect "water of two equal masses is turned away"
    (match work_mixed ~cool:3 ~low:20 ~warm:3 ~high:80 with _ -> false | exception Turned_away reason -> reason = masses_equal);
  expect "the cooler water is named first" (refused (fun () -> work_mixed ~cool:3 ~low:80 ~warm:4 ~high:20));
  (* 8 kilograms at 10 degrees and 9 at 50: the mixture has 530/17 degrees
     and the mean, 30, is 2/53 of that less. 65 kilograms at 10 degrees and
     67 at 50: the mixture has 1000/33 degrees and the mean is one per cent
     less exactly; 50 kilograms and 51 are nearer, 8 and 9 at 30 and 50
     degrees are not *)
  expect "a mean that is near"
    (mixture ~cool:8 ~low:10 ~warm:9 ~high:50 = fraction 530 17
    && apart (mean_of 10 50) (fraction 530 17) = fraction 2 53
    && not (turned (fun () -> work_mixed ~cool:8 ~low:10 ~warm:9 ~high:50)));
  expect "a mean at one per cent exactly is refused"
    (mixture ~cool:65 ~low:10 ~warm:67 ~high:50 = fraction 1000 33
    && apart (mean_of 10 50) (fraction 1000 33) = fraction 1 100
    && (match work_mixed ~cool:65 ~low:10 ~warm:67 ~high:50 with _ -> false | exception Failure reason -> reason = mean_too_near)
    && (match work_mixed ~cool:50 ~low:10 ~warm:51 ~high:50 with _ -> false | exception Failure reason -> reason = mean_too_near)
    && apart (mean_of 30 50) (mixture ~cool:8 ~low:30 ~warm:9 ~high:50) = fraction 1 69
    && not (turned (fun () -> work_mixed ~cool:8 ~low:30 ~warm:9 ~high:50)));
  (* the combinations of the mixture: those of equal masses, and how near
     the mean of the others comes to the answer *)
  (let equal = ref 0 and nearest = ref one in
   List.iter
     (fun cool ->
       List.iter
         (fun warm ->
           List.iter
             (fun low ->
               List.iter
                 (fun high ->
                   match work_mixed ~cool ~low ~warm ~high with
                   | right, _ ->
                       let away = apart (mean_of low high) right in
                       if less away !nearest then nearest := away
                   | exception Turned_away _ -> incr equal)
                 (by 10 5 9))
             (by 5 2 6))
         (ints 2 9))
     (ints 2 9);
   expect
     (Printf.sprintf "of the mixtures %d are turned away for equal masses, and the nearest mean asked is %s away" !equal (show !nearest))
     (!equal = 200 && !nearest = fraction 1 69));
  expect "a heater of 2100 watts warms 3 kilograms of water from 15 to 65 degrees"
    (work_heater ~power:2100 ~mass:3 ~initial:15 ~finish:65 ~capacity:4200
    = (of_int 5, [ ("final_temperature_used", Some (fraction 13 2)); ("unit_not_changed", Some (of_int 300)) ]));
  expect "8 kilograms of ice become water at 10 degrees"
    (work_thaw ~mass:8 ~ice_at:0 ~finish:10 ~latent:336 ~capacity:4200
    = (of_int 3024, [ ("melting_forgotten", Some (of_int 336)); ("warming_forgotten", Some (of_int 2688)); ("units_mixed", Some (of_int 338688)) ]));
  (* water at 80 degrees: the heat that melts is the heat that warms *)
  expect "ice that becomes water at 80 degrees"
    (let right, slips = work_thaw ~mass:2 ~ice_at:0 ~finish:80 ~latent:336 ~capacity:4200 in
     right = of_int 1344 && sharing right slips = Some ("melting_forgotten", "warming_forgotten", of_int 672)
     && sharing (of_int 3024) (snd (work_thaw ~mass:8 ~ice_at:0 ~finish:10 ~latent:336 ~capacity:4200)) = None);
  expect "mistakes that share a value"
    (sharing one [ ("a", Some (of_int 2)); ("b", None); ("c", Some (of_int 2)) ] = Some ("a", "c", of_int 2)
    && sharing one [ ("a", Some one); ("b", Some one); ("c", Some (of_int 2)) ] = None
    && sharing one [ ("a", None); ("b", None) ] = None);
  expect "a rail of steel of 70 metres warmed from 20 to 45 degrees"
    (work_rail ~length:70 ~initial:20 ~millionths:12 ~finish:45
    = (of_int 21, [ ("final_temperature_used", Some (fraction 189 5)); ("unit_not_changed", Some (fraction 21 1000)) ]));
  expect "a block of 6 kilograms at 150 degrees in 3 kilograms of water at 10"
    (work_block ~heavy:6 ~hot:150 ~wet:3 ~cold:10 ~block_capacity:840 ~water_capacity:4200
    = (of_int 50, [ ("temperatures_averaged", Some (of_int 80)); ("capacities_ignored", Some (fraction 310 3)) ]));
  expect "a block and water of one mass are turned away"
    (match work_block ~heavy:2 ~hot:300 ~wet:2 ~cold:10 ~block_capacity:420 ~water_capacity:4200 with
    | _ -> false
    | exception Turned_away reason -> reason = same_mass);
  expect "a block that leaves the water above 80 degrees is turned away"
    (turned (fun () -> work_block ~heavy:9 ~hot:300 ~wet:2 ~cold:30 ~block_capacity:840 ~water_capacity:4200));
  expect "a block that is not hotter than the water is refused"
    (refused (fun () -> work_block ~heavy:6 ~hot:10 ~wet:3 ~cold:10 ~block_capacity:840 ~water_capacity:4200));
  (* 100 grams of ice in 400 grams of water at 30 degrees: 400 * 4.2 * 22
     joules are given up, 100 * 336 melt the ice and 100 * 4.2 * 8 warm it *)
  expect "100 grams of ice in 400 grams of water at 30 degrees"
    (work_drink ~ice:100 ~ice_at:0 ~wet:400 ~warm:30 ~to_melt:336 ~to_warm:(fraction 21 5)
    = (of_int 8, [ ("melting_forgotten", Some (of_int 24)); ("meltwater_forgotten", Some (of_int 10)) ]));
  expect "10 grams of ice in 250 grams of water at 35 degrees"
    (work_drink ~ice:10 ~ice_at:0 ~wet:250 ~warm:35 ~to_melt:336 ~to_warm:(fraction 21 5)
    = (fraction 795 26, [ ("melting_forgotten", Some (fraction 875 26)); ("meltwater_forgotten", Some (fraction 159 5)) ]));
  expect "ice that leaves the water at 0 degrees, or does not all melt, is turned away"
    (turned (fun () -> work_drink ~ice:50 ~ice_at:0 ~wet:200 ~warm:20 ~to_melt:336 ~to_warm:(fraction 21 5))
    && turned (fun () -> work_drink ~ice:100 ~ice_at:0 ~wet:200 ~warm:20 ~to_melt:336 ~to_warm:(fraction 21 5)));
  expect "a kettle of 2100 watts that takes 140 seconds for a kilogram from 15 to 80 degrees"
    (work_kettle ~power:2100 ~taken:140 ~mass:1 ~initial:15 ~finish:80 ~capacity:4200
     = (fraction 13 14, [ ("final_temperature_used", None); ("loss_given", Some (fraction 1 14)) ])
    && kettle_from_zero ~power:2100 ~taken:140 ~mass:1 ~finish:80 ~capacity:4200 = fraction 8 7
    && kettle_without_loss ~power:2100 ~mass:1 ~initial:15 ~finish:80 ~capacity:4200 = of_int 130);
  expect "a kettle that gives half its energy to the water"
    (work_kettle ~power:2100 ~taken:240 ~mass:1 ~initial:20 ~finish:80 ~capacity:4200
    = (fraction 1 2, [ ("final_temperature_used", Some (fraction 2 3)); ("loss_given", Some (fraction 1 2)) ]));
  expect "a kettle that gives the water more than it uses is refused"
    (refused (fun () -> work_kettle ~power:2100 ~taken:130 ~mass:1 ~initial:15 ~finish:80 ~capacity:4200));
  (* the kettles that give half their energy to the water *)
  (let halves = ref [] in
   List.iter
     (fun power ->
       List.iter
         (fun mass ->
           List.iter
             (fun initial ->
               List.iter
                 (fun finish ->
                   List.iter
                     (fun more ->
                       let taken = whole "the time" (plus (kettle_without_loss ~power ~mass ~initial ~finish ~capacity:water) (of_int more)) in
                       if fst (work_kettle ~power ~taken ~mass ~initial ~finish ~capacity:water) = fraction 1 2 then
                         halves := (power, mass, initial, finish, more) :: !halves)
                     (by 10 1 12))
                 [ 80; 90; 100 ])
             (by 5 2 5))
         (ints 1 3))
     kettle_powers;
   expect "two kettles give half their energy to the water"
     (List.sort compare !halves = [ (2100, 1, 20, 80, 120); (2100, 1, 25, 80, 110) ]));
  (* reading *)
  expect "the fields of a sentence" (fields "a [`#`] b [`@`] c [`~`]?" "a [`3`] b [`-12`] c [`4.2`]?" = [ "3"; "-12"; "4.2" ]);
  expect "the numbers of a sentence" (numbers "a [`#`] b [`@`] c [`@`]?" "a [`3`] b [`-12`] c [`7`]?" = [ 3; -12; 7 ]);
  List.iter
    (fun prompt -> expect ("this sentence should be refused: " ^ prompt) (refused (fun () -> numbers "a [`#`] b [`@`] c." prompt)))
    [ "a [`3`] b [`1`] c"; "a [`3`] b [`2`] c.."; "a [`3`] b [`02`] c."; "a [`3`] b [`x`] c."; " a [`3`] b [`2`] c."; "a [`-3`] b [`2`] c."; "a [`3`] b [`-0`] c.";
      "a [`3`] b [`2`] cx"; "a [`3`] b [`\\frac{1}{2}`] c."; "a [`3`] b [`2.5`] c." ];
  expect "a whole number is no number with a point" (refused (fun () -> fields "a [`~`]." "a [`4`]."));
  expect "one wording of several"
    (one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "b [`7`]." = ("that", [ 7 ])
    && refused (fun () -> one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "c [`7`].")
    && refused (fun () -> one_wording [ ("this", "a [`#`]."); ("that", "a [`#`].") ] "a [`7`]."));
  expect "a unit after its number" (unit_after ~plural:false "kilogram" = "kilogram" && unit_after ~plural:true "kilogram" = "kilograms");
  expect "a plural after the number 1"
    (plural_after_one "It takes [`1`] kilograms."
    && plural_after_one "[`21`] grams, [`-1`] degrees."
    && (not (plural_after_one "It takes [`1`] kilogram of [`11`] metres."))
    && (not (plural_after_one "[`21`] grams and [`10`] degrees"))
    && not (plural_after_one "nothing"));
  expect "the whole numbers between two" (ints 3 6 = [ 3; 4; 5; 6 ] && ints 4 4 = [ 4 ] && by 50 2 4 = [ 100; 150; 200 ] && by 5 (-1) 1 = [ -5; 0; 5 ]);
  expect "names" (pair_name 2 9 = "2 and 9" && named "water" 4200 = "water with 4200");
  (* what WeBWorK tells apart *)
  expect "1% away is not enough" (not (told_apart ~whole:false 100.0 101.0));
  expect "more than 1% away is" (told_apart ~whole:false 100.0 101.1 && told_apart ~whole:false 12.5 (-12.5));
  expect "a whole answer and another number" (told_apart ~whole:true 100.0 100.5 && told_apart ~whole:true 0.0 3.0 && told_apart ~whole:true (-4.0) (-36.0));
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
   every drink to come up, and the kettles that give half their energy. *)
let questions_at = function 1 -> 8000 | 2 -> 8000 | _ -> 24000
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ("offset_forgotten", "leaves the 32 of the Fahrenheit scale out");
    ("offset_misplaced", "adds the 32 before multiplying, or takes it away after dividing");
    ("scale_upside_down", "multiplies by 5/9 where 9/5 is wanted, or the other way round");
    ("final_temperature_used", "uses the temperature reached where the rise in temperature is wanted");
    ("unit_not_changed", "leaves the answer in the unit of the working: joules, seconds or metres");
    ("rise_given", "gives the rise in temperature, not the temperature reached"); ("mass_forgotten", "leaves the mass out");
    ("grams_not_converted", "uses a mass in grams as if it were in kilograms"); ("temperatures_averaged", "takes the mean of the two temperatures");
    ("masses_swapped", "weighs each temperature by the mass of the other body"); ("melting_forgotten", "leaves out the heat that melts the ice");
    ("warming_forgotten", "leaves out the heat that warms the water"); ("units_mixed", "adds a heat in joules to a heat in kilojoules");
    ("capacities_ignored", "weighs the temperatures by the masses alone, as if both bodies had the same heat capacity");
    ("meltwater_forgotten", "does not warm the melted ice"); ("loss_given", "gives the share of the energy that is lost") ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* The kinds, their prices, the mistakes that bear on them, and the type of
   their answers (a whole number, a fraction below 1 that is not whole, or a
   number that is whole in some questions and a fraction in others). Every
   answer but a temperature on a scale is positive. *)
type shape = Whole | Fraction | Whole_or_fraction

let kinds =
  let scales = [ "offset_forgotten"; "offset_misplaced"; "scale_upside_down" ] in
  [ ("celsius_to_fahrenheit", 1, scales, Whole); ("fahrenheit_to_celsius", 1, scales, Whole);
    ("heat_to_warm", 1, [ "final_temperature_used"; "unit_not_changed" ], Whole_or_fraction); ("temperature_reached", 1, [ "rise_given"; "mass_forgotten" ], Whole);
    ("heat_for_change", 1, [ "grams_not_converted" ], Whole_or_fraction); ("latent_heat_found", 1, [ "grams_not_converted" ], Whole);
    ("water_mixed", 2, [ "temperatures_averaged"; "masses_swapped" ], Whole_or_fraction);
    ("heater_time", 2, [ "final_temperature_used"; "unit_not_changed" ], Whole_or_fraction);
    ("melt_and_warm", 2, [ "melting_forgotten"; "warming_forgotten"; "units_mixed" ], Whole);
    ("rail_growth", 2, [ "final_temperature_used"; "unit_not_changed" ], Whole_or_fraction);
    ("block_in_water", 3, [ "temperatures_averaged"; "capacities_ignored" ], Whole_or_fraction);
    ("ice_in_water", 3, [ "melting_forgotten"; "meltwater_forgotten" ], Whole_or_fraction);
    ("kettle_efficiency", 3, [ "final_temperature_used"; "loss_given" ], Fraction) ]

let lookup k = List.find_opt (fun (name, _, _, _) -> name = k) kinds

(* The members of a list that are in another, in the order of the first. *)
let those_of all some = List.filter (fun name -> List.mem name some) all

(* The mistakes that some question of a kind has listed. *)
let listed : (string * string, unit) Hashtbl.t = Hashtbl.create 64

let examine k p (q : Rhema_engine.question) =
  let bearing, shape = match lookup k with Some (_, _, bearing, shape) -> (bearing, shape) | None -> ([], Whole) in
  let sound value = may_be_below_zero k || positive value in
  if plural_after_one p then fail (Printf.sprintf "%s: a unit is in the plural after the number 1, in %S" k p);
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
          if not (sound got) then fail (Printf.sprintf "%s: the answer %s is not a positive number, for %S" k (show got) p);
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
                          if not (sound given) then fail (Printf.sprintf "%s: %s gives %s, which is not positive, for %S" k m.mistake (show given) p);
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
  if List.length said <> 16 then fail "the header speaks of sixteen mistakes";
  if List.length kinds <> 13 then fail "thirteen kinds are expected";
  let base = load_file "heat.rhm" in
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
  let with_numbers table = List.map (fun (name, n) -> named name n) table in
  let sorts =
    List.filter_map
      (fun (k, _, _, shape) -> if shape = Whole_or_fraction then Some (k ^ ": the answer is", [ "a whole number"; "a fraction" ]) else None)
      kinds
  in
  let warming k =
    [ (k ^ ": substance", with_numbers substances_offered); (k ^ ": mass", alone (ints 2 10)); (k ^ ": temperature at first", alone (by 5 2 6));
      (k ^ ": rise", alone (by 5 1 12)) ]
  in
  let water_alone = alone [ water ] in
  let choices =
    [ ("the scales: water freezes at", alone [ fst fahrenheit_points ]); ("the scales: water boils at", alone [ snd fahrenheit_points ]);
      ("celsius_to_fahrenheit: reading", alone celsius_offered); ("fahrenheit_to_celsius: reading", alone fahrenheit_offered);
 ]
    @ warming "heat_to_warm" @ warming "temperature_reached"
    @ [ ("heat_for_change: what is changed", [ "ice at 0 degrees with 336"; "water at 100 degrees with 2260"; "lead with 25" ]);
        ( "heat_for_change: what and how many grams",
          List.concat_map (fun (subject, _) -> List.map (fun grams -> named subject grams) (by 50 1 19)) changes_offered );
        ("latent_heat_found: grams", alone (by 50 1 19)); ("latent_heat_found: latent heat", alone (by 20 3 20));
        ("water_mixed: masses", pairs (ints 2 9) (ints 2 9) (fun cool warm -> cool <> warm)); ("water_mixed: temperature of the cool water", alone (by 5 2 6));
        ("water_mixed: temperature of the warm water", alone (by 10 5 9));
        ("water_mixed: the mean of the two temperatures is away from the answer by", [ "more than 2%"; "2% at most" ]);
        ("heater_time: power", alone heater_powers); ("heater_time: mass", alone (ints 2 10)); ("heater_time: temperature at first", alone (by 5 2 5));
        ("heater_time: rise", alone (by 5 2 12)); ("heater_time: heat capacity of water", water_alone); ("melt_and_warm: mass", alone (ints 2 10));
        ("melt_and_warm: temperature of the ice", [ "0" ]); ("melt_and_warm: temperature of the water", alone (by 5 2 15));
        ("melt_and_warm: latent heat", alone [ ice_latent ]); ("melt_and_warm: heat capacity of water", water_alone);
        ("rail_growth: metal", with_numbers metals_offered); ("rail_growth: length", alone (by 10 1 10)); ("rail_growth: temperature at first", alone (by 5 1 4));
        ("rail_growth: rise", alone (by 5 2 8)); ("block_in_water: masses of the block and of the water", pairs (ints 2 9) (ints 2 6) (fun heavy wet -> heavy <> wet));
        ("block_in_water: temperature of the block", alone (by 50 2 6));
        ("block_in_water: temperature of the water", alone (by 5 2 6)); ("block_in_water: heat capacity of the block", alone block_capacities);
        ("block_in_water: heat capacity of water", water_alone);
        ("block_in_water: the water ends", [ "at 80 degrees"; "above 75 degrees"; "at 75 degrees or less" ]);
        ("ice_in_water: temperature of the ice", [ "0" ]); ("ice_in_water: joules to melt a gram", alone [ ice_latent ]);
        ("ice_in_water: joules to warm a gram by a degree", [ "4.2" ]); ("ice_in_water: ice, water and temperature", !drinks_asked);
        ("kettle_efficiency: power", alone kettle_powers); ("kettle_efficiency: mass", alone (ints 1 3));
        ("kettle_efficiency: temperature at first", alone (by 5 2 5)); ("kettle_efficiency: temperature at the end", alone [ 80; 90; 100 ]);
        ("kettle_efficiency: heat capacity of water", water_alone); ("kettle_efficiency: seconds more than without loss", alone (by 10 1 12));
        ("kettle_efficiency: the energy that goes into the water is", [ "half, as much as is lost"; "another share" ]);
        ( "kettle_efficiency: the degrees counted from zero give",
          [ "a share below 1, which is listed"; "1 exactly, which is not listed"; "more than 1, which is not listed" ] ) ]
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
  if !failures = 0 then print_endline "Rhema heat tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d heat test(s) failed." !failures);
    exit 1
  end
