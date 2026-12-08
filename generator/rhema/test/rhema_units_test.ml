(* Independent checks for units.rhm. Nothing here uses the grammar's
   formulas, and in particular none of its conversion factors (5 / 18, 100^2,
   60 / 1000 and so on). Every question is matched against the whole
   sentence of its form, each number in the sentence is read from its
   place, and the answer is found again from first principles, in exact
   fractions. All that is known here is a short table of base facts:

     1 kilometre = 1000 metres      1 hour = 60 minutes
     1 metre = 100 centimetres      1 minute = 60 seconds
     1 centimetre = 10 millimetres  1 kilogram = 1000 grams
     1 metre = 10 decimetres        1 litre = 1000 millilitres

   and that a litre is a cubic decimetre. A quantity is a number with a
   product of powers of units (a speed is so many kilometre^1 hour^-1, a
   density so many gram^1 centimetre^-3), and it is put into other units one
   unit at a time: how many of the new unit make one of the old is found by
   going through the table from fact to fact, and the number is multiplied
   by that where the unit multiplies and divided by it where the unit
   divides. So an area is changed by changing each of its two lengths, a
   volume each of its three, a density by changing its mass and its volume
   apart, a rate by changing what is above the line and what is below it.
   A mistake is found by really doing the faulty change the description
   speaks of (one unit of two changed, one length of two or three, every
   factor used the wrong way, a table in which an hour has 60 seconds), and
   reading the number that is left, whatever mixed units it is then in. The
   engine's answer must be the very fraction found. Form by form:

   - speed_in_metres, speed_in_kilometres: the kilometres are changed into
     metres and the hours into seconds, or the other way; the speed found,
     changed back, must be the printed one. factor_inverted uses the factor
     of each unit the wrong way; hour_as_sixty goes by a table in which an
     hour has 60 seconds. The promises: the speed is a multiple of 9
     kilometres per hour from 36 to 207, or of 5 metres per second up to 40.
   - area_units, volume_units: each of the two or three lengths is changed
     in its turn; a volume in litres is changed into cubic decimetres, which
     are litres. factor_inverted uses the factor of each length the wrong
     way; factor_not_squared and factor_not_cubed change one length and
     leave the others. Only the mistake of its own sort is listed: an area
     has no factor to cube.
   - density_units: the unit of mass is changed, and each of the three
     lengths below the line; the two changes in the other order must give
     the same, and the density found, changed back, the printed one.
     mass_only changes the mass and leaves the volume, volume_only the
     volume and leaves the mass. The promise: the density given is 2 grams
     per cubic centimetre or more, so that no unit stands in the plural
     after a 1.
   - flow_rate: the litres are cubic decimetres, each of whose three lengths
     is changed into metres, and the minutes are changed into hours.
     volume_only leaves the minutes, time_only leaves the litres. The
     promise: the flow is a multiple of 5 litres a minute.
   - fuel_use: the car is given a tank of fuel, 60 litres and then 45, and
     the distance it goes on it is found from what the question states; the
     kilometres on one litre, or the litres for 100 kilometres, are read off
     that journey, and both tanks must say the same. The answer is then put
     into the question of the other wording, which must give the printed
     number back. hundred_forgotten does the same with a stretch of 1
     kilometre where the question has 100; not_inverted divides the printed
     number by 100, which is the right answer turned over. The promise: the
     printed number is not 10, which would be the answer too, and so the
     answer is never the printed number.
   - map_area: a rectangle of the drawn area is drawn, 1 centimetre wide and
     then 2 centimetres wide; each of its two sides is made the scale times
     as long, each is changed into metres, and the true area is the product
     of the two. Both rectangles must say the same. scale_not_squared makes
     one side longer and leaves the other as drawn; length_factor_only
     changes one side into metres and leaves the other in centimetres.
   - tap_rate: the millilitres over the seconds are a rate, whose
     millilitres are changed into litres and whose seconds into hours.
     hour_as_sixty goes by the table in which an hour has 60 seconds;
     millilitres_kept changes the seconds alone. The promise: the jug is a
     multiple of 50 millilitres.
   - acceleration_units: the speed is changed into metres per second and
     divided by the seconds. A car that gains so much speed in each of the
     seconds must then be at the printed speed, changed back into
     kilometres per hour. factor_inverted changes the speed with every
     factor the wrong way; speed_not_converted divides the printed speed by
     the seconds as it stands. The promise: the speed is a multiple of 18
     kilometres per hour, that is of 5 metres per second.

   Before any question is generated, every combination of numbers that the
   grammar offers (748 of them) is gone through with the working above, and
   a second way is tried against it that needs no table of powers: a train
   is sent on a journey of an hour, whose metres and seconds are counted;
   the small squares in a large one and the small cubes in a large one are
   counted one by one; a cubic metre of the metal is weighed; a pump is run
   for an hour minute by minute and a tap second by second; the squares of
   a square metre are counted under the field. In every combination each
   mistake must be far enough from the right answer for WeBWorK's grading
   (one part in a thousand) not to take it for right: more than 1% away,
   or, where the right answer is a whole number, which the engine has
   graded more tightly, a different number, more than 0.2% away below 1000.
   No combination breaks this, and none makes a mistake come to the right
   answer.

   Besides the answers: every answer is a positive whole number or
   fraction, whole in the kinds that the working says are always whole and
   of both sorts in the others; the mistakes that bear on a question are
   listed, in the order of their declarations, each with the value found
   here and described in the words of the header's list; each of the
   thirteen mistakes is listed on every question of each kind it bears on.
   Each kind appears at its price alone and spends its budget; a budget
   outside 1..3 gives no question; the budget the grammar sets itself is
   the middle price; no unit stands in the plural after a 1; and the
   numbers each form is asked with are exactly those the grammar offers,
   none missing and none more. The ranges and the descriptions are the only
   things taken from the grammar. The weights are not looked at.

   The working of this file is itself tried first: the fractions, the table
   and the ways through it, the quantities, the reading of a sentence, and
   each form against a textbook exercise whose answer is known. *)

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

let ints first last = List.init (last - first + 1) (fun n -> first + n)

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

(* The product, with what cancels crosswise taken out first: some answers
   are in the hundreds of millions. *)
let times a b =
  let g = gcd a.top b.bottom and h = gcd b.top a.bottom in
  fraction (a.top / g * (b.top / h)) (a.bottom / h * (b.bottom / g))

let over a b = times a (fraction b.bottom b.top)
let positive a = a.top > 0
let is_whole a = a.bottom = 1
let worth a = float_of_int a.top /. float_of_int a.bottom
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom

(* The whole number that a fraction is. *)
let whole_of what a = if is_whole a then a.top else failwith (Printf.sprintf "%s is %s, not a whole number" what (show a))

(* ---- The base facts ----------------------------------------------------------- *)

type measure = Kilometre | Metre | Decimetre | Centimetre | Millimetre | Hour | Minute | Second | Kilogram | Gram | Litre | Millilitre

(* All that is known of the units: one of the first is so many of the
   second. That a litre is a cubic decimetre is said further down. *)
let base_facts =
  [ (Kilometre, 1000, Metre); (Metre, 100, Centimetre); (Centimetre, 10, Millimetre); (Metre, 10, Decimetre); (Hour, 60, Minute); (Minute, 60, Second);
    (Kilogram, 1000, Gram); (Litre, 1000, Millilitre) ]

(* The table of a student who takes an hour to have 60 seconds. *)
let hour_of_sixty_seconds = List.map (fun fact -> if fact = (Hour, 60, Minute) then (Hour, 60, Second) else fact) base_facts

(* How many of one unit make one of another, by every way through the facts
   that passes no unit twice: a fact is gone along from its first unit to
   its second, which multiplies, or back, which divides. *)
let ways facts a b =
  let rec from at passed so_far =
    if at = b then [ so_far ]
    else
      List.concat_map
        (fun (large, many, small) ->
          if large = at && not (List.mem small passed) then from small (small :: passed) (times so_far (of_int many))
          else if small = at && not (List.mem large passed) then from large (large :: passed) (over so_far (of_int many))
          else [])
        facts
  in
  from a [ a ] one

(* There is to be one way. *)
let one_in facts a b =
  match ways facts a b with
  | [ many ] -> many
  | [] -> failwith "the facts do not lead from one unit to the other"
  | _ -> failwith "the facts lead from one unit to the other in more than one way"

(* ---- Quantities ------------------------------------------------------------- *)

(* A number with a product of powers of units, which are kept in one order
   and without a power 0. *)
type quantity = { number : fraction; units : (measure * int) list }

let tidy units =
  let gathered =
    List.fold_left (fun so_far (u, p) -> (u, p + Option.value ~default:0 (List.assoc_opt u so_far)) :: List.remove_assoc u so_far) [] units
  in
  List.sort compare (List.filter (fun (_, p) -> p <> 0) gathered)

let quantity number units = { number; units = tidy units }
let power q u = Option.value ~default:0 (List.assoc_opt u q.units)
let by a b = { number = times a.number b.number; units = tidy (a.units @ b.units) }
let per a b = { number = over a.number b.number; units = tidy (a.units @ List.map (fun (u, p) -> (u, -p)) b.units) }

(* The number of a quantity that is in the units expected. *)
let in_units q units = if q.units = tidy units then q.number else failwith "the quantity is not in the units expected"

(* How a change of units is made: by which table, and with the factor used
   the right way or the wrong way (multiplying where to divide, and dividing
   where to multiply). *)
type hand = Rightly | Wrongly
type manner = { facts : (measure * int * measure) list; hand : hand }

let soundly = { facts = base_facts; hand = Rightly }
let the_wrong_way = { soundly with hand = Wrongly }
let with_an_hour_of_sixty_seconds = { soundly with facts = hour_of_sixty_seconds }

(* One unit of a quantity put into another unit, once: where the unit
   multiplies, the number is multiplied by how many of the new unit make
   one of the old, and where it divides, divided. *)
let change_one manner q old fresh =
  let p = power q old in
  if p = 0 then failwith "the quantity has no such unit";
  let many = one_in manner.facts old fresh in
  let many = match manner.hand with Rightly -> many | Wrongly -> over one many in
  if p > 0 then { number = times q.number many; units = tidy ((old, -1) :: (fresh, 1) :: q.units) }
  else { number = over q.number many; units = tidy ((old, 1) :: (fresh, -1) :: q.units) }

(* The same as often as the unit stands in the quantity: twice in an area,
   three times in a volume. *)
let change manner q old fresh =
  let rec go q = if power q old = 0 then q else go (change_one manner q old fresh) in
  go (change_one manner q old fresh)

(* A litre is a cubic decimetre: the one written for the other. *)
let litres_as_cubes q =
  let p = power q Litre in
  if p = 0 then failwith "the quantity has no litres";
  { q with units = tidy ((Litre, -p) :: (Decimetre, 3 * p) :: q.units) }

let cubes_as_litres q =
  let p = power q Decimetre in
  if p = 0 || p mod 3 <> 0 then failwith "the quantity has no cubic decimetres";
  { q with units = tidy ((Decimetre, -p) :: (Litre, p / 3) :: q.units) }

(* ---- Counting --------------------------------------------------------------- *)

(* So many lots of so many, added one lot at a time. *)
let lots n each =
  let total = ref 0 in
  for _ = 1 to n do
    total := !total + each
  done;
  !total

(* The small squares in a large square, or the small cubes in a large cube,
   whose edge is so many small edges long: counted one by one. *)
let counted_in ~dimension along =
  let count = ref 0 in
  let rec fill d = if d = 0 then incr count else for _ = 1 to along do fill (d - 1) done in
  fill dimension;
  !count

(* Each count is made once. *)
let counts : (int * int, int) Hashtbl.t = Hashtbl.create 8

let filling ~dimension along =
  match Hashtbl.find_opt counts (dimension, along) with
  | Some count -> count
  | None ->
      let count = counted_in ~dimension along in
      Hashtbl.replace counts (dimension, along) count;
      count

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when n >= 0 && string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

(* A sentence is written here with # where a whole number stands. The whole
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
      if c = '#' then begin
        flush ();
        incr fields;
        Buffer.add_string buffer "\\([0-9]+\\)"
      end
      else Buffer.add_char literal c)
    sentence;
  flush ();
  if Str.string_match (Str.regexp (Buffer.contents buffer)) prompt 0 && Str.match_end () = String.length prompt then
    List.init !fields (fun n -> integer (Str.matched_group (n + 1) prompt))
  else failwith "the wording is not the expected one"

(* The one of several wordings that a prompt has, by its name, and its
   whole numbers. *)
let one_wording wordings prompt =
  match
    List.filter_map (fun (name, sentence) -> match numbers sentence prompt with found -> Some (name, found) | exception Failure _ -> None) wordings
  with
  | [ found ] -> found
  | _ -> failwith "the wording is not one of those expected"

(* Whether a text has a 1 before a word, which is a unit in the plural. *)
let one_before_a_unit =
  let pattern = Str.regexp (Str.quote "[`1`] " ^ "[a-z]") in
  fun text -> match Str.search_forward pattern text 0 with _ -> true | exception Not_found -> false

(* What was generated besides the kinds: each choice the grammar offers. *)
let noted : (string, string list) Hashtbl.t = Hashtbl.create 64

let note topic choice =
  let so_far = Option.value ~default:[] (Hashtbl.find_opt noted topic) in
  if not (List.mem choice so_far) then Hashtbl.replace noted topic (choice :: so_far)

let note_number topic n = note topic (string_of_int n)

(* Whether WeBWorK, which grades to one part in a thousand, tells a mistaken
   answer from the right one: it is more than 1% away. A right answer that
   is a whole number is graded more tightly by the engine (no other whole
   number passes), so there a different number is enough, more than 0.2%
   away below 1000. *)
let told_apart ~whole right slip =
  if whole then (not (same slip right)) && (Float.abs right >= 1000.0 || Float.abs (slip -. right) > 0.002 *. Float.abs right)
  else Float.abs (slip -. right) > 0.01 *. Float.abs right

(* ---- What the grammar offers ---------------------------------------------------- *)

let multiples_of step first last = List.map (fun n -> step * n) (ints first last)
let speeds_of_a_train = multiples_of 9 4 23
let speeds_of_a_car = multiples_of 5 1 8
let sizes_measured = ints 2 12
let densities_in_grams = ints 2 20
let densities_in_kilograms = multiples_of 500 1 20
let flows_of_a_pump = multiples_of 5 1 40
let numbers_of_fuel = List.filter (fun x -> x <> 10) (ints 4 20)
let scales_of_a_map = [ 1000; 2000; 5000; 10000; 20000; 50000 ]
let areas_drawn = ints 2 20
let jugs = multiples_of 50 2 30
let seconds_of_a_tap = ints 2 12
let speeds_reached = multiples_of 18 1 10
let seconds_of_a_pickup = ints 2 12

(* ---- Price 1 ---------------------------------------------------------------- *)

let kilometres_per_hour = [ (Kilometre, 1); (Hour, -1) ]
let metres_per_second = [ (Metre, 1); (Second, -1) ]
let in_metres_per_second manner speed = change_one manner (change_one manner speed Kilometre Metre) Hour Second
let in_kilometres_per_hour manner speed = change_one manner (change_one manner speed Metre Kilometre) Second Hour

let speed_sentences =
  [ ("speed_in_metres", "A train travels at [`#`] kilometres per hour. Find its speed in metres per second.");
    ("speed_in_kilometres", "A car moves at [`#`] metres per second. Find this speed in kilometres per hour.") ]

let work_speed k given =
  let given = of_int given in
  let stated, turned, wanted, turned_back =
    if k = "speed_in_metres" then (quantity given kilometres_per_hour, in_metres_per_second, metres_per_second, in_kilometres_per_hour)
    else (quantity given metres_per_second, in_kilometres_per_hour, kilometres_per_hour, in_metres_per_second)
  in
  let found = turned soundly stated in
  let right = in_units found wanted in
  if turned_back soundly found <> stated then failwith "the speed found, changed back, is not the printed speed";
  (* every factor the wrong way: the printed number is divided by what it
     is to be multiplied by *)
  let inverted = in_units (turned the_wrong_way stated) wanted in
  if times inverted right <> times given given then failwith "the factors used the wrong way do not undo the factors used the right way";
  (right, [ ("factor_inverted", Some inverted); ("hour_as_sixty", Some (in_units (turned with_an_hour_of_sixty_seconds stated) wanted)) ])

(* The same by a journey of an hour, whose metres and seconds are counted. *)
let speed_by_a_journey k given =
  let whole a b = whole_of "a number of the table" (one_in base_facts a b) in
  let seconds = lots (whole Hour Minute) (whole Minute Second) in
  if k = "speed_in_metres" then fraction (lots given (whole Kilometre Metre)) seconds else fraction (lots seconds given) (whole Kilometre Metre)

let examine_speed k prompt =
  match one_wording speed_sentences prompt with
  | asked, [ given ] ->
      if asked <> k then failwith "the wording is that of the other kind";
      note_number (k ^ ": speed") given;
      work_speed k given
  | _ -> failwith "one field was expected"

(* The six things measured: what is asked, in what kind, the sentence, the
   lengths in the unit (two in an area and three in a volume), the unit of
   length given and the one asked for, and whether the cubes of that are to
   be written as litres. *)
type measured = { thing : string; of_kind : string; sentence : string; dimension : int; large : measure; small : measure; litres : bool }

let measures =
  [ { thing = "a carpet"; of_kind = "area_units"; sentence = "A carpet has an area of [`#`] square metres. Find its area in square centimetres.";
      dimension = 2; large = Metre; small = Centimetre; litres = false };
    { thing = "a stamp"; of_kind = "area_units"; sentence = "A stamp has an area of [`#`] square centimetres. Find its area in square millimetres.";
      dimension = 2; large = Centimetre; small = Millimetre; litres = false };
    { thing = "a sheet of glass"; of_kind = "area_units";
      sentence = "A sheet of glass has an area of [`#`] square metres. Find its area in square millimetres."; dimension = 2; large = Metre;
      small = Millimetre; litres = false };
    { thing = "a tank in cubic centimetres"; of_kind = "volume_units";
      sentence = "A tank holds [`#`] cubic metres of water. Find this volume in cubic centimetres."; dimension = 3; large = Metre; small = Centimetre;
      litres = false };
    { thing = "a drop of oil"; of_kind = "volume_units";
      sentence = "A drop of oil has a volume of [`#`] cubic centimetres. Find this volume in cubic millimetres."; dimension = 3; large = Centimetre;
      small = Millimetre; litres = false };
    { thing = "a tank in litres"; of_kind = "volume_units"; sentence = "A tank holds [`#`] cubic metres of water. Find this volume in litres.";
      dimension = 3; large = Metre; small = Decimetre; litres = true } ]

let things_of k = List.filter_map (fun m -> if m.of_kind = k then Some m.thing else None) measures

let work_measure m size =
  let stated = quantity (of_int size) [ (m.large, m.dimension) ] in
  let wanted = if m.litres then [ (Litre, 1) ] else [ (m.small, m.dimension) ] in
  let read q = in_units (if m.litres then cubes_as_litres q else q) wanted in
  let right = read (change soundly stated m.large m.small) in
  (* one of the lengths is changed, and the others are left *)
  let once = in_units (change_one soundly stated m.large m.small) [ (m.large, m.dimension - 1); (m.small, 1) ] in
  ( right,
    [ ("factor_inverted", Some (read (change the_wrong_way stated m.large m.small)));
      ((if m.dimension = 2 then "factor_not_squared" else "factor_not_cubed"), Some once) ] )

(* The same by counting the small squares or cubes in one large one. *)
let measure_by_counting m size =
  let along = whole_of "the small edges along a large one" (one_in base_facts m.large m.small) in
  of_int (lots size (filling ~dimension:m.dimension along))

let examine_measure k prompt =
  match one_wording (List.map (fun m -> (m.thing, m.sentence)) measures) prompt with
  | thing, [ size ] ->
      let m = List.find (fun m -> m.thing = thing) measures in
      if m.of_kind <> k then failwith "the wording is that of the other kind";
      note (k ^ ": what is measured") thing;
      note_number ("the size of " ^ thing) size;
      work_measure m size
  | _ -> failwith "one field was expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

let density_sentences =
  [ ("grams", "A metal has a density of [`#`] grams per cubic centimetre. Find its density in kilograms per cubic metre.");
    ("kilograms", "A liquid has a density of [`#`] kilograms per cubic metre. Find its density in grams per cubic centimetre.") ]

let work_density given_in given =
  let mass, mass_wanted, length, length_wanted = if given_in = "grams" then (Gram, Kilogram, Centimetre, Metre) else (Kilogram, Gram, Metre, Centimetre) in
  let stated = quantity (of_int given) [ (mass, 1); (length, -3) ] in
  let mass_changed = change_one soundly stated mass mass_wanted in
  let volume_changed = change soundly stated length length_wanted in
  let found = change soundly mass_changed length length_wanted in
  if change_one soundly volume_changed mass mass_wanted <> found then failwith "the two changes in the other order give another density";
  if change soundly (change_one soundly found mass_wanted mass) length_wanted length <> stated then
    failwith "the density found, changed back, is not the printed density";
  ( in_units found [ (mass_wanted, 1); (length_wanted, -3) ],
    [ ("mass_only", Some (in_units mass_changed [ (mass_wanted, 1); (length, -3) ]));
      ("volume_only", Some (in_units volume_changed [ (mass, 1); (length_wanted, -3) ])) ] )

(* The same by weighing a cubic metre of the stuff, whose cubic centimetres
   are counted. *)
let density_by_weighing given_in given =
  let cubes = filling ~dimension:3 (whole_of "the centimetres in a metre" (one_in base_facts Metre Centimetre)) in
  let grams_in_a_kilogram = whole_of "the grams in a kilogram" (one_in base_facts Kilogram Gram) in
  if given_in = "grams" then fraction (lots cubes given) grams_in_a_kilogram else fraction (lots given grams_in_a_kilogram) cubes

let examine_density prompt =
  match one_wording density_sentences prompt with
  | given_in, [ given ] ->
      note "density_units: given in" given_in;
      note_number ("density_units: number of " ^ given_in) given;
      work_density given_in given
  | _ -> failwith "one field was expected"

let flow_sentence = "A pump moves [`#`] litres of water a minute. Find the flow in cubic metres an hour."

let work_flow q =
  let stated = quantity (of_int q) [ (Litre, 1); (Minute, -1) ] in
  let in_cubic_metres flow = change soundly (litres_as_cubes flow) Decimetre Metre in
  let volume_changed = in_cubic_metres stated in
  let time_changed = change_one soundly stated Minute Hour in
  let found = change_one soundly volume_changed Minute Hour in
  if in_cubic_metres time_changed <> found then failwith "the two changes in the other order give another flow";
  ( in_units found [ (Metre, 3); (Hour, -1) ],
    [ ("volume_only", Some (in_units volume_changed [ (Metre, 3); (Minute, -1) ])); ("time_only", Some (in_units time_changed [ (Litre, 1); (Hour, -1) ])) ]
  )

(* The same by running the pump for an hour, minute by minute, into tanks of
   a cubic metre, whose litres (cubic decimetres) are counted. *)
let flow_by_running q =
  let minutes = whole_of "the minutes in an hour" (one_in base_facts Hour Minute) in
  let litres_in_a_tank = filling ~dimension:3 (whole_of "the decimetres in a metre" (one_in base_facts Metre Decimetre)) in
  fraction (lots minutes q) litres_in_a_tank

let examine_flow prompt =
  match numbers flow_sentence prompt with
  | [ q ] ->
      note_number "flow_rate: litres a minute" q;
      work_flow q
  | _ -> failwith "one field was expected"

let fuel_sentences =
  [ ("litres", "A car uses [`#`] litres of fuel for every [`100`] kilometres. How many kilometres does it go on one litre?");
    ("kilometres", "A car goes [`#`] kilometres on one litre of fuel. How many litres does it use for [`100`] kilometres?") ]

(* What a question of fuel asks for, by a journey on a tank of so many
   litres. The use of fuel is stated, or asked, for a stretch of so many
   kilometres. Where the litres for a stretch are given, the tank lasts for
   the tank over those litres of such stretches, and the kilometres of the
   journey are shared among the litres of the tank. Where the kilometres on
   a litre are given, the journey is that for each litre of the tank, it is
   cut into stretches, and the tank is shared among them. *)
let by_a_tank given_as ~tank ~stretch x =
  if given_as = "litres" then begin
    let stretches = over tank x in
    let kilometres = times stretches stretch in
    over kilometres tank
  end
  else begin
    let kilometres = times tank x in
    let stretches = over kilometres stretch in
    over tank stretches
  end

let hundred = of_int 100

let work_fuel given_as x =
  let x = of_int x in
  let on_two_tanks ~stretch =
    let found = by_a_tank given_as ~tank:(of_int 60) ~stretch x in
    if by_a_tank given_as ~tank:(of_int 45) ~stretch x <> found then failwith "another tank gives another answer";
    found
  in
  let right = on_two_tanks ~stretch:hundred in
  (* the answer is put into the question of the other wording *)
  let other = if given_as = "litres" then "kilometres" else "litres" in
  if by_a_tank other ~tank:(of_int 60) ~stretch:hundred right <> x then failwith "the answer does not give the printed number back";
  if right = x then failwith "the answer is the printed number";
  (* the printed number over 100 as it stands, which is the right answer
     turned over *)
  let as_it_stands = over x hundred in
  if times as_it_stands right <> one then failwith "the printed number over 100 is not the answer turned over";
  (right, [ ("hundred_forgotten", Some (on_two_tanks ~stretch:one)); ("not_inverted", Some as_it_stands) ])

let examine_fuel prompt =
  match one_wording fuel_sentences prompt with
  | given_as, [ x ] ->
      note "fuel_use: given" given_as;
      note_number ("fuel_use: number of " ^ given_as) x;
      work_fuel given_as x
  | _ -> failwith "one field was expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

let map_sentence = "A field covers [`#`] square centimetres on a map of scale [`1 : #`]. Find the true area of the field in square metres."

(* The area of a field that is drawn as a rectangle of two sides, in
   centimetres, on a map of a scale: so many of the sides are made the scale
   times as long, so many are changed into metres, and the two are
   multiplied. *)
let area_of_field ~sides_scaled ~sides_changed (first, second) scale =
  let side place drawn =
    let length = quantity (if place < sides_scaled then times drawn scale else drawn) [ (Centimetre, 1) ] in
    if place < sides_changed then change_one soundly length Centimetre Metre else length
  in
  by (side 0 first) (side 1 second)

let work_map drawn n =
  let drawn = of_int drawn and scale = of_int n in
  let on_two_rectangles ~sides_scaled ~sides_changed units =
    let of_width width = in_units (area_of_field ~sides_scaled ~sides_changed (over drawn width, width) scale) units in
    let found = of_width one in
    if of_width (of_int 2) <> found then failwith "another rectangle of the same area gives another answer";
    found
  in
  ( on_two_rectangles ~sides_scaled:2 ~sides_changed:2 [ (Metre, 2) ],
    [ ("scale_not_squared", Some (on_two_rectangles ~sides_scaled:1 ~sides_changed:2 [ (Metre, 2) ]));
      ("length_factor_only", Some (on_two_rectangles ~sides_scaled:2 ~sides_changed:1 [ (Metre, 1); (Centimetre, 1) ])) ] )

(* The same by the square centimetres of the field: each one drawn stands
   for a square the scale long and the scale wide, and the squares of a
   square metre are counted. *)
let map_by_squares drawn n =
  let squares = filling ~dimension:2 (whole_of "the centimetres in a metre" (one_in base_facts Metre Centimetre)) in
  fraction (lots drawn (n * n)) squares

let examine_map prompt =
  match numbers map_sentence prompt with
  | [ drawn; n ] ->
      note_number "map_area: square centimetres drawn" drawn;
      note_number "map_area: scale" n;
      work_map drawn n
  | _ -> failwith "two fields were expected"

let tap_sentence = "A tap fills a jug of [`#`] millilitres in [`#`] seconds. Find the flow of the tap in litres an hour."

let work_tap v t =
  let stated = per (quantity (of_int v) [ (Millilitre, 1) ]) (quantity (of_int t) [ (Second, 1) ]) in
  let litres_an_hour = [ (Litre, 1); (Hour, -1) ] in
  let turned manner = in_units (change_one manner (change_one manner stated Millilitre Litre) Second Hour) litres_an_hour in
  ( turned soundly,
    [ ("hour_as_sixty", Some (turned with_an_hour_of_sixty_seconds));
      ("millilitres_kept", Some (in_units (change_one soundly stated Second Hour) [ (Millilitre, 1); (Hour, -1) ])) ] )

(* The same by leaving the tap on for an hour: what runs in each second is
   added, second by second, and poured into bottles of a litre. *)
let tap_by_running v t =
  let whole a b = whole_of "a number of the table" (one_in base_facts a b) in
  let each_second = fraction v t in
  let run = ref nothing in
  for _ = 1 to whole Hour Minute do
    for _ = 1 to whole Minute Second do
      run := plus !run each_second
    done
  done;
  over !run (of_int (whole Litre Millilitre))

let examine_tap prompt =
  match numbers tap_sentence prompt with
  | [ v; t ] ->
      note_number "tap_rate: millilitres" v;
      note_number "tap_rate: seconds" t;
      work_tap v t
  | _ -> failwith "two fields were expected"

let pickup_sentence =
  "A car starts from rest and reaches [`#`] kilometres per hour in [`#`] seconds, speeding up steadily. Find its acceleration in metres per second squared."

let work_pickup speed t =
  let stated = quantity (of_int speed) kilometres_per_hour and time = quantity (of_int t) [ (Second, 1) ] in
  let squared = [ (Metre, 1); (Second, -2) ] in
  let right = in_units (per (in_metres_per_second soundly stated) time) squared in
  (* a car that gains so much speed in each of the seconds *)
  let reached = List.fold_left (fun so_far _ -> plus so_far right) nothing (ints 1 t) in
  if in_kilometres_per_hour soundly (quantity reached metres_per_second) <> stated then failwith "a car that speeds up so does not reach the printed speed";
  if not (is_whole (over reached (of_int 5))) then failwith "the speed is not a multiple of 5 metres per second";
  ( right,
    [ ("factor_inverted", Some (in_units (per (in_metres_per_second the_wrong_way stated) time) squared));
      ("speed_not_converted", Some (in_units (per stated time) [ (Kilometre, 1); (Hour, -1); (Second, -1) ])) ] )

let examine_pickup prompt =
  match numbers pickup_sentence prompt with
  | [ speed; t ] ->
      note_number "acceleration_units: kilometres per hour" speed;
      note_number "acceleration_units: seconds" t;
      work_pickup speed t
  | _ -> failwith "two fields were expected"

(* The right answer of a question and what each mistake that bears on it
   makes of it, found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match kind q with
  | ("speed_in_metres" | "speed_in_kilometres") as k -> examine_speed k prompt
  | ("area_units" | "volume_units") as k -> examine_measure k prompt
  | "density_units" -> examine_density prompt
  | "flow_rate" -> examine_flow prompt
  | "fuel_use" -> examine_fuel prompt
  | "map_area" -> examine_map prompt
  | "tap_rate" -> examine_tap prompt
  | "acceleration_units" -> examine_pickup prompt
  | k -> failwith ("unknown kind " ^ k)

(* ---- The engine's answer ------------------------------------------------------ *)

(* The fraction that a value is: every answer of this grammar is a number. *)
let reading = function
  | Rhema_engine.Num n -> fraction n.Rhema_number.numerator n.Rhema_number.denominator
  | other -> failwith ("an answer of an unexpected type: " ^ Rhema_engine.describe_value other)

(* ---- The kinds ------------------------------------------------------------------ *)

(* What each mistake's description says, word for word. *)
let said =
  [ ("factor_inverted", "multiplies by the factor where it is to be divided by, or the other way round");
    ("hour_as_sixty", "takes an hour to have 60 seconds"); ("factor_not_squared", "uses the factor for lengths, without squaring it");
    ("factor_not_cubed", "uses the factor for lengths, without cubing it"); ("mass_only", "changes the unit of mass and leaves the unit of volume");
    ("volume_only", "changes the unit of volume and leaves the other unit"); ("time_only", "changes the unit of time and leaves the unit of volume");
    ("hundred_forgotten", "leaves out the hundred kilometres"); ("not_inverted", "divides by 100 and does not turn the ratio over");
    ("scale_not_squared", "multiplies by the scale once, as for a length"); ("length_factor_only", "takes a square metre to have 100 square centimetres");
    ("millilitres_kept", "leaves the millilitres as they are"); ("speed_not_converted", "leaves the speed in kilometres per hour") ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* The kinds, their prices, the mistakes that bear on them, and the type of
   their answers (a whole number, or a number that is whole in some
   questions and a fraction in others). Every answer is positive. *)
type shape = Whole | Whole_or_fraction

let kinds =
  [ ("speed_in_metres", 1, [ "factor_inverted"; "hour_as_sixty" ], Whole_or_fraction); ("speed_in_kilometres", 1, [ "factor_inverted"; "hour_as_sixty" ], Whole);
    ("area_units", 1, [ "factor_inverted"; "factor_not_squared" ], Whole); ("volume_units", 1, [ "factor_inverted"; "factor_not_cubed" ], Whole);
    ("density_units", 2, [ "mass_only"; "volume_only" ], Whole_or_fraction); ("flow_rate", 2, [ "volume_only"; "time_only" ], Whole_or_fraction);
    ("fuel_use", 2, [ "hundred_forgotten"; "not_inverted" ], Whole_or_fraction); ("map_area", 3, [ "scale_not_squared"; "length_factor_only" ], Whole);
    ("tap_rate", 3, [ "hour_as_sixty"; "millilitres_kept" ], Whole_or_fraction);
    ("acceleration_units", 3, [ "factor_inverted"; "speed_not_converted" ], Whole_or_fraction) ]

let lookup k = List.find_opt (fun (name, _, _, _) -> name = k) kinds

(* The members of a list that are in another, in the order of the first. *)
let those_of all some = List.filter (fun name -> List.mem name some) all

(* ---- Every combination of numbers ---------------------------------------------- *)

(* Every question the grammar can ask, by its kind and its numbers, with the
   answer and the mistakes worked out here and the answer found a second
   way, where there is one. *)
let every_combination () =
  let both first second = List.concat_map (fun a -> List.map (fun b -> (a, b)) second) first in
  let named k format = Printf.sprintf "%s with %s" k format in
  List.concat_map
    (fun (k, offered) -> List.map (fun given -> (k, named k (string_of_int given), work_speed k given, Some (speed_by_a_journey k given))) offered)
    [ ("speed_in_metres", speeds_of_a_train); ("speed_in_kilometres", speeds_of_a_car) ]
  @ List.concat_map
      (fun m ->
        List.map
          (fun size -> (m.of_kind, named m.thing (string_of_int size), work_measure m size, Some (measure_by_counting m size)))
          sizes_measured)
      measures
  @ List.concat_map
      (fun (given_in, offered) ->
        List.map
          (fun given ->
            ( "density_units",
              named given_in (string_of_int given),
              work_density given_in given,
              Some (density_by_weighing given_in given) ))
          offered)
      [ ("grams", densities_in_grams); ("kilograms", densities_in_kilograms) ]
  @ List.map (fun q -> ("flow_rate", named "flow_rate" (string_of_int q), work_flow q, Some (flow_by_running q))) flows_of_a_pump
  @ List.concat_map
      (fun given_as -> List.map (fun x -> ("fuel_use", named given_as (string_of_int x), work_fuel given_as x, None)) numbers_of_fuel)
      [ "litres"; "kilometres" ]
  @ List.map
      (fun (drawn, n) -> ("map_area", named "map_area" (Printf.sprintf "%d and %d" drawn n), work_map drawn n, Some (map_by_squares drawn n)))
      (both areas_drawn scales_of_a_map)
  @ List.map
      (fun (v, t) -> ("tap_rate", named "tap_rate" (Printf.sprintf "%d and %d" v t), work_tap v t, Some (tap_by_running v t)))
      (both jugs seconds_of_a_tap)
  @ List.map
      (fun (speed, t) -> ("acceleration_units", named "acceleration_units" (Printf.sprintf "%d and %d" speed t), work_pickup speed t, None))
      (both speeds_reached seconds_of_a_pickup)

(* Each of them is looked at: the second way agrees, the answer is of its
   kind's sort, and each mistake of the kind is a positive number that
   WeBWorK tells from the right answer. How many there are. *)
let sweep () =
  let all = every_combination () in
  List.iter
    (fun (k, name, (right, slips), second) ->
      let bearing, shape = match lookup k with Some (_, _, bearing, shape) -> (bearing, shape) | None -> ([], Whole) in
      (match second with
       | Some other when other <> right -> fail (Printf.sprintf "sweep: %s: worked out %s, and %s the second way" name (show right) (show other))
       | _ -> ());
      if not (positive right) then fail (Printf.sprintf "sweep: %s: the answer %s is not positive" name (show right));
      if shape = Whole && not (is_whole right) then fail (Printf.sprintf "sweep: %s: the answer %s is not a whole number" name (show right));
      if List.map fst slips <> bearing then fail (Printf.sprintf "sweep: %s: the mistakes worked out are not those that bear on %s" name k);
      List.iter
        (fun (mistake, slip) ->
          match slip with
          | None -> fail (Printf.sprintf "sweep: %s: %s leads to nothing" name mistake)
          | Some slip ->
              if not (positive slip) then fail (Printf.sprintf "sweep: %s: %s gives %s, which is not positive" name mistake (show slip));
              if slip = right then fail (Printf.sprintf "sweep: %s: %s comes to the right answer %s" name mistake (show right))
              else if not (told_apart ~whole:(is_whole right) (worth right) (worth slip)) then
                fail (Printf.sprintf "sweep: %s: %s gives %s, too near the answer %s" name mistake (show slip) (show right)))
        slips)
    all;
  List.length all

(* ---- The working of this file, tried on examples --------------------------- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  List.iter
    (fun text -> expect ("this number should be refused: " ^ text) (refused (fun () -> integer text)))
    [ "01"; ""; "+3"; "-3"; "3 "; "3.0"; "x" ];
  expect "a number is read" (integer "36" = 36 && integer "0" = 0);
  expect "sameness" (same 0.0 1e-12 && same 2.4 (12.0 /. 5.0) && (not (same 100.0 100.001)) && not (same 0.0 0.001));
  expect "the whole numbers between two" (ints 3 6 = [ 3; 4; 5; 6 ] && ints 4 4 = [ 4 ] && multiples_of 5 2 4 = [ 10; 15; 20 ]);
  (* fractions *)
  expect "fractions are in lowest terms" (fraction 6 (-4) = { top = -3; bottom = 2 } && fraction 0 5 = { top = 0; bottom = 1 });
  expect "a fraction over 0 is refused" (refused (fun () -> fraction 1 0) && refused (fun () -> over one nothing));
  expect "the arithmetic of fractions"
    (plus (fraction 1 2) (fraction 1 3) = fraction 5 6
    && times (fraction 2 3) (fraction 3 4) = fraction 1 2
    && times (fraction (-2) 3) (fraction 9 4) = fraction (-3) 2
    && times nothing (fraction 3 4) = nothing
    && times (of_int 500000000) (fraction 1 1000000) = of_int 500
    && over (fraction 2 3) (fraction 4 9) = fraction 3 2
    && over (fraction 2 3) (fraction (-4) 9) = fraction (-3) 2
    && positive (fraction 1 9)
    && (not (positive nothing))
    && (not (positive (fraction (-1) 9)))
    && is_whole (fraction 8 4)
    && (not (is_whole (fraction 8 3)))
    && worth (fraction 7 4) = 1.75
    && show (fraction 6 4) = "3/2"
    && show (fraction 6 3) = "2");
  expect "whole numbers are told from others" (whole_of "it" (fraction 8 4) = 2 && refused (fun () -> whole_of "it" (fraction 8 3)));
  (* the table *)
  let table = one_in base_facts in
  expect "the facts as they stand"
    (table Kilometre Metre = of_int 1000 && table Metre Centimetre = of_int 100 && table Centimetre Millimetre = of_int 10
    && table Metre Decimetre = of_int 10 && table Hour Minute = of_int 60 && table Minute Second = of_int 60
    && table Kilogram Gram = of_int 1000 && table Litre Millilitre = of_int 1000 && List.length base_facts = 8);
  expect "a fact gone back along" (table Gram Kilogram = fraction 1 1000 && table Second Minute = fraction 1 60);
  expect "from fact to fact"
    (table Hour Second = of_int 3600 && table Second Hour = fraction 1 3600 && table Kilometre Millimetre = of_int 1000000
    && table Decimetre Centimetre = of_int 10 && table Millimetre Decimetre = fraction 1 100 && table Metre Metre = one);
  expect "no way from a length to a time" (ways base_facts Metre Second = [] && refused (fun () -> table Metre Second) && refused (fun () -> table Gram Litre));
  expect "two ways are refused"
    (List.length (ways ((Decimetre, 10, Centimetre) :: base_facts) Metre Centimetre) = 2
    && refused (fun () -> one_in ((Decimetre, 10, Centimetre) :: base_facts) Metre Centimetre));
  expect "an hour of 60 seconds"
    (one_in hour_of_sixty_seconds Hour Second = of_int 60
    && one_in hour_of_sixty_seconds Second Hour = fraction 1 60
    && one_in hour_of_sixty_seconds Kilometre Metre = of_int 1000
    && List.length hour_of_sixty_seconds = 8
    && hour_of_sixty_seconds <> base_facts);
  (* quantities *)
  let square_metres n = quantity (of_int n) [ (Metre, 2) ] in
  expect "units are kept tidy"
    (tidy [ (Second, -1); (Metre, 1); (Second, -1); (Gram, 1); (Gram, -1) ] = [ (Metre, 1); (Second, -2) ]
    && quantity one [ (Metre, 1); (Metre, 1) ] = square_metres 1
    && power (square_metres 3) Metre = 2
    && power (square_metres 3) Second = 0);
  expect "quantities are multiplied and divided"
    (by (quantity (of_int 3) [ (Metre, 1) ]) (quantity (of_int 4) [ (Metre, 1) ]) = square_metres 12
    && per (quantity (of_int 90) [ (Kilometre, 1) ]) (quantity (of_int 2) [ (Hour, 1) ]) = quantity (of_int 45) kilometres_per_hour
    && per (square_metres 6) (quantity (of_int 4) [ (Metre, 1) ]) = quantity (fraction 3 2) [ (Metre, 1) ]);
  expect "the number of a quantity in its units"
    (in_units (square_metres 7) [ (Metre, 2) ] = of_int 7
    && in_units (quantity (of_int 7) kilometres_per_hour) [ (Hour, -1); (Kilometre, 1) ] = of_int 7
    && refused (fun () -> in_units (square_metres 7) [ (Metre, 1) ])
    && refused (fun () -> in_units (square_metres 7) [ (Centimetre, 2) ]));
  expect "a length is changed" (change_one soundly (quantity (of_int 3) [ (Kilometre, 1) ]) Kilometre Metre = quantity (of_int 3000) [ (Metre, 1) ]);
  expect "a unit below the line is changed"
    (change_one soundly (quantity (of_int 2) [ (Metre, 1); (Second, -1) ]) Second Minute = quantity (of_int 120) [ (Metre, 1); (Minute, -1) ]);
  expect "one length of an area is changed, and then the other"
    (change_one soundly (square_metres 3) Metre Centimetre = quantity (of_int 300) [ (Metre, 1); (Centimetre, 1) ]
    && change soundly (square_metres 3) Metre Centimetre = quantity (of_int 30000) [ (Centimetre, 2) ]
    && change soundly (quantity (of_int 5) [ (Second, -2) ]) Second Minute = quantity (of_int 18000) [ (Minute, -2) ]);
  expect "a unit that is not there is not changed"
    (refused (fun () -> change_one soundly (square_metres 3) Second Hour) && refused (fun () -> change soundly (square_metres 3) Centimetre Metre));
  expect "the wrong way"
    (change_one the_wrong_way (quantity (of_int 3) [ (Kilometre, 1) ]) Kilometre Metre = quantity (fraction 3 1000) [ (Metre, 1) ]
    && change the_wrong_way (square_metres 3) Metre Centimetre = quantity (fraction 3 10000) [ (Centimetre, 2) ]);
  expect "an hour of 60 seconds in a speed"
    (in_metres_per_second with_an_hour_of_sixty_seconds (quantity (of_int 6) kilometres_per_hour) = quantity (of_int 100) metres_per_second);
  expect "a litre is a cubic decimetre"
    (litres_as_cubes (quantity (of_int 4) [ (Litre, 1) ]) = quantity (of_int 4) [ (Decimetre, 3) ]
    && cubes_as_litres (quantity (of_int 4) [ (Decimetre, 3) ]) = quantity (of_int 4) [ (Litre, 1) ]
    && litres_as_cubes (quantity (of_int 4) [ (Litre, 1); (Minute, -1) ]) = quantity (of_int 4) [ (Decimetre, 3); (Minute, -1) ]
    && refused (fun () -> litres_as_cubes (square_metres 2))
    && refused (fun () -> cubes_as_litres (square_metres 2))
    && refused (fun () -> cubes_as_litres (quantity one [ (Decimetre, 2) ])));
  expect "a millilitre is a cubic centimetre"
    (change_one soundly (quantity one [ (Litre, 1) ]) Litre Millilitre = quantity (of_int 1000) [ (Millilitre, 1) ]
    && change soundly (litres_as_cubes (quantity one [ (Litre, 1) ])) Decimetre Centimetre = quantity (of_int 1000) [ (Centimetre, 3) ]);
  (* what the comments of the grammar say *)
  expect "18 kilometres per hour are 5 metres per second"
    (in_metres_per_second soundly (quantity (of_int 18) kilometres_per_hour) = quantity (of_int 5) metres_per_second
    && in_kilometres_per_hour soundly (quantity (of_int 5) metres_per_second) = quantity (of_int 18) kilometres_per_hour);
  expect "a hundred centimetres in a metre make ten thousand square centimetres in a square metre"
    (counted_in ~dimension:2 100 = 10000 && change soundly (square_metres 1) Metre Centimetre = quantity (of_int 10000) [ (Centimetre, 2) ]);
  expect "small squares and cubes are counted"
    (counted_in ~dimension:1 7 = 7 && counted_in ~dimension:2 10 = 100 && counted_in ~dimension:3 10 = 1000 && filling ~dimension:3 10 = 1000
    && filling ~dimension:3 10 = 1000 && lots 7 12 = 84 && lots 0 12 = 0);
  List.iter
    (fun (m, factor) ->
      expect ("the factor for " ^ m.thing) (fst (work_measure m 1) = of_int factor && measure_by_counting m 1 = of_int factor))
    (List.combine measures [ 10000; 100; 1000000; 1000000; 1000; 1000 ]);
  expect "a gram per cubic centimetre is 1000 kilograms per cubic metre"
    (fst (work_density "grams" 1) = of_int 1000 && density_by_weighing "grams" 1 = of_int 1000);
  expect "10 litres for 100 kilometres are 10 kilometres on a litre"
    (by_a_tank "litres" ~tank:(of_int 60) ~stretch:hundred (of_int 10) = of_int 10
    && by_a_tank "kilometres" ~tank:(of_int 60) ~stretch:hundred (of_int 10) = of_int 10
    && refused (fun () -> work_fuel "litres" 10)
    && refused (fun () -> work_fuel "kilometres" 10));
  (* each form on an exercise whose answer is known *)
  let some = List.map (fun (name, slip) -> (name, Some slip)) in
  expect "72 kilometres per hour"
    (work_speed "speed_in_metres" 72 = (of_int 20, some [ ("factor_inverted", fraction 1296 5); ("hour_as_sixty", of_int 1200) ])
    && speed_by_a_journey "speed_in_metres" 72 = of_int 20);
  expect "20 metres per second"
    (work_speed "speed_in_kilometres" 20 = (of_int 72, some [ ("factor_inverted", fraction 50 9); ("hour_as_sixty", fraction 6 5) ])
    && speed_by_a_journey "speed_in_kilometres" 20 = of_int 72);
  (let measure thing = work_measure (List.find (fun m -> m.thing = thing) measures) in
   expect "3 square metres"
     (measure "a carpet" 3 = (of_int 30000, some [ ("factor_inverted", fraction 3 10000); ("factor_not_squared", of_int 300) ]));
   expect "5 cubic centimetres" (measure "a drop of oil" 5 = (of_int 5000, some [ ("factor_inverted", fraction 1 200); ("factor_not_cubed", of_int 50) ]));
   expect "2 cubic metres in litres" (measure "a tank in litres" 2 = (of_int 2000, some [ ("factor_inverted", fraction 1 500); ("factor_not_cubed", of_int 20) ])));
  expect "the things of a kind" (things_of "area_units" = [ "a carpet"; "a stamp"; "a sheet of glass" ] && List.length (things_of "volume_units") = 3);
  expect "iron, of 8 grams per cubic centimetre"
    (work_density "grams" 8 = (of_int 8000, some [ ("mass_only", fraction 1 125); ("volume_only", of_int 8000000) ]));
  expect "water, of 1000 kilograms per cubic metre"
    (work_density "kilograms" 1000 = (one, some [ ("mass_only", of_int 1000000); ("volume_only", fraction 1 1000) ])
    && density_by_weighing "kilograms" 1000 = one);
  expect "a pump of 50 litres a minute"
    (work_flow 50 = (of_int 3, some [ ("volume_only", fraction 1 20); ("time_only", of_int 3000) ]) && flow_by_running 50 = of_int 3);
  expect "8 litres for 100 kilometres"
    (work_fuel "litres" 8 = (fraction 25 2, some [ ("hundred_forgotten", fraction 1 8); ("not_inverted", fraction 2 25) ]));
  expect "25 kilometres on a litre" (work_fuel "kilometres" 25 = (of_int 4, some [ ("hundred_forgotten", fraction 1 25); ("not_inverted", fraction 1 4) ]));
  (* 2 centimetres by 2 on a map of 1 : 50000 are a kilometre by a kilometre *)
  expect "4 square centimetres on a map of 1 : 50000"
    (work_map 4 50000 = (of_int 1000000, some [ ("scale_not_squared", of_int 20); ("length_factor_only", of_int 100000000) ])
    && map_by_squares 4 50000 = of_int 1000000);
  expect "the sides of a field"
    (area_of_field ~sides_scaled:2 ~sides_changed:2 (of_int 3, of_int 2) (of_int 1000) = square_metres 600
    && area_of_field ~sides_scaled:0 ~sides_changed:0 (of_int 3, of_int 2) (of_int 1000) = quantity (of_int 6) [ (Centimetre, 2) ]
    && area_of_field ~sides_scaled:1 ~sides_changed:0 (of_int 3, of_int 2) (of_int 1000) = quantity (of_int 6000) [ (Centimetre, 2) ]);
  (* 50 millilitres a second are 3 litres a minute *)
  expect "a jug of 500 millilitres in 10 seconds"
    (work_tap 500 10 = (of_int 180, some [ ("hour_as_sixty", of_int 3); ("millilitres_kept", of_int 180000) ]) && tap_by_running 500 10 = of_int 180);
  (* 72 kilometres per hour are 20 metres per second *)
  expect "72 kilometres per hour in 10 seconds"
    (work_pickup 72 10 = (of_int 2, some [ ("factor_inverted", fraction 648 25); ("speed_not_converted", fraction 36 5) ]));
  expect "a speed that is no multiple of 5 metres per second is refused" (refused (fun () -> work_pickup 9 2));
  (* reading *)
  expect "the numbers of a sentence" (numbers "a [`#`] b [`1 : #`]?" "a [`3`] b [`1 : 12`]?" = [ 3; 12 ] && numbers "a." "a." = []);
  List.iter
    (fun prompt -> expect ("this sentence should be refused: " ^ prompt) (refused (fun () -> numbers "a [`#`] b [`#`] c." prompt)))
    [ "a [`3`] b [`1`] c"; "a [`3`] b [`2`] c.."; "a [`3`] b [`02`] c."; "a [`3`] b [`x`] c."; " a [`3`] b [`2`] c."; "a [`3`] b [`\\frac{1}{2}`] c."; "a [`3`] b [`2`] cx" ];
  expect "one wording of several"
    (one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "b [`7`]." = ("that", [ 7 ])
    && refused (fun () -> one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "c [`7`].")
    && refused (fun () -> one_wording [ ("this", "a [`#`]."); ("that", "a [`#`].") ] "a [`7`]."));
  expect "a 1 before a unit in the plural is seen"
    (one_before_a_unit "a density of [`1`] grams per cubic centimetre." && one_before_a_unit "in [`1`] seconds"
    && (not (one_before_a_unit "of scale [`1 : 1000`]. Find"))
    && not (one_before_a_unit "of [`11`] grams and [`21`] seconds"));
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
    [ ("a text", Rhema_engine.Text "3"); ("a plain number", Rhema_engine.Plain (Rhema_engine.Num (Rhema_number.of_int 3))) ];
  expect "the mistakes of a kind in the order of the header" (those_of [ "a"; "b"; "c" ] [ "c"; "a" ] = [ "a"; "c" ])

(* ---- The questions ----------------------------------------------------------- *)

(* How many questions are generated at each budget: enough for every number
   that a form is asked with to come up. *)
let questions_at = 4000
let seed_offset = 0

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
           | Whole_or_fraction -> note (k ^ ": the answer is") (if is_whole got then "a whole number" else "a fraction"));
          if not (positive got) then fail (Printf.sprintf "%s: the answer %s is not a positive number, for %S" k (show got) p);
          match expected q with
          | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
          | want, slips ->
              if got <> want then fail (Printf.sprintf "%s: answer %s, worked out %s, for %S" k (show got) (show want) p);
              if List.map fst slips <> bearing then fail (Printf.sprintf "%s: the mistakes worked out are not those that bear on it" k);
              (* a mistake that comes to the right answer is not one; the
                 going through of every combination has shown that none does *)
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
                fail
                  (Printf.sprintf "%s: the mistakes listed are [%s], not [%s], for %S" k (String.concat ", " names)
                     (String.concat ", " due) p);
              List.iter
                (fun (m : Rhema_engine.mistaken) ->
                  (match List.assoc_opt m.mistake said with
                   | Some words ->
                       if m.description <> words then
                         fail (Printf.sprintf "%s is described as %S, not %S" m.mistake m.description words)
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
                          | Some slip when given <> slip ->
                              fail (Printf.sprintf "%s: %s gives %s, worked out %s, for %S" k m.mistake (show given) (show slip) p)
                          | _ -> ()))
                  | _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                made))

let () =
  trials ();
  (* the mistakes that bear on a kind are in the order of their declarations *)
  List.iter
    (fun (k, _, bearing, _) -> if those_of declared_order bearing <> bearing then fail (k ^ ": its mistakes are not in the order of the header"))
    kinds;
  if List.length said <> 13 then fail "the header speaks of thirteen mistakes";
  (* every combination of numbers, before any question is generated *)
  (match sweep () with
   | 748 -> ()
   | combinations -> fail (Printf.sprintf "%d combinations of numbers were gone through, not 748" combinations)
   | exception Failure m -> fail ("sweep: " ^ m));
  let base = load_file "units.rhm" in
  let seen = Hashtbl.create 32 and generated = Hashtbl.create 4 in
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at - 1 do
      Random.init (seed + seed_offset + (100000 * cost));
      match Rhema_engine.generate spec with
      | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "cost %d seed %d: %s" cost seed m)
      | q -> (
          let k = kind q and p = q.Rhema_engine.prompt in
          Hashtbl.replace seen k ();
          Hashtbl.replace generated cost (1 + Option.value ~default:0 (Hashtbl.find_opt generated cost));
          if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
          if one_before_a_unit p then fail (Printf.sprintf "%s: a unit in the plural after 1, for %S" k p);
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
    if count < questions_at / 2 then fail (Printf.sprintf "only %d questions at cost %d" count cost)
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
  let these = List.map string_of_int in
  let sorts =
    List.filter_map
      (fun (k, _, _, shape) -> if shape = Whole_or_fraction then Some (k ^ ": the answer is", [ "a whole number"; "a fraction" ]) else None)
      kinds
  in
  let choices =
    [ ("speed_in_metres: speed", these speeds_of_a_train); ("speed_in_kilometres: speed", these speeds_of_a_car);
      ("area_units: what is measured", things_of "area_units"); ("volume_units: what is measured", things_of "volume_units") ]
    @ List.map (fun m -> ("the size of " ^ m.thing, these sizes_measured)) measures
    @ [ ("density_units: given in", [ "grams"; "kilograms" ]); ("density_units: number of grams", these densities_in_grams);
        ("density_units: number of kilograms", these densities_in_kilograms); ("flow_rate: litres a minute", these flows_of_a_pump);
        ("fuel_use: given", [ "litres"; "kilometres" ]); ("fuel_use: number of litres", these numbers_of_fuel);
        ("fuel_use: number of kilometres", these numbers_of_fuel); ("map_area: square centimetres drawn", these areas_drawn);
        ("map_area: scale", these scales_of_a_map); ("tap_rate: millilitres", these jugs); ("tap_rate: seconds", these seconds_of_a_tap);
        ("acceleration_units: kilometres per hour", these speeds_reached); ("acceleration_units: seconds", these seconds_of_a_pickup) ]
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
  if !failures = 0 then print_endline "Rhema units tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d units test(s) failed." !failures);
    exit 1
  end
