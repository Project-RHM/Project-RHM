(* Independent checks for fluids.rhm. Nothing here uses the grammar's
   formulas: neither 10 d h, nor the ratio of two areas or of two squares,
   nor the ratio of two densities, nor 1000 W / (W - W'), nor V (1000 - d).
   Every question is matched against the whole sentence of its form, each
   number in the sentence is read from its place (the constants too: the
   newtons that a kilogram weighs, the density of a liquid, the density of
   water, the pressure of the air, the kilogram that a litre of water
   holds), and the answer is found again from the physics, in exact
   fractions:

   - things that come one after another are counted out, one at a time: the
     kilograms in the cubic metres of a tank, the newtons of the kilograms
     of a crate, the newtons on the square metres of a wall, the weight of
     the liquid that stands on one square metre, a metre of depth at a time,
     the cubic centimetres that a piston moves, a centimetre at a time;
   - a pressure is the force that every unit of an area takes, so that the
     units of the area make up the force; the pressure is the same under
     both pistons of a press, and the liquid that leaves one cylinder is the
     liquid that enters the other;
   - a body in a liquid is pushed up by the weight of the liquid whose room
     it takes, and a body at rest is one on which the forces come to
     nothing: the pull in a string, the share of a block that is under the
     surface and the load of a raft are the numbers at which they do;
   - two columns of liquid balance where they give one pressure at their
     feet;
   - one unit is changed at a time: a thousand pascals in a kilopascal, a
     hundred centimetres in a metre.

   An unknown is not taken from a formula: the quantity that depends on it
   is tried at 0 and at 1, the place where it has the value wanted is found
   from those two, the value there is seen to be the one wanted, and a
   little further the quantity is seen to have moved on evenly. What a
   question does not state (the newtons that a kilogram weighs where only
   weights or only masses are compared, the volume of a block) is given two
   different values, and both must lead to the same answer. The engine's
   answer must be the very fraction found. Form by form:

   - density_found: the grams in every cubic centimetre, such that the
     cubic centimetres of the block make up its mass. The mistake
     ratio_inverted gives the cubic centimetres for every gram. The
     promises: the mass and the volume are not one number; the density is
     half a gram to 20 grams for every cubic centimetre (both ends are
     asked).
   - liquid_mass: the kilograms are counted out, a cubic metre at a time.
     The mistake divided_for_multiplied shares the density over the cubic
     metres.
   - pressure_found: the weight of the crate is counted out, a kilogram at
     a time; the pressure is what every square metre of the base takes of
     it. The mistake multiplied_for_divided puts the whole weight on every
     square metre and adds that up, and gravity_forgotten does the right
     working with a kilogram taken for a newton. The promise: the crate has
     20 to 600 kilograms.
   - force_found: the force is counted out, a square metre at a time. The
     mistake divided_for_multiplied shares the pressure over the square
     metres. The two mistakes of the crate are not listed here, and this
     one is not listed for the crate.
   - liquid_pressure: on one square metre stands a column of the liquid;
     every metre of its depth is a cubic metre, whose weight presses on
     that square metre; the pascals are added up metre by metre and changed
     into kilopascals. The mistake gravity_forgotten takes a kilogram for a
     newton, and pascals_kept stops at the pascals.
   - pressure_under_surface: the pressure of the air and that of the
     column, both in pascals, and then in kilopascals. The mistake
     atmosphere_forgotten gives the column alone, and units_mixed adds the
     number of pascals of the column to the number of kilopascals of the
     air.
   - depth_for_pressure: the tank is gone down a metre at a time until the
     pressure is the one asked; it is met at a whole number of metres. The
     mistake atmosphere_forgotten gives the depth at which the liquid alone
     has that pressure; units_mixed is not listed.
   - press_force: the pressure under the small piston, what every square
     centimetre of it takes of the push; the force on the large piston is
     counted out, a square centimetre at a time. The mistake ratio_inverted
     does the same with the two pistons exchanged. The force is larger than
     the push.
   - press_rise: the cubic centimetres that the small piston moves are
     counted out, a centimetre at a time; the large piston rises until its
     cylinder has taken them in. The mistake ratio_inverted as above. The
     promise: the large piston moves the shorter way.
   - pull_under_water: the weight of the stone, counted out; the upthrust,
     the weight of the water of its litres, counted out; the pull at which
     the three forces come to nothing. The mistake gravity_forgotten does
     the same with a kilogram taken for a newton, upthrust_forgotten leaves
     the upthrust out of the balance, and upthrust_given gives the upthrust.
     Where the stone is twice as dense as water the upthrust is the pull,
     and that mistake is not listed: exactly there. The promises: the stone
     is at least twice as dense as water (twice is asked); no two mistakes
     that are listed give one number, which they would for a stone of 22
     kilograms and 2 litres (the kilograms taken for newtons give 20, and
     so does the upthrust): that stone is not asked.
   - share_under_surface: the share of the block at which the weight of the
     liquid pushed aside is the weight of the block, whatever the volume of
     the block and whatever a kilogram weighs. The mistake above_given
     gives the rest of the block. Where half the block is under the surface
     the two are one, and the mistake is not listed: exactly there. The
     promises: the wood has 300 to 650 kilograms in a cubic metre, and it
     floats. The answer is a fraction between 0 and 1. All 32 pairs of a
     liquid and a wood come up.
   - balancing_column: the height at which the other liquid gives, at its
     foot, the pressure that the water gives at its own, whatever a
     kilogram weighs. The mistake direct_proportion finds the same balance
     with the two densities exchanged. The denser liquid stands lower.
   - press_diameters: each round piston is measured as a polygon with its
     corners on the rim, the same corners for both pistons, so that the two
     polygons take the same share of their two discs; the area of a polygon
     is found by the surveyor's rule from the corners; the pressure is the
     same under both. Two different polygons, of eight and of twelve
     corners, must give the same force. The mistake ratio_inverted does the
     same with the two pistons exchanged, and not_squared lets every
     centimetre of the diameters take the same force. All 25 pairs of
     diameters come up.
   - density_by_weighing: the stone loses under water the weight of the
     water whose room it takes: that gives its volume; its weight in air
     gives its mass; its density is the kilograms that every cubic metre of
     it holds. A kilogram is given two weights. The mistake weights_divided
     takes the weight in water for the loss, and loss_over_weight exchanges
     the weight in air and the loss. Where the stone is twice as dense as
     water it weighs under water what it loses, and the first is not
     listed: exactly there. The promises: the stone is 3/2 to 8 times as
     dense as water (both ends are asked); the unit is in the singular
     after 1 newton and nowhere else. All 140 pairs of weights come up.
   - raft_load: the load at which the raft and its load weigh what the
     water of the raft's volume weighs, whatever a kilogram weighs. The
     mistake own_weight_forgotten finds the same balance without the raft,
     and raft_mass_given gives the mass of the raft, counted out. Where the
     wood is half as dense as water the raft carries its own mass, and the
     last is not listed: exactly there. All 72 pairs of a volume and a wood
     come up.

   No prompt has a unit in the plural after the number 1.

   Besides the answers: the mistakes that bear on a question are listed, in
   the order of their declarations, each with the value found here,
   described in the words of the header's list, and far enough from the
   right answer for WeBWorK's grading (one part in a thousand) not to take
   it for right: more than 1% away, or, where the right answer is a whole
   number, which the engine has graded more tightly, a different number
   more than 0.2% away below 1000; a mistake that comes to the right answer
   is left out, and no other; no two mistakes that are listed on a question
   give one number; each of the sixteen mistakes is listed on some question
   of each kind it bears on. That distance is not left to the questions
   that happen to be drawn: every combination of numbers of every form is
   worked through (6537 in all), the number of combinations that are asked
   and that are turned away is fixed for each kind, and each mistake of
   each is looked at. Each kind appears at its price alone and spends its
   budget; a budget outside 1..3 gives no question; the budget the grammar
   sets itself is the middle price; and the numbers each form is asked with
   are exactly those the grammar offers, none missing and none more. The
   ranges, the liquids with their densities and the descriptions are the
   only things taken from the grammar, and the densities only to say what
   is offered: the working uses what the question prints. The weights are
   not looked at.

   The working of this file is itself tried first: the fractions, the
   reading of a sentence, and the physics against textbook exercises whose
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
let is_whole a = a.bottom = 1
let worth a = float_of_int a.top /. float_of_int a.bottom
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom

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
let pascals_in_a_kilopascal = of_int 1000
let centimetres_in_a_metre = of_int 100
let kilopascals_of_pascals pascals = over pascals pascals_in_a_kilopascal
let pascals_of_kilopascals kilopascals = times kilopascals pascals_in_a_kilopascal
let metres_of_centimetres centimetres = over centimetres centimetres_in_a_metre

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

(* ---- Counting out ----------------------------------------------------------------- *)

(* What so many things come to, each of which brings the same: counted out,
   one thing at a time. *)
let so_many count each =
  if count < 0 then failwith "a number of things below nothing";
  let sum = ref nothing in
  for _thing = 1 to count do
    sum := plus !sum each
  done;
  !sum

(* What every one of so many things takes of a whole that they make up
   together. *)
let shared_over count the_whole =
  if count <= 0 then failwith "nothing to share over";
  where_it_is (fun share -> so_many count share) the_whole

(* ---- Weight and pressure ------------------------------------------------------------ *)

(* The weight, in newtons, of whole kilograms, where a kilogram weighs so
   many newtons: counted out. *)
let weight_of ~kilogram_weighs kilograms =
  if not (positive kilogram_weighs) then failwith "a kilogram without weight";
  so_many kilograms kilogram_weighs

(* The same for any mass. *)
let weight_of_mass ~kilogram_weighs mass =
  if not (positive kilogram_weighs) then failwith "a kilogram without weight";
  times mass kilogram_weighs

(* The pressure, in pascals, that a liquid alone gives so many whole metres
   below its surface. On one square metre stands a column of the liquid;
   every metre of its depth is a cubic metre, which holds the kilograms of
   the density, and their weight presses on that square metre. *)
let column_pascals ~density ~kilogram_weighs ~metres =
  if density <= 0 then failwith "a liquid without density";
  so_many metres (weight_of ~kilogram_weighs density)

(* The same at any depth, in metres: the column is the metres of its depth
   times a column of one metre. *)
let liquid_pascals ~density ~kilogram_weighs depth = times depth (column_pascals ~density ~kilogram_weighs ~metres:1)

(* The force on an area under a pressure that presses, on another area, with
   a given force: the pressure is what every unit of the one area takes of
   the force, and every unit of the other takes as much. *)
let force_by_pressure ~pressed_area ~pushed ~other_area =
  if not (positive pressed_area && positive other_area) then failwith "a piston without area";
  let pressure = where_it_is (fun pressure -> times pressure pressed_area) pushed in
  times pressure other_area

(* What a question does not state, in two ways: the newtons that a kilogram
   weighs, and the cubic metres of a block. *)
let some_weights = [ of_int 10; fraction 49 5 ]
let some_volumes = [ one; fraction 3 40 ]

(* ---- Round pistons ------------------------------------------------------------------ *)

(* Corners on the rim of a disc of radius 1, in the order in which they are
   met going round it once: each is as far as 1 from the centre. *)
let rim corners =
  List.map
    (fun ((x, y) as corner) ->
      if plus (times x x) (times y y) <> one then failwith "a corner that is not on the rim";
      corner)
    corners

let eight_corners =
  let a = fraction 3 5 and b = fraction 4 5 and o = nothing and back n = minus nothing n in
  rim [ (one, o); (a, b); (o, one); (back a, b); (back one, o); (back a, back b); (o, back one); (a, back b) ]

let twelve_corners =
  let a = fraction 5 13 and b = fraction 12 13 and o = nothing and back n = minus nothing n in
  rim
    [ (one, o); (b, a); (a, b); (o, one); (back a, b); (back b, a); (back one, o); (back b, back a); (back a, back b); (o, back one); (a, back b); (b, back a) ]

(* The area of the polygon that has such corners on the rim of a disc of a
   given diameter, by the surveyor's rule: the triangles between the centre
   and two corners that follow each other are added up. Every triangle must
   lie the same way round. *)
let polygon_area ~diameter corners =
  if not (positive diameter) then failwith "a piston without width";
  let radius = over diameter (of_int 2) in
  let placed = List.map (fun (x, y) -> (times radius x, times radius y)) corners in
  match placed with
  | [] | [ _ ] | [ _; _ ] -> failwith "a polygon of fewer than three corners"
  | first :: _ ->
      let rec doubled = function
        | (x1, y1) :: ((x2, y2) :: _ as rest) ->
            let triangle = minus (times x1 y2) (times x2 y1) in
            if not (positive triangle) then failwith "the corners do not go round the rim once";
            plus triangle (doubled rest)
        | _ -> nothing
      in
      over (doubled (placed @ [ first ])) (of_int 2)

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

(* A sentence is written here with # where a whole number stands that is not
   below zero. What stands in those places of a prompt that is the sentence
   from end to end. *)
let fields sentence prompt =
  let buffer = Buffer.create 256 and count = ref 0 in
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
          incr count;
          Buffer.add_string buffer "\\([0-9]+\\)"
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

(* The constants that the questions print. *)
let note_weight g = note_number "the constants: newtons that a kilogram weighs" g
let note_water water = note_number "the constants: density of water" water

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

(* The liquids with their densities, in kilograms per cubic metre; those
   that a column of water is balanced with are the liquids other than
   water. *)
let liquids_offered = [ ("water", 1000); ("olive oil", 900); ("paraffin", 800); ("brine", 1200) ]
let others_offered = List.filter (fun (name, _) -> name <> "water") liquids_offered

(* ---- Price 1 ---------------------------------------------------------------- *)

let density_sentence = "A block of [`#`] cubic centimetres has a mass of [`#`] grams. Find its density, in grams per cubic centimetre."

let one_number = "the mass and the volume are one number"
let lightest = fraction 1 2
let heaviest = of_int 20

(* The right answer and what each mistake makes of it. *)
let work_density ~room ~grams =
  if room <= 0 || grams <= 0 then failwith "a block without room or without mass";
  if grams = room then turn_away one_number;
  (* the grams in every cubic centimetre *)
  let right = shared_over room (of_int grams) in
  if less right lightest then turn_away "the block has less than half a gram in a cubic centimetre";
  if less heaviest right then turn_away "the block has more than 20 grams in a cubic centimetre";
  (* the cubic centimetres for every gram *)
  let turned_over = shared_over grams (of_int room) in
  if times right turned_over <> one then failwith "the two ratios are not each other turned over";
  (right, [ ("ratio_inverted", Some turned_over) ])

let examine_density prompt =
  match numbers density_sentence prompt with
  | [ room; grams ] ->
      note_number "density_found: cubic centimetres" room;
      note_number "density_found: grams" grams;
      let ((right, _) as found) = work_density ~room ~grams in
      note "density_found: every cubic centimetre holds"
        (if right = lightest then "half a gram" else if right = heaviest then "20 grams" else "something between");
      found
  | _ -> failwith "two fields were expected"

(* The four wordings of the tank, by its liquid. *)
let tank_sentences =
  List.map
    (fun (liquid, _) ->
      ( liquid,
        Printf.sprintf "A tank holds [`#`] cubic metres of %s, whose density is [`#`] kilograms per cubic metre. Find the mass of the %s, in kilograms." liquid
          liquid ))
    liquids_offered

let work_tank ~room ~density =
  if room <= 0 || density <= 0 then failwith "a tank without room or a liquid without density";
  (* every cubic metre holds the kilograms of the density *)
  (so_many room (of_int density), [ (* the density shared over the cubic metres *) ("divided_for_multiplied", Some (shared_over room (of_int density))) ])

let examine_tank prompt =
  match one_wording tank_sentences prompt with
  | liquid, [ room; density ] ->
      note "liquid_mass: liquid" (named liquid density);
      note_number "liquid_mass: cubic metres" room;
      work_tank ~room ~density
  | _ -> failwith "two fields were expected"

let crate_sentence =
  "A crate of [`#`] kilograms stands on a floor on a base of [`#`] square metres. Take a kilogram to weigh [`#`] newtons. Find the pressure of the crate on the floor, in pascals."

let work_crate ~mass ~base ~kilogram_weighs =
  if base <= 0 then failwith "a crate without a base";
  if mass < 20 || mass > 600 then turn_away "the crate has less than 20 or more than 600 kilograms";
  (* what every square metre of the base takes of the weight *)
  let pressure ~kilogram_weighs = shared_over base (weight_of ~kilogram_weighs mass) in
  ( pressure ~kilogram_weighs:(of_int kilogram_weighs),
    [ (* the whole weight on every square metre, added up *)
      ("multiplied_for_divided", Some (so_many base (weight_of ~kilogram_weighs:(of_int kilogram_weighs) mass)));
      (* a kilogram taken for a newton *)
      ("gravity_forgotten", Some (pressure ~kilogram_weighs:one)) ] )

let examine_crate prompt =
  match numbers crate_sentence prompt with
  | [ mass; base; g ] ->
      note_number "pressure_found: kilograms" mass;
      note_number "pressure_found: square metres" base;
      note_weight g;
      work_crate ~mass ~base ~kilogram_weighs:g
  | _ -> failwith "three fields were expected"

let wall_sentence =
  "The wind presses on a wall of [`#`] square metres with a pressure of [`#`] pascals. Find the force of the wind on the wall, in newtons."

let work_wall ~base ~pressed =
  if base <= 0 || pressed <= 0 then failwith "a wall without area or a wind without pressure";
  (* every square metre takes the newtons of the pressure *)
  (so_many base (of_int pressed), [ (* the pressure shared over the square metres *) ("divided_for_multiplied", Some (shared_over base (of_int pressed))) ])

let examine_wall prompt =
  match numbers wall_sentence prompt with
  | [ base; pressed ] ->
      note_number "force_found: square metres" base;
      note_number "force_found: pascals" pressed;
      work_wall ~base ~pressed
  | _ -> failwith "two fields were expected"

(* The four wordings of the depth, by its liquid. *)
let depth_sentences =
  List.map
    (fun (liquid, _) ->
      ( liquid,
        Printf.sprintf
          "Find the pressure that the %s alone gives [`#`] metres below its surface, in kilopascals. The density of %s is [`#`] kilograms per cubic metre. Take a kilogram to weigh [`#`] newtons."
          liquid liquid ))
    liquids_offered

let work_depth ~deep ~density ~kilogram_weighs =
  if deep <= 0 then failwith "no depth";
  let pascals ~kilogram_weighs = column_pascals ~density ~kilogram_weighs ~metres:deep in
  let kept = pascals ~kilogram_weighs:(of_int kilogram_weighs) in
  ( kilopascals_of_pascals kept,
    [ (* a kilogram taken for a newton *) ("gravity_forgotten", Some (kilopascals_of_pascals (pascals ~kilogram_weighs:one))); ("pascals_kept", Some kept) ] )

let examine_depth prompt =
  match one_wording depth_sentences prompt with
  | liquid, [ deep; density; g ] ->
      note "liquid_pressure: liquid" (named liquid density);
      note_number "liquid_pressure: metres" deep;
      note_weight g;
      work_depth ~deep ~density ~kilogram_weighs:g
  | _ -> failwith "three fields were expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

(* The eight wordings of the open tank, by the kind and the liquid. *)
let open_sentences =
  List.concat_map
    (fun (liquid, _) ->
      let tank =
        Printf.sprintf
          "A deep tank that is open to the air holds %s of density [`#`] kilograms per cubic metre. The pressure of the air is [`#`] kilopascals. Take a kilogram to weigh [`#`] newtons."
          liquid
      in
      [ (("pressure_under_surface", liquid), tank ^ " Find the pressure [`#`] metres below the surface, in kilopascals.");
        (("depth_for_pressure", liquid), tank ^ " At what depth below the surface is the pressure [`#`] kilopascals? Give it in metres.") ])
    liquids_offered

(* The pressure, in kilopascals, so many whole metres below the surface of
   an open tank: the air presses on the surface, and the liquid above
   presses besides. *)
let pressure_below ~density ~air ~kilogram_weighs ~metres =
  if air <= 0 then failwith "no air above the tank";
  kilopascals_of_pascals (plus (pascals_of_kilopascals (of_int air)) (column_pascals ~density ~kilogram_weighs:(of_int kilogram_weighs) ~metres))

let work_open_pressure ~density ~air ~kilogram_weighs ~deep =
  if deep <= 0 then failwith "no depth";
  let column = column_pascals ~density ~kilogram_weighs:(of_int kilogram_weighs) ~metres:deep in
  ( pressure_below ~density ~air ~kilogram_weighs ~metres:deep,
    [ ("atmosphere_forgotten", Some (kilopascals_of_pascals column));
      (* the number of pascals of the one and the number of kilopascals of the other *)
      ("units_mixed", Some (plus (of_int air) column)) ] )

(* The deepest that a tank is gone down. *)
let bottom = 1000

let work_open_depth ~density ~air ~kilogram_weighs ~asked =
  (* down the tank, a metre at a time, until the pressure is the one asked *)
  let rec down metres =
    if metres > bottom then failwith "the pressure is not met in the tank";
    let here = pressure_below ~density ~air ~kilogram_weighs ~metres in
    if here = of_int asked then metres
    else if less (of_int asked) here then failwith "the pressure is not met at a whole number of metres"
    else down (metres + 1)
  in
  let deep = down 0 in
  if deep = 0 then failwith "the pressure is that of the air";
  ( of_int deep,
    [ (* the depth at which the liquid alone has the pressure *)
      ( "atmosphere_forgotten",
        Some (where_it_is (fun depth -> kilopascals_of_pascals (liquid_pascals ~density ~kilogram_weighs:(of_int kilogram_weighs) depth)) (of_int asked)) ) ] )

let examine_open k prompt =
  match one_wording open_sentences prompt with
  | (asked, liquid), [ density; air; g; last ] ->
      if asked <> k then failwith "the wording is that of the other kind";
      note (k ^ ": liquid") (named liquid density);
      note_number "the constants: kilopascals of the air" air;
      note_weight g;
      if k = "pressure_under_surface" then begin
        note_number (k ^ ": metres") last;
        work_open_pressure ~density ~air ~kilogram_weighs:g ~deep:last
      end
      else begin
        let ((right, _) as found) = work_open_depth ~density ~air ~kilogram_weighs:g ~asked:last in
        note_number (k ^ ": metres") (whole "the depth" right);
        found
      end
  | _ -> failwith "four fields were expected"

let press_sentences =
  let pistons =
    "The small piston of a hydraulic press has an area of [`#`] square centimetres and the large one an area of [`#`] square centimetres. "
  in
  [ ("press_force", pistons ^ "A force of [`#`] newtons pushes on the small piston. Find the force on the large piston, in newtons.");
    ("press_rise", pistons ^ "The small piston is pushed down by [`#`] centimetres. Find how far the large piston rises, in centimetres.") ]

let work_press_force ~small ~large ~pushed =
  if small <= 0 || large <= small || pushed <= 0 then failwith "the large piston is not the larger, or nothing pushes";
  (* what every square centimetre of the piston that is pushed takes, and
     that for every square centimetre of the other *)
  let force ~pressed ~other =
    let found = so_many other (shared_over pressed (of_int pushed)) in
    if found <> force_by_pressure ~pressed_area:(of_int pressed) ~pushed:(of_int pushed) ~other_area:(of_int other) then
      failwith "the force counted out is not that of one pressure under both pistons";
    found
  in
  let right = force ~pressed:small ~other:large in
  if not (less (of_int pushed) right) then failwith "the force on the large piston is not the larger";
  (right, [ (* the two pistons exchanged *) ("ratio_inverted", Some (force ~pressed:large ~other:small)) ])

let work_press_rise ~small ~large ~pushed =
  if small <= 0 || large <= small || pushed <= 0 then failwith "the large piston is not the larger, or nothing is pushed";
  (* the cubic centimetres that leave the cylinder of the piston that is
     pushed, and how far the other piston moves to take them in *)
  let rise ~pressed ~other =
    let moved = so_many pushed (of_int pressed) in
    where_it_is (fun risen -> times (of_int other) risen) moved
  in
  let right = rise ~pressed:small ~other:large in
  if not (positive right && less right (of_int pushed)) then failwith "the large piston does not move the shorter way";
  (right, [ (* the two pistons exchanged *) ("ratio_inverted", Some (rise ~pressed:large ~other:small)) ])

let examine_press k prompt =
  match one_wording press_sentences prompt with
  | asked, [ small; large; pushed ] ->
      if asked <> k then failwith "the wording is that of the other kind";
      note_number (k ^ ": small piston") small;
      note_number (k ^ ": large piston") large;
      note_number (k ^ ": push") pushed;
      if k = "press_force" then work_press_force ~small ~large ~pushed else work_press_rise ~small ~large ~pushed
  | _ -> failwith "three fields were expected"

let pull_sentence =
  "A stone of [`#`] kilograms and a volume of [`#`] litres hangs from a string, wholly under water. A litre of water has a mass of [`#`] kilogram. Take a kilogram to weigh [`#`] newtons. Find the pull in the string, in newtons."

let one_pull = "the kilograms taken for newtons and the upthrust give one number"

let work_pull ~mass ~litres ~litre_holds ~kilogram_weighs =
  if mass <= 0 || litres <= 0 || litre_holds <= 0 then failwith "a stone without mass or without room, or water without mass";
  (* the kilograms of the water whose room the stone takes, counted out *)
  let pushed_aside = whole "the water pushed aside" (so_many litres (of_int litre_holds)) in
  if mass < 2 * pushed_aside then turn_away "the stone is less than twice as dense as water";
  (* the pull at which the forces on the stone come to nothing: the string
     and the water hold it up, its weight pulls it down *)
  let pull ~weight ~upthrust =
    let found = where_it_is (fun pull -> minus (plus pull upthrust) weight) nothing in
    if not (positive found) then failwith "the stone does not pull on the string";
    found
  in
  let weight ~kilogram_weighs = weight_of ~kilogram_weighs mass and upthrust ~kilogram_weighs = weight_of ~kilogram_weighs pushed_aside in
  let g = of_int kilogram_weighs in
  let right = pull ~weight:(weight ~kilogram_weighs:g) ~upthrust:(upthrust ~kilogram_weighs:g) in
  (* a kilogram taken for a newton *)
  let as_newtons = pull ~weight:(weight ~kilogram_weighs:one) ~upthrust:(upthrust ~kilogram_weighs:one) in
  let lifted = upthrust ~kilogram_weighs:g in
  if (lifted = right) <> (mass = 2 * pushed_aside) then failwith "the upthrust is the pull elsewhere than where the stone is twice as dense as water, or not there";
  if as_newtons = lifted then turn_away one_pull;
  ( right,
    [ ("gravity_forgotten", Some as_newtons); ("upthrust_forgotten", Some (pull ~weight:(weight ~kilogram_weighs:g) ~upthrust:nothing));
      ("upthrust_given", Some lifted) ] )

let examine_pull prompt =
  match numbers pull_sentence prompt with
  | [ mass; litres; litre_holds; g ] ->
      note_number "pull_under_water: litres" litres;
      note_number "pull_under_water: kilograms more than twice the litres" (mass - (2 * litres));
      note_number "the constants: kilograms in a litre of water" litre_holds;
      note_weight g;
      note "pull_under_water: the stone is" (if mass = 2 * litres * litre_holds then "twice as dense as water" else "denser than that");
      work_pull ~mass ~litres ~litre_holds ~kilogram_weighs:g
  | _ -> failwith "four fields were expected"

(* The four wordings of the floating block, by the liquid. *)
let floating_sentences =
  List.map
    (fun (liquid, _) ->
      ( liquid,
        Printf.sprintf
          "A block of wood of density [`#`] kilograms per cubic metre floats in %s of density [`#`] kilograms per cubic metre. What fraction of the volume of the block is under the surface?"
          liquid ))
    liquids_offered

let work_floating ~wood ~density =
  if wood <= 0 then failwith "wood without density";
  if wood >= density then failwith "the block does not float";
  if wood < 300 || wood > 650 then turn_away "the wood has less than 300 or more than 650 kilograms in a cubic metre";
  (* the share at which the liquid pushed aside weighs what the block
     weighs, whatever the block's volume and the weight of a kilogram *)
  let right =
    agreed "the share under the surface"
      (List.concat_map
         (fun volume ->
           List.map
             (fun kilogram_weighs ->
               let weight = weight_of_mass ~kilogram_weighs (times volume (of_int wood)) in
               let upthrust share = weight_of_mass ~kilogram_weighs (times (times share volume) (of_int density)) in
               where_it_is (fun share -> minus (upthrust share) weight) nothing)
             some_weights)
         some_volumes)
  in
  if not (positive right && less right one) then failwith "the block is not partly under the surface";
  (right, [ (* the rest of the block *) ("above_given", Some (minus one right)) ])

let examine_floating prompt =
  match one_wording floating_sentences prompt with
  | liquid, [ wood; density ] ->
      note "share_under_surface: liquid" (named liquid density);
      note "share_under_surface: liquid and wood" (named liquid wood);
      let ((right, _) as found) = work_floating ~wood ~density in
      note "share_under_surface: under the surface is" (if right = fraction 1 2 then "half the block" else "another share");
      found
  | _ -> failwith "two fields were expected"

(* The three wordings of the U-tube, by the other liquid. *)
let balance_sentences =
  List.map
    (fun (other, _) ->
      ( other,
        Printf.sprintf
          "In a U-tube a column of water [`#`] centimetres high balances a column of %s. The density of water is [`#`] kilograms per cubic metre. The density of %s is [`#`] kilograms per cubic metre. Find the height of the column of %s, in centimetres."
          other other other ))
    others_offered

let work_balance ~high ~water ~thickness =
  if high <= 0 then failwith "no column of water";
  if water = thickness then failwith "the two liquids have one density";
  (* the height, in centimetres, at which a liquid gives at its foot the
     pressure that the column that is given has at its own *)
  let height ~given ~sought =
    agreed "the height of the column"
      (List.map
         (fun kilogram_weighs ->
           let at_foot density centimetres = liquid_pascals ~density ~kilogram_weighs (metres_of_centimetres centimetres) in
           where_it_is (fun centimetres -> minus (at_foot sought centimetres) (at_foot given (of_int high))) nothing)
         some_weights)
  in
  let right = height ~given:water ~sought:thickness in
  if less right (of_int high) <> (thickness > water) then failwith "the denser liquid does not stand lower";
  (right, [ (* the two densities exchanged *) ("direct_proportion", Some (height ~given:thickness ~sought:water)) ])

let examine_balance prompt =
  match one_wording balance_sentences prompt with
  | other, [ high; water; thickness ] ->
      note "balancing_column: liquid" (named other thickness);
      note_number "balancing_column: centimetres of water" high;
      note_water water;
      work_balance ~high ~water ~thickness
  | _ -> failwith "three fields were expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

let pistons_sentence =
  "The two round pistons of a hydraulic press have diameters of [`#`] centimetres and [`#`] centimetres. A force of [`#`] newtons pushes on the small piston. Find the force on the large piston, in newtons."

let work_pistons ~narrow ~wide ~pushed =
  if narrow <= 0 || wide <= narrow || pushed <= 0 then failwith "the second piston is not the wider, or nothing pushes";
  (* each piston as a polygon with the same corners on its rim: the two
     polygons take the same share of the two discs, so that they stand for
     the discs under one pressure *)
  let force ~pressed ~other =
    agreed "the force on the other piston"
      (List.map
         (fun corners ->
           force_by_pressure ~pressed_area:(polygon_area ~diameter:(of_int pressed) corners) ~pushed:(of_int pushed)
             ~other_area:(polygon_area ~diameter:(of_int other) corners))
         [ eight_corners; twelve_corners ])
  in
  let right = force ~pressed:narrow ~other:wide in
  if not (less (of_int pushed) right) then failwith "the force on the large piston is not the larger";
  ( right,
    [ (* the two pistons exchanged *) ("ratio_inverted", Some (force ~pressed:wide ~other:narrow));
      (* every centimetre of the diameters takes the same force *)
      ("not_squared", Some (so_many wide (shared_over narrow (of_int pushed)))) ] )

let examine_pistons prompt =
  match numbers pistons_sentence prompt with
  | [ narrow; wide; pushed ] ->
      note "press_diameters: diameters" (pair_name narrow wide);
      note_number "press_diameters: push" pushed;
      work_pistons ~narrow ~wide ~pushed
  | _ -> failwith "three fields were expected"

(* The four wordings of the weighing, by whether each weight is in the
   plural. *)
let weighing_sentences =
  List.concat_map
    (fun first ->
      List.map
        (fun second ->
          ( (first, second),
            Printf.sprintf
              "A stone weighs [`#`] %s in air and [`#`] %s when it hangs wholly under water. The density of water is [`#`] kilograms per cubic metre. Find the density of the stone, in kilograms per cubic metre."
              (unit_after ~plural:first "newton") (unit_after ~plural:second "newton") ))
        [ false; true ])
    [ false; true ]

let work_weighing ~in_air ~in_water ~water =
  if in_water <= 0 || in_air <= in_water || water <= 0 then failwith "the stone does not weigh less under water, or weighs nothing there";
  (* the density of a body that has a weight and that loses, under water,
     the weight of the water whose room it takes *)
  let density ~weight ~loss =
    agreed "the density of the stone"
      (List.map
         (fun kilogram_weighs ->
           let cubic_metres = where_it_is (fun room -> weight_of_mass ~kilogram_weighs (times room (of_int water))) (of_int loss) in
           let kilograms = where_it_is (fun mass -> weight_of_mass ~kilogram_weighs mass) (of_int weight) in
           where_it_is (fun in_each -> times in_each cubic_metres) kilograms)
         some_weights)
  in
  let loss = in_air - in_water in
  let right = density ~weight:in_air ~loss in
  let times_as_dense = over right (of_int water) in
  if less times_as_dense (fraction 3 2) || less (of_int 8) times_as_dense then turn_away "the stone is less than 3/2 or more than 8 times as dense as water";
  let for_the_loss = density ~weight:in_air ~loss:in_water in
  if (for_the_loss = right) <> (times_as_dense = of_int 2) then
    failwith "the weight in water is the loss elsewhere than where the stone is twice as dense as water, or not there";
  ( right,
    [ (* the weight in water taken for the loss *) ("weights_divided", Some for_the_loss);
      (* the weight in air and the loss exchanged *) ("loss_over_weight", Some (density ~weight:loss ~loss:in_air)) ] )

let examine_weighing prompt =
  match one_wording weighing_sentences prompt with
  | (first, second), [ in_air; in_water; water ] ->
      if first <> (in_air <> 1) || second <> (in_water <> 1) then failwith "a unit is not in the singular after 1 and there alone";
      note "density_by_weighing: newtons in air and in water" (pair_name in_air in_water);
      note_water water;
      work_weighing ~in_air ~in_water ~water
  | _ -> failwith "three fields were expected"

let raft_sentence =
  "A raft of wood has a volume of [`#`] cubic metres, and the density of the wood is [`#`] kilograms per cubic metre. The density of water is [`#`] kilograms per cubic metre. Find the greatest load that the raft can carry before it is wholly under water, in kilograms."

let work_raft ~room ~wood ~water =
  if room <= 0 || wood <= 0 then failwith "a raft without room or wood without density";
  if wood >= water then failwith "the raft does not float";
  (* the kilograms of the raft, and those of the water whose room it takes
     when it is wholly under water, counted out *)
  let raft = so_many room (of_int wood) and pushed_aside = so_many room (of_int water) in
  (* the load at which what floats weighs what the water pushed aside
     weighs, whatever a kilogram weighs *)
  let load ~floating =
    agreed "the load of the raft"
      (List.map
         (fun kilogram_weighs ->
           where_it_is (fun load -> minus (weight_of_mass ~kilogram_weighs (plus floating load)) (weight_of_mass ~kilogram_weighs pushed_aside)) nothing)
         some_weights)
  in
  let right = load ~floating:raft in
  if not (positive right) then failwith "the raft carries nothing";
  if (raft = right) <> (2 * wood = water) then failwith "the raft carries its own mass elsewhere than where the wood is half as dense as water, or not there";
  (right, [ (* the same balance without the raft *) ("own_weight_forgotten", Some (load ~floating:nothing)); ("raft_mass_given", Some raft) ])

let examine_raft prompt =
  match numbers raft_sentence prompt with
  | [ room; wood; water ] ->
      note "raft_load: cubic metres and wood" (pair_name room wood);
      note_water water;
      note "raft_load: the wood is" (if 2 * wood = water then "half as dense as water" else "of another density");
      work_raft ~room ~wood ~water
  | _ -> failwith "three fields were expected"

(* The right answer of a question and what each mistake that bears on it
   makes of it, found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match
    match kind q with
    | "density_found" -> examine_density prompt
    | "liquid_mass" -> examine_tank prompt
    | "pressure_found" -> examine_crate prompt
    | "force_found" -> examine_wall prompt
    | "liquid_pressure" -> examine_depth prompt
    | ("pressure_under_surface" | "depth_for_pressure") as k -> examine_open k prompt
    | ("press_force" | "press_rise") as k -> examine_press k prompt
    | "pull_under_water" -> examine_pull prompt
    | "share_under_surface" -> examine_floating prompt
    | "balancing_column" -> examine_balance prompt
    | "press_diameters" -> examine_pistons prompt
    | "density_by_weighing" -> examine_weighing prompt
    | "raft_load" -> examine_raft prompt
    | k -> failwith ("unknown kind " ^ k)
  with
  | found -> found
  | exception Turned_away reason -> failwith ("this is asked although " ^ reason)

(* ---- Every combination of numbers ------------------------------------------- *)

(* The constants that the questions print: the newtons that a kilogram
   weighs, the density of water, the kilopascals of the air, and the
   kilograms in a litre of water. *)
let newtons_of_a_kilogram = 10
let water_offered = List.assoc "water" liquids_offered
let air_offered = 100
let litre_offered = 1

(* What the forms are asked with, besides the tables above. *)
let crate_masses = by 20 1 30
let wall_pressures = by 50 1 30
let large_pistons = by 10 2 20
let pushes = by 10 2 12
let woods_afloat = by 50 6 13
let water_columns = by 6 2 15
let weighings = List.concat_map (fun times -> List.map (fun unit -> (times * unit, (times - 2) * unit)) (ints 1 10)) (ints 3 16)
let raft_woods = by 50 8 16

(* Every combination of numbers of each kind, as a working that gives the
   right answer and the mistakes, or turns the combination away. *)
let combinations () =
  let each list rest = List.concat_map rest list in
  let kilogram_weighs = newtons_of_a_kilogram and air = air_offered in
  let press work = each (ints 2 10) (fun small -> each large_pistons (fun large -> each pushes (fun pushed -> [ (fun () -> work ~small ~large ~pushed) ]))) in
  [ ("density_found", each (ints 2 20) (fun room -> each (ints 2 60) (fun grams -> [ (fun () -> work_density ~room ~grams) ])));
    ("liquid_mass", each liquids_offered (fun (_, density) -> each (ints 2 15) (fun room -> [ (fun () -> work_tank ~room ~density) ])));
    ("pressure_found", each crate_masses (fun mass -> each (ints 2 10) (fun base -> [ (fun () -> work_crate ~mass ~base ~kilogram_weighs) ])));
    ("force_found", each (ints 2 10) (fun base -> each wall_pressures (fun pressed -> [ (fun () -> work_wall ~base ~pressed) ])));
    ( "liquid_pressure",
      each liquids_offered (fun (_, density) -> each (ints 2 30) (fun deep -> [ (fun () -> work_depth ~deep ~density ~kilogram_weighs) ])) );
    ( "pressure_under_surface",
      each liquids_offered (fun (_, density) -> each (ints 2 25) (fun deep -> [ (fun () -> work_open_pressure ~density ~air ~kilogram_weighs ~deep) ])) );
    ( "depth_for_pressure",
      each liquids_offered (fun (_, density) ->
          each (ints 2 25) (fun deep ->
              let asked = whole "the pressure asked" (pressure_below ~density ~air ~kilogram_weighs ~metres:deep) in
              [ (fun () -> work_open_depth ~density ~air ~kilogram_weighs ~asked) ])) );
    ("press_force", press work_press_force); ("press_rise", press work_press_rise);
    ( "pull_under_water",
      each (ints 2 10) (fun litres ->
          each (ints 0 20) (fun more ->
              [ (fun () -> work_pull ~mass:((2 * litres) + more) ~litres ~litre_holds:litre_offered ~kilogram_weighs) ])) );
    ("share_under_surface", each liquids_offered (fun (_, density) -> each woods_afloat (fun wood -> [ (fun () -> work_floating ~wood ~density) ])));
    ( "balancing_column",
      each others_offered (fun (_, thickness) -> each water_columns (fun high -> [ (fun () -> work_balance ~high ~water:water_offered ~thickness) ])) );
    ( "press_diameters",
      each (ints 2 6) (fun narrow ->
          each (ints 2 6) (fun times -> each pushes (fun pushed -> [ (fun () -> work_pistons ~narrow ~wide:(narrow * times) ~pushed) ]))) );
    ("density_by_weighing", each weighings (fun (in_air, in_water) -> [ (fun () -> work_weighing ~in_air ~in_water ~water:water_offered) ]));
    ("raft_load", each (ints 2 9) (fun room -> each raft_woods (fun wood -> [ (fun () -> work_raft ~room ~wood ~water:water_offered) ]))) ]

(* How many combinations of each kind are asked and how many are turned
   away. *)
let combinations_counted =
  [ ("density_found", (1010, 111)); ("liquid_mass", (56, 0)); ("pressure_found", (270, 0)); ("force_found", (270, 0)); ("liquid_pressure", (116, 0));
    ("pressure_under_surface", (96, 0)); ("depth_for_pressure", (96, 0)); ("press_force", (1881, 0)); ("press_rise", (1881, 0));
    ("pull_under_water", (188, 1)); ("share_under_surface", (32, 0)); ("balancing_column", (42, 0)); ("press_diameters", (275, 0));
    ("density_by_weighing", (140, 0)); ("raft_load", (72, 0)) ]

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

(* Each mistake of each combination that is asked is far enough from the
   right answer, unless it is the right answer. *)
let sweep () =
  let all_told = ref 0 in
  List.iter
    (fun (k, workings) ->
      let asked = ref 0 and turned = ref 0 in
      List.iter
        (fun working ->
          incr all_told;
          match working () with
          | exception Turned_away _ -> incr turned
          | exception Failure m -> fail (Printf.sprintf "%s: a combination of its numbers fails: %s" k m)
          | right, slips ->
              incr asked;
              if not (positive right) then fail (Printf.sprintf "%s: a combination of its numbers has the answer %s" k (show right));
              (match sharing right slips with
               | Some (name, other, slip) -> fail (Printf.sprintf "%s: with some combination of its numbers %s and %s both give %s" k name other (show slip))
               | None -> ());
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
    (combinations ());
  if !all_told <> 6537 then fail (Printf.sprintf "%d combinations of numbers were worked through" !all_told)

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
  expect "sameness" (same 0.0 1e-12 && same 2.4 (12.0 /. 5.0) && (not (same 100.0 100.001)) && not (same 0.0 0.001));
  (* fractions *)
  expect "fractions are in lowest terms" (fraction 6 (-4) = { top = -3; bottom = 2 } && fraction 0 5 = { top = 0; bottom = 1 });
  expect "a fraction over 0 is refused" (refused (fun () -> fraction 1 0));
  expect "the arithmetic of fractions"
    (plus (fraction 1 2) (fraction 1 3) = fraction 5 6
    && minus (fraction 1 2) (fraction 1 3) = fraction 1 6
    && times (fraction 2 3) (fraction 3 4) = fraction 1 2
    && over (fraction 2 3) (fraction 4 9) = fraction 3 2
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
  expect "the whole number that a fraction is" (whole "it" (fraction 8 4) = 2 && refused (fun () -> whole "it" (fraction 8 3)));
  expect "workings that agree" (agreed "it" [ 3; 3; 3 ] = 3 && refused (fun () -> agreed "it" [ 3; 4 ]) && refused (fun () -> agreed "it" ([] : int list)));
  (* units *)
  expect "one unit at a time"
    (kilopascals_of_pascals (of_int 18000) = of_int 18
    && pascals_of_kilopascals (fraction 9 5) = of_int 1800
    && metres_of_centimetres (of_int 72) = fraction 18 25);
  (* solving *)
  expect "where a quantity takes a value"
    (where_it_is (fun x -> plus (times (of_int 3) x) (of_int 2)) (of_int 11) = of_int 3 && where_it_is (fun x -> over x (of_int 4)) (fraction 1 3) = fraction 4 3);
  expect "a quantity that does not change is refused" (refused (fun () -> where_it_is (fun _ -> of_int 3) (of_int 3)));
  expect "a quantity that does not change evenly is refused" (refused (fun () -> where_it_is (fun x -> times x x) (of_int 1)));
  (* counting out *)
  expect "things counted out"
    (so_many 3 (of_int 7) = of_int 21 && so_many 4 (fraction 1 6) = fraction 2 3 && so_many 0 (of_int 7) = nothing && refused (fun () -> so_many (-1) one));
  expect "a whole shared out"
    (shared_over 4 (of_int 10) = fraction 5 2 && shared_over 3 (of_int 21) = of_int 7 && refused (fun () -> shared_over 0 (of_int 10)));
  (* weight and pressure: 5 kilograms weigh 50 newtons; 10 metres of water
     give 100 kilopascals, about the pressure of the air *)
  expect "the weight of a mass"
    (weight_of ~kilogram_weighs:(of_int 10) 5 = of_int 50
    && weight_of ~kilogram_weighs:(fraction 49 5) 5 = of_int 49
    && weight_of_mass ~kilogram_weighs:(of_int 10) (fraction 3 4) = fraction 15 2
    && refused (fun () -> weight_of ~kilogram_weighs:nothing 5)
    && refused (fun () -> weight_of_mass ~kilogram_weighs:nothing one));
  expect "ten metres of water"
    (column_pascals ~density:1000 ~kilogram_weighs:(of_int 10) ~metres:10 = of_int 100000
    && column_pascals ~density:800 ~kilogram_weighs:(of_int 10) ~metres:0 = nothing
    && liquid_pascals ~density:1000 ~kilogram_weighs:(of_int 10) (of_int 10) = of_int 100000
    && liquid_pascals ~density:1200 ~kilogram_weighs:(of_int 10) (fraction 1 4) = of_int 3000
    && refused (fun () -> column_pascals ~density:0 ~kilogram_weighs:(of_int 10) ~metres:3));
  expect "the column counted out is the column at any depth"
    (List.for_all
       (fun metres ->
         column_pascals ~density:900 ~kilogram_weighs:(of_int 10) ~metres = liquid_pascals ~density:900 ~kilogram_weighs:(of_int 10) (of_int metres))
       (ints 0 30));
  expect "one pressure on two areas"
    (force_by_pressure ~pressed_area:(of_int 5) ~pushed:(of_int 110) ~other_area:(of_int 70) = of_int 1540
    && force_by_pressure ~pressed_area:(fraction 1 2) ~pushed:(of_int 3) ~other_area:(fraction 1 3) = of_int 2
    && refused (fun () -> force_by_pressure ~pressed_area:nothing ~pushed:one ~other_area:one));
  expect "what is not stated is given two values"
    (List.length some_weights = 2 && List.length some_volumes = 2 && List.hd some_weights <> List.nth some_weights 1
    && List.hd some_volumes <> List.nth some_volumes 1);
  (* round pistons: the square in a disc of diameter 2 has the area 2; the
     polygons of eight and of twelve corners take more of the disc, and less
     than the disc, whose area is 3.14159... *)
  expect "the polygons in a disc"
    (polygon_area ~diameter:(of_int 2) (rim [ (one, nothing); (nothing, one); (of_int (-1), nothing); (nothing, of_int (-1)) ]) = of_int 2
    && polygon_area ~diameter:(of_int 2) eight_corners = fraction 14 5
    && polygon_area ~diameter:(of_int 10) eight_corners = of_int 70
    && polygon_area ~diameter:(of_int 2) twelve_corners = fraction 498 169
    && List.length eight_corners = 8 && List.length twelve_corners = 12);
  expect "a corner off the rim is refused" (refused (fun () -> rim [ (one, one) ]));
  expect "corners that go the other way round are refused"
    (refused (fun () -> polygon_area ~diameter:(of_int 2) (List.rev eight_corners))
    && refused (fun () -> polygon_area ~diameter:(of_int 2) [ (one, nothing); (nothing, one) ])
    && refused (fun () -> polygon_area ~diameter:nothing eight_corners));
  (* the forms, on exercises whose answers are known *)
  expect "a block of 6 cubic centimetres and 42 grams" (work_density ~room:6 ~grams:42 = (of_int 7, [ ("ratio_inverted", Some (fraction 1 7)) ]));
  expect "a block of 19 cubic centimetres and 46 grams"
    (work_density ~room:19 ~grams:46 = (fraction 46 19, [ ("ratio_inverted", Some (fraction 19 46)) ]));
  expect "a block whose mass and volume are one number is turned away"
    (match work_density ~room:5 ~grams:5 with _ -> false | exception Turned_away reason -> reason = one_number);
  expect "a block that is too light or too heavy is turned away"
    (turned (fun () -> work_density ~room:20 ~grams:9) && turned (fun () -> work_density ~room:2 ~grams:41)
    && fst (work_density ~room:20 ~grams:10) = fraction 1 2
    && fst (work_density ~room:3 ~grams:60) = of_int 20);
  expect "10 cubic metres of brine" (work_tank ~room:10 ~density:1200 = (of_int 12000, [ ("divided_for_multiplied", Some (of_int 120)) ]));
  expect "a crate of 200 kilograms on 6 square metres"
    (work_crate ~mass:200 ~base:6 ~kilogram_weighs:10
    = (fraction 1000 3, [ ("multiplied_for_divided", Some (of_int 12000)); ("gravity_forgotten", Some (fraction 100 3)) ]));
  expect "a crate that is too light or too heavy is turned away"
    (turned (fun () -> work_crate ~mass:10 ~base:2 ~kilogram_weighs:10) && turned (fun () -> work_crate ~mass:620 ~base:2 ~kilogram_weighs:10));
  expect "a wind of 450 pascals on 6 square metres" (work_wall ~base:6 ~pressed:450 = (of_int 2700, [ ("divided_for_multiplied", Some (of_int 75)) ]));
  expect "2 metres of olive oil"
    (work_depth ~deep:2 ~density:900 ~kilogram_weighs:10 = (of_int 18, [ ("gravity_forgotten", Some (fraction 9 5)); ("pascals_kept", Some (of_int 18000)) ]));
  expect "3 metres down an open tank of water"
    (work_open_pressure ~density:1000 ~air:100 ~kilogram_weighs:10 ~deep:3
     = (of_int 130, [ ("atmosphere_forgotten", Some (of_int 30)); ("units_mixed", Some (of_int 30100)) ])
    && pressure_below ~density:1000 ~air:100 ~kilogram_weighs:10 ~metres:0 = of_int 100);
  expect "148 kilopascals in an open tank of paraffin"
    (work_open_depth ~density:800 ~air:100 ~kilogram_weighs:10 ~asked:148 = (of_int 6, [ ("atmosphere_forgotten", Some (fraction 37 2)) ]));
  expect "a pressure that is not met at a whole depth, or is that of the air, is refused"
    (refused (fun () -> work_open_depth ~density:800 ~air:100 ~kilogram_weighs:10 ~asked:150)
    && refused (fun () -> work_open_depth ~density:800 ~air:100 ~kilogram_weighs:10 ~asked:100)
    && refused (fun () -> work_open_depth ~density:800 ~air:100 ~kilogram_weighs:10 ~asked:90)
    && refused (fun () -> work_open_depth ~density:1000 ~air:100 ~kilogram_weighs:10 ~asked:20000));
  expect "a press of 5 and 70 square centimetres"
    (work_press_force ~small:5 ~large:70 ~pushed:110 = (of_int 1540, [ ("ratio_inverted", Some (fraction 55 7)) ])
    && work_press_rise ~small:10 ~large:170 ~pushed:100 = (fraction 100 17, [ ("ratio_inverted", Some (of_int 1700)) ])
    && work_press_rise ~small:2 ~large:20 ~pushed:100 = (of_int 10, [ ("ratio_inverted", Some (of_int 1000)) ]));
  expect "a press whose large piston is not the larger is refused"
    (refused (fun () -> work_press_force ~small:20 ~large:20 ~pushed:50) && refused (fun () -> work_press_rise ~small:30 ~large:20 ~pushed:50));
  expect "a stone of 23 kilograms and 8 litres under water"
    (work_pull ~mass:23 ~litres:8 ~litre_holds:1 ~kilogram_weighs:10
    = (of_int 150, [ ("gravity_forgotten", Some (of_int 15)); ("upthrust_forgotten", Some (of_int 230)); ("upthrust_given", Some (of_int 80)) ]));
  expect "a stone that is twice as dense as water"
    (work_pull ~mass:10 ~litres:5 ~litre_holds:1 ~kilogram_weighs:10
    = (of_int 50, [ ("gravity_forgotten", Some (of_int 5)); ("upthrust_forgotten", Some (of_int 100)); ("upthrust_given", Some (of_int 50)) ]));
  expect "a stone that is less than twice as dense as water is turned away"
    (turned (fun () -> work_pull ~mass:9 ~litres:5 ~litre_holds:1 ~kilogram_weighs:10));
  expect "a stone of 22 kilograms and 2 litres is turned away"
    (match work_pull ~mass:22 ~litres:2 ~litre_holds:1 ~kilogram_weighs:10 with _ -> false | exception Turned_away reason -> reason = one_pull);
  (* ice, of 920 kilograms in a cubic metre, floats in sea water of 1150
     with four fifths of it under the surface *)
  expect "wood of 650 in water, and of 300 in olive oil"
    (work_floating ~wood:650 ~density:1000 = (fraction 13 20, [ ("above_given", Some (fraction 7 20)) ])
    && work_floating ~wood:300 ~density:900 = (fraction 1 3, [ ("above_given", Some (fraction 2 3)) ])
    && work_floating ~wood:400 ~density:800 = (fraction 1 2, [ ("above_given", Some (fraction 1 2)) ]));
  expect "wood that sinks is refused, and wood that is too light or too heavy is turned away"
    (refused (fun () -> work_floating ~wood:900 ~density:900)
    && turned (fun () -> work_floating ~wood:250 ~density:1000)
    && turned (fun () -> work_floating ~wood:700 ~density:1000));
  expect "72 centimetres of water and brine" (work_balance ~high:72 ~water:1000 ~thickness:1200 = (of_int 60, [ ("direct_proportion", Some (fraction 432 5)) ]));
  expect "12 centimetres of water and paraffin" (work_balance ~high:12 ~water:1000 ~thickness:800 = (of_int 15, [ ("direct_proportion", Some (fraction 48 5)) ]));
  expect "a liquid of the density of water is refused" (refused (fun () -> work_balance ~high:12 ~water:1000 ~thickness:1000));
  expect "pistons of 5 and 30 centimetres across"
    (work_pistons ~narrow:5 ~wide:30 ~pushed:90 = (of_int 3240, [ ("ratio_inverted", Some (fraction 5 2)); ("not_squared", Some (of_int 540)) ])
    && work_pistons ~narrow:2 ~wide:3 ~pushed:20 = (of_int 45, [ ("ratio_inverted", Some (fraction 80 9)); ("not_squared", Some (of_int 30)) ]));
  expect "pistons of which the second is not the wider are refused" (refused (fun () -> work_pistons ~narrow:5 ~wide:5 ~pushed:90));
  (* a stone of 30 newtons that weighs 10 under water loses 20: it takes the
     room of 2 kilograms of water, 2 litres, and has 3 kilograms *)
  expect "a stone of 30 newtons that weighs 10 under water"
    (work_weighing ~in_air:30 ~in_water:10 ~water:1000 = (of_int 1500, [ ("weights_divided", Some (of_int 3000)); ("loss_over_weight", Some (fraction 2000 3)) ]));
  expect "a stone that is twice as dense as water"
    (work_weighing ~in_air:8 ~in_water:4 ~water:1000 = (of_int 2000, [ ("weights_divided", Some (of_int 2000)); ("loss_over_weight", Some (of_int 500)) ]));
  expect "a stone that is too light or too dense is turned away, and one that gains weight is refused"
    (turned (fun () -> work_weighing ~in_air:5 ~in_water:1 ~water:1000)
    && turned (fun () -> work_weighing ~in_air:9 ~in_water:8 ~water:1000)
    && fst (work_weighing ~in_air:3 ~in_water:1 ~water:1000) = of_int 1500
    && fst (work_weighing ~in_air:16 ~in_water:14 ~water:1000) = of_int 8000
    && refused (fun () -> work_weighing ~in_air:5 ~in_water:5 ~water:1000)
    && refused (fun () -> work_weighing ~in_air:5 ~in_water:0 ~water:1000));
  expect "a raft of 4 cubic metres of wood of 400"
    (work_raft ~room:4 ~wood:400 ~water:1000 = (of_int 2400, [ ("own_weight_forgotten", Some (of_int 4000)); ("raft_mass_given", Some (of_int 1600)) ])
    && work_raft ~room:3 ~wood:500 ~water:1000 = (of_int 1500, [ ("own_weight_forgotten", Some (of_int 3000)); ("raft_mass_given", Some (of_int 1500)) ]));
  expect "a raft that sinks is refused" (refused (fun () -> work_raft ~room:4 ~wood:1000 ~water:1000));
  expect "mistakes that share a value"
    (sharing one [ ("a", Some (of_int 2)); ("b", None); ("c", Some (of_int 2)) ] = Some ("a", "c", of_int 2)
    && sharing one [ ("a", Some one); ("b", Some one); ("c", Some (of_int 2)) ] = None
    && sharing one [ ("a", None); ("b", None) ] = None);
  expect "what the forms are asked with"
    (List.length weighings = 140 && List.mem (3, 1) weighings && List.mem (160, 140) weighings && List.length others_offered = 3
    && crate_masses = by 20 1 30 && List.hd crate_masses = 20 && List.mem 600 crate_masses);
  (* reading *)
  expect "the fields of a sentence" (fields "a [`#`] b [`#`]?" "a [`3`] b [`12`]?" = [ "3"; "12" ]);
  expect "the numbers of a sentence" (numbers "a [`#`] b [`#`] c [`#`]?" "a [`3`] b [`12`] c [`7`]?" = [ 3; 12; 7 ]);
  List.iter
    (fun prompt -> expect ("this sentence should be refused: " ^ prompt) (refused (fun () -> numbers "a [`#`] b [`#`] c." prompt)))
    [ "a [`3`] b [`1`] c"; "a [`3`] b [`2`] c.."; "a [`3`] b [`02`] c."; "a [`3`] b [`x`] c."; " a [`3`] b [`2`] c."; "a [`-3`] b [`2`] c."; "a [`3`] b [`2`] cx";
      "a [`3`] b [`\\frac{1}{2}`] c."; "a [`3`] b [`2.5`] c." ];
  expect "one wording of several"
    (one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "b [`7`]." = ("that", [ 7 ])
    && refused (fun () -> one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "c [`7`].")
    && refused (fun () -> one_wording [ ("this", "a [`#`]."); ("that", "a [`#`].") ] "a [`7`]."));
  expect "a unit after its number" (unit_after ~plural:false "newton" = "newton" && unit_after ~plural:true "newton" = "newtons");
  expect "a plural after the number 1"
    (plural_after_one "It weighs [`1`] newtons."
    && plural_after_one "[`21`] grams, [`-1`] degrees."
    && (not (plural_after_one "It weighs [`1`] newton and has [`11`] litres."))
    && (not (plural_after_one "[`21`] grams and [`10`] degrees"))
    && not (plural_after_one "nothing"));
  expect "the whole numbers between two" (ints 3 6 = [ 3; 4; 5; 6 ] && ints 4 4 = [ 4 ] && by 50 2 4 = [ 100; 150; 200 ]);
  expect "names" (pair_name 2 9 = "2 and 9" && named "water" 1000 = "water with 1000");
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

(* How many questions are generated at each budget: enough at the first for
   both ends of the densities to come up. *)
let questions_at = function 1 -> 32000 | 2 -> 12000 | _ -> 8000
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ("ratio_inverted", "turns the ratio over"); ("divided_for_multiplied", "divides one quantity by the other, where they are to be multiplied");
    ("multiplied_for_divided", "multiplies the two quantities, where one is to be divided by the other");
    ("gravity_forgotten", "uses a mass in kilograms as if it were a force in newtons"); ("pascals_kept", "leaves the pressure in pascals");
    ("atmosphere_forgotten", "leaves out the pressure of the air"); ("units_mixed", "adds a pressure in pascals to one in kilopascals");
    ("upthrust_forgotten", "leaves out the upthrust of the water"); ("upthrust_given", "gives the upthrust, not the pull in the string");
    ("above_given", "gives the share that is above the surface"); ("direct_proportion", "lets the denser liquid stand higher");
    ("not_squared", "uses the ratio of the diameters, where the ratio of the areas is wanted");
    ("weights_divided", "divides the weight in air by the weight in water"); ("loss_over_weight", "divides the loss of weight by the weight in air");
    ("own_weight_forgotten", "leaves out the weight of the raft itself"); ("raft_mass_given", "gives the mass of the raft") ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* The kinds, their prices, the mistakes that bear on them, and the type of
   their answers (a whole number, a fraction below 1 that is not whole, or a
   number that is whole in some questions and a fraction in others). Every
   answer is positive. *)
type shape = Whole | Fraction | Whole_or_fraction

let kinds =
  [ ("density_found", 1, [ "ratio_inverted" ], Whole_or_fraction); ("liquid_mass", 1, [ "divided_for_multiplied" ], Whole);
    ("pressure_found", 1, [ "multiplied_for_divided"; "gravity_forgotten" ], Whole_or_fraction); ("force_found", 1, [ "divided_for_multiplied" ], Whole);
    ("liquid_pressure", 1, [ "gravity_forgotten"; "pascals_kept" ], Whole); ("pressure_under_surface", 2, [ "atmosphere_forgotten"; "units_mixed" ], Whole);
    ("depth_for_pressure", 2, [ "atmosphere_forgotten" ], Whole); ("press_force", 2, [ "ratio_inverted" ], Whole_or_fraction);
    ("press_rise", 2, [ "ratio_inverted" ], Whole_or_fraction);
    ("pull_under_water", 2, [ "gravity_forgotten"; "upthrust_forgotten"; "upthrust_given" ], Whole); ("share_under_surface", 2, [ "above_given" ], Fraction);
    ("balancing_column", 2, [ "direct_proportion" ], Whole_or_fraction); ("press_diameters", 3, [ "ratio_inverted"; "not_squared" ], Whole);
    ("density_by_weighing", 3, [ "weights_divided"; "loss_over_weight" ], Whole); ("raft_load", 3, [ "own_weight_forgotten"; "raft_mass_given" ], Whole) ]

let lookup k = List.find_opt (fun (name, _, _, _) -> name = k) kinds

(* The members of a list that are in another, in the order of the first. *)
let those_of all some = List.filter (fun name -> List.mem name some) all

(* The mistakes that some question of a kind has listed. *)
let listed : (string * string, unit) Hashtbl.t = Hashtbl.create 64

let examine k p (q : Rhema_engine.question) =
  let bearing, shape = match lookup k with Some (_, _, bearing, shape) -> (bearing, shape) | None -> ([], Whole) in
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
          if not (positive got) then fail (Printf.sprintf "%s: the answer %s is not a positive number, for %S" k (show got) p);
          match expected q with
          | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
          | want, slips ->
              if got <> want then fail (Printf.sprintf "%s: answer %s, worked out %s, for %S" k (show got) (show want) p);
              if List.map fst slips <> bearing then fail (Printf.sprintf "%s: the mistakes worked out are not those that bear on it" k);
              (match sharing want slips with
               | Some (name, other, slip) -> fail (Printf.sprintf "%s: %s and %s both give %s, for %S" k name other (show slip) p)
               | None -> ());
              (* a mistake that comes to the right answer is not one here *)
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
  if List.length said <> 16 then fail "the header speaks of sixteen mistakes";
  if List.length kinds <> 15 then fail "fifteen kinds are expected";
  let base = load_file "fluids.rhm" in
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
  let with_numbers table = List.map (fun (name, n) -> named name n) table in
  let sorts =
    List.filter_map
      (fun (k, _, _, shape) -> if shape = Whole_or_fraction then Some (k ^ ": the answer is", [ "a whole number"; "a fraction" ]) else None)
      kinds
  in
  let press k = [ (k ^ ": small piston", alone (ints 2 10)); (k ^ ": large piston", alone large_pistons); (k ^ ": push", alone pushes) ] in
  let open_tank k = [ (k ^ ": liquid", with_numbers liquids_offered); (k ^ ": metres", alone (ints 2 25)) ] in
  let choices =
    [ ("the constants: newtons that a kilogram weighs", alone [ newtons_of_a_kilogram ]); ("the constants: density of water", alone [ water_offered ]);
      ("the constants: kilopascals of the air", alone [ air_offered ]); ("the constants: kilograms in a litre of water", alone [ litre_offered ]);
      ("density_found: cubic centimetres", alone (ints 2 20)); ("density_found: grams", alone (ints 2 60));
      ("density_found: every cubic centimetre holds", [ "half a gram"; "20 grams"; "something between" ]);
      ("liquid_mass: liquid", with_numbers liquids_offered); ("liquid_mass: cubic metres", alone (ints 2 15));
      ("pressure_found: kilograms", alone crate_masses); ("pressure_found: square metres", alone (ints 2 10));
      ("force_found: square metres", alone (ints 2 10)); ("force_found: pascals", alone wall_pressures);
      ("liquid_pressure: liquid", with_numbers liquids_offered); ("liquid_pressure: metres", alone (ints 2 30)) ]
    @ open_tank "pressure_under_surface" @ open_tank "depth_for_pressure" @ press "press_force" @ press "press_rise"
    @ [ ("pull_under_water: litres", alone (ints 2 10)); ("pull_under_water: kilograms more than twice the litres", alone (ints 0 20));
        ("pull_under_water: the stone is", [ "twice as dense as water"; "denser than that" ]);
        ("share_under_surface: liquid", with_numbers liquids_offered);
        ("share_under_surface: liquid and wood", List.concat_map (fun (liquid, _) -> List.map (fun wood -> named liquid wood) woods_afloat) liquids_offered);
        ("share_under_surface: under the surface is", [ "half the block"; "another share" ]);
        ("balancing_column: liquid", with_numbers others_offered); ("balancing_column: centimetres of water", alone water_columns);
        ( "press_diameters: diameters",
          List.concat_map (fun narrow -> List.map (fun times -> pair_name narrow (narrow * times)) (ints 2 6)) (ints 2 6) );
        ("press_diameters: push", alone pushes);
        ("density_by_weighing: newtons in air and in water", List.map (fun (in_air, in_water) -> pair_name in_air in_water) weighings);
        ("raft_load: cubic metres and wood", List.concat_map (fun room -> List.map (fun wood -> pair_name room wood) raft_woods) (ints 2 9));
        ("raft_load: the wood is", [ "half as dense as water"; "of another density" ]) ]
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
  if !failures = 0 then print_endline "Rhema fluids tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d fluids test(s) failed." !failures);
    exit 1
  end
