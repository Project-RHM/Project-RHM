(* Independent checks for solutions.rhm. Nothing here uses the grammar's
   formulas: neither c V / 1000 for an amount, nor m / M, nor the mean
   weighed by the volumes, nor V (f - 1) for the water to add, nor a power of
   the dilution factor. Every question is matched against the whole sentence
   of its form, each number in the sentence is read from its place (the
   constants too: the 1000 cubic centimetres of a litre, the 1000 millimoles
   of a mole, the 1 cubic centimetre that is taken at each dilution, the
   molar mass and the moles of sodium hydroxide that react with a mole of
   the acid), and the answer is found again from what a solution is, in
   exact fractions:

   - a beaker holds so many moles of a substance in so many cubic
     centimetres. A litre of a solution of c moles per litre holds c moles,
     shared out evenly over its cubic centimetres; a solution is poured into
     a beaker one cubic centimetre at a time, each bringing its share, and
     water is poured in the same way, bringing nothing. The concentration of
     what a beaker holds is the moles that a litre of it would hold: the
     share of one cubic centimetre, as many times over as a litre has
     cubic centimetres;
   - a solution is made up to a volume by pouring water into it, one cubic
     centimetre at a time, until it comes to the mark; the water to add to
     bring a solution down to a concentration is found by pouring in water
     in that way until the concentration is the one wanted, and counting;
   - a mole of a substance weighs its molar mass, and the molar mass is
     found again from the formula of the substance and the relative atomic
     masses (H 1, C 12, O 16, Na 23, S 32, K 39, Cu 64); the moles in a mass
     are the times the molar mass goes into it, and the mass of an amount is
     the molar mass taken that many times;
   - in a titration each hydrogen of the acid meets one hydroxide of the
     base: hydrochloric acid, HCl, has one hydrogen, sulfuric acid, H2SO4,
     two, and sodium hydroxide, NaOH, one hydroxide. The moles of sodium
     hydroxide that react with a mole of the acid follow from that, and the
     question must print that very number;
   - a dilution takes some of a solution and makes it up with water; each
     of a series of dilutions is made in a beaker of its own, from the
     solution of the one before.

   What a question does not state (the size of a litre, where it is not
   printed) is given two different values, and both must lead to the same
   answer. The engine's answer must be the very fraction found. Form by
   form:

   - concentration_found: the moles printed, in a beaker of the volume
     printed; its concentration. amount_found: the solution is poured in,
     one cubic centimetre at a time; the moles in the beaker. The mistake
     cm3_kept does the same working with a litre taken to be a single
     cubic centimetre. The promise: a whole litre is not asked, so that the
     answer is none of the numbers the question prints.
   - amount_from_mass: the moles in the mass printed; the mistake
     molar_mass_multiplied takes the mass times the molar mass.
     mass_from_amount: the mass of the amount printed; the mistake
     molar_mass_divided takes the amount over the molar mass. Each of the
     two is listed on its own kind alone.
   - made_up_to: the solution is poured in and made up to the mark; the
     mistake ratio_inverted multiplies the concentration by the number of
     times the volume has grown, and is listed on this kind alone.
     water_added: the solution and then the water are poured in; the
     mistake water_as_total shares the moles out over the water alone, and
     is listed on this kind alone.
   - water_to_add: the water is poured in until the concentration is the
     lower one, and the cubic centimetres poured are counted. The mistake
     total_given gives what the beaker holds at the end. The promise:
     halving is not asked, so that the answer is none of the numbers the
     question prints.
   - mass_to_dissolve: the moles in the solution that is wanted, as it is
     poured in; their mass. The mistake cm3_kept takes a litre to be a cubic
     centimetre, and moles_given gives the moles.
   - mixed_concentration: the two solutions are poured into one beaker. The
     mistake concentrations_averaged takes half the sum of the two
     concentrations, and concentrations_added the sum. The promises: the two
     concentrations differ, and the mean is more than 1% away from the
     answer unless the two volumes are equal, where it is the answer and is
     not listed. Means more than 2% away and means 1% to 2% away both come
     up, and more questions are drawn at this price, so that the few
     mixtures whose mean is just 1% away would be seen if they were asked.
   - titration_one_to_one, titration_one_to_two: the acid that is run in is
     poured into a beaker; its moles are taken as many times as the formulas
     say, and shared out over the volume of the base. The mistake
     reacting_ratio_forgotten takes one mole of base for one of acid, and is
     the right answer, never listed, with hydrochloric acid; ratio_inverted
     does the working with the two volumes the other way round, and is the
     right answer, not listed, where they are equal. The promise: equal
     volumes are asked with sulfuric acid alone, so that the answer is never
     the concentration printed.
   - serial_dilution: the dilutions are made one after another, and the
     last concentration is counted in millimoles. The mistake factors_added
     divides the first concentration, in millimoles, by the factor times the
     number of dilutions: the right answer with 2 dilutions by 2, and
     nowhere else.
   - concentration_from_mass: the moles in the mass are shared out over the
     volume. The mistake cm3_kept takes a litre to be a cubic centimetre,
     molar_mass_multiplied takes the mass times the molar mass for the
     moles, and grams_per_litre_given shares out the grams in place of the
     moles.

   Every question that names a substance prints its molar mass, the very
   one its formula gives. A number is followed by "mole" where it is 1 and
   by "moles" where it is not, and no unit is in the plural after the
   number 1.

   Besides the answers: the mistakes that bear on a question are listed, in
   the order of their declarations, each with the value found here,
   described in the words of the header's list, and far enough from the
   right answer for WeBWorK's grading (one part in a thousand) not to take
   it for right: more than 1% away, or, where the right answer is a whole
   number, which the engine has graded more tightly, a different number
   more than 0.2% away below 1000; a mistake that comes to the right answer
   or that is not listed for the question's kind is left out, and no other;
   no two mistakes that are listed on a question give one number; each of
   the twelve mistakes is listed on some question of each kind it bears on,
   reacting_ratio_forgotten with hydrochloric acid excepted. That distance
   is not left to the questions that happen to be drawn: every combination
   of numbers of every form is worked through, the number of combinations
   that are asked and that are turned away is fixed for each kind, with the
   number on which each mistake is listed, and each mistake of each is
   looked at. Each kind appears at its price alone and spends its budget; a
   budget outside 1..3 gives no question; the budget the grammar sets itself
   is the middle price; and the numbers each form is asked with are exactly
   those the grammar offers, none missing and none more: each number by
   itself, and two or three of them together where a form has few enough
   combinations for all of them to come up (a substance with its amount, the
   two volumes that are mixed, the two volumes of a titration, all the
   numbers of a series of dilutions). The ranges and the descriptions are
   the only things taken from the grammar. The weights are not looked at.

   The working of this file is itself tried first: the fractions, the
   reading of a sentence, the molar masses, and the beaker against textbook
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

(* Two numbers that agree to one part in a thousand million, or to that much
   of a unit where they are small. *)
let same a b = Float.abs (a -. b) <= 1e-9 *. Float.max 1.0 (Float.max (Float.abs a) (Float.abs b))

let ints first last = List.init (last - first + 1) (fun n -> first + n)
let by step first last = List.map (fun n -> step * n) (ints first last)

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
let apart a b = if less a b then minus b a else minus a b
let is_whole a = a.bottom = 1
let worth a = float_of_int a.top /. float_of_int a.bottom
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom

(* So many tenths. *)
let tenths n = fraction n 10

(* The one value that several workings give, which must agree. *)
let agreed what = function
  | [] -> failwith ("no working for " ^ what)
  | first :: rest ->
      if List.for_all (fun value -> value = first) rest then first else failwith (what ^ " depends on what the question does not state")

(* Something done so many times. *)
let rec repeated count change thing = if count <= 0 then thing else repeated (count - 1) change (change thing)

(* ---- A question that is not to be asked ---------------------------------------- *)

(* Numbers that a form promises not to be asked with. *)
exception Turned_away of string

let turn_away reason = raise (Turned_away reason)

(* ---- Substances ------------------------------------------------------------------ *)

(* Relative atomic masses, to the whole number. *)
let atomic_masses = [ ("H", 1); ("C", 12); ("O", 16); ("Na", 23); ("S", 32); ("Cl", 35); ("K", 39); ("Cu", 64) ]

(* The mass of a mole of a formula: the atoms of each element, each weighing
   its atomic mass. *)
let formula_mass formula =
  List.fold_left
    (fun sum (element, count) ->
      match List.assoc_opt element atomic_masses with
      | Some mass -> sum + (count * mass)
      | None -> failwith ("an element without an atomic mass: " ^ element))
    0 formula

(* The substances a question may name, with their formulas: NaOH, KOH,
   Na2CO3, CuSO4 and C6H12O6. *)
let substances =
  [ ("sodium hydroxide", [ ("Na", 1); ("O", 1); ("H", 1) ]); ("potassium hydroxide", [ ("K", 1); ("O", 1); ("H", 1) ]);
    ("sodium carbonate", [ ("Na", 2); ("C", 1); ("O", 3) ]); ("copper sulfate", [ ("Cu", 1); ("S", 1); ("O", 4) ]);
    ("glucose", [ ("C", 6); ("H", 12); ("O", 6) ]) ]

let substance_names = List.map fst substances
let molar_mass name = formula_mass (List.assoc name substances)

(* The acids of a titration, with their formulas: HCl and H2SO4. *)
let acids = [ ("hydrochloric", [ ("H", 1); ("Cl", 1) ]); ("sulfuric", [ ("H", 2); ("S", 1); ("O", 4) ]) ]
let acid_names = List.map fst acids

(* The hydroxide groups of a mole of sodium hydroxide, NaOH. *)
let hydroxides_of_the_base = 1

(* The moles of sodium hydroxide that react with a mole of an acid: each
   hydrogen of the acid meets one hydroxide. *)
let base_for_each_acid name =
  let hydrogens = Option.value ~default:0 (List.assoc_opt "H" (List.assoc name acids)) in
  fraction hydrogens hydroxides_of_the_base

(* The moles in a mass: the times that the molar mass goes into it. *)
let moles_in ~molar grams = over grams (of_int molar)

(* The mass of an amount: the molar mass for each mole. *)
let mass_of ~molar moles = times moles (of_int molar)

(* ---- A beaker --------------------------------------------------------------------- *)

(* What a beaker holds: so many moles of the substance in so many cubic
   centimetres. *)
type beaker = { moles : fraction; volume : int }

let empty = { moles = nothing; volume = 0 }

(* The most cubic centimetres that are poured into one beaker. *)
let most_volume = 100_000

(* A solution is poured in, one cubic centimetre at a time: a litre of it
   holds its concentration in moles, shared out evenly over the cubic
   centimetres of a litre, so each brings that share. *)
let pour ~litre ~concentration volume beaker =
  if litre <= 0 then failwith "a litre of no cubic centimetres";
  if volume < 0 then failwith "a volume below nothing is poured";
  if beaker.volume + volume > most_volume then failwith "more is poured than a beaker holds";
  let share = over concentration (of_int litre) in
  repeated volume (fun b -> { moles = plus b.moles share; volume = b.volume + 1 }) beaker

(* Water brings no moles. *)
let water ~litre volume beaker = pour ~litre ~concentration:nothing volume beaker

(* The concentration of what a beaker holds: the moles that a litre of it
   would hold, the share of each cubic centimetre as many times over as a
   litre has cubic centimetres. *)
let concentration_of ~litre beaker =
  if beaker.volume <= 0 then failwith "an empty beaker has no concentration";
  let share = over beaker.moles (of_int beaker.volume) in
  times share (of_int litre)

(* Water is poured into a beaker, one cubic centimetre at a time, until it
   comes to a mark. *)
let make_up_to ~litre mark beaker =
  if mark <= beaker.volume then failwith "the beaker is already above the mark";
  let rec go b = if b.volume = mark then b else go (water ~litre 1 b) in
  go beaker

(* Water is poured in, one cubic centimetre at a time, until the
   concentration is the one wanted: the cubic centimetres poured, and what
   the beaker holds then. *)
let water_until ~litre ~wanted beaker =
  let rec go added b =
    let now = concentration_of ~litre b in
    if now = wanted then (added, b)
    else if less now wanted then failwith "no whole number of cubic centimetres of water gives the concentration"
    else go (added + 1) (water ~litre 1 b)
  in
  go 0 beaker

(* The sizes of a litre with which a working whose question does not print
   it is done: the true one, and one of a single cubic centimetre. *)
let some_litres = [ 1000; 1 ]

(* The size of a litre that a student who takes a volume in cubic
   centimetres for one in litres works with. *)
let litre_of_a_cubic_centimetre = 1

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

(* A number as LaTeX writes it: a whole number, or \frac{3}{4} in lowest
   terms. *)
let a_number text =
  if Str.string_match (Str.regexp "\\\\frac{\\([0-9]+\\)}{\\([0-9]+\\)}$") text 0 then begin
    let top = integer (Str.matched_group 1 text) and bottom = integer (Str.matched_group 2 text) in
    let value = fraction top bottom in
    if value.top <> top || value.bottom <> bottom || bottom = 1 then failwith ("not a fraction in lowest terms: " ^ text);
    value
  end
  else of_int (integer text)

(* A sentence is written here with # where a whole number stands that is not
   below zero, with ~ where a number stands that LaTeX writes, and with @
   where a plural s may stand. What stands in those places of a prompt that
   is the sentence from end to end. *)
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
      | '@' -> field "\\(s?\\)"
      | c -> Buffer.add_char literal c)
    sentence;
  flush ();
  if Str.string_match (Str.regexp (Buffer.contents buffer)) prompt 0 && Str.match_end () = String.length prompt then
    List.init !count (fun n -> Str.matched_group (n + 1) prompt)
  else failwith "the wording is not the expected one"

(* The one of several wordings that a prompt has, by its name, and what
   stands in its places. *)
let one_wording wordings prompt =
  match List.filter_map (fun (name, sentence) -> match fields sentence prompt with found -> Some (name, found) | exception Failure _ -> None) wordings with
  | [ found ] -> found
  | _ -> failwith "the wording is not one of those expected"

(* A number and the plural mark of the word "mole" after it: "mole" after 1,
   "moles" after any other number. *)
let moles_word number mark =
  if (number = one) <> (mark = "") then failwith (Printf.sprintf "%s is followed by \"mole%s\"" (show number) mark);
  number

(* Whether a prompt has a word in the plural after the number 1. *)
let plural_after_one prompt =
  let pattern = Str.regexp "\\[`1`\\] \\([a-z]+\\)\\( \\([a-z]+\\)\\)?" in
  let rec go from =
    match Str.search_forward pattern prompt from with
    | exception Not_found -> false
    | _ ->
        let word = Str.matched_group 1 prompt and next = Str.match_end () in
        let word = if word = "cubic" then (try Str.matched_group 3 prompt with Not_found -> word) else word in
        word.[String.length word - 1] = 's' || go next
  in
  go 0

(* What was generated besides the kinds: each choice the grammar offers. *)
let noted : (string, string list) Hashtbl.t = Hashtbl.create 64

let note topic choice =
  let so_far = Option.value ~default:[] (Hashtbl.find_opt noted topic) in
  if not (List.mem choice so_far) then Hashtbl.replace noted topic (choice :: so_far)

let note_number topic n = note topic (string_of_int n)
let note_value topic value = note topic (show value)
let pair_name a b = Printf.sprintf "%s and %s" a b

(* Whether WeBWorK, which grades to one part in a thousand, tells a mistaken
   answer from the right one: it is more than 1% away. A right answer that
   is a whole number is graded more tightly by the engine (no other whole
   number passes), so there a different number is enough, more than 0.2%
   away below 1000. *)
let told_apart ~whole right slip =
  if whole then (not (same slip right)) && (Float.abs right >= 1000.0 || Float.abs (slip -. right) > 0.002 *. Float.abs right)
  else Float.abs (slip -. right) > 0.01 *. Float.abs right

(* Whether a working has a mistake come to the right answer. *)
let comes_right (right, slips) name = List.assoc_opt name slips = Some (Some right)

(* The constants a question prints, which must be the true ones. *)
let cubic_centimetres_in_a_litre = 1000
let millimoles_in_a_mole = 1000

let read_off = "the answer is a number of the question"

(* A right answer that is one of the numbers a question prints. *)
let not_printed printed right = if List.mem right printed then failwith read_off

let read_litre k text =
  let litre = integer text in
  note_number (k ^ ": cubic centimetres in a litre") litre;
  litre

(* ---- Price 1 ---------------------------------------------------------------- *)

let litre_sentence = " A litre is [`#`] cubic centimetres."

let concentration_sentence =
  "A solution of [`#`] cubic centimetres holds [`~`] mole@ of salt." ^ litre_sentence ^ " Find the concentration of the solution, in moles per litre."

let amount_sentence = "Find the amount of salt in [`#`] cubic centimetres of a solution of [`~`] mole@ per litre, in moles." ^ litre_sentence

(* The concentration of a solution that holds so many moles in so many cubic
   centimetres. *)
let work_concentration ~litre ~room ~amount =
  if room <= 0 || not (positive amount) then failwith "a solution of nothing";
  let found litre = concentration_of ~litre { moles = amount; volume = room } in
  not_printed [ of_int room; amount; of_int litre ] (found litre);
  (found litre, [ ("cm3_kept", Some (found litre_of_a_cubic_centimetre)) ])

(* The moles in so many cubic centimetres of a solution. *)
let work_amount ~litre ~room ~strength =
  if room <= 0 || not (positive strength) then failwith "a solution of nothing";
  let found litre = (pour ~litre ~concentration:strength room empty).moles in
  not_printed [ of_int room; strength; of_int litre ] (found litre);
  (found litre, [ ("cm3_kept", Some (found litre_of_a_cubic_centimetre)) ])

let examine_concentration prompt =
  match fields concentration_sentence prompt with
  | [ room; amount; mark; litre ] ->
      let room = integer room and amount = moles_word (a_number amount) mark in
      let ((right, _) as found) = work_concentration ~litre:(read_litre "concentration_found" litre) ~room ~amount in
      note_number "concentration_found: volume" room;
      note_value "concentration_found: concentration" right;
      found
  | _ -> failwith "four fields were expected"

let examine_amount prompt =
  match fields amount_sentence prompt with
  | [ room; strength; mark; litre ] ->
      let room = integer room and strength = moles_word (a_number strength) mark in
      note_number "amount_found: volume" room;
      note_value "amount_found: concentration" strength;
      work_amount ~litre:(read_litre "amount_found" litre) ~room ~strength
  | _ -> failwith "four fields were expected"

let molar_sentence name = Printf.sprintf "The molar mass of %s is [`#`] grams per mole. " name
let for_each_substance sentence = List.map (fun name -> (name, sentence name)) substance_names

let from_mass_sentences =
  for_each_substance (fun name -> molar_sentence name ^ Printf.sprintf "Find the amount of substance in [`#`] grams of %s, in moles." name)

let to_mass_sentences = for_each_substance (fun name -> molar_sentence name ^ Printf.sprintf "Find the mass of [`~`] mole@ of %s, in grams." name)

(* The molar mass a question prints for a substance, which must be the one
   its formula gives. *)
let read_molar k name text =
  let printed = integer text in
  if printed <> molar_mass name then failwith (Printf.sprintf "the molar mass of %s is printed as %d, not %d" name printed (molar_mass name));
  note (k ^ ": substance") name;
  printed

let work_from_mass ~molar ~grams =
  if not (positive grams) then failwith "no mass";
  (moles_in ~molar grams, [ ("molar_mass_multiplied", Some (times grams (of_int molar))) ])

let work_to_mass ~molar ~amount =
  if not (positive amount) then failwith "no amount";
  (mass_of ~molar amount, [ ("molar_mass_divided", Some (over amount (of_int molar))) ])

let examine_from_mass prompt =
  match one_wording from_mass_sentences prompt with
  | name, [ molar; grams ] ->
      let molar = read_molar "amount_from_mass" name molar and grams = of_int (integer grams) in
      let ((right, _) as found) = work_from_mass ~molar ~grams in
      note_value "amount_from_mass: amount" right;
      note "amount_from_mass: substance and amount" (pair_name name (show right));
      found
  | _ -> failwith "two fields were expected"

let examine_to_mass prompt =
  match one_wording to_mass_sentences prompt with
  | name, [ molar; amount; mark ] ->
      let molar = read_molar "mass_from_amount" name molar and amount = moles_word (a_number amount) mark in
      note_value "mass_from_amount: amount" amount;
      note "mass_from_amount: substance and amount" (pair_name name (show amount));
      work_to_mass ~molar ~amount
  | _ -> failwith "three fields were expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

let diluted_end = " Find the concentration of the diluted solution, in moles per litre."
let made_up_sentence = "[`#`] cubic centimetres of a solution of [`~`] mole@ per litre are made up to [`#`] cubic centimetres with water." ^ diluted_end
let water_added_sentence = "[`#`] cubic centimetres of a solution of [`~`] mole@ per litre are mixed with [`#`] cubic centimetres of water." ^ diluted_end

(* A solution made up to a mark with water. *)
let work_made_up ~strength ~room ~mark =
  agreed "the diluted solution"
    (List.map
       (fun litre ->
         let before = pour ~litre ~concentration:strength room empty in
         let after = make_up_to ~litre mark before in
         let right = concentration_of ~litre after in
         (* the concentration is multiplied by the times the volume has grown *)
         (right, [ ("ratio_inverted", Some (times strength (fraction after.volume before.volume))) ]))
       some_litres)

(* A solution with so much water poured into it. *)
let work_water_added ~strength ~room ~water:added =
  if added <= 0 then failwith "no water is added";
  agreed "the diluted solution"
    (List.map
       (fun litre ->
         let before = pour ~litre ~concentration:strength room empty in
         let after = water ~litre added before in
         (* the moles are shared out over the water alone *)
         let over_the_water = concentration_of ~litre { moles = after.moles; volume = added } in
         (concentration_of ~litre after, [ ("water_as_total", Some over_the_water) ]))
       some_litres)

let examine_made_up prompt =
  match fields made_up_sentence prompt with
  | [ room; strength; mark; whole ] ->
      let room = integer room and strength = moles_word (a_number strength) mark and whole = integer whole in
      note_number "made_up_to: volume" room;
      note_value "made_up_to: concentration" strength;
      note_number "made_up_to: water" (whole - room);
      note "made_up_to: volume and water" (pair_name (string_of_int room) (string_of_int (whole - room)));
      work_made_up ~strength ~room ~mark:whole
  | _ -> failwith "four fields were expected"

let examine_water_added prompt =
  match fields water_added_sentence prompt with
  | [ room; strength; mark; added ] ->
      let room = integer room and strength = moles_word (a_number strength) mark and added = integer added in
      note_number "water_added: volume" room;
      note_value "water_added: concentration" strength;
      note_number "water_added: water" added;
      note "water_added: volume and water" (pair_name (string_of_int room) (string_of_int added));
      work_water_added ~strength ~room ~water:added
  | _ -> failwith "four fields were expected"

let water_sentence =
  "A solution has a concentration of [`~`] mole@ per litre. How much water must be added to [`#`] cubic centimetres of it to bring its concentration down to [`~`] mole@ per litre? Give the answer in cubic centimetres."

let work_water_to_add ~strong ~room ~weak =
  if not (less weak strong && positive weak) then failwith "the concentration is not brought down";
  agreed "the water to add"
    (List.map
       (fun litre ->
         let added, beaker = water_until ~litre ~wanted:weak (pour ~litre ~concentration:strong room empty) in
         not_printed [ strong; of_int room; weak ] (of_int added);
         (of_int added, [ ("total_given", Some (of_int beaker.volume)) ]))
       some_litres)

let examine_water prompt =
  match fields water_sentence prompt with
  | [ strong; strong_mark; room; weak; weak_mark ] ->
      let strong = moles_word (a_number strong) strong_mark and room = integer room and weak = moles_word (a_number weak) weak_mark in
      note_value "water_to_add: lower concentration" weak;
      note_value "water_to_add: times as strong" (over strong weak);
      note "water_to_add: lower concentration and times as strong" (pair_name (show weak) (show (over strong weak)));
      note_number "water_to_add: volume" room;
      work_water_to_add ~strong ~room ~weak
  | _ -> failwith "five fields were expected"

let make_sentences =
  for_each_substance (fun name ->
      molar_sentence name
      ^ Printf.sprintf "Find the mass of %s that is needed to make [`#`] cubic centimetres of a solution of [`~`] mole@ per litre, in grams." name
      ^ litre_sentence)

let work_make ~litre ~molar ~room ~strength =
  if room <= 0 || not (positive strength) then failwith "a solution of nothing";
  let moles litre = (pour ~litre ~concentration:strength room empty).moles in
  (mass_of ~molar (moles litre), [ ("cm3_kept", Some (mass_of ~molar (moles litre_of_a_cubic_centimetre))); ("moles_given", Some (moles litre)) ])

let examine_make prompt =
  match one_wording make_sentences prompt with
  | name, [ molar; room; strength; mark; litre ] ->
      let molar = read_molar "mass_to_dissolve" name molar and room = integer room and strength = moles_word (a_number strength) mark in
      note_number "mass_to_dissolve: volume" room;
      note_value "mass_to_dissolve: concentration" strength;
      work_make ~litre:(read_litre "mass_to_dissolve" litre) ~molar ~room ~strength
  | _ -> failwith "five fields were expected"

let mixed_sentence =
  "[`#`] cubic centimetres of a solution of [`~`] mole@ per litre are mixed with [`#`] cubic centimetres of a solution of the same substance of [`~`] mole@ per litre. Find the concentration of the mixture, in moles per litre."

let one_concentration = "the two solutions have one concentration"
let mean_too_near = "the mean of the two concentrations is within 1% of the answer"

let work_mixed ~first ~first_room ~second ~second_room =
  if first = second then turn_away one_concentration;
  let right =
    agreed "the mixture"
      (List.map
         (fun litre -> concentration_of ~litre (pour ~litre ~concentration:second second_room (pour ~litre ~concentration:first first_room empty)))
         some_litres)
  in
  let mean = over (plus first second) (of_int 2) in
  if first_room <> second_room && not (less (times right (fraction 1 100)) (apart mean right)) then turn_away mean_too_near;
  (right, [ ("concentrations_averaged", Some mean); ("concentrations_added", Some (plus first second)) ])

let examine_mixed prompt =
  match fields mixed_sentence prompt with
  | [ first_room; first; first_mark; second_room; second; second_mark ] ->
      let first_room = integer first_room and second_room = integer second_room in
      let first = moles_word (a_number first) first_mark and second = moles_word (a_number second) second_mark in
      note_number "mixed_concentration: first volume" first_room;
      note_number "mixed_concentration: second volume" second_room;
      note "mixed_concentration: the two volumes" (pair_name (string_of_int first_room) (string_of_int second_room));
      note_value "mixed_concentration: first concentration" first;
      note_value "mixed_concentration: second concentration" second;
      let ((right, _) as found) = work_mixed ~first ~first_room ~second ~second_room in
      if comes_right found "concentrations_averaged" then note "mixed_concentration: concentrations_averaged comes to the right answer with" "equal volumes"
      else if first_room = second_room then failwith "the mean is not the answer with equal volumes"
      else begin
        let mean = over (plus first second) (of_int 2) in
        note "mixed_concentration: the mean is away from the answer by"
          (if less (times right (fraction 2 100)) (apart mean right) then "more than 2%" else "2% at most")
      end;
      found
  | _ -> failwith "six fields were expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

let titration_sentences =
  List.map
    (fun acid ->
      ( acid,
        Printf.sprintf
          "In a titration [`#`] cubic centimetres of %s acid of concentration [`~`] mole@ per litre neutralise [`#`] cubic centimetres of a solution of sodium hydroxide. One mole of the acid reacts with [`#`] mole@ of sodium hydroxide. Find the concentration of the sodium hydroxide solution, in moles per litre."
          acid ))
    acid_names

let same_volumes = "hydrochloric acid and the base have one volume"

let work_titration ~acid_name ~strength ~acid ~base =
  let reacting = base_for_each_acid acid_name in
  if acid = base && reacting = one then turn_away same_volumes;
  let found ratio ~acid ~base =
    agreed "the base"
      (List.map
         (fun litre ->
           let run_in = pour ~litre ~concentration:strength acid empty in
           concentration_of ~litre { moles = times ratio run_in.moles; volume = base })
         some_litres)
  in
  let right = found reacting ~acid ~base in
  if reacting = one then not_printed [ strength ] right;
  (right, [ ("ratio_inverted", Some (found reacting ~acid:base ~base:acid)); ("reacting_ratio_forgotten", Some (found one ~acid ~base)) ])

let titration_kind acid_name = if base_for_each_acid acid_name = one then "titration_one_to_one" else "titration_one_to_two"

let examine_titration k prompt =
  match one_wording titration_sentences prompt with
  | acid_name, [ acid; strength; strength_mark; base; reacting; reacting_mark ] ->
      if titration_kind acid_name <> k then failwith ("the acid is not one of the kind " ^ k);
      let acid = integer acid and strength = moles_word (a_number strength) strength_mark and base = integer base in
      let reacting = moles_word (of_int (integer reacting)) reacting_mark in
      if reacting <> base_for_each_acid acid_name then failwith (Printf.sprintf "%s acid is said to react with %s moles of the base" acid_name (show reacting));
      note (k ^ ": acid") acid_name;
      note_value (k ^ ": concentration") strength;
      note_number (k ^ ": acid volume") acid;
      note_number (k ^ ": base volume") base;
      note (k ^ ": the two volumes") (pair_name (string_of_int acid) (string_of_int base));
      let found = work_titration ~acid_name ~strength ~acid ~base in
      if comes_right found "ratio_inverted" then note (k ^ ": ratio_inverted comes to the right answer with") "equal volumes";
      if comes_right found "reacting_ratio_forgotten" then note (k ^ ": reacting_ratio_forgotten comes to the right answer") "always"
      else note (k ^ ": reacting_ratio_forgotten comes to the right answer") "never";
      found
  | _ -> failwith "six fields were expected"

let serial_sentence =
  "A solution of [`#`] mole@ per litre is diluted [`#`] times over: each time [`#`] cubic centimetre of the solution is made up to [`#`] cubic centimetres with water. Find the concentration of the last solution, in millimoles per litre. A mole is [`#`] millimoles."

let work_serial ~strength ~count ~portion ~factor ~millimoles =
  if count < 1 then failwith "no dilution";
  let last =
    agreed "the last solution"
      (List.map
         (fun litre ->
           repeated count (fun now -> concentration_of ~litre (make_up_to ~litre factor (pour ~litre ~concentration:now portion empty))) (of_int strength))
         some_litres)
  in
  let in_millimoles value = times value (of_int millimoles) in
  (in_millimoles last, [ ("factors_added", Some (over (in_millimoles (of_int strength)) (of_int (factor * count)))) ])

let examine_serial prompt =
  match fields serial_sentence prompt with
  | [ strength; mark; count; portion; factor; millimoles ] ->
      let strength = integer strength in
      ignore (moles_word (of_int strength) mark);
      let count = integer count and portion = integer portion and factor = integer factor and millimoles = integer millimoles in
      note_number "serial_dilution: cubic centimetres taken" portion;
      note_number "serial_dilution: millimoles in a mole" millimoles;
      let numbers = Printf.sprintf "%d, %d and %d" strength factor count in
      note "serial_dilution: concentration, factor and dilutions" numbers;
      let found = work_serial ~strength ~count ~portion ~factor ~millimoles in
      if comes_right found "factors_added" then note "serial_dilution: factors_added comes to the right answer with" numbers;
      found
  | _ -> failwith "six fields were expected"

let dissolved_sentences =
  for_each_substance (fun name ->
      Printf.sprintf "[`#`] grams of %s are dissolved in water to make [`#`] cubic centimetres of solution. The molar mass of %s is [`#`] grams per mole." name name
      ^ litre_sentence ^ " Find the concentration of the solution, in moles per litre.")

let work_dissolved ~litre ~molar ~grams ~room =
  if room <= 0 || grams <= 0 then failwith "a solution of nothing";
  let grams = of_int grams in
  let spread litre moles = concentration_of ~litre { moles; volume = room } in
  ( spread litre (moles_in ~molar grams),
    [ ("cm3_kept", Some (spread litre_of_a_cubic_centimetre (moles_in ~molar grams))); ("molar_mass_multiplied", Some (spread litre (times grams (of_int molar))));
      ("grams_per_litre_given", Some (spread litre grams)) ] )

let examine_dissolved prompt =
  match one_wording dissolved_sentences prompt with
  | name, [ grams; room; molar; litre ] ->
      let molar = read_molar "concentration_from_mass" name molar and grams = integer grams and room = integer room in
      note_number "concentration_from_mass: mass" grams;
      note_number "concentration_from_mass: volume" room;
      work_dissolved ~litre:(read_litre "concentration_from_mass" litre) ~molar ~grams ~room
  | _ -> failwith "four fields were expected"

(* The right answer of a question and what each mistake that bears on it
   makes of it, found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match
    match kind q with
    | "concentration_found" -> examine_concentration prompt
    | "amount_found" -> examine_amount prompt
    | "amount_from_mass" -> examine_from_mass prompt
    | "mass_from_amount" -> examine_to_mass prompt
    | "made_up_to" -> examine_made_up prompt
    | "water_added" -> examine_water_added prompt
    | "water_to_add" -> examine_water prompt
    | "mass_to_dissolve" -> examine_make prompt
    | "mixed_concentration" -> examine_mixed prompt
    | ("titration_one_to_one" | "titration_one_to_two") as k -> examine_titration k prompt
    | "serial_dilution" -> examine_serial prompt
    | "concentration_from_mass" -> examine_dissolved prompt
    | k -> failwith ("unknown kind " ^ k)
  with
  | found -> found
  | exception Turned_away reason -> failwith ("this is asked although " ^ reason)

(* ---- Every combination of numbers ------------------------------------------- *)

let litre_printed = cubic_centimetres_in_a_litre

(* Every combination of numbers of each kind, as a working that gives the
   right answer and the mistakes, or turns the combination away. A
   substance is no number, but is gone through too. *)
let combinations () =
  let each list rest = List.concat_map rest list in
  let tenths_between first last = List.map tenths (ints first last) in
  let with_substances work = each substance_names (fun name -> work (molar_mass name)) in
  let titrations acid_name =
    each (tenths_between 1 20) (fun strength ->
        each (by 5 2 10) (fun acid -> each (by 5 2 10) (fun base -> [ (fun () -> work_titration ~acid_name ~strength ~acid ~base) ])))
  in
  [ ( "concentration_found",
      each (by 50 1 19) (fun room ->
          each (tenths_between 1 20) (fun strength ->
              let amount = (pour ~litre:litre_printed ~concentration:strength room empty).moles in
              [ (fun () -> work_concentration ~litre:litre_printed ~room ~amount) ])) );
    ("amount_found", each (by 50 1 19) (fun room -> each (tenths_between 1 20) (fun strength -> [ (fun () -> work_amount ~litre:litre_printed ~room ~strength) ])));
    ( "amount_from_mass",
      with_substances (fun molar ->
          each (ints 1 20) (fun halves -> [ (fun () -> work_from_mass ~molar ~grams:(mass_of ~molar (fraction halves 2))) ])) );
    ("mass_from_amount", with_substances (fun molar -> each (ints 1 20) (fun halves -> [ (fun () -> work_to_mass ~molar ~amount:(fraction halves 2)) ])));
    ( "made_up_to",
      each (tenths_between 2 20) (fun strength ->
          each (by 10 1 10) (fun room -> each (by 10 1 20) (fun added -> [ (fun () -> work_made_up ~strength ~room ~mark:(room + added)) ]))) );
    ( "water_added",
      each (tenths_between 2 20) (fun strength ->
          each (by 10 1 10) (fun room -> each (by 10 1 20) (fun added -> [ (fun () -> work_water_added ~strength ~room ~water:added) ]))) );
    ( "water_to_add",
      each (tenths_between 1 10) (fun weak ->
          each (ints 3 10) (fun factor -> each (by 10 1 10) (fun room -> [ (fun () -> work_water_to_add ~strong:(times (of_int factor) weak) ~room ~weak) ]))) );
    ( "mass_to_dissolve",
      with_substances (fun molar ->
          each (tenths_between 1 20) (fun strength -> each (by 50 1 10) (fun room -> [ (fun () -> work_make ~litre:litre_printed ~molar ~room ~strength) ]))) );
    ( "mixed_concentration",
      each (tenths_between 1 20) (fun first ->
          each (tenths_between 1 20) (fun second ->
              each (by 10 1 10) (fun first_room ->
                  each (by 10 1 10) (fun second_room -> [ (fun () -> work_mixed ~first ~first_room ~second ~second_room) ])))) );
    ("titration_one_to_one", titrations "hydrochloric");
    ("titration_one_to_two", titrations "sulfuric");
    ( "serial_dilution",
      each (ints 1 10) (fun strength ->
          each [ 2; 5; 10 ] (fun factor ->
              each (ints 2 4) (fun count -> [ (fun () -> work_serial ~strength ~count ~portion:1 ~factor ~millimoles:millimoles_in_a_mole) ]))) );
    ( "concentration_from_mass",
      with_substances (fun molar ->
          each (by 2 1 50) (fun grams -> each (by 50 1 20) (fun room -> [ (fun () -> work_dissolved ~litre:litre_printed ~molar ~grams ~room) ]))) ) ]

(* How many combinations of each kind are asked and how many are turned
   away, and on how many of those asked each mistake that bears on the kind
   is listed. *)
let combinations_counted =
  [ ("concentration_found", (380, 0, [ 380 ])); ("amount_found", (380, 0, [ 380 ])); ("amount_from_mass", (100, 0, [ 100 ])); ("mass_from_amount", (100, 0, [ 100 ]));
    ("made_up_to", (3800, 0, [ 3800 ])); ("water_added", (3800, 0, [ 3800 ])); ("water_to_add", (800, 0, [ 800 ])); ("mass_to_dissolve", (1000, 0, [ 1000; 1000 ]));
    ("mixed_concentration", (36222, 3778, [ 32422; 36222 ])); ("titration_one_to_one", (1440, 180, [ 1440; 0 ])); ("titration_one_to_two", (1620, 0, [ 1440; 1620 ]));
    ("serial_dilution", (90, 0, [ 80 ])); ("concentration_from_mass", (5000, 0, [ 5000; 5000; 5000 ])) ]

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
              if !times_listed = [] then times_listed := List.map (fun (name, _) -> (name, ref 0)) slips;
              List.iter
                (fun (name, slip) ->
                  (match List.assoc_opt name !times_listed with Some count -> incr count | None -> fail (k ^ ": its workings do not name the same mistakes"));
                  if not (positive slip && told_apart ~whole:(is_whole right) (worth right) (worth slip)) then
                    fail (Printf.sprintf "%s: with some combination of its numbers %s gives %s, too near the answer %s" k name (show slip) (show right)))
                (listed_of right slips))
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
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  let turned reason work = match work () with _ -> false | exception Turned_away why -> why = reason in
  let some n = Some (of_int n) in
  List.iter (fun text -> expect ("this number should be refused: " ^ text) (refused (fun () -> integer text))) [ "01"; ""; "+3"; "-0"; "3 "; "3.0"; "x" ];
  expect "a number is read" (integer "36" = 36 && integer "0" = 0);
  expect "a LaTeX number is read" (a_number "\\frac{3}{4}" = fraction 3 4 && a_number "\\frac{12}{5}" = fraction 12 5 && a_number "6" = of_int 6);
  List.iter
    (fun text -> expect ("this LaTeX number should be refused: " ^ text) (refused (fun () -> a_number text)))
    [ "\\frac{6}{8}"; "\\frac{3}{1}"; "\\frac{3}{0}"; "\\frac{03}{4}"; "\\frac{3}{4}x"; "3/4"; "\\frac{3}{ 4}"; ""; "06" ];
  expect "sameness" (same 0.0 1e-12 && same 2.4 (12.0 /. 5.0) && (not (same 100.0 100.001)) && not (same 0.0 0.001));
  (* fractions *)
  expect "fractions are in lowest terms" (fraction 6 (-4) = { top = -3; bottom = 2 } && fraction 0 5 = { top = 0; bottom = 1 });
  expect "a fraction over 0 is refused" (refused (fun () -> fraction 1 0));
  expect "the arithmetic of fractions"
    (plus (fraction 1 2) (fraction 1 3) = fraction 5 6
    && minus (fraction 1 2) (fraction 1 3) = fraction 1 6
    && times (fraction 2 3) (fraction 3 4) = fraction 1 2
    && over (fraction 2 3) (fraction 4 9) = fraction 3 2
    && apart (fraction 1 2) (fraction 1 3) = fraction 1 6
    && apart (fraction 1 3) (fraction 1 2) = fraction 1 6
    && positive (fraction 1 9)
    && (not (positive nothing))
    && (not (positive (fraction (-1) 9)))
    && less (fraction 1 3) (fraction 1 2)
    && (not (less (fraction 1 2) (fraction 1 2)))
    && is_whole (fraction 8 4)
    && (not (is_whole (fraction 8 3)))
    && worth (fraction 7 4) = 1.75
    && show (fraction 6 4) = "3/2"
    && show (fraction 6 3) = "2"
    && tenths 15 = fraction 3 2);
  expect "workings that agree" (agreed "it" [ 3; 3; 3 ] = 3 && refused (fun () -> agreed "it" [ 3; 4 ]) && refused (fun () -> agreed "it" ([] : int list)));
  expect "the whole numbers between two" (ints 3 6 = [ 3; 4; 5; 6 ] && ints 4 4 = [ 4 ] && by 50 1 3 = [ 50; 100; 150 ]);
  expect "something done several times" (repeated 3 (fun n -> n + 2) 1 = 7 && repeated 0 (fun n -> n + 2) 1 = 1);
  (* substances: the molar masses of the textbooks *)
  expect "molar masses"
    (List.map molar_mass substance_names = [ 40; 56; 106; 160; 180 ]
    && formula_mass [ ("H", 2); ("O", 1) ] = 18
    && formula_mass [ ("Na", 1); ("Cl", 1) ] = 58
    && refused (fun () -> formula_mass [ ("Xx", 1) ]));
  expect "the base that reacts with a mole of acid" (base_for_each_acid "hydrochloric" = one && base_for_each_acid "sulfuric" = of_int 2);
  expect "moles and masses"
    (moles_in ~molar:40 (of_int 10) = fraction 1 4 && mass_of ~molar:180 (fraction 1 2) = of_int 90 && moles_in ~molar:106 (of_int 53) = fraction 1 2);
  (* the beaker: 250 cubic centimetres of a solution of 2/5 moles per litre
     hold 1/10 of a mole *)
  let litre = 1000 in
  let quarter = pour ~litre ~concentration:(fraction 2 5) 250 empty in
  expect "a solution poured into a beaker" (quarter = { moles = fraction 1 10; volume = 250 } && concentration_of ~litre quarter = fraction 2 5);
  expect "water poured into a beaker" (water ~litre 250 quarter = { moles = fraction 1 10; volume = 500 } && concentration_of ~litre (water ~litre 250 quarter) = fraction 1 5);
  expect "a beaker that is empty, or a volume below nothing, is refused"
    (refused (fun () -> concentration_of ~litre empty) && refused (fun () -> pour ~litre ~concentration:one (-1) empty) && refused (fun () -> pour ~litre:0 ~concentration:one 1 empty));
  expect "more than a beaker holds is refused" (refused (fun () -> pour ~litre ~concentration:one (most_volume + 1) empty));
  expect "a solution made up to a mark"
    (make_up_to ~litre 1000 quarter = { moles = fraction 1 10; volume = 1000 } && refused (fun () -> make_up_to ~litre 250 quarter) && refused (fun () -> make_up_to ~litre 100 quarter));
  (* 50 cubic centimetres of a solution of 2 moles per litre need 150 of water
     to come down to 1/2 *)
  expect "the water that brings a solution down"
    (water_until ~litre ~wanted:(fraction 1 2) (pour ~litre ~concentration:(of_int 2) 50 empty) = (150, { moles = fraction 1 10; volume = 200 })
    && refused (fun () -> water_until ~litre ~wanted:(fraction 3 10) (pour ~litre ~concentration:(of_int 1) 10 empty)));
  (* the forms, on questions whose answers are known *)
  expect "a solution of 250 cubic centimetres that holds 1/10 of a mole"
    (work_concentration ~litre ~room:250 ~amount:(fraction 1 10) = (fraction 2 5, [ ("cm3_kept", Some (fraction 1 2500)) ]));
  expect "the salt in 750 cubic centimetres of a solution of 2/5 moles per litre"
    (work_amount ~litre ~room:750 ~strength:(fraction 2 5) = (fraction 3 10, [ ("cm3_kept", some 300) ]));
  expect "the moles in 10 grams of sodium hydroxide" (work_from_mass ~molar:40 ~grams:(of_int 10) = (fraction 1 4, [ ("molar_mass_multiplied", some 400) ]));
  expect "the mass of 3/2 moles of glucose" (work_to_mass ~molar:180 ~amount:(fraction 3 2) = (of_int 270, [ ("molar_mass_divided", Some (fraction 1 120)) ]));
  expect "25 cubic centimetres of a solution of 2 moles per litre made up to 100"
    (work_made_up ~strength:(of_int 2) ~room:25 ~mark:100 = (fraction 1 2, [ ("ratio_inverted", some 8) ]));
  expect "40 cubic centimetres of a solution of 3/2 moles per litre with 20 of water"
    (work_water_added ~strength:(fraction 3 2) ~room:40 ~water:20 = (of_int 1, [ ("water_as_total", some 3) ]));
  expect "50 cubic centimetres of a solution of 2 moles per litre, brought down to 1/2"
    (work_water_to_add ~strong:(of_int 2) ~room:50 ~weak:(fraction 1 2) = (of_int 150, [ ("total_given", some 200) ]));
  expect "a concentration that is not brought down is refused" (refused (fun () -> work_water_to_add ~strong:(of_int 2) ~room:50 ~weak:(of_int 2)));
  expect "the copper sulfate for 250 cubic centimetres of a solution of 1/5 moles per litre"
    (work_make ~litre ~molar:160 ~room:250 ~strength:(fraction 1 5) = (of_int 8, [ ("cm3_kept", some 8000); ("moles_given", Some (fraction 1 20)) ]));
  expect "100 cubic centimetres of 1/5 and 100 of 2/5 moles per litre"
    (let found = work_mixed ~first:(fraction 1 5) ~first_room:100 ~second:(fraction 2 5) ~second_room:100 in
     found = (fraction 3 10, [ ("concentrations_averaged", Some (fraction 3 10)); ("concentrations_added", Some (fraction 3 5)) ]) && comes_right found "concentrations_averaged");
  expect "30 cubic centimetres of 1/10 and 10 of 2 moles per litre"
    (work_mixed ~first:(fraction 1 10) ~first_room:30 ~second:(of_int 2) ~second_room:10
    = (fraction 23 40, [ ("concentrations_averaged", Some (fraction 21 20)); ("concentrations_added", Some (fraction 21 10)) ]));
  expect "two solutions of one concentration are turned away"
    (turned one_concentration (fun () -> work_mixed ~first:(fraction 1 5) ~first_room:10 ~second:(fraction 1 5) ~second_room:20));
  (* 100 of 1 and 90 of 11/10: the mixture is 99/95, within 1% of the mean 21/20 *)
  expect "a mean too near the answer is turned away"
    (turned mean_too_near (fun () -> work_mixed ~first:one ~first_room:100 ~second:(fraction 11 10) ~second_room:90));
  (* 25 cubic centimetres of hydrochloric acid of 1/10 moles per litre
     neutralise 20 of sodium hydroxide of 1/8; 20 of sulfuric acid of 1/2
     neutralise 25 of 4/5 *)
  expect "a titration with hydrochloric acid"
    (work_titration ~acid_name:"hydrochloric" ~strength:(fraction 1 10) ~acid:25 ~base:20
    = (fraction 1 8, [ ("ratio_inverted", Some (fraction 2 25)); ("reacting_ratio_forgotten", Some (fraction 1 8)) ]));
  expect "a titration with sulfuric acid"
    (work_titration ~acid_name:"sulfuric" ~strength:(fraction 1 2) ~acid:20 ~base:25
    = (fraction 4 5, [ ("ratio_inverted", Some (fraction 5 4)); ("reacting_ratio_forgotten", Some (fraction 2 5)) ]));
  expect "a titration of hydrochloric acid of one volume is turned away"
    (turned same_volumes (fun () -> work_titration ~acid_name:"hydrochloric" ~strength:one ~acid:20 ~base:20));
  expect "a titration of sulfuric acid of one volume is asked"
    (let found = work_titration ~acid_name:"sulfuric" ~strength:(fraction 3 10) ~acid:20 ~base:20 in
     found = (fraction 3 5, [ ("ratio_inverted", Some (fraction 3 5)); ("reacting_ratio_forgotten", Some (fraction 3 10)) ]) && comes_right found "ratio_inverted");
  expect "an answer that the question prints is refused"
    (refused (fun () -> work_concentration ~litre:1000 ~room:1000 ~amount:(fraction 3 2))
    && refused (fun () -> work_amount ~litre:1000 ~room:1000 ~strength:(fraction 3 2))
    && refused (fun () -> work_water_to_add ~strong:one ~room:50 ~weak:(fraction 1 2)));
  expect "the kinds of a titration" (titration_kind "hydrochloric" = "titration_one_to_one" && titration_kind "sulfuric" = "titration_one_to_two");
  (* a solution of 1 mole per litre diluted three times by 10 is of 1
     millimole per litre *)
  expect "a series of dilutions"
    (work_serial ~strength:1 ~count:3 ~portion:1 ~factor:10 ~millimoles:1000 = (of_int 1, [ ("factors_added", Some (fraction 100 3)) ])
    && work_serial ~strength:3 ~count:2 ~portion:1 ~factor:2 ~millimoles:1000 = (of_int 750, [ ("factors_added", some 750) ])
    && work_serial ~strength:1 ~count:4 ~portion:1 ~factor:10 ~millimoles:1000 = (fraction 1 10, [ ("factors_added", some 25) ])
    && work_serial ~strength:1 ~count:1 ~portion:2 ~factor:10 ~millimoles:1000 = (of_int 200, [ ("factors_added", some 100) ]));
  (* 4 grams of sodium hydroxide in 250 cubic centimetres: 2/5 moles per litre *)
  expect "4 grams of sodium hydroxide in 250 cubic centimetres"
    (work_dissolved ~litre ~molar:40 ~grams:4 ~room:250
    = (fraction 2 5, [ ("cm3_kept", Some (fraction 1 2500)); ("molar_mass_multiplied", some 640); ("grams_per_litre_given", some 16) ]));
  expect "mistakes that share a value"
    (sharing one [ ("a", Some (of_int 2)); ("b", None); ("c", Some (of_int 2)) ] = Some ("a", "c", of_int 2)
    && sharing one [ ("a", Some one); ("b", Some one); ("c", Some (of_int 2)) ] = None
    && sharing one [ ("a", None); ("b", None) ] = None
    && listed_of one [ ("a", Some one); ("b", None); ("c", Some (of_int 2)) ] = [ ("c", of_int 2) ]);
  (* reading *)
  expect "the fields of a sentence"
    (fields "a [`#`] b [`~`] c [`~`] mole@ d [`~`] mole@." "a [`3`] b [`\\frac{31}{32}`] c [`12`] moles d [`1`] mole."
    = [ "3"; "\\frac{31}{32}"; "12"; "s"; "1"; "" ]);
  List.iter
    (fun prompt -> expect ("this sentence should be refused: " ^ prompt) (refused (fun () -> fields "a [`#`] b [`~`] mole@." prompt)))
    [ "a [`3`] b [`1`] mole"; "a [`3`] b [`2`] moles.."; "a [`3`] b [`x`] mole."; " a [`3`] b [`2`] mole."; "a [`-3`] b [`2`] mole."; "a [`3`] b [`2`] molex.";
      "a [`3/4`] b [`2`] mole."; "a [`3`] b [`2.5`] mole."; "a [`3`] b [`2`] moless." ];
  expect "a fraction is no whole number" (refused (fun () -> fields "a [`#`]." "a [`\\frac{1}{2}`]."));
  expect "one wording of several"
    (one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "b [`7`]." = ("that", [ "7" ])
    && refused (fun () -> one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "c [`7`].")
    && refused (fun () -> one_wording [ ("this", "a [`#`]."); ("that", "a [`#`].") ] "a [`7`]."));
  expect "a wording for each substance and each acid" (List.length make_sentences = 5 && List.length titration_sentences = 2);
  expect "the word mole after a number"
    (moles_word one "" = one && moles_word (fraction 1 2) "s" = fraction 1 2 && refused (fun () -> moles_word one "s") && refused (fun () -> moles_word (of_int 2) ""));
  expect "a plural after the number 1"
    (plural_after_one "It holds [`1`] moles."
    && plural_after_one "each time [`1`] cubic centimetres of it"
    && (not (plural_after_one "each time [`1`] cubic centimetre of it, [`11`] moles"))
    && (not (plural_after_one "[`21`] moles and [`10`] grams"))
    && not (plural_after_one "nothing"));
  (* what WeBWorK tells apart *)
  expect "1% away is not enough" (not (told_apart ~whole:false 100.0 101.0));
  expect "more than 1% away is" (told_apart ~whole:false 100.0 101.1 && told_apart ~whole:false 0.125 0.875);
  expect "a whole answer and another number" (told_apart ~whole:true 100.0 100.5 && told_apart ~whole:true 238.0 237.0);
  expect "a whole answer and a number too near" (not (told_apart ~whole:true 100.0 100.1));
  expect "a whole answer and itself" ((not (told_apart ~whole:true 2000.0 2000.0)) && not (told_apart ~whole:true 5.0 5.0));
  expect "a large whole answer and another number" (told_apart ~whole:true 2000.0 2001.0);
  (* answers as they are written *)
  expect "numbers are read"
    (reading (Rhema_engine.Num (Rhema_number.make 6 2)) = of_int 3 && reading (Rhema_engine.Num (Rhema_number.make 7 2)) = fraction 7 2);
  List.iter
    (fun (name, value) -> expect (name ^ " is refused") (refused (fun () -> reading value)))
    [ ("a text", Rhema_engine.Text "3"); ("a plain number", Rhema_engine.Plain (Rhema_engine.Num (Rhema_number.of_int 3))) ]

(* ---- The questions ----------------------------------------------------------- *)

(* How many questions are generated at each budget. More are drawn at the
   middle price, so that the few mixtures whose mean is just 1% away from the
   answer would come up if the grammar asked them. *)
let questions_at = function 1 -> 8000 | 2 -> 48000 | _ -> 8000
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ("cm3_kept", "uses a volume in cubic centimetres as if it were in litres");
    ("molar_mass_multiplied", "multiplies by the molar mass, where it is to be divided by");
    ("molar_mass_divided", "divides by the molar mass, where it is to be multiplied by"); ("ratio_inverted", "turns the ratio over");
    ("water_as_total", "takes the water that is added to be the whole volume");
    ("total_given", "gives the whole volume of the diluted solution, not the water to add"); ("moles_given", "gives the amount in moles, not the mass");
    ("concentrations_averaged", "takes the mean of the two concentrations"); ("concentrations_added", "adds the two concentrations");
    ("reacting_ratio_forgotten", "takes one mole of the acid to react with one mole of the base");
    ("factors_added", "divides by the dilution factor times the number of dilutions");
    ("grams_per_litre_given", "gives the mass of the substance in a litre, not the amount in moles") ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* The kinds, their prices, the mistakes that bear on them, and the type of
   their answers (a whole number, or a number that is whole in some
   questions and a fraction in others). Every answer is positive. *)
type shape = Whole | Whole_or_fraction

let kinds =
  [ ("concentration_found", 1, [ "cm3_kept" ], Whole_or_fraction); ("amount_found", 1, [ "cm3_kept" ], Whole_or_fraction);
    ("amount_from_mass", 1, [ "molar_mass_multiplied" ], Whole_or_fraction); ("mass_from_amount", 1, [ "molar_mass_divided" ], Whole);
    ("made_up_to", 2, [ "ratio_inverted" ], Whole_or_fraction); ("water_added", 2, [ "water_as_total" ], Whole_or_fraction);
    ("water_to_add", 2, [ "total_given" ], Whole); ("mass_to_dissolve", 2, [ "cm3_kept"; "moles_given" ], Whole_or_fraction);
    ("mixed_concentration", 2, [ "concentrations_averaged"; "concentrations_added" ], Whole_or_fraction);
    ("titration_one_to_one", 3, [ "ratio_inverted"; "reacting_ratio_forgotten" ], Whole_or_fraction);
    ("titration_one_to_two", 3, [ "ratio_inverted"; "reacting_ratio_forgotten" ], Whole_or_fraction);
    ("serial_dilution", 3, [ "factors_added" ], Whole_or_fraction);
    ("concentration_from_mass", 3, [ "cm3_kept"; "molar_mass_multiplied"; "grams_per_litre_given" ], Whole_or_fraction) ]

(* The mistakes that bear on a kind but always come to its right answer, so
   that no question of it lists them. *)
let never_listed = [ ("titration_one_to_one", "reacting_ratio_forgotten") ]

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
  if List.length kinds <> 13 then fail "thirteen kinds are expected";
  let base = load_file "solutions.rhm" in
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
  (* each mistake is listed on some question of each kind it bears on, but
     for those that always come to the right answer *)
  List.iter
    (fun (k, _, bearing, _) ->
      List.iter
        (fun name ->
          let expected_listed = not (List.mem (k, name) never_listed) in
          if Hashtbl.mem listed (k, name) <> expected_listed then
            fail (Printf.sprintf "%s: the mistake %s is %s" k name (if expected_listed then "listed on no question" else "listed on some question")))
        bearing)
    kinds;
  List.iter
    (fun name -> if not (List.exists (fun (_, _, bearing, _) -> List.mem name bearing) kinds) then fail ("a mistake that bears on no kind: " ^ name))
    declared_order;
  (* Every choice the grammar offers is taken at least once, and no other. *)
  let alone values = List.map string_of_int values in
  let shown values = List.map show values in
  let tenths_between first last = shown (List.map tenths (ints first last)) in
  let halves = shown (List.map (fun n -> fraction n 2) (ints 1 20)) in
  let pairs firsts seconds allowed = List.concat_map (fun a -> List.filter_map (fun b -> if allowed a b then Some (pair_name a b) else None) seconds) firsts in
  let any _ _ = true in
  let sorts =
    List.filter_map (fun (k, _, _, shape) -> if shape = Whole_or_fraction then Some (k ^ ": the answer is", [ "a whole number"; "a fraction" ]) else None) kinds
  in
  let litre_printed k = (k ^ ": cubic centimetres in a litre", alone [ cubic_centimetres_in_a_litre ]) in
  let titration k acid =
    [ (k ^ ": acid", [ acid ]); (k ^ ": concentration", tenths_between 1 20); (k ^ ": acid volume", alone (by 5 2 10)); (k ^ ": base volume", alone (by 5 2 10));
      (k ^ ": the two volumes", pairs (alone (by 5 2 10)) (alone (by 5 2 10)) (fun a b -> acid = "sulfuric" || a <> b));
      (k ^ ": reacting_ratio_forgotten comes to the right answer", [ (if acid = "hydrochloric" then "always" else "never") ]) ]
    @ if acid = "sulfuric" then [ (k ^ ": ratio_inverted comes to the right answer with", [ "equal volumes" ]) ] else []
  in
  let serials allowed =
    List.concat_map
      (fun strength ->
        List.concat_map
          (fun factor -> List.filter_map (fun count -> if allowed factor count then Some (Printf.sprintf "%d, %d and %d" strength factor count) else None) (ints 2 4))
          [ 2; 5; 10 ])
      (ints 1 10)
  in
  let choices =
    [ ("concentration_found: volume", alone (by 50 1 19)); ("concentration_found: concentration", tenths_between 1 20); litre_printed "concentration_found";
      ("amount_found: volume", alone (by 50 1 19)); ("amount_found: concentration", tenths_between 1 20); litre_printed "amount_found";
      ("amount_from_mass: substance", substance_names); ("amount_from_mass: amount", halves);
      ("amount_from_mass: substance and amount", pairs substance_names halves any); ("mass_from_amount: substance", substance_names);
      ("mass_from_amount: amount", halves); ("mass_from_amount: substance and amount", pairs substance_names halves any);
      ("made_up_to: volume", alone (by 10 1 10)); ("made_up_to: concentration", tenths_between 2 20); ("made_up_to: water", alone (by 10 1 20));
      ("made_up_to: volume and water", pairs (alone (by 10 1 10)) (alone (by 10 1 20)) any); ("water_added: volume", alone (by 10 1 10));
      ("water_added: concentration", tenths_between 2 20); ("water_added: water", alone (by 10 1 20));
      ("water_added: volume and water", pairs (alone (by 10 1 10)) (alone (by 10 1 20)) any); ("water_to_add: lower concentration", tenths_between 1 10);
      ("water_to_add: times as strong", alone (ints 3 10)); ("water_to_add: lower concentration and times as strong", pairs (tenths_between 1 10) (alone (ints 3 10)) any);
      ("water_to_add: volume", alone (by 10 1 10)); ("mass_to_dissolve: substance", substance_names); ("mass_to_dissolve: volume", alone (by 50 1 10));
      ("mass_to_dissolve: concentration", tenths_between 1 20); litre_printed "mass_to_dissolve"; ("mixed_concentration: first volume", alone (by 10 1 10));
      ("mixed_concentration: second volume", alone (by 10 1 10)); ("mixed_concentration: the two volumes", pairs (alone (by 10 1 10)) (alone (by 10 1 10)) any);
      ("mixed_concentration: first concentration", tenths_between 1 20); ("mixed_concentration: second concentration", tenths_between 1 20);
      ("mixed_concentration: concentrations_averaged comes to the right answer with", [ "equal volumes" ]);
      ("mixed_concentration: the mean is away from the answer by", [ "more than 2%"; "2% at most" ]) ]
    @ titration "titration_one_to_one" "hydrochloric"
    @ titration "titration_one_to_two" "sulfuric"
    @ [ ("serial_dilution: cubic centimetres taken", alone [ 1 ]); ("serial_dilution: millimoles in a mole", alone [ millimoles_in_a_mole ]);
        ("serial_dilution: concentration, factor and dilutions", serials any);
        ("serial_dilution: factors_added comes to the right answer with", serials (fun factor count -> factor = 2 && count = 2));
        ("concentration_from_mass: substance", substance_names); ("concentration_from_mass: mass", alone (by 2 1 50));
        ("concentration_from_mass: volume", alone (by 50 1 20)); litre_printed "concentration_from_mass" ]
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
  if !failures = 0 then print_endline "Rhema solutions tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d solutions test(s) failed." !failures);
    exit 1
  end
