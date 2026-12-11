(* Independent checks for logarithmic_scales.rhm. Nothing here uses the
   grammar's formulas: neither 10 k decibels, nor 10^k, nor 2^k, nor a
   difference of two exponents. Every question is matched against the whole
   sentence of its form, each number in the sentence is read from its place
   (the numbers of the rule that the question prints too: the 10 times and
   the 10 decibels, the 1 mole per litre and the 10 it is divided by, the 5
   magnitudes and the 100 times, the 10, the 2 and the 1000 of the
   earthquakes, the marks 1 and 10 of the axis, the 0 decibels and the 1
   picowatt), and the answer is found again by doing what the rule says, one
   step at a time, and COUNTING the steps, in exact fractions:

   - a number of times the power is divided by the factor of the rule until
     nothing is left of it but 1, and the divisions are counted; so many
     decibels are added for each. The other way, a level is climbed from
     nothing, so many decibels at a time, and the power is multiplied by the
     factor at each step;
   - a concentration is 1 mole per litre divided by 10 as many times as the
     pH says; a pH is found by dividing 1 mole per litre by 10 until the
     concentration is reached, and counting;
   - a note is doubled until the higher note is reached, and the doublings
     are counted;
   - a mark of the axis stands as many steps along as the number of times
     that the first mark has to be multiplied by the factor of one step;
   - a magnitude is walked to, 5 at a time for the stars, 1 or 2 at a time
     for the earthquakes, and the brightness, the movement or the energy is
     multiplied or divided at each step.

   The engine's answer must be the very fraction found. Form by form:

   - level_difference: the times that the power is divided by 10 down to 1
     are counted and 10 decibels are added for each. The mistake
     ten_forgotten gives the count, and twenty_used adds 20 decibels for
     each. The promise: one factor alone is not asked.
   - power_ratio: the level is climbed from nothing, 10 decibels at a time,
     and the power is multiplied by 10 at each step. The mistake
     exponent_given gives the number of steps, and factors_added adds 10 at
     each step where it is to be multiplied. The promise as above.
   - ph_value: the decimal is read as an exact fraction; 1 mole per litre
     is divided by 10 until it is reached, and the divisions are counted.
     The mistake zeros_counted counts the characters 0 after the point of
     the decimal as it is printed.
   - octaves_between: the lower note is doubled until the higher is
     reached. The mistake ratio_given divides the one frequency by the
     other, and ratio_halved halves that; for 2 octaves the half is the
     answer, and the mistake is not listed there, and nowhere else. The
     promise: the lower note has 30 to 250 hertz.
   - octave_frequency: the note is doubled once for each octave. The
     mistake octaves_doubled multiplies it by twice the number of octaves;
     for 2 octaves that is the answer, and the mistake is not listed there,
     and nowhere else.
   - machines_together: the number of machines is the number of times the
     power; its factors of 10 are counted and 10 decibels are added to the
     level for each. The mistake twenty_used adds 20 for each, and
     levels_added adds the level once for every machine.
   - level_further, level_nearer: the power at the new distance is so many
     times the power at the old one as the square of the old distance is of
     the square of the new one; the factors of 10 of that are counted, as
     divisions or as multiplications, and 10 decibels are taken from the
     level or added to it for each. The mistake inverse_linear takes the
     distances and not their squares, direction_reversed takes the squares
     the other way up, and level_divided divides the level by the number of
     times the distance has grown, which is a mistake only when the
     listener goes further away. The promise: the listener goes 10 or 100
     times as far away, or comes as many times nearer.
   - ph_diluted: the concentration is found from the pH, divided by the
     number of times the volume has grown, and the pH of that is counted.
     The mistake scale_reversed does the same on a scale read the wrong way
     round (1 mole per litre multiplied by 10 for each unit of pH) and is a
     mistake only where that leaves a pH above 0; ph_divided divides the pH
     by the number of times the volume. The promise: the diluted solution
     has a pH of 6 at most.
   - ph_ratio: the two concentrations are found from the two pH and the one
     is divided by the other. The mistake exponent_given counts the factors
     of 10 in that, which is a mistake only where the answer is above 1
     (the second pH is the higher); scale_reversed finds the two
     concentrations on a scale read the wrong way round. The promises: the
     two solutions have a pH of 1 to 9 and are 2 to 4 apart; 1 apart is the
     rule itself.
   - axis_distance: each of the two marks is placed along the axis from the
     mark 1, by the number of times that 1 has to be multiplied by the
     factor from the mark 1 to the mark 10, times the centimetres between
     those two; the distance is measured between the two places. The
     mistake linear_axis places the marks on an axis with even steps, on
     which the marks 1 and 10 are as far apart. The promise: two marks one
     step apart are not asked.
   - axis_midpoint: the two marks are walked towards each other, a factor
     of 10 at a time, until they meet; the number found must be as many
     times the lower mark as the higher mark is of it, and must stand as
     far along the axis from the one as from the other. The mistake
     linear_axis takes the mean of the two marks.
   - star_brightness: the magnitude of the first star is walked to from
     that of the second, 5 at a time, and the brightness is multiplied by
     100 at each step down and divided by 100 at each step up. The mistake
     factors_added adds 100 at each step where it is to be multiplied; it is
     listed only where the first star is the brighter. The mistake
     scale_reversed multiplies on the way up and divides on the way down.
     The promises: the stars are 10 or 15 magnitudes apart (5 apart is the
     rule itself) and no magnitude is below -4.
   - machines_needed: the level wanted is climbed to from the level of one
     machine, 10 decibels at a time, and the machines are multiplied by 10
     at each step. The mistake exponent_given gives the number of steps, and
     factors_added adds 10 at each step. The promise: 10 decibels more are
     not asked, which is the rule itself.
   - hydrogen_amount: the concentration is found from the pH, added up once
     for every litre, and the moles are changed into micromoles, a million
     to the mole. The mistake volume_forgotten changes the moles of one
     litre, and moles_given stops at the moles.
   - quake_movement: the stronger magnitude is walked to from the weaker,
     one at a time, and the movement is multiplied by 10 at each step. The
     mistake factors_added adds 10 at each step; rules_exchanged walks 2 at
     a time and multiplies by 1000, which can be done, and is a mistake,
     only where the magnitudes are 2 or 4 apart. The promises: the
     magnitudes are 2 to 5 apart, and none is above 9.
   - quake_energy: the stronger magnitude is walked to 2 at a time and the
     energy is multiplied by 1000 at each step. The mistake factors_added
     adds 1000 at each step, and rules_exchanged walks one at a time and
     multiplies by 10. The promises: the magnitudes are 4 or 6 apart, and
     none is above 9.
   - sound_power: the level is climbed to from the level that brings 1
     picowatt, 10 decibels at a time, and the power is multiplied by 10 at
     each step; the picowatts are changed into microwatts, a million to
     the microwatt. The mistake twenty_used climbs 20 decibels at a time,
     which can be done, and is a mistake, only where the level is reached
     so; picowatts_kept stops at the picowatts.

   No prompt has a unit in the plural after the number 1.

   Besides the answers: the mistakes that bear on a question are listed, in
   the order of their declarations, each with the value found here,
   described in the words of the header's list, and far enough from the
   right answer for WeBWorK's grading (one part in a thousand) not to take
   it for right: more than 1% away, or, where the right answer is a whole
   number, which the engine has graded more tightly, a different number
   more than 0.2% away below 1000; a mistake that comes to the right answer
   or that is not one for the question's numbers is left out, and no other;
   no two mistakes that are listed on a question give one number; no
   mistake gives a number below nothing, and only the zeros counted in 0.1
   give nothing. None of this is left to the questions that happen to be
   drawn: the grammar offers 988 different questions, and every one is
   written out here from the grammar's ranges, read back and worked through.
   For each kind are fixed: how many combinations of its numbers are asked
   and how many are turned away, on how many each of its mistakes is
   listed, how many answers are fractions, and on how many the answer
   stands in the question itself, as a number of the rule it prints or as
   another of its numbers. The questions that are generated must be exactly
   those 988: every one comes up, and nothing else. Each kind appears at
   its price alone and spends its budget; a budget outside 1..3 gives no
   question; the budget the grammar sets itself is the middle price. The
   ranges and the descriptions are the only things taken from the grammar,
   and the ranges only to say what is offered: the working uses what the
   question prints. The weights are not looked at.

   The working of this file is itself tried first: the fractions, the
   reading of a sentence, the counting, and the scales against facts whose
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

(* ---- Whole numbers that may be large ------------------------------------------ *)

(* A product and a sum that are refused where they do not fit a machine
   word: a million million picowatts do fit, with room to spare. *)
let product a b =
  if a = 0 || b = 0 then 0
  else
    let p = a * b in
    if p / b <> a || p / a <> b then failwith "a number too large to work with" else p

let sum a b =
  let s = a + b in
  if a >= 0 = (b >= 0) && s >= 0 <> (a >= 0) then failwith "a number too large to work with" else s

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
let plus a b = fraction (sum (product a.top b.bottom) (product b.top a.bottom)) (product a.bottom b.bottom)
let minus a b = plus a (fraction (-b.top) b.bottom)

(* The common factors are taken out crosswise first, so that large numbers
   that cancel do not grow. *)
let times a b =
  let first = fraction a.top b.bottom and second = fraction b.top a.bottom in
  fraction (product first.top second.top) (product first.bottom second.bottom)

let over a b = times a (fraction b.bottom b.top)
let positive a = a.top > 0
let less a b = positive (minus b a)
let is_whole a = a.bottom = 1
let worth a = float_of_int a.top /. float_of_int a.bottom
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom

(* ---- A question that is not to be asked ---------------------------------------- *)

(* Numbers that a form promises not to be asked with. *)
exception Turned_away of string

let turn_away reason = raise (Turned_away reason)

(* ---- Counting ------------------------------------------------------------------- *)

(* No scale here has more steps than this. *)
let most_steps = 64

(* A thing done so many times over. *)
let rec repeated count step start = if count <= 0 then start else repeated (count - 1) step (step start)

(* So much added once for each of so many steps. *)
let added ~each steps =
  if steps < 0 then failwith "a number of steps below nothing";
  repeated steps (fun total -> sum total each) 0

(* The number of times that a number has to be divided by a factor to leave
   1: the divisions are counted. *)
let times_divided ~factor number =
  if not (less one factor) then failwith "a factor that is not above 1";
  let rec go count left =
    if left = one then count
    else if less left one || count >= most_steps then failwith "the number is not made of whole factors"
    else go (count + 1) (over left factor)
  in
  go 0 number

(* The same for a number that may be below 1, which has to be multiplied:
   those steps are counted below nothing. *)
let factors_in ~factor number = if less number one then -times_divided ~factor (over one number) else times_divided ~factor number

(* ---- Decibels ------------------------------------------------------------------- *)

(* The rule as a question prints it: a sound that carries so many times the
   power of another is so many decibels above it. *)
type decibel_rule = { factor : int; above : int }

(* What the mistake twenty_used counts for every factor. *)
let twenty = 20

(* The decibels by which a sound that carries so many times the power of
   another is above it: so many for each factor, below nothing where the
   power is less. Another number of decibels may be counted for each. *)
let decibels_for ?each rule ratio =
  let each = Option.value ~default:rule.above each in
  if each <= 0 then failwith "a rule without decibels";
  let factors = factors_in ~factor:(of_int rule.factor) ratio in
  if factors < 0 then -added ~each (-factors) else added ~each factors

(* The number of times the power that a sound so many decibels above another
   carries, with the number of steps climbed: the level is climbed from
   nothing, and the power is multiplied by the factor at each step. Nothing,
   where the level is stepped over. *)
let power_for ?each rule level =
  let each = Option.value ~default:rule.above each in
  if each <= 0 || rule.factor <= 1 then failwith "a rule without decibels or without a factor";
  if level < 0 then failwith "a level below the level it is climbed from";
  let rec go steps reached power =
    if reached = level then Some (steps, power)
    else if reached > level || steps >= most_steps then None
    else go (steps + 1) (reached + each) (product power rule.factor)
  in
  go 0 0 1

(* ---- The pH scale --------------------------------------------------------------- *)

(* The rule as a question prints it: the pH is the number of times that so
   many moles per litre have to be divided by so much. *)
type ph_rule = { from : int; by : int }

(* The concentration of a solution of a pH, in moles per litre: divided so
   many times. On a scale read the wrong way round it is multiplied. *)
let concentration ?(reversed = false) rule ph =
  if ph < 0 then failwith "a pH below nothing";
  if rule.by <= 1 || rule.from <= 0 then failwith "a rule that does not divide";
  let by = of_int rule.by in
  repeated ph (fun reached -> if reversed then times reached by else over reached by) (of_int rule.from)

(* The pH of a concentration: the divisions that reach it are counted. On a
   scale read the wrong way round the multiplications are. Nothing, where
   the concentration is not reached. *)
let ph_of ?(reversed = false) rule wanted =
  if rule.by <= 1 || rule.from <= 0 then failwith "a rule that does not divide";
  let by = of_int rule.by in
  let rec go count reached =
    if reached = wanted then Some count
    else if (if reversed then less wanted reached else less reached wanted) || count >= most_steps then None
    else go (count + 1) (if reversed then times reached by else over reached by)
  in
  go 0 (of_int rule.from)

(* ---- Notes ---------------------------------------------------------------------- *)

(* A note that is an octave above another has twice its frequency. *)
let twice = 2

(* ---- A logarithmic axis ---------------------------------------------------------- *)

(* The factor between one mark of an axis of numbers and the next. *)
let ten = 10

(* How far along the axis a mark stands from a first mark, where the first
   mark and a second are so far apart: the steps are the number of times
   that the first mark has to be multiplied by the factor from the first to
   the second. *)
let placed ~first ~second ~apart mark =
  if first <= 0 || second <= first || mark <= 0 then failwith "marks that are not in their order";
  times (of_int apart) (of_int (factors_in ~factor:(fraction second first) (fraction mark first)))

(* The same on an axis with even steps: so far for every unit of the
   number. *)
let placed_evenly ~first ~second ~apart mark =
  if second <= first then failwith "marks that are not in their order";
  times (of_int apart) (fraction (mark - first) (second - first))

(* ---- Stars ---------------------------------------------------------------------- *)

(* The rule as a question prints it: a star whose magnitude is lower by so
   much looks so many times as bright. *)
type star_rule = { lower_by : int; brighter : int }

(* How many times as bright as a star of one magnitude a star of another
   looks, with the number of steps between them: the magnitude is walked to,
   and the brightness is multiplied at each step down and divided at each
   step up. On a scale read the wrong way round it is the other way. *)
let brightness ?(reversed = false) rule ~star ~than =
  if rule.lower_by <= 0 || rule.brighter <= 1 then failwith "a rule without a step";
  let factor = of_int rule.brighter in
  let rec go steps at bright =
    if at = star then (steps, bright)
    else if abs (at - star) < rule.lower_by || steps >= most_steps then failwith "the magnitudes are not a whole number of steps apart"
    else
      let down = at > star in
      go (steps + 1) (if down then at - rule.lower_by else at + rule.lower_by) (if down <> reversed then times bright factor else over bright factor)
  in
  go 0 than one

(* ---- Earthquakes ---------------------------------------------------------------- *)

(* The rule as a question prints it: one more on the scale means so many
   times the movement of the ground, and so many more mean so many times
   the energy. *)
type quake_rule = { movement_times : int; energy_more : int; energy_times : int }

(* The word One of the rule. *)
let one_more = 1

(* What a magnitude that is walked to, so many at a time, makes of a
   quantity that is multiplied at each step, with the number of steps.
   Nothing, where the magnitude is stepped over. *)
let stepped ~more ~factor ~weak ~strong =
  if more <= 0 || factor <= 1 then failwith "a rule without a step";
  let rec go steps at grown =
    if at = strong then Some (steps, grown) else if at > strong || steps >= most_steps then None else go (steps + 1) (at + more) (product grown factor)
  in
  go 0 weak 1

(* ---- Units ---------------------------------------------------------------------- *)

(* A micromole is a millionth of a mole, and a picowatt a millionth of a
   microwatt. *)
let a_million = 1_000_000

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

(* The digits after the point of a number written with one, as 0.001 is. *)
let after_the_point text =
  match String.split_on_char '.' text with
  | [ units; rest ] when rest <> "" && String.for_all (fun c -> c >= '0' && c <= '9') rest && rest.[String.length rest - 1] <> '0' ->
      ignore (integer units);
      rest
  | _ -> failwith ("not a number with a point: " ^ text)

(* The fraction that such a number is. *)
let decimal text =
  let rest = after_the_point text in
  let units = integer (String.sub text 0 (String.index text '.')) in
  plus (of_int units) (fraction (int_of_string rest) (repeated (String.length rest) (fun power -> product ten power) 1))

(* A sentence is written here with # where a whole number stands that is not
   below zero, with @ where a number stands that may be, and with ~ where a
   number with a point stands. *)
let pattern_of = function '#' -> Some "\\([0-9]+\\)" | '@' -> Some "\\(-?[0-9]+\\)" | '~' -> Some "\\([0-9]+\\.[0-9]+\\)" | _ -> None

(* What stands in those places of a prompt that is the sentence from end to
   end. *)
let fields sentence prompt =
  let buffer = Buffer.create 256 and count = ref 0 in
  let literal = Buffer.create 64 in
  let flush () =
    Buffer.add_string buffer (Str.quote (Buffer.contents literal));
    Buffer.clear literal
  in
  String.iter
    (fun c ->
      match pattern_of c with
      | Some pattern ->
          flush ();
          incr count;
          Buffer.add_string buffer pattern
      | None -> Buffer.add_char literal c)
    sentence;
  flush ();
  if Str.string_match (Str.regexp (Buffer.contents buffer)) prompt 0 && Str.match_end () = String.length prompt then
    List.init !count (fun n -> Str.matched_group (n + 1) prompt)
  else failwith "the wording is not the expected one"

(* The sentence with numbers written into those places, in their order. *)
let filled sentence values =
  let buffer = Buffer.create 256 and left = ref values in
  String.iter
    (fun c ->
      match pattern_of c with
      | Some _ -> (
          match !left with
          | value :: rest ->
              Buffer.add_string buffer value;
              left := rest
          | [] -> failwith "too few numbers for the sentence")
      | None -> Buffer.add_char buffer c)
    sentence;
  if !left <> [] then failwith "too many numbers for the sentence";
  Buffer.contents buffer

(* The whole numbers of a prompt that is a sentence of whole numbers. *)
let numbers sentence prompt = List.map integer (fields sentence prompt)

(* Every number that a prompt prints, in its order. *)
let printed prompt =
  let pattern = Str.regexp "\\[`\\([^`]*\\)`\\]" in
  let rec go from so_far =
    match Str.search_forward pattern prompt from with
    | exception Not_found -> List.rev so_far
    | _ ->
        let text = Str.matched_group 1 prompt and next = Str.match_end () in
        go next ((if String.contains text '.' then decimal text else of_int (integer text)) :: so_far)
  in
  go 0 []

(* The units and the other things that are counted in the questions, in the
   plural. *)
let plurals = [ "times"; "decibels"; "moles"; "octaves"; "machines"; "metres"; "centimetres"; "litres"; "picowatts"; "micromoles"; "magnitudes" ]

(* Whether a prompt has one of them in the plural after the number 1. *)
let plural_after_one prompt =
  let pattern = Str.regexp "\\[`-?1`\\] \\([a-z]+\\)" in
  let rec go from =
    match Str.search_forward pattern prompt from with
    | exception Not_found -> false
    | _ ->
        let word = Str.matched_group 1 prompt and next = Str.match_end () in
        List.mem word plurals || go next
  in
  go 0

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

(* ---- The rules that the questions print ------------------------------------------ *)

let decibel_words = "A sound that carries [`#`] times the power of another is [`#`] decibels above it."

let ph_words =
  "The pH of a solution is the number of times that [`#`] mole per litre has to be divided by [`#`] to give its concentration of hydrogen ions."

let octave_words = "A note that is an octave above another has twice its frequency."
let axis_words = "On a logarithmic axis equal steps along the axis multiply the number by equal factors."
let star_words = "A star whose magnitude is lower by [`#`] looks [`#`] times as bright."

let quake_words =
  "One more on the scale of magnitudes for earthquakes means [`#`] times the movement of the ground, and [`#`] more means [`#`] times the energy."

(* The sentence of each kind. The two kinds of the distance have one. *)
let distance_sentence =
  "The power of a sound that reaches a listener falls as the square of the distance from its source. " ^ decibel_words
  ^ " At [`#`] metres from a siren the level of its sound is [`#`] decibels. Find the level at [`#`] metres from it, in decibels."

let sentences =
  [ ("level_difference", "One sound carries [`#`] times the power of another. " ^ decibel_words ^ " How many decibels is it above the other?");
    ("power_ratio", "One sound is [`#`] decibels above another. " ^ decibel_words ^ " How many times the power of the other does it carry?");
    ("ph_value", "A solution holds [`~`] moles of hydrogen ions in every litre. " ^ ph_words ^ " Find the pH of the solution.");
    ("octaves_between", octave_words ^ " How many octaves above a note of [`#`] hertz is a note of [`#`] hertz?");
    ("octave_frequency", octave_words ^ " Find the frequency of the note that is [`#`] octaves above a note of [`#`] hertz, in hertz.");
    ( "machines_together",
      "One machine makes a noise of [`#`] decibels where a worker stands. " ^ decibel_words
      ^ " Find the level of the noise there when [`#`] such machines run together, in decibels." ); ("level_further", distance_sentence);
    ("level_nearer", distance_sentence);
    ( "ph_diluted",
      "A solution with a pH of [`#`] is diluted with pure water to [`#`] times its volume. " ^ ph_words ^ " Find the pH of the diluted solution." );
    ( "ph_ratio",
      "One solution has a pH of [`#`] and another a pH of [`@`]. " ^ ph_words
      ^ " How many times the concentration of hydrogen ions of the second solution does the first have?" );
    ( "axis_distance",
      axis_words ^ " On such an axis the marks [`#`] and [`#`] are [`#`] centimetres apart. How far apart are the marks [`#`] and [`#`], in centimetres?" );
    ("axis_midpoint", axis_words ^ " Which number stands halfway between the marks [`#`] and [`#`] of such an axis?");
    ( "star_brightness",
      "One star has a magnitude of [`#`] and another a magnitude of [`@`]. " ^ star_words ^ " How many times as bright as the second star does the first look?" );
    ( "machines_needed",
      "One machine makes a noise of [`#`] decibels where a worker stands. " ^ decibel_words
      ^ " How many such machines have to run together to make a noise of [`#`] decibels there?" );
    ( "hydrogen_amount",
      "How many micromoles of hydrogen ions are there in [`#`] litres of a solution with a pH of [`#`]? " ^ ph_words ^ " A micromole is a millionth of a mole." );
    ("quake_energy", quake_words ^ " How many times the energy of an earthquake of magnitude [`#`] does one of magnitude [`#`] release?");
    ("quake_movement", quake_words ^ " How many times as far as in an earthquake of magnitude [`#`] does the ground move in one of magnitude [`#`]?");
    ( "sound_power",
      "A sound of [`#`] decibels brings [`#`] picowatt, a millionth of a microwatt, onto every square metre. " ^ decibel_words
      ^ " Find the power that a sound of [`#`] decibels brings onto a square metre, in microwatts." ) ]

let sentence_of k = match List.assoc_opt k sentences with Some sentence -> sentence | None -> failwith ("unknown kind " ^ k)

(* ---- Price 1 ---------------------------------------------------------------- *)

(* Each working gives the right answer and what each mistake of the kind
   makes of it (nothing, where the mistake is not one for these numbers). *)

let one_factor = "one factor alone is asked, which the question prints"

let work_level_difference rule ~ratio =
  let ratio = of_int ratio in
  let factors = times_divided ~factor:(of_int rule.factor) ratio in
  if factors < 2 then turn_away one_factor;
  ( of_int (decibels_for rule ratio),
    [ (* the divisions that were counted *) ("ten_forgotten", Some (of_int factors)); ("twenty_used", Some (of_int (decibels_for ~each:twenty rule ratio))) ] )

let work_power_ratio rule ~level =
  match power_for rule level with
  | None -> failwith "the level is not a whole number of steps"
  | Some (steps, power) ->
      if steps < 2 then turn_away one_factor;
      (of_int power, [ ("exponent_given", Some (of_int steps)); (* the factor added at each step *) ("factors_added", Some (of_int (added ~each:rule.factor steps))) ])

let work_ph_value rule ~written =
  let zeros = List.length (List.filter (fun c -> c = '0') (List.of_seq (String.to_seq (after_the_point written)))) in
  match ph_of rule (decimal written) with
  | None -> failwith "the concentration is not reached by dividing"
  | Some ph -> (of_int ph, [ ("zeros_counted", Some (of_int zeros)) ])

(* The lowest and the highest that the lower note may be, in hertz. *)
let lowest_note = 30
let highest_note = 250

let note_in_range low = if low < lowest_note || low > highest_note then failwith "the lower note does not have 30 to 250 hertz"

let work_octaves_between ~low ~high =
  note_in_range low;
  let rec go count reached =
    if reached = high then count
    else if reached > high || count >= most_steps then failwith "the higher note is not a whole number of octaves above"
    else go (count + 1) (product twice reached)
  in
  let ratio = fraction high low in
  (of_int (go 0 low), [ ("ratio_given", Some ratio); ("ratio_halved", Some (over ratio (of_int 2))) ])

let work_octave_frequency ~octaves ~low =
  note_in_range low;
  if octaves < 1 then failwith "no octave above";
  (of_int (repeated octaves (fun note -> product twice note) low), [ ("octaves_doubled", Some (of_int (product low (product twice octaves)))) ])

(* ---- Price 2 ---------------------------------------------------------------- *)

let work_machines_together rule ~level ~machines =
  if machines < 2 then failwith "one machine alone";
  let ratio = of_int machines in
  ( of_int (level + decibels_for rule ratio),
    [ ("twenty_used", Some (of_int (level + decibels_for ~each:twenty rule ratio))); (* the level once for every machine *) ("levels_added", Some (of_int (added ~each:level machines))) ] )

let work_distance rule ~from ~level ~towards =
  if from <= 0 || towards <= 0 || from = towards then failwith "the listener does not move";
  let further = towards > from in
  let grown = if further then fraction towards from else fraction from towards in
  if grown <> of_int 10 && grown <> of_int 100 then failwith "the listener does not go 10 or 100 times as far away, or as many times nearer";
  let square distance = product distance distance in
  (* the level where the power is so many times what it was *)
  let level_with power = of_int (level + decibels_for rule power) in
  ( level_with (fraction (square from) (square towards)),
    [ ("inverse_linear", Some (level_with (fraction from towards))); ("direction_reversed", Some (level_with (fraction (square towards) (square from)))) ]
    @ if further then [ ("level_divided", Some (over (of_int level) grown)) ] else [] )

let work_ph_diluted rule ~before ~volume =
  if volume <= 1 then failwith "the solution is not diluted";
  (* the pH after the dilution, on the scale or on the scale read the wrong
     way round *)
  let diluted ~reversed = ph_of ~reversed rule (over (concentration ~reversed rule before) (of_int volume)) in
  match diluted ~reversed:false with
  | None -> failwith "the diluted solution has no pH"
  | Some right ->
      if right > 6 then turn_away "the diluted solution has a pH above 6";
      ( of_int right,
        [ ("scale_reversed", match diluted ~reversed:true with Some ph when ph > 0 -> Some (of_int ph) | _ -> None); ("ph_divided", Some (fraction before volume)) ] )

(* What is not asked because the rule that the question prints says it. *)
let rule_itself = "the two are one step of the rule apart, which is the rule itself"

let work_ph_ratio rule ~first ~second =
  if first < 1 || first > 9 || second < 1 || second > 9 then turn_away "a solution does not have a pH of 1 to 9";
  if first = second || abs (first - second) > 4 then failwith "the two solutions are not 2 to 4 apart";
  if abs (first - second) = 1 then turn_away rule_itself;
  let ratio ~reversed = over (concentration ~reversed rule first) (concentration ~reversed rule second) in
  let right = ratio ~reversed:false in
  ( right,
    [ ("exponent_given", if less one right then Some (of_int (times_divided ~factor:(of_int rule.by) right)) else None);
      ("scale_reversed", Some (ratio ~reversed:true)) ] )

let one_step = "the two marks are one step apart, which the question prints"

let work_axis_distance ~first ~second ~apart ~low ~high =
  if low >= high then failwith "the marks are not in their order";
  let between place = minus (place high) (place low) in
  let right = between (placed ~first ~second ~apart) in
  if right = of_int apart then turn_away one_step;
  (right, [ ("linear_axis", Some (between (placed_evenly ~first ~second ~apart))) ])

let work_axis_midpoint ~low ~high =
  if low < 1 || low >= high then failwith "the marks are not in their order";
  (* the two marks walked towards each other *)
  let rec meet below above =
    if below = above then below else if below > above || above mod ten <> 0 then failwith "no mark stands halfway" else meet (product below ten) (above / ten)
  in
  let middle = meet low high in
  if fraction middle low <> fraction high middle then failwith "the number found is not as many times the one mark as the other is of it";
  let place = placed ~first:1 ~second:ten ~apart:1 in
  if minus (place middle) (place low) <> minus (place high) (place middle) then failwith "the number found does not stand halfway";
  (of_int middle, [ ("linear_axis", Some (fraction (sum low high) 2)) ])

(* The lowest magnitude that a star has here. *)
let brightest = -4

let work_stars rule ~first ~second =
  if first < brightest || second < brightest then turn_away "a magnitude is below -4";
  let steps, right = brightness rule ~star:first ~than:second in
  if steps = 1 then turn_away rule_itself;
  if steps < 2 || steps > 3 then failwith "the stars are not two or three steps of the rule apart";
  ( right,
    [ (* the factor added at each step, where the first star is the brighter *)
      ("factors_added", if first < second then Some (of_int (added ~each:rule.brighter steps)) else None);
      ("scale_reversed", Some (snd (brightness ~reversed:true rule ~star:first ~than:second))) ] )

(* ---- Price 3 ---------------------------------------------------------------- *)

let work_machines_needed rule ~level ~wanted =
  match power_for rule (wanted - level) with
  | None -> failwith "the level wanted is not a whole number of steps above"
  | Some (steps, machines) ->
      if steps < 1 then failwith "one machine makes the level wanted";
      if steps = 1 then turn_away rule_itself;
      (of_int machines, [ ("exponent_given", Some (of_int steps)); ("factors_added", Some (of_int (added ~each:rule.factor steps))) ])

let work_hydrogen rule ~litres ~ph =
  if litres < 1 then failwith "no solution";
  let in_a_litre = concentration rule ph in
  let moles = repeated litres (fun total -> plus total in_a_litre) nothing in
  let micromoles amount = times amount (of_int a_million) in
  (micromoles moles, [ ("volume_forgotten", Some (micromoles in_a_litre)); ("moles_given", Some moles) ])

(* The highest magnitude that an earthquake has here. *)
let strongest = 9
let step_printed = "the magnitudes are one step of the rule apart, which the question prints"

let work_quakes k rule ~weak ~strong =
  if strong <= weak then failwith "the second earthquake is not the stronger";
  if strong > strongest then turn_away "a magnitude is above 9";
  let movement = stepped ~more:one_more ~factor:rule.movement_times ~weak ~strong in
  let energy = stepped ~more:rule.energy_more ~factor:rule.energy_times ~weak ~strong in
  let other = Option.map (fun (_, grown) -> of_int grown) in
  if k = "quake_movement" then
    match movement with
    | None -> failwith "the stronger magnitude is not reached"
    | Some (steps, grown) ->
        if steps = 1 then turn_away step_printed;
        if steps > 5 then turn_away "the movement is asked for magnitudes more than 5 apart";
        (of_int grown, [ ("factors_added", Some (of_int (added ~each:rule.movement_times steps))); ("rules_exchanged", other energy) ])
  else
    match energy with
    | None -> turn_away "the magnitudes are not a whole number of steps of the rule for the energy apart"
    | Some (steps, grown) ->
        if steps = 1 then turn_away step_printed;
        (of_int grown, [ ("factors_added", Some (of_int (added ~each:rule.energy_times steps))); ("rules_exchanged", other movement) ])

let work_sound_power rule ~silent ~picowatts ~level =
  (* the picowatts, climbing so many decibels at a time *)
  let power ?each () = Option.map (fun (_, multiple) -> product picowatts multiple) (power_for ?each rule (level - silent)) in
  let microwatts amount = fraction amount a_million in
  match power () with
  | None -> failwith "the level is not a whole number of steps"
  | Some reached -> (microwatts reached, [ ("twenty_used", Option.map microwatts (power ~each:twenty ())); ("picowatts_kept", Some (of_int reached)) ])

(* ---- A question worked through ---------------------------------------------------- *)

(* The numbers of the rule that a prompt prints, the right answer and what
   each mistake of the kind makes of it, found again from the prompt. *)
let worked k prompt =
  let sentence = sentence_of k in
  let rule numbers = List.map of_int numbers in
  match k with
  | "ph_value" -> (
      match fields sentence prompt with
      | [ written; from; by ] ->
          let from = integer from and by = integer by in
          (rule [ from; by ], work_ph_value { from; by } ~written)
      | _ -> failwith "three fields were expected")
  | _ -> (
      match (k, numbers sentence prompt) with
      | "level_difference", [ ratio; factor; above ] -> (rule [ factor; above ], work_level_difference { factor; above } ~ratio)
      | "power_ratio", [ level; factor; above ] -> (rule [ factor; above ], work_power_ratio { factor; above } ~level)
      | "octaves_between", [ low; high ] -> ([], work_octaves_between ~low ~high)
      | "octave_frequency", [ octaves; low ] -> ([], work_octave_frequency ~octaves ~low)
      | "machines_together", [ level; factor; above; machines ] -> (rule [ factor; above ], work_machines_together { factor; above } ~level ~machines)
      | ("level_further" | "level_nearer"), [ factor; above; from; level; towards ] ->
          if (k = "level_further") <> (towards > from) then failwith "the wording is that of the other kind";
          (rule [ factor; above ], work_distance { factor; above } ~from ~level ~towards)
      | "ph_diluted", [ before; volume; from; by ] -> (rule [ from; by ], work_ph_diluted { from; by } ~before ~volume)
      | "ph_ratio", [ first; second; from; by ] -> (rule [ from; by ], work_ph_ratio { from; by } ~first ~second)
      | "axis_distance", [ first; second; apart; low; high ] -> (rule [ first; second; apart ], work_axis_distance ~first ~second ~apart ~low ~high)
      | "axis_midpoint", [ low; high ] -> ([], work_axis_midpoint ~low ~high)
      | "star_brightness", [ first; second; lower_by; brighter ] -> (rule [ lower_by; brighter ], work_stars { lower_by; brighter } ~first ~second)
      | "machines_needed", [ level; factor; above; wanted ] -> (rule [ factor; above ], work_machines_needed { factor; above } ~level ~wanted)
      | "hydrogen_amount", [ litres; ph; from; by ] -> (rule [ from; by ], work_hydrogen { from; by } ~litres ~ph)
      | ("quake_energy" | "quake_movement"), [ movement_times; energy_more; energy_times; weak; strong ] ->
          (rule [ movement_times; energy_more; energy_times ], work_quakes k { movement_times; energy_more; energy_times } ~weak ~strong)
      | "sound_power", [ silent; picowatts; factor; above; level ] ->
          (rule [ silent; picowatts; factor; above ], work_sound_power { factor; above } ~silent ~picowatts ~level)
      | _ -> failwith "another number of fields was expected")

(* Where the answer of a question stands in the question itself, if it
   does: among the numbers of the rule that it prints, or among its other
   numbers. *)
type standing = Not_printed | In_the_rule | Elsewhere

let standing ~rule prompt right = if List.mem right rule then In_the_rule else if List.mem right (printed prompt) then Elsewhere else Not_printed

(* ---- Every question that is offered ------------------------------------------- *)

(* The decimals that the pH is asked of. *)
let decimals_offered = [ "0.1"; "0.01"; "0.001"; "0.0001"; "0.00001"; "0.000001"; "0.0000001" ]

(* Every combination of numbers that the grammar draws for each kind,
   written out as its prompt: the numbers of the rules as the grammar prints
   them, and the grammar's ranges. *)
let drawn () =
  let each list rest = List.concat_map rest list in
  let n = string_of_int in
  let tens count = repeated count (fun power -> product ten power) 1 in
  let octaves count low = repeated count (fun note -> product 2 note) low in
  let decibels = [ "10"; "10" ] and ph = [ "1"; "10" ] and stars = [ "5"; "100" ] and quakes = [ "10"; "2"; "1000" ] in
  let write k values = filled (sentence_of k) values in
  let distance k = each (ints 2 9) (fun near -> each (ints 1 2) (fun steps -> each (by 5 10 18) (fun level ->
    let far = near * tens steps in
    [ write k (decibels @ if k = "level_further" then [ n near; n level; n far ] else [ n far; n level; n near ]) ]))) in
  let quake k = each (ints 1 7) (fun weak -> each (ints 2 6) (fun steps -> [ write k (quakes @ [ n weak; n (weak + steps) ]) ])) in
  [ ("level_difference", each (ints 2 9) (fun steps -> [ write "level_difference" ([ n (tens steps) ] @ decibels) ]));
    ("power_ratio", each (ints 2 9) (fun steps -> [ write "power_ratio" ([ n (10 * steps) ] @ decibels) ]));
    ("ph_value", each decimals_offered (fun written -> [ write "ph_value" ([ written ] @ ph) ]));
    ("octaves_between", each (by 5 6 50) (fun low -> each (ints 2 5) (fun steps -> [ write "octaves_between" [ n low; n (octaves steps low) ] ])));
    ("octave_frequency", each (by 5 6 50) (fun low -> each (ints 2 5) (fun steps -> [ write "octave_frequency" [ n steps; n low ] ])));
    ( "machines_together",
      each (by 5 10 18) (fun level -> each (ints 1 3) (fun steps -> [ write "machines_together" ([ n level ] @ decibels @ [ n (tens steps) ]) ])) );
    ("level_further", distance "level_further"); ("level_nearer", distance "level_nearer");
    ("ph_diluted", each (ints 1 4) (fun before -> each (ints 1 2) (fun steps -> [ write "ph_diluted" ([ n before; n (tens steps) ] @ ph) ])));
    ( "ph_ratio",
      each (ints 1 9) (fun first -> each [ -4; -3; -2; -1; 1; 2; 3; 4 ] (fun apart -> [ write "ph_ratio" ([ n first; n (first + apart) ] @ ph) ])) );
    ( "axis_distance",
      each (ints 2 8) (fun step ->
          each (ints 0 3) (fun low -> each (ints 2 4) (fun more -> [ write "axis_distance" [ "1"; "10"; n step; n (tens low); n (tens (low + more)) ] ]))) );
    ("axis_midpoint", each (ints 0 4) (fun low -> each (ints 1 3) (fun half -> [ write "axis_midpoint" [ n (tens low); n (tens (low + (2 * half))) ] ])));
    ( "star_brightness",
      each (ints 1 12) (fun first ->
          each (ints 2 3) (fun steps -> each [ 1; -1 ] (fun way -> [ write "star_brightness" ([ n first; n (first + (way * 5 * steps)) ] @ stars) ]))) );
    ( "machines_needed",
      each (by 5 8 16) (fun level -> each (ints 2 3) (fun steps -> [ write "machines_needed" ([ n level ] @ decibels @ [ n (level + (10 * steps)) ]) ])) );
    ("hydrogen_amount", each (ints 2 9) (fun litres -> each (ints 2 8) (fun level -> [ write "hydrogen_amount" ([ n litres; n level ] @ ph) ])));
    ("quake_energy", quake "quake_energy"); ("quake_movement", quake "quake_movement");
    ("sound_power", each (ints 3 12) (fun steps -> [ write "sound_power" ([ "0"; "1" ] @ decibels @ [ n (10 * steps) ]) ])) ]

(* The kinds, their prices and the mistakes that bear on them, in the order
   of their declarations. Every answer is a positive number. *)
let kinds =
  [ ("level_difference", 1, [ "ten_forgotten"; "twenty_used" ]); ("power_ratio", 1, [ "exponent_given"; "factors_added" ]); ("ph_value", 1, [ "zeros_counted" ]);
    ("octaves_between", 1, [ "ratio_given"; "ratio_halved" ]); ("octave_frequency", 1, [ "octaves_doubled" ]);
    ("machines_together", 2, [ "twenty_used"; "levels_added" ]); ("level_further", 2, [ "inverse_linear"; "direction_reversed"; "level_divided" ]);
    ("level_nearer", 2, [ "inverse_linear"; "direction_reversed" ]); ("ph_diluted", 2, [ "scale_reversed"; "ph_divided" ]);
    ("ph_ratio", 2, [ "exponent_given"; "scale_reversed" ]); ("axis_distance", 2, [ "linear_axis" ]); ("axis_midpoint", 2, [ "linear_axis" ]);
    ("star_brightness", 2, [ "factors_added"; "scale_reversed" ]); ("machines_needed", 3, [ "exponent_given"; "factors_added" ]);
    ("hydrogen_amount", 3, [ "volume_forgotten"; "moles_given" ]); ("quake_energy", 3, [ "factors_added"; "rules_exchanged" ]);
    ("quake_movement", 3, [ "factors_added"; "rules_exchanged" ]); ("sound_power", 3, [ "twenty_used"; "picowatts_kept" ]) ]

let lookup k = List.find_opt (fun (name, _, _) -> name = k) kinds

(* What is fixed of the combinations of each kind: how many are asked and
   how many are turned away; on how many each mistake that bears on the kind
   is listed, in their order; how many answers are fractions and not whole
   numbers; and on how many the answer stands in the question, as a number
   of its rule or as another of its numbers. *)
type counted = { asked : int; turned : int; listed_on : int list; fractions : int; in_the_rule : int; elsewhere : int }

let combinations_counted =
  let c asked turned listed_on fractions in_the_rule elsewhere = { asked; turned; listed_on; fractions; in_the_rule; elsewhere } in
  [ ("level_difference", c 8 0 [ 8; 8 ] 0 0 0); ("power_ratio", c 8 0 [ 8; 8 ] 0 0 0); ("ph_value", c 7 0 [ 7 ] 0 1 0);
    ("octaves_between", c 180 0 [ 180; 135 ] 0 0 0); ("octave_frequency", c 180 0 [ 135 ] 0 0 0); ("machines_together", c 27 0 [ 27; 27 ] 0 0 1);
    ("level_further", c 144 0 [ 144; 144; 144 ] 0 8 5); ("level_nearer", c 144 0 [ 144; 144 ] 0 0 3); ("ph_diluted", c 8 0 [ 5; 8 ] 0 0 0);
    ("ph_ratio", c 36 36 [ 18; 36 ] 18 0 0); ("axis_distance", c 84 0 [ 84 ] 0 4 0); ("axis_midpoint", c 15 0 [ 15 ] 0 0 0);
    ("star_brightness", c 33 15 [ 24; 33 ] 9 0 0); ("machines_needed", c 18 0 [ 18; 18 ] 0 0 1); ("hydrogen_amount", c 56 0 [ 56; 56 ] 16 0 8);
    ("quake_energy", c 8 27 [ 8; 8 ] 0 0 0); ("quake_movement", c 22 13 [ 22; 12 ] 0 6 0); ("sound_power", c 10 0 [ 5; 10 ] 3 2 0) ]

(* How many different questions the grammar offers. *)
let questions_offered = 988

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

(* Whether a mistake may give such a number: none is below nothing, and
   nothing is given by the zeros that are counted alone. *)
let sound_slip name slip = positive slip || (slip = nothing && name = "zeros_counted")

(* The questions that are offered, by their prompts, with their kinds; and
   those of them that were generated. *)
let offered : (string, string) Hashtbl.t = Hashtbl.create 2048
let met : (string, unit) Hashtbl.t = Hashtbl.create 2048

(* Each combination is read back and worked through; each mistake of each
   one that is asked is far enough from the right answer, unless it is the
   right answer. *)
let sweep () =
  List.iter
    (fun (k, prompts) ->
      let bearing = match lookup k with Some (_, _, bearing) -> bearing | None -> [] in
      let asked = ref 0 and turned = ref 0 and fractions = ref 0 and in_the_rule = ref 0 and elsewhere = ref 0 in
      let listed_on = Hashtbl.create 4 in
      List.iter
        (fun prompt ->
          match worked k prompt with
          | exception Turned_away _ -> incr turned
          | exception Failure m -> fail (Printf.sprintf "%s: a combination of its numbers fails: %s, for %S" k m prompt)
          | rule, (right, slips) ->
              incr asked;
              if Hashtbl.mem offered prompt then fail (Printf.sprintf "%s: two combinations of numbers make one question: %S" k prompt);
              Hashtbl.replace offered prompt k;
              if not (positive right) then fail (Printf.sprintf "%s: the answer is %s, for %S" k (show right) prompt);
              if not (is_whole right) then incr fractions;
              (match standing ~rule prompt right with In_the_rule -> incr in_the_rule | Elsewhere -> incr elsewhere | Not_printed -> ());
              if List.map fst slips <> bearing then fail (Printf.sprintf "%s: the mistakes worked out are not those that bear on it" k);
              (match sharing right slips with
               | Some (name, other, slip) -> fail (Printf.sprintf "%s: %s and %s both give %s, for %S" k name other (show slip) prompt)
               | None -> ());
              List.iter
                (fun (name, slip) ->
                  match slip with
                  | Some slip when slip <> right ->
                      Hashtbl.replace listed_on name (1 + Option.value ~default:0 (Hashtbl.find_opt listed_on name));
                      if not (sound_slip name slip && told_apart ~whole:(is_whole right) (worth right) (worth slip)) then
                        fail (Printf.sprintf "%s: %s gives %s, too near the answer %s or not a sound number, for %S" k name (show slip) (show right) prompt)
                  | _ -> ())
                slips)
        prompts;
      let found =
        { asked = !asked;
          turned = !turned;
          listed_on = List.map (fun name -> Option.value ~default:0 (Hashtbl.find_opt listed_on name)) bearing;
          fractions = !fractions;
          in_the_rule = !in_the_rule;
          elsewhere = !elsewhere }
      in
      if List.assoc_opt k combinations_counted <> Some found then
        fail
          (Printf.sprintf
             "%s: %d combinations of its numbers are asked and %d turned away; its mistakes are listed on [%s]; %d answers are fractions; %d answers stand in the rule and %d elsewhere in the question"
             k found.asked found.turned
             (String.concat "; " (List.map string_of_int found.listed_on))
             found.fractions found.in_the_rule found.elsewhere))
    (drawn ());
  if Hashtbl.length offered <> questions_offered then fail (Printf.sprintf "%d different questions are offered" (Hashtbl.length offered))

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
  let whole_slips slips = List.map (fun (name, slip) -> (name, Option.map of_int slip)) slips in
  let decibels = { factor = 10; above = 10 } and ph = { from = 1; by = 10 } and stars = { lower_by = 5; brighter = 100 } in
  let quakes = { movement_times = 10; energy_more = 2; energy_times = 1000 } in
  List.iter (fun text -> expect ("this number should be refused: " ^ text) (refused (fun () -> integer text))) [ "01"; ""; "+3"; "-0"; "3 "; "3.0"; "x" ];
  expect "a number is read" (integer "36" = 36 && integer "0" = 0 && integer "-4" = -4 && integer "1000000000000" = 1_000_000_000_000);
  expect "a number with a point is read"
    (decimal "0.1" = fraction 1 10 && decimal "0.0000001" = fraction 1 10_000_000 && decimal "4.2" = fraction 21 5 && decimal "12.05" = fraction 241 20
    && after_the_point "0.001" = "001");
  List.iter (fun text -> expect ("this number with a point should be refused: " ^ text) (refused (fun () -> decimal text))) [ "4"; "4."; ".2"; "4.20"; "4.2.1"; "4.x"; "04.2"; "" ];
  expect "sameness" (same 0.0 1e-12 && same 2.4 (12.0 /. 5.0) && (not (same 100.0 100.001)) && not (same 0.0 0.001));
  (* large numbers *)
  expect "products and sums"
    (product 1_000_000 1_000_000 = 1_000_000_000_000 && product 0 max_int = 0 && product (-3) 4 = -12 && sum 3 (-5) = -2
    && refused (fun () -> product max_int 2)
    && refused (fun () -> product 4_000_000_000 4_000_000_000)
    && refused (fun () -> sum max_int 1)
    && refused (fun () -> sum min_int (-1)));
  (* fractions *)
  expect "fractions are in lowest terms" (fraction 6 (-4) = { top = -3; bottom = 2 } && fraction 0 5 = { top = 0; bottom = 1 });
  expect "a fraction over 0 is refused" (refused (fun () -> fraction 1 0) && refused (fun () -> over one nothing));
  expect "the arithmetic of fractions"
    (plus (fraction 1 2) (fraction 1 3) = fraction 5 6
    && minus (fraction 1 2) (fraction 1 3) = fraction 1 6
    && times (fraction 2 3) (fraction 3 4) = fraction 1 2
    && over (fraction 2 3) (fraction 4 9) = fraction 3 2
    && times (of_int 1_000_000_000_000) (fraction 1 1_000_000) = of_int 1_000_000
    && over (fraction 1 1_000_000_000) (fraction 1 1_000_000_000_000) = of_int 1000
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
  (* counting *)
  expect "a thing done several times" (repeated 3 (fun n -> 2 * n) 5 = 40 && repeated 0 (fun n -> 2 * n) 5 = 5);
  expect "so much for each step" (added ~each:10 3 = 30 && added ~each:10 0 = 0 && refused (fun () -> added ~each:10 (-1)));
  expect "divisions are counted"
    (times_divided ~factor:(of_int 10) (of_int 1000) = 3
    && times_divided ~factor:(of_int 10) one = 0
    && times_divided ~factor:(of_int 2) (of_int 32) = 5
    && times_divided ~factor:(fraction 3 2) (fraction 9 4) = 2
    && refused (fun () -> times_divided ~factor:(of_int 10) (of_int 500))
    && refused (fun () -> times_divided ~factor:(of_int 10) (fraction 1 10))
    && refused (fun () -> times_divided ~factor:one (of_int 10))
    && refused (fun () -> times_divided ~factor:(of_int 10) nothing));
  expect "factors of a number below 1"
    (factors_in ~factor:(of_int 10) (fraction 1 100) = -2 && factors_in ~factor:(of_int 10) (of_int 100) = 2 && factors_in ~factor:(of_int 10) one = 0
    && refused (fun () -> factors_in ~factor:(of_int 10) (fraction 1 20)));
  (* decibels: a million times the power is 60 decibels, and a rule of 3
     decibels for twice the power gives 9 decibels for 8 times *)
  expect "decibels for a number of times the power"
    (decibels_for decibels (of_int 1_000_000) = 60
    && decibels_for decibels (fraction 1 100) = -20
    && decibels_for decibels one = 0
    && decibels_for ~each:twenty decibels (of_int 1000) = 60
    && decibels_for { factor = 2; above = 3 } (of_int 8) = 9
    && refused (fun () -> decibels_for decibels (of_int 50)));
  expect "the power for a number of decibels"
    (power_for decibels 60 = Some (6, 1_000_000)
    && power_for decibels 0 = Some (0, 1)
    && power_for decibels 55 = None
    && power_for ~each:twenty decibels 60 = Some (3, 1000)
    && power_for ~each:twenty decibels 70 = None
    && power_for { factor = 2; above = 3 } 9 = Some (3, 8)
    && refused (fun () -> power_for decibels (-10)));
  expect "a sound of 1000 times the power"
    (work_level_difference decibels ~ratio:1000 = (of_int 30, whole_slips [ ("ten_forgotten", Some 3); ("twenty_used", Some 60) ]));
  expect "a sound 40 decibels above" (work_power_ratio decibels ~level:40 = (of_int 10000, whole_slips [ ("exponent_given", Some 4); ("factors_added", Some 40) ]));
  expect "one factor alone is turned away"
    ((match work_level_difference decibels ~ratio:10 with _ -> false | exception Turned_away reason -> reason = one_factor)
    && (match work_power_ratio decibels ~level:10 with _ -> false | exception Turned_away reason -> reason = one_factor)
    && refused (fun () -> work_level_difference decibels ~ratio:250)
    && refused (fun () -> work_power_ratio decibels ~level:25));
  (* the pH: pure water has a ten-millionth of a mole in a litre, and 7 *)
  expect "concentrations"
    (concentration ph 3 = fraction 1 1000 && concentration ph 0 = one
    && concentration ~reversed:true ph 3 = of_int 1000
    && concentration { from = 2; by = 4 } 2 = fraction 1 8
    && refused (fun () -> concentration ph (-1)));
  expect "the pH of a concentration"
    (ph_of ph (fraction 1 10_000_000) = Some 7
    && ph_of ph one = Some 0
    && ph_of ph (fraction 1 500) = None
    && ph_of ph (of_int 10) = None
    && ph_of ~reversed:true ph (of_int 100) = Some 2
    && ph_of ~reversed:true ph one = Some 0
    && ph_of ~reversed:true ph (fraction 1 10) = None);
  expect "the pH of 0.001 moles in a litre" (work_ph_value ph ~written:"0.001" = (of_int 3, whole_slips [ ("zeros_counted", Some 2) ]));
  expect "the pH of 0.1 moles in a litre" (work_ph_value ph ~written:"0.1" = (of_int 1, whole_slips [ ("zeros_counted", Some 0) ]));
  expect "a concentration that is no pH is refused" (refused (fun () -> work_ph_value ph ~written:"0.002") && refused (fun () -> work_ph_value ph ~written:"1"));
  (* notes: the A of 110 hertz and the A of 880 hertz are 3 octaves apart *)
  expect "110 and 880 hertz"
    (work_octaves_between ~low:110 ~high:880 = (of_int 3, whole_slips [ ("ratio_given", Some 8); ("ratio_halved", Some 4) ])
    && work_octave_frequency ~octaves:3 ~low:110 = (of_int 880, whole_slips [ ("octaves_doubled", Some 660) ]));
  expect "for 2 octaves two mistakes come to the answer"
    (work_octaves_between ~low:110 ~high:440 = (of_int 2, whole_slips [ ("ratio_given", Some 4); ("ratio_halved", Some 2) ])
    && work_octave_frequency ~octaves:2 ~low:110 = (of_int 440, whole_slips [ ("octaves_doubled", Some 440) ]));
  expect "notes that are refused"
    (refused (fun () -> work_octaves_between ~low:110 ~high:330)
    && refused (fun () -> work_octaves_between ~low:25 ~high:100)
    && refused (fun () -> work_octaves_between ~low:255 ~high:510)
    && refused (fun () -> work_octave_frequency ~octaves:0 ~low:110)
    && refused (fun () -> work_octave_frequency ~octaves:2 ~low:20));
  (* machines *)
  expect "100 machines of 80 decibels"
    (work_machines_together decibels ~level:80 ~machines:100 = (of_int 100, whole_slips [ ("twenty_used", Some 120); ("levels_added", Some 8000) ])
    && refused (fun () -> work_machines_together decibels ~level:80 ~machines:1)
    && refused (fun () -> work_machines_together decibels ~level:80 ~machines:30));
  expect "machines for 30 decibels more"
    (work_machines_needed decibels ~level:60 ~wanted:90 = (of_int 1000, whole_slips [ ("exponent_given", Some 3); ("factors_added", Some 30) ])
    && work_machines_needed decibels ~level:40 ~wanted:60 = (of_int 100, whole_slips [ ("exponent_given", Some 2); ("factors_added", Some 20) ])
    && (match work_machines_needed decibels ~level:60 ~wanted:70 with _ -> false | exception Turned_away reason -> reason = rule_itself)
    && refused (fun () -> work_machines_needed decibels ~level:60 ~wanted:60)
    && refused (fun () -> work_machines_needed decibels ~level:60 ~wanted:75));
  (* distance: 10 times as far away is a hundredth of the power *)
  expect "a siren from 7 to 70 metres"
    (work_distance decibels ~from:7 ~level:85 ~towards:70
    = (of_int 65, [ ("inverse_linear", Some (of_int 75)); ("direction_reversed", Some (of_int 105)); ("level_divided", Some (fraction 17 2)) ]));
  expect "a siren from 300 to 3 metres"
    (work_distance decibels ~from:300 ~level:50 ~towards:3 = (of_int 90, whole_slips [ ("inverse_linear", Some 70); ("direction_reversed", Some 10) ]));
  expect "distances that are refused"
    (refused (fun () -> work_distance decibels ~from:7 ~level:85 ~towards:7)
    && refused (fun () -> work_distance decibels ~from:7 ~level:85 ~towards:35)
    && refused (fun () -> work_distance decibels ~from:7 ~level:85 ~towards:7000));
  (* dilution *)
  expect "a pH of 3 diluted to 100 times the volume"
    (work_ph_diluted ph ~before:3 ~volume:100 = (of_int 5, [ ("scale_reversed", Some one); ("ph_divided", Some (fraction 3 100)) ]));
  expect "the scale the wrong way round, where no pH above 0 is left"
    (work_ph_diluted ph ~before:2 ~volume:100 = (of_int 4, [ ("scale_reversed", None); ("ph_divided", Some (fraction 1 50)) ])
    && work_ph_diluted ph ~before:1 ~volume:100 = (of_int 3, [ ("scale_reversed", None); ("ph_divided", Some (fraction 1 100)) ]));
  expect "a dilution above a pH of 6 is turned away, and one that is none is refused"
    (turned (fun () -> work_ph_diluted ph ~before:5 ~volume:100)
    && (not (turned (fun () -> work_ph_diluted ph ~before:4 ~volume:100)))
    && refused (fun () -> work_ph_diluted ph ~before:3 ~volume:1)
    && refused (fun () -> work_ph_diluted ph ~before:3 ~volume:50));
  (* lemon juice of pH 2 has 100000 times the hydrogen ions of pure water *)
  expect "two solutions"
    (work_ph_ratio ph ~first:5 ~second:7 = (of_int 100, [ ("exponent_given", Some (of_int 2)); ("scale_reversed", Some (fraction 1 100)) ])
    && work_ph_ratio ph ~first:7 ~second:5 = (fraction 1 100, [ ("exponent_given", None); ("scale_reversed", Some (of_int 100)) ])
    && over (concentration ph 2) (concentration ph 7) = of_int 100000);
  expect "solutions that are turned away or refused"
    (turned (fun () -> work_ph_ratio ph ~first:2 ~second:0)
    && List.for_all
         (fun (first, second) -> match work_ph_ratio ph ~first ~second with _ -> false | exception Turned_away reason -> reason = rule_itself)
         [ (5, 6); (6, 5); (1, 2); (9, 8) ]
    && (not (turned (fun () -> work_ph_ratio ph ~first:5 ~second:9)))
    && turned (fun () -> work_ph_ratio ph ~first:8 ~second:10)
    && turned (fun () -> work_ph_ratio ph ~first:2 ~second:(-1))
    && refused (fun () -> work_ph_ratio ph ~first:3 ~second:3)
    && refused (fun () -> work_ph_ratio ph ~first:3 ~second:8));
  (* the axis *)
  expect "marks are placed"
    (placed ~first:1 ~second:10 ~apart:3 1000 = of_int 9
    && placed ~first:1 ~second:10 ~apart:3 1 = nothing
    && placed ~first:10 ~second:100 ~apart:4 1 = of_int (-4)
    && placed ~first:1 ~second:2 ~apart:5 8 = of_int 15
    && placed_evenly ~first:1 ~second:10 ~apart:3 1000 = of_int 333
    && placed_evenly ~first:1 ~second:10 ~apart:3 4 = one
    && refused (fun () -> placed ~first:1 ~second:10 ~apart:3 50)
    && refused (fun () -> placed ~first:10 ~second:10 ~apart:3 100)
    && refused (fun () -> placed_evenly ~first:10 ~second:1 ~apart:3 100));
  expect "the marks 100 and 1000000 on an axis of 8 centimetres to the step"
    (work_axis_distance ~first:1 ~second:10 ~apart:8 ~low:100 ~high:1000000 = (of_int 32, whole_slips [ ("linear_axis", Some 888800) ]));
  expect "marks one step apart are turned away"
    ((match work_axis_distance ~first:1 ~second:10 ~apart:8 ~low:100 ~high:1000 with _ -> false | exception Turned_away reason -> reason = one_step)
    && refused (fun () -> work_axis_distance ~first:1 ~second:10 ~apart:8 ~low:100 ~high:100));
  expect "halfway between 10 and 100000"
    (work_axis_midpoint ~low:10 ~high:100000 = (of_int 1000, whole_slips [ ("linear_axis", Some 50005) ])
    && work_axis_midpoint ~low:1 ~high:100 = (of_int 10, [ ("linear_axis", Some (fraction 101 2)) ])
    && work_axis_midpoint ~low:10000 ~high:10_000_000_000 = (of_int 10_000_000, whole_slips [ ("linear_axis", Some 5_000_005_000) ]));
  expect "marks with no mark halfway are refused"
    (refused (fun () -> work_axis_midpoint ~low:10 ~high:10000)
    && refused (fun () -> work_axis_midpoint ~low:10 ~high:10)
    && refused (fun () -> work_axis_midpoint ~low:2 ~high:50)
    && refused (fun () -> work_axis_midpoint ~low:0 ~high:100));
  (* stars: Sirius, of magnitude -1, and a star of magnitude 4 that is just
     seen from a town *)
  expect "brightness"
    (brightness stars ~star:(-1) ~than:4 = (1, of_int 100)
    && brightness stars ~star:4 ~than:(-1) = (1, fraction 1 100)
    && brightness stars ~star:3 ~than:3 = (0, one)
    && brightness ~reversed:true stars ~star:1 ~than:11 = (2, fraction 1 10000)
    && brightness { lower_by = 1; brighter = 2 } ~star:1 ~than:4 = (3, of_int 8)
    && refused (fun () -> brightness stars ~star:1 ~than:4));
  expect "two stars"
    (work_stars stars ~first:7 ~second:17 = (of_int 10000, [ ("factors_added", Some (of_int 200)); ("scale_reversed", Some (fraction 1 10000)) ])
    && work_stars stars ~first:12 ~second:27 = (of_int 1_000_000, [ ("factors_added", Some (of_int 300)); ("scale_reversed", Some (fraction 1 1_000_000)) ])
    && work_stars stars ~first:11 ~second:(-4) = (fraction 1 1_000_000, [ ("factors_added", None); ("scale_reversed", Some (of_int 1_000_000)) ])
    && work_stars stars ~first:6 ~second:(-4) = (fraction 1 10000, [ ("factors_added", None); ("scale_reversed", Some (of_int 10000)) ]));
  expect "stars that are turned away or refused"
    (turned (fun () -> work_stars stars ~first:5 ~second:(-5))
    && List.for_all
         (fun (first, second) -> match work_stars stars ~first ~second with _ -> false | exception Turned_away reason -> reason = rule_itself)
         [ (8, 13); (13, 8); (1, -4) ]
    && (not (turned (fun () -> work_stars stars ~first:6 ~second:(-4))))
    && refused (fun () -> work_stars stars ~first:5 ~second:5)
    && refused (fun () -> work_stars stars ~first:5 ~second:25)
    && refused (fun () -> work_stars stars ~first:5 ~second:8));
  (* hydrogen ions: a litre of pure water holds a tenth of a micromole *)
  expect "hydrogen ions in a volume"
    (work_hydrogen ph ~litres:1 ~ph:7 = (fraction 1 10, [ ("volume_forgotten", Some (fraction 1 10)); ("moles_given", Some (fraction 1 10_000_000)) ])
    && work_hydrogen ph ~litres:2 ~ph:3 = (of_int 2000, [ ("volume_forgotten", Some (of_int 1000)); ("moles_given", Some (fraction 1 500)) ])
    && work_hydrogen ph ~litres:9 ~ph:8 = (fraction 9 100, [ ("volume_forgotten", Some (fraction 1 100)); ("moles_given", Some (fraction 9 100_000_000)) ])
    && refused (fun () -> work_hydrogen ph ~litres:0 ~ph:3));
  (* earthquakes: from 5 to 7 the ground moves 100 times as far and the
     energy is 1000 times *)
  expect "magnitudes are walked to"
    (stepped ~more:1 ~factor:10 ~weak:5 ~strong:7 = Some (2, 100)
    && stepped ~more:2 ~factor:1000 ~weak:5 ~strong:7 = Some (1, 1000)
    && stepped ~more:2 ~factor:1000 ~weak:5 ~strong:8 = None
    && stepped ~more:1 ~factor:10 ~weak:5 ~strong:5 = Some (0, 1)
    && refused (fun () -> stepped ~more:0 ~factor:10 ~weak:5 ~strong:7));
  expect "the movement of the ground"
    (work_quakes "quake_movement" quakes ~weak:3 ~strong:7 = (of_int 10000, whole_slips [ ("factors_added", Some 40); ("rules_exchanged", Some 1_000_000) ])
    && work_quakes "quake_movement" quakes ~weak:4 ~strong:7 = (of_int 1000, whole_slips [ ("factors_added", Some 30); ("rules_exchanged", None) ]));
  expect "the energy"
    (work_quakes "quake_energy" quakes ~weak:3 ~strong:7 = (of_int 1_000_000, whole_slips [ ("factors_added", Some 2000); ("rules_exchanged", Some 10000) ])
    && work_quakes "quake_energy" quakes ~weak:1 ~strong:7
       = (of_int 1_000_000_000, whole_slips [ ("factors_added", Some 3000); ("rules_exchanged", Some 1_000_000) ]));
  expect "earthquakes that are turned away or refused"
    (List.for_all
       (fun (k, weak, strong) -> match work_quakes k quakes ~weak ~strong with _ -> false | exception Turned_away reason -> reason = step_printed)
       [ ("quake_movement", 5, 6); ("quake_energy", 5, 7) ]
    && turned (fun () -> work_quakes "quake_movement" quakes ~weak:1 ~strong:7)
    && turned (fun () -> work_quakes "quake_energy" quakes ~weak:1 ~strong:4)
    && turned (fun () -> work_quakes "quake_energy" quakes ~weak:1 ~strong:6)
    && turned (fun () -> work_quakes "quake_energy" quakes ~weak:6 ~strong:10)
    && turned (fun () -> work_quakes "quake_movement" quakes ~weak:7 ~strong:10)
    && refused (fun () -> work_quakes "quake_movement" quakes ~weak:7 ~strong:7));
  (* the power of a sound: 120 decibels bring a watt onto a square metre, a
     million microwatts *)
  expect "the power that a sound brings"
    (work_sound_power decibels ~silent:0 ~picowatts:1 ~level:120
     = (of_int 1_000_000, whole_slips [ ("twenty_used", Some 1); ("picowatts_kept", Some 1_000_000_000_000) ])
    && work_sound_power decibels ~silent:0 ~picowatts:1 ~level:30 = (fraction 1 1000, [ ("twenty_used", None); ("picowatts_kept", Some (of_int 1000)) ])
    && work_sound_power decibels ~silent:0 ~picowatts:1 ~level:40
       = (fraction 1 100, [ ("twenty_used", Some (fraction 1 10000)); ("picowatts_kept", Some (of_int 10000)) ])
    && work_sound_power decibels ~silent:10 ~picowatts:3 ~level:30 = (fraction 3 10000, [ ("twenty_used", Some (fraction 3 100000)); ("picowatts_kept", Some (of_int 300)) ])
    && refused (fun () -> work_sound_power decibels ~silent:0 ~picowatts:1 ~level:45));
  (* reading *)
  expect "the fields of a sentence" (fields "a [`#`] b [`@`] c [`~`]?" "a [`3`] b [`-12`] c [`0.01`]?" = [ "3"; "-12"; "0.01" ]);
  expect "the numbers of a sentence" (numbers "a [`#`] b [`@`] c [`@`]?" "a [`3`] b [`-12`] c [`7`]?" = [ 3; -12; 7 ]);
  List.iter
    (fun prompt -> expect ("this sentence should be refused: " ^ prompt) (refused (fun () -> numbers "a [`#`] b [`@`] c." prompt)))
    [ "a [`3`] b [`1`] c"; "a [`3`] b [`2`] c.."; "a [`3`] b [`02`] c."; "a [`3`] b [`x`] c."; " a [`3`] b [`2`] c."; "a [`-3`] b [`2`] c."; "a [`3`] b [`-0`] c.";
      "a [`3`] b [`2`] cx"; "a [`3`] b [`\\frac{1}{2}`] c."; "a [`3`] b [`2.5`] c." ];
  expect "a whole number is no number with a point" (refused (fun () -> fields "a [`~`]." "a [`4`]."));
  expect "a sentence is filled and read back"
    (filled "a [`#`] b [`@`] c [`~`]?" [ "3"; "-12"; "0.01" ] = "a [`3`] b [`-12`] c [`0.01`]?"
    && refused (fun () -> filled "a [`#`] b [`@`]." [ "3" ])
    && refused (fun () -> filled "a [`#`] b [`@`]." [ "3"; "4"; "5" ]));
  expect "the numbers that a prompt prints"
    (printed "a [`3`] b [`-12`] c [`0.01`]? [`3`]" = [ of_int 3; of_int (-12); fraction 1 100; of_int 3 ] && printed "nothing" = []);
  expect "where an answer stands"
    (standing ~rule:[ of_int 10 ] "a [`10`] b [`7`]" (of_int 10) = In_the_rule
    && standing ~rule:[ of_int 10 ] "a [`10`] b [`7`]" (of_int 7) = Elsewhere
    && standing ~rule:[ of_int 10 ] "a [`10`] b [`7`]" (of_int 70) = Not_printed
    && standing ~rule:[] "a [`10`] b [`7`]" (fraction 1 10) = Not_printed);
  expect "a plural after the number 1"
    (plural_after_one "It holds [`1`] moles."
    && plural_after_one "[`21`] hertz, [`-1`] decibels."
    && (not (plural_after_one "[`1`] mole per litre and [`1`] picowatt of [`11`] decibels."))
    && (not (plural_after_one "a pH of [`1`] is diluted, the marks [`1`] and [`10`]"))
    && not (plural_after_one "nothing"));
  expect "the whole numbers between two" (ints 3 6 = [ 3; 4; 5; 6 ] && ints 4 4 = [ 4 ] && by 5 6 8 = [ 30; 35; 40 ]);
  expect "every kind has its sentence, and no other has one"
    (List.length sentences = List.length kinds && List.for_all (fun (k, _, _) -> List.mem_assoc k sentences) kinds && refused (fun () -> sentence_of "other"));
  expect "a question is worked through from its prompt"
    (worked "level_further" (filled distance_sentence [ "10"; "10"; "7"; "85"; "70" ])
     = ( [ of_int 10; of_int 10 ],
         (of_int 65, [ ("inverse_linear", Some (of_int 75)); ("direction_reversed", Some (of_int 105)); ("level_divided", Some (fraction 17 2)) ]) )
    && refused (fun () -> worked "level_nearer" (filled distance_sentence [ "10"; "10"; "7"; "85"; "70" ]))
    && refused (fun () -> worked "level_further" (filled distance_sentence [ "10"; "10"; "70"; "85"; "7" ]))
    && refused (fun () -> worked "ph_diluted" (filled distance_sentence [ "10"; "10"; "7"; "85"; "70" ]))
    && refused (fun () -> worked "other" "anything"));
  (* another rule gives another answer: the numbers of the rule are used as
     they are printed *)
  expect "the rule that is printed is the rule that is used"
    (snd (worked "level_difference" (filled (sentence_of "level_difference") [ "64"; "2"; "3" ]))
     = (of_int 18, whole_slips [ ("ten_forgotten", Some 6); ("twenty_used", Some 120) ])
    && fst (snd (worked "star_brightness" (filled (sentence_of "star_brightness") [ "2"; "8"; "3"; "10" ]))) = of_int 100
    && fst (snd (worked "quake_energy" (filled (sentence_of "quake_energy") [ "10"; "3"; "500"; "1"; "7" ]))) = of_int 250000
    && fst (snd (worked "ph_ratio" (filled (sentence_of "ph_ratio") [ "3"; "5"; "1"; "2" ]))) = of_int 4
    && fst (snd (worked "axis_distance" (filled (sentence_of "axis_distance") [ "1"; "2"; "3"; "4"; "32" ]))) = of_int 9);
  expect "mistakes that share a value"
    (sharing one [ ("a", Some (of_int 2)); ("b", None); ("c", Some (of_int 2)) ] = Some ("a", "c", of_int 2)
    && sharing one [ ("a", Some one); ("b", Some one); ("c", Some (of_int 2)) ] = None
    && sharing one [ ("a", None); ("b", None) ] = None);
  expect "the numbers that a mistake may give"
    (sound_slip "zeros_counted" nothing && sound_slip "ph_divided" (fraction 1 100)
    && (not (sound_slip "ten_forgotten" nothing))
    && not (sound_slip "zeros_counted" (of_int (-1))));
  (* what WeBWorK tells apart *)
  expect "1% away is not enough" (not (told_apart ~whole:false 100.0 101.0));
  expect "more than 1% away is" (told_apart ~whole:false 100.0 101.1 && told_apart ~whole:false 0.01 100.0);
  expect "a whole answer and another number" (told_apart ~whole:true 100.0 100.5 && told_apart ~whole:true 1.0 0.0 && told_apart ~whole:true 5.0 0.03);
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

(* How many questions are generated at each budget: enough for every
   question that is offered to come up. *)
let questions_at = function 1 -> 12000 | 2 -> 30000 | _ -> 8000
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ("ten_forgotten", "gives the number of factors of 10, where each of them is 10 decibels");
    ("twenty_used", "counts 20 decibels for every factor of 10 in the power");
    ("exponent_given", "gives the number of factors of 10, not the number that they make");
    ("factors_added", "adds the factor once for every step of the scale, where the factors are to be multiplied");
    ("zeros_counted", "counts the zeros after the decimal point"); ("ratio_given", "gives the ratio of the two frequencies");
    ("ratio_halved", "halves the ratio of the two frequencies"); ("octaves_doubled", "multiplies the frequency by twice the number of octaves");
    ("levels_added", "adds the levels of the machines"); ("inverse_linear", "lets the power fall with the distance, not with its square");
    ("direction_reversed", "takes the sound to be louder further away");
    ("level_divided", "divides the level by the number of times the distance has grown"); ("scale_reversed", "reads the scale the wrong way round");
    ("ph_divided", "divides the pH by the number of times the volume has grown"); ("linear_axis", "reads the axis as one with even steps");
    ("volume_forgotten", "leaves the volume out"); ("moles_given", "gives the amount in moles");
    ("rules_exchanged", "uses the rule for the movement of the ground where the energy is asked, or the other way round");
    ("picowatts_kept", "leaves the power in picowatts") ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* The members of a list that are in another, in the order of the first. *)
let those_of all some = List.filter (fun name -> List.mem name some) all

(* The mistakes that some question of a kind has listed. *)
let listed : (string * string, unit) Hashtbl.t = Hashtbl.create 64

let examine k p (q : Rhema_engine.question) =
  let bearing = match lookup k with Some (_, _, bearing) -> bearing | None -> [] in
  if plural_after_one p then fail (Printf.sprintf "%s: a unit is in the plural after the number 1, in %S" k p);
  (match Hashtbl.find_opt offered p with
   | Some asked when asked = k -> Hashtbl.replace met p ()
   | Some asked -> fail (Printf.sprintf "%s: the question is one of the kind %s: %S" k asked p)
   | None -> fail (Printf.sprintf "%s: a question that is not offered: %S" k p));
  match q.Rhema_engine.answers with
  | [] | _ :: _ :: _ -> fail (Printf.sprintf "%s: one answer was expected for %S" k p)
  | [ answer ] -> (
      match reading answer with
      | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
      | got -> (
          if q.Rhema_engine.answer <> answer then fail (Printf.sprintf "%s: the first answer is not the answer, for %S" k p);
          if not (positive got) then fail (Printf.sprintf "%s: the answer %s is not a positive number, for %S" k (show got) p);
          match worked k p with
          | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
          | exception Turned_away reason -> fail (Printf.sprintf "%s: this is asked although %s: %S" k reason p)
          | _, (want, slips) ->
              if got <> want then fail (Printf.sprintf "%s: answer %s, worked out %s, for %S" k (show got) (show want) p);
              if List.map fst slips <> bearing then fail (Printf.sprintf "%s: the mistakes worked out are not those that bear on it" k);
              (* a mistake that is not one for these numbers, or that comes to
                 the right answer, is not one here *)
              let slips = List.filter_map (fun (name, slip) -> match slip with Some slip when slip <> want -> Some (name, slip) | _ -> None) slips in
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
                          if not (sound_slip m.mistake given) then fail (Printf.sprintf "%s: %s gives %s, which is not a sound number, for %S" k m.mistake (show given) p);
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
  List.iter (fun (k, _, bearing) -> if those_of declared_order bearing <> bearing then fail (k ^ ": its mistakes are not in the order of the header")) kinds;
  if List.length said <> 19 then fail "the header speaks of nineteen mistakes";
  if List.length kinds <> 18 then fail "eighteen kinds are expected";
  List.iter (fun (k, _, _) -> if not (List.mem_assoc k combinations_counted) then fail (k ^ ": nothing is fixed of its combinations")) kinds;
  let base = load_file "logarithmic_scales.rhm" in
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
          | Some (_, price, _) -> if price <> cost then fail (Printf.sprintf "%s at cost %d" k cost) else examine k p q)
    done
  done;
  for cost = 1 to 3 do
    let count = Option.value ~default:0 (Hashtbl.find_opt generated cost) in
    if count < questions_at cost / 2 then fail (Printf.sprintf "only %d questions at cost %d" count cost)
  done;
  List.iter (fun (k, _, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) kinds;
  (* each mistake is listed on some question of each kind it bears on *)
  List.iter
    (fun (k, _, bearing) ->
      List.iter (fun name -> if not (Hashtbl.mem listed (k, name)) then fail (Printf.sprintf "%s: no question lists the mistake %s" k name)) bearing)
    kinds;
  List.iter
    (fun name -> if not (List.exists (fun (_, _, bearing) -> List.mem name bearing) kinds) then fail ("a mistake that bears on no kind: " ^ name))
    declared_order;
  (* Every question that the grammar offers is generated, and no other. *)
  Hashtbl.iter (fun prompt k -> if not (Hashtbl.mem met prompt) then fail (Printf.sprintf "never generated: %s with %S" k prompt)) offered;
  (* The grammar as it is written sets itself the budget 2 and gives a
     question of that price. *)
  for seed = 0 to 19 do
    Random.init seed;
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
      for seed = 0 to 19 do
        Random.init seed;
        match Rhema_engine.generate (with_initial base "cost" cost) with
        | exception Rhema_engine.Generation_error _ -> ()
        | q -> fail (Printf.sprintf "budget %d gave a question: %s" cost q.Rhema_engine.prompt)
      done)
    [ 0; 4; 5; 6 ];
  if !failures = 0 then print_endline "Rhema logarithmic scales tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d logarithmic scales test(s) failed." !failures);
    exit 1
  end
