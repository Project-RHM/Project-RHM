(* Independent checks for radioactivity.rhm. Nothing here uses the grammar's
   formulas: no power of 2 is taken anywhere, neither 1 / 2^n for what is
   left nor 2^n for what there was, and the particles of a chain are not
   found from 4 a and 2 a - b. Every question is matched against the whole
   sentence of its form, each number in the sentence is read from its place
   (the constants too: the 2 protons and 2 neutrons of an alpha particle,
   its 4 nucleons, the 1 by which a beta particle makes the proton number
   larger), and the answer is found again from what radioactive decay is,
   in exact fractions:

   - a clock is moved on one half-life at a time, and at each step the
     amount is halved, until the clock shows the time of the question; a
     time that the clock does not come to is no whole number of half-lives
     and is refused. Going back in time the amount is doubled at each step,
     and stepping forward again must give the amount back;
   - a half-life is found by trying every whole one in turn: that with
     which the first count rate, stepped through the time, becomes the
     second. There must be just one;
   - a nucleus is its protons and its neutrons. An alpha particle takes
     away the protons and the neutrons that it is made of; with a beta
     particle a neutron becomes a proton;
   - the particles of a chain are searched for: alpha particles are given
     off one after another, and after each number of them beta particles,
     one after another, and every pair of numbers that leaves the second
     nucleus of the question is kept. There must be just one.

   What a question does not state (how many nuclei a sample holds) is given
   two different values, and both must lead to the same answer. The
   engine's answer must be the very fraction found. Form by form:

   - fraction_left, mass_left: a whole sample, or the milligrams, stepped
     to the time. The mistake halvings_added counts the half-lives on the
     clock and divides by twice their number; after 2 half-lives that is
     the right answer, and nowhere else. decayed_given takes what is left
     away from what there was.
   - half_life_found: the half-life by trying, as above. The mistake
     factor_as_count takes the number by which the count rate has fallen
     for the number of half-lives in the time.
   - alpha_decay, beta_decay: the particle is given off by the nucleus and
     what is asked is counted: the protons, the neutrons, or the two
     together. The mistake alpha_miscounted gives off a wrong particle: one
     of 4 protons where the protons are asked, of 4 neutrons where the
     neutrons are, and half the particle (its protons alone, or its
     neutrons alone, which is one number) where the two together are.
     beta_reversed turns a proton into a neutron; the two together are then
     as many as they should be, and there it is not listed. nucleon_lost
     takes one away from the two together, and bears on no other count.
   - time_until_decayed: the clock is moved on until the part of a whole
     sample that is gone is the part printed. The mistake factor_as_count
     takes the number by which the sample has fallen for the number of
     half-lives.
   - activity_before: the clock is moved back and the activity doubled.
     The mistake halvings_added multiplies by twice the number of
     half-lives (right after 2 half-lives, and nowhere else), and
     time_run_forward steps the activity forward.
   - counter_reading: the background is taken off the reading, what is
     left is stepped, and the background is put back. The mistake
     background_halved steps the whole reading, and background_left_out
     does not put the background back.
   - alpha_particles, beta_particles: the one pair of numbers that the
     search finds. The mistake nucleons_halved makes the same search with
     an alpha particle of 2 nucleons (of 2 protons, or of a proton and a
     neutron: both must give one number). protons_alone gives off alpha
     particles alone until the proton number is that of the second
     nucleus, and is listed where that can be done and nowhere else: with
     2 or 4 beta particles. proton_change_given gives the fall of the
     proton number and alphas_given the alpha particles of the search;
     where there are as many beta as alpha particles both are the right
     answer, and nowhere else. The promises: the first nucleus has a
     nucleon number of 220 to 238 and a proton number of 86 to 92; 2 to 7
     alpha particles and 1 to 4 beta particles are given off, never more
     beta than alpha particles.
   - nuclei_ratio: the same number of nuclei of each substance, whatever
     it is, stepped to the time with its own half-life; the second over
     the first. The mistake half_lives_ratio gives the second half-life
     over the first, which is the right answer where the second half-life
     is twice the first and the time is one of it, and nowhere else;
     ratio_inverted gives the first over the second.
   - decayed_between: the sample stepped to the start of the interval and
     to its end; the difference. The mistake left_given gives what is left
     at the end, which is the right answer where the interval is one
     half-life and nowhere else; interval_from_start steps the whole
     sample through the length of the interval and gives what is gone.
     The promise: the sample is a multiple of 64 milligrams, and the
     answer is whole.
   - later_count_rate: the half-life by trying, from the first fall; the
     second count rate is then stepped through the further time. The
     mistake proportional_time takes the number by which the rate falls to
     be as many times larger as the time is longer, which is the right
     answer where the first fall takes 2 half-lives and the further time
     is 1, and nowhere else; first_factor_again divides by the number of
     the first fall once more. The promise: the further time is not the
     time of the first fall.

   Where the same sort of quantity stands in the question (a mass, a count
   rate, an activity, a time), the answer is not that number. No prompt has
   a unit in the plural after the number 1.

   Besides the answers: the mistakes that bear on a question are listed, in
   the order of their declarations, each with the value found here,
   described in the words of the header's list, and far enough from the
   right answer for WeBWorK's grading (one part in a thousand) not to take
   it for right: more than 1% away, or, where the right answer is a whole
   number, which the engine has graded more tightly, a different number
   more than 0.2% away below 1000; a mistake that comes to the right answer
   or that is not listed for the question's numbers is left out, and no
   other; no two mistakes that are listed on a question give one number;
   each of the nineteen mistakes is listed on some question of each kind it
   bears on. That distance is not left to the questions that happen to be
   drawn: every combination of numbers of every form is worked through, the
   number of combinations that are asked and that are turned away is fixed
   for each kind, with the number on which each mistake is listed, and each
   mistake of each is looked at. Each kind appears at its price alone and
   spends its budget; a budget outside 1..3 gives no question; the budget
   the grammar sets itself is the middle price; and the numbers each form is
   asked with are exactly those the grammar offers, none missing and none
   more: each number by itself, and two or three of them together where a
   form has few enough combinations for all of them to come up (a half-life
   with its number of half-lives, a background with what the source adds,
   the particles of a chain, the half-lives before an interval and in it,
   all the numbers of the two substances). The ranges and the descriptions
   are the only things taken from the grammar. The weights are not looked
   at.

   The working of this file is itself tried first: the fractions, the
   reading of a sentence, and the decay against textbook cases whose answers
   are known (iodine-131, carbon-14, radium-226, the chains from uranium-238
   and thorium-232 to lead). *)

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

(* The one thing that a search finds. *)
let the_one what = function
  | [ found ] -> found
  | [] -> failwith ("nothing is found for " ^ what)
  | _ -> failwith ("more than one thing is found for " ^ what)

(* ---- A question that is not to be asked ---------------------------------------- *)

(* Numbers that a form promises not to be asked with. *)
exception Turned_away of string

let turn_away reason = raise (Turned_away reason)

(* ---- Decay ------------------------------------------------------------------------ *)

(* The most half-lives that are stepped through. *)
let most_steps = 40

let halve amount = over amount (of_int 2)
let double amount = plus amount amount

(* The clock is moved on one half-life at a time until it shows a time, and
   something is done at each step; what has become of a thing then. A time
   that the clock does not come to is no whole number of half-lives. *)
let stepped at_each_step ~half_life ~time thing =
  if half_life <= 0 then failwith "a half-life that is not above nothing";
  if time < 0 then failwith "a time below nothing";
  let rec go clock steps thing =
    if clock = time then thing
    else if clock > time then failwith "the time is not a whole number of half-lives"
    else if steps >= most_steps then failwith "more half-lives than are stepped through here"
    else go (clock + half_life) (steps + 1) (at_each_step thing)
  in
  go 0 0 thing

(* How many half-lives a time is: the steps of the clock are counted. *)
let half_lives ~half_life ~time = stepped (fun count -> count + 1) ~half_life ~time 0

(* The time that so many half-lives are. *)
let time_of ~half_life count = List.fold_left (fun clock _ -> clock + half_life) 0 (ints 1 count)

(* What is left of an amount after a time: it is halved at each step. *)
let later ~half_life ~time amount = stepped halve ~half_life ~time amount

(* What there was a time ago, where an amount is left now: it is doubled at
   each step back, and stepped forward again it must be what is left now. *)
let earlier ~half_life ~time amount =
  let before = stepped double ~half_life ~time amount in
  if later ~half_life ~time before <> amount then failwith "what there was before does not decay to what there is now";
  before

(* Whether an amount becomes another in a time, with some half-life. The
   steps are given up as soon as too little is left. *)
let falls_to ~half_life ~time ~from ~towards =
  let rec go clock amount =
    if less amount towards || clock > time then false else if clock = time then amount = towards else go (clock + half_life) (halve amount)
  in
  half_life > 0 && go 0 from

(* The half-life with which an amount becomes another in a time: every whole
   half-life is tried. Decay with a longer half-life leaves more, so no
   other half-life, whole or not, does the same. *)
let half_life_between ~first ~second ~time =
  if not (positive second && less second first) then failwith "the amount does not fall";
  the_one "the half-life" (List.filter (fun half_life -> falls_to ~half_life ~time ~from:first ~towards:second) (ints 1 time))

(* The time after which a part of a sample has decayed: the clock is moved
   on, and a whole sample halved, until what is gone is that part. *)
let time_until ~half_life decayed =
  if half_life <= 0 then failwith "a half-life that is not above nothing";
  if not (positive decayed && less decayed one) then failwith "the part that has decayed is not a part of the sample";
  let rec go clock steps left =
    let gone = minus one left in
    if gone = decayed then clock
    else if less decayed gone || steps >= most_steps then failwith "no whole number of half-lives leaves that part"
    else go (clock + half_life) (steps + 1) (halve left)
  in
  go 0 0 one

(* ---- Nuclei ------------------------------------------------------------------------ *)

(* A nucleus, or a particle that leaves one: its protons and its neutrons. *)
type nucleus = { protons : int; neutrons : int }

let nucleons nucleus = nucleus.protons + nucleus.neutrons

(* The nucleus that has a nucleon number and a proton number. *)
let nucleus_of ~nucleon_number ~proton_number =
  if proton_number < 0 || nucleon_number < proton_number then failwith "a nucleus with fewer nucleons than protons";
  { protons = proton_number; neutrons = nucleon_number - proton_number }

(* A nucleus that has given off a particle made of protons and neutrons. *)
let gives_off particle nucleus =
  if particle.protons < 0 || particle.neutrons < 0 then failwith "a particle with fewer than no protons or neutrons";
  if particle.protons > nucleus.protons || particle.neutrons > nucleus.neutrons then failwith "the nucleus does not hold the particle";
  { protons = nucleus.protons - particle.protons; neutrons = nucleus.neutrons - particle.neutrons }

(* A beta particle leaves: a neutron has become a proton. *)
let neutron_to_proton nucleus =
  if nucleus.neutrons < 1 then failwith "the nucleus has no neutron";
  { protons = nucleus.protons + 1; neutrons = nucleus.neutrons - 1 }

(* What a student takes to happen who has it the wrong way round. *)
let proton_to_neutron nucleus =
  if nucleus.protons < 1 then failwith "the nucleus has no proton";
  { protons = nucleus.protons - 1; neutrons = nucleus.neutrons + 1 }

(* Something done so many times. *)
let rec repeated count change thing = if count <= 0 then thing else repeated (count - 1) change (change thing)

(* Every way in which a nucleus becomes another by giving off alpha and beta
   particles: the numbers of the two. Alpha particles are given off one
   after another, as long as the nucleus holds one, and after each number of
   them beta particles, as long as the proton number is not above that of
   the other nucleus. In what order the particles leave makes no difference
   to what is left. *)
let ways ~alpha ~beta_step ~first ~last =
  if beta_step < 1 then failwith "a beta particle that does not make the proton number larger";
  if nucleons alpha < 1 then failwith "an alpha particle of nothing";
  let found = ref [] in
  let rec with_alphas alphas nucleus =
    let rec with_betas betas nucleus =
      if nucleus = last then found := (alphas, betas) :: !found;
      match repeated beta_step neutron_to_proton nucleus with
      | next -> if next.protons <= last.protons then with_betas (betas + 1) next
      | exception Failure _ -> ()
    in
    with_betas 0 nucleus;
    match gives_off alpha nucleus with next -> with_alphas (alphas + 1) next | exception Failure _ -> ()
  in
  with_alphas 0 first;
  List.rev !found

(* How many alpha particles alone bring the proton number of a nucleus to
   that of another, if any number does. *)
let alphas_for_protons ~alpha ~first ~last =
  if alpha.protons < 1 then failwith "an alpha particle without protons";
  let rec go alphas protons = if protons = last.protons then Some alphas else if protons < last.protons then None else go (alphas + 1) (protons - alpha.protons) in
  go 0 first.protons

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

(* A fraction that is not whole, written as 3/4 is, in lowest terms. *)
let a_fraction text =
  match String.split_on_char '/' text with
  | [ top; bottom ] ->
      let top = integer top and bottom = integer bottom in
      let value = fraction top bottom in
      if value.top <> top || value.bottom <> bottom || bottom = 1 then failwith ("not a fraction in lowest terms: " ^ text);
      value
  | _ -> failwith ("not a fraction: " ^ text)

(* A sentence is written here with # where a whole number stands that is not
   below zero, and with ~ where a fraction stands. What stands in those
   places of a prompt that is the sentence from end to end. *)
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
  String.iter (fun c -> match c with '#' -> field "\\([0-9]+\\)" | '~' -> field "\\([0-9]+/[0-9]+\\)" | c -> Buffer.add_char literal c) sentence;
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

(* Whether a prompt has a word in the plural after the number 1. *)
let plural_after_one prompt =
  let pattern = Str.regexp "\\[`1`\\] \\([a-z]+\\)" in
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
let triple_name a b c = Printf.sprintf "%d, %d and %d" a b c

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

(* ---- What the forms are asked with ---------------------------------------------- *)

(* The units in which the times of a question are given. *)
let units_offered = [ "minutes"; "hours"; "days"; "years" ]

(* The wordings of a form, one for each unit of time. *)
let in_each_unit sentence = List.map (fun span -> (span, sentence span)) units_offered

let read_off = "the answer is a number of the question"

(* ---- Price 1 ---------------------------------------------------------------- *)

let left_sentences =
  in_each_unit (fun span -> Printf.sprintf "A radioactive substance has a half-life of [`#`] %s. What fraction of a sample of it is left after [`#`] %s?" span span)

let mass_sentences =
  in_each_unit (fun span ->
      Printf.sprintf
        "A sample holds [`#`] milligrams of a radioactive substance whose half-life is [`#`] %s. How many milligrams of the substance are left after [`#`] %s?" span
        span)

(* The right answer and what each mistake makes of it (nothing, where the
   mistake does not bear on the numbers). What is left of an amount: a whole
   sample, or so many milligrams. *)
let work_remaining ~amount ~half_life ~time =
  let amount = of_int amount in
  if not (positive amount) then failwith "there is no sample";
  let right = later ~half_life ~time amount in
  if right = amount then failwith read_off;
  (* the half-lives are counted, and the amount is divided by twice as many *)
  let count = half_lives ~half_life ~time in
  if count < 1 then failwith "no time passes";
  (right, [ ("halvings_added", Some (over amount (of_int (count + count)))); ("decayed_given", Some (minus amount right)) ])

(* The unit, the half-life and the number of half-lives of a question are
   noted, and the last two together. *)
let note_times k span ~half_life ~time =
  note (k ^ ": unit") span;
  note_number (k ^ ": half-life") half_life;
  let count = half_lives ~half_life ~time in
  note_number (k ^ ": half-lives") count;
  note (k ^ ": half-life and half-lives") (pair_name half_life count);
  count

let twice_is_right k = k ^ ": halvings_added comes to the right answer after so many half-lives"

let examine_left prompt =
  match one_wording left_sentences prompt with
  | span, [ half_life; time ] ->
      let half_life = integer half_life and time = integer time in
      let count = note_times "fraction_left" span ~half_life ~time in
      let found = work_remaining ~amount:1 ~half_life ~time in
      if comes_right found "halvings_added" then note_number (twice_is_right "fraction_left") count;
      found
  | _ -> failwith "two fields were expected"

let examine_mass prompt =
  match one_wording mass_sentences prompt with
  | span, [ sample; half_life; time ] ->
      let sample = integer sample and half_life = integer half_life and time = integer time in
      let count = note_times "mass_left" span ~half_life ~time in
      note_number "mass_left: sample" sample;
      note "mass_left: half-lives and sample" (pair_name count sample);
      let found = work_remaining ~amount:sample ~half_life ~time in
      if comes_right found "halvings_added" then note_number (twice_is_right "mass_left") count;
      found
  | _ -> failwith "three fields were expected"

let half_life_sentences =
  in_each_unit (fun span ->
      Printf.sprintf "The count rate of a radioactive source falls from [`#`] to [`#`] counts a second in [`#`] %s. Find the half-life of the source, in %s." span span)

let work_half_life ~first ~second ~time =
  if first < 1 || second < 1 then failwith "a count rate that is not above nothing";
  let found = half_life_between ~first:(of_int first) ~second:(of_int second) ~time in
  if found = time then failwith read_off;
  (* the number by which the count rate has fallen is taken for the number
     of half-lives that the time is *)
  let factor = over (of_int first) (of_int second) in
  (of_int found, [ ("factor_as_count", Some (over (of_int time) factor)) ])

let examine_half_life prompt =
  match one_wording half_life_sentences prompt with
  | span, [ first; second; time ] ->
      let first = integer first and second = integer second and time = integer time in
      let ((right, _) as found) = work_half_life ~first ~second ~time in
      ignore (note_times "half_life_found" span ~half_life:(whole "the half-life" right) ~time);
      note_number "half_life_found: count rate at the end" second;
      found
  | _ -> failwith "three fields were expected"

(* What is asked of a nucleus, in the words of the question. *)
type asked = Protons | Neutrons | Together

let asked_offered = [ (Protons, "protons does"); (Neutrons, "neutrons does"); (Together, "protons and neutrons together does") ]
let counted asked nucleus = match asked with Protons -> nucleus.protons | Neutrons -> nucleus.neutrons | Together -> nucleons nucleus

(* The six wordings of the nucleus, by its kind and what is asked. *)
let nucleus_sentences =
  List.concat_map
    (fun (asked, words) ->
      [ ( ("alpha_decay", asked),
          Printf.sprintf
            "A nucleus has [`#`] protons and [`#`] neutrons. It gives off an alpha particle, which is made of [`#`] protons and [`#`] neutrons. How many %s the nucleus have then?"
            words );
        ( ("beta_decay", asked),
          Printf.sprintf
            "A nucleus has [`#`] protons and [`#`] neutrons. It gives off a beta particle: one of its neutrons turns into a proton and an electron, and the electron leaves. How many %s the nucleus have then?"
            words ) ])
    asked_offered

let work_alpha ~nucleus ~alpha ~asked =
  let right = counted asked (gives_off alpha nucleus) in
  if right = counted asked nucleus then failwith read_off;
  (* a wrong particle is given off: all its nucleons are protons, or all are
     neutrons, or half of it is forgotten *)
  let all = nucleons alpha in
  let miscounted =
    match asked with
    | Protons -> counted Protons (gives_off { protons = all; neutrons = 0 } nucleus)
    | Neutrons -> counted Neutrons (gives_off { protons = 0; neutrons = all } nucleus)
    | Together ->
        agreed "half an alpha particle"
          [ counted Together (gives_off { protons = alpha.protons; neutrons = 0 } nucleus); counted Together (gives_off { protons = 0; neutrons = alpha.neutrons } nucleus) ]
  in
  (of_int right, [ ("alpha_miscounted", Some (of_int miscounted)) ])

let work_beta ~nucleus ~asked =
  let after = neutron_to_proton nucleus in
  if nucleons after <> nucleons nucleus then failwith "a beta particle changes the number of nucleons";
  let right = counted asked after in
  (* the electron that leaves is taken for a nucleon: that bears on the
     count of the two together alone *)
  let lost = match asked with Together -> Some (of_int (counted Together after - 1)) | Protons | Neutrons -> None in
  (of_int right, [ ("beta_reversed", Some (of_int (counted asked (proton_to_neutron nucleus)))); ("nucleon_lost", lost) ])

let asked_name = function Protons -> "the protons" | Neutrons -> "the neutrons" | Together -> "the two together"

let examine_nucleus k prompt =
  let (wording, asked), numbers = one_wording nucleus_sentences prompt in
  if wording <> k then failwith "the wording is that of the other kind";
  let numbers = List.map integer numbers in
  let noted_nucleus protons neutrons =
    note_number (k ^ ": protons") protons;
    note_number (k ^ ": neutrons") neutrons;
    note (k ^ ": what is asked") (asked_name asked);
    { protons; neutrons }
  in
  match (k, numbers) with
  | "alpha_decay", [ protons; neutrons; alpha_protons; alpha_neutrons ] ->
      note "alpha_decay: the protons and the neutrons of an alpha particle" (pair_name alpha_protons alpha_neutrons);
      work_alpha ~nucleus:(noted_nucleus protons neutrons) ~alpha:{ protons = alpha_protons; neutrons = alpha_neutrons } ~asked
  | "beta_decay", [ protons; neutrons ] ->
      let found = work_beta ~nucleus:(noted_nucleus protons neutrons) ~asked in
      if comes_right found "beta_reversed" then note "beta_decay: beta_reversed comes to the right answer for" (asked_name asked);
      found
  | _ -> failwith "two or four fields were expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

let until_sentences =
  in_each_unit (fun span ->
      Printf.sprintf "A radioactive substance has a half-life of [`#`] %s. After how many %s has [`~`] of a sample of it decayed?" span span)

let work_until ~half_life ~decayed =
  let right = time_until ~half_life decayed in
  if right = half_life then failwith read_off;
  (* the number by which the sample has fallen is taken for the number of
     half-lives *)
  let factor = over one (later ~half_life ~time:right one) in
  (of_int right, [ ("factor_as_count", Some (times (of_int half_life) factor)) ])

let examine_until prompt =
  match one_wording until_sentences prompt with
  | span, [ half_life; decayed ] ->
      let half_life = integer half_life in
      note "time_until_decayed: unit" span;
      note_number "time_until_decayed: half-life" half_life;
      note "time_until_decayed: part that has decayed" decayed;
      note "time_until_decayed: half-life and part that has decayed" (Printf.sprintf "%d and %s" half_life decayed);
      work_until ~half_life ~decayed:(a_fraction decayed)
  | _ -> failwith "two fields were expected"

let before_sentences =
  in_each_unit (fun span ->
      Printf.sprintf
        "A radioactive source has a half-life of [`#`] %s, and its activity is now [`#`] becquerels. What was its activity [`#`] %s ago, in becquerels?" span span)

let work_before ~half_life ~present ~time =
  let now = of_int present in
  if not (positive now) then failwith "there is no activity";
  let right = earlier ~half_life ~time now in
  if right = now then failwith read_off;
  let count = half_lives ~half_life ~time in
  (right, [ ("halvings_added", Some (times now (of_int (count + count)))); ("time_run_forward", Some (later ~half_life ~time now)) ])

let examine_before prompt =
  match one_wording before_sentences prompt with
  | span, [ half_life; present; time ] ->
      let half_life = integer half_life and present = integer present and time = integer time in
      let count = note_times "activity_before" span ~half_life ~time in
      note_number "activity_before: activity now" present;
      let found = work_before ~half_life ~present ~time in
      if comes_right found "halvings_added" then note_number (twice_is_right "activity_before") count;
      found
  | _ -> failwith "three fields were expected"

let counter_sentences =
  in_each_unit (fun span ->
      Printf.sprintf
        "With no source near it a counter reads [`#`] counts a minute. Near a radioactive source with a half-life of [`#`] %s it reads [`#`] counts a minute. What will it read [`#`] %s later, with the source in the same place, in counts a minute?"
        span span)

let work_counter ~background ~half_life ~reading ~time =
  if background < 1 then failwith "there is no background";
  if reading <= background then failwith "the source adds nothing to the reading";
  let behind = of_int background in
  (* what the source adds is what decays *)
  let from_source = later ~half_life ~time (of_int (reading - background)) in
  let right = plus behind from_source in
  if right = of_int reading then failwith read_off;
  (right, [ ("background_halved", Some (later ~half_life ~time (of_int reading))); ("background_left_out", Some from_source) ])

let examine_counter prompt =
  match one_wording counter_sentences prompt with
  | span, [ background; half_life; reading; time ] ->
      let background = integer background and half_life = integer half_life and reading = integer reading and time = integer time in
      ignore (note_times "counter_reading" span ~half_life ~time);
      note_number "counter_reading: background" background;
      let ((right, _) as found) = work_counter ~background ~half_life ~reading ~time in
      let from_source = whole "the reading" right - background in
      note_number "counter_reading: counts from the source at the end" from_source;
      note "counter_reading: background and counts from the source at the end" (pair_name background from_source);
      found
  | _ -> failwith "four fields were expected"

(* The two wordings of the chain, by the particle that is asked for. *)
let chain_sentences =
  List.map
    (fun (k, particle) ->
      ( k,
        Printf.sprintf
          "A nucleus with a nucleon number of [`#`] and a proton number of [`#`] turns, by giving off alpha and beta particles, into a nucleus with a nucleon number of [`#`] and a proton number of [`#`]. An alpha particle carries [`#`] nucleons, [`#`] of them protons; a beta particle leaves the nucleon number as it is and makes the proton number [`#`] larger. How many %s particles are given off?"
          particle ))
    [ ("alpha_particles", "alpha"); ("beta_particles", "beta") ]

let more_betas = "more beta particles than alpha particles are given off"

(* The alpha and the beta particles of a chain, by the search. *)
let chain ~alpha ~beta_step ~first ~last =
  let alphas, betas = the_one "the particles of the chain" (ways ~alpha ~beta_step ~first ~last) in
  if alphas < 1 || betas < 1 then failwith "a chain without alpha particles or without beta particles";
  if betas > alphas then turn_away more_betas;
  (alphas, betas)

let work_alphas ~alpha ~beta_step ~first ~last =
  let alphas, _ = chain ~alpha ~beta_step ~first ~last in
  (* the same search with an alpha particle of 2 nucleons, whatever they are *)
  let halved =
    agreed "the alpha particles of 2 nucleons"
      (List.map (fun alpha -> fst (the_one "the particles of the chain" (ways ~alpha ~beta_step ~first ~last))) [ { protons = 2; neutrons = 0 }; { protons = 1; neutrons = 1 } ])
  in
  (* alpha particles alone, until the proton number is right *)
  let alone = alphas_for_protons ~alpha ~first ~last in
  if alone = Some alphas then failwith "the proton numbers alone give the alpha particles of a chain that has beta particles";
  (of_int alphas, [ ("nucleons_halved", Some (of_int halved)); ("protons_alone", Option.map of_int alone) ])

let work_betas ~alpha ~beta_step ~first ~last =
  let alphas, betas = chain ~alpha ~beta_step ~first ~last in
  let fall = first.protons - last.protons in
  if fall < 1 then failwith "the proton number does not fall";
  (of_int betas, [ ("proton_change_given", Some (of_int fall)); ("alphas_given", Some (of_int alphas)) ])

let examine_chain k prompt =
  match one_wording chain_sentences prompt with
  | wording, numbers -> (
      if wording <> k then failwith "the wording is that of the other kind";
      match List.map integer numbers with
      | [ nucleon_number; proton_number; nucleons_left; protons_left; carried; carried_protons; beta_step ] ->
          note_number (k ^ ": nucleon number") nucleon_number;
          note_number (k ^ ": proton number") proton_number;
          note (k ^ ": the nucleons of an alpha particle and its protons") (pair_name carried carried_protons);
          note_number (k ^ ": a beta particle makes the proton number larger by") beta_step;
          let alpha = nucleus_of ~nucleon_number:carried ~proton_number:carried_protons in
          let first = nucleus_of ~nucleon_number ~proton_number and last = nucleus_of ~nucleon_number:nucleons_left ~proton_number:protons_left in
          let alphas, betas = chain ~alpha ~beta_step ~first ~last in
          note (k ^ ": alpha and beta particles") (pair_name alphas betas);
          if k = "alpha_particles" then begin
            let ((_, slips) as found) = work_alphas ~alpha ~beta_step ~first ~last in
            if List.assoc_opt "protons_alone" slips <> Some None then note_number "alpha_particles: protons_alone is listed with so many beta particles" betas;
            found
          end
          else begin
            let found = work_betas ~alpha ~beta_step ~first ~last in
            if comes_right found "proton_change_given" <> comes_right found "alphas_given" then
              failwith "one of the two mistakes comes to the right answer without the other";
            if comes_right found "alphas_given" then note "beta_particles: the two mistakes come to the right answer with" (pair_name alphas betas);
            found
          end
      | _ -> failwith "seven fields were expected")

(* ---- Price 3 ---------------------------------------------------------------- *)

let ratio_sentences =
  in_each_unit (fun span ->
      Printf.sprintf
        "A sample holds as many nuclei of one radioactive substance, whose half-life is [`#`] %s, as of another, whose half-life is [`#`] %s. After [`#`] %s, how many times as many nuclei of the second substance as of the first are left?"
        span span span)

(* What a question does not state, in two ways: the nuclei of each substance
   that a sample holds at the start. *)
let some_numbers_of_nuclei = [ of_int 4096; of_int 1_000_000 ]

let work_ratio ~first_life ~second_life ~time =
  if second_life <= first_life then failwith "the second substance does not have the longer half-life";
  let over_each what ratio =
    agreed what (List.map (fun nuclei -> ratio ~first:(later ~half_life:first_life ~time nuclei) ~second:(later ~half_life:second_life ~time nuclei)) some_numbers_of_nuclei)
  in
  let right = over_each "the ratio of the nuclei" (fun ~first ~second -> over second first) in
  ( right,
    [ ("half_lives_ratio", Some (over (of_int second_life) (of_int first_life)));
      ("ratio_inverted", Some (over_each "the ratio turned over" (fun ~first ~second -> over first second))) ] )

let examine_ratio prompt =
  match one_wording ratio_sentences prompt with
  | span, [ first_life; second_life; time ] ->
      let first_life = integer first_life and second_life = integer second_life and time = integer time in
      note "nuclei_ratio: unit" span;
      (* the second half-life is so many times the first, and the time so many
         times the second *)
      let numbers = triple_name first_life (half_lives ~half_life:first_life ~time:second_life) (half_lives ~half_life:second_life ~time) in
      note "nuclei_ratio: half-life, times as long for the second, half-lives of the second" numbers;
      let found = work_ratio ~first_life ~second_life ~time in
      if comes_right found "half_lives_ratio" then note "nuclei_ratio: half_lives_ratio comes to the right answer with" numbers;
      found
  | _ -> failwith "three fields were expected"

let between_sentences =
  in_each_unit (fun span ->
      Printf.sprintf
        "A sample holds [`#`] milligrams of a radioactive substance whose half-life is [`#`] %s. How many milligrams of the substance decay between [`#`] %s and [`#`] %s after the start?"
        span span span)

let work_between ~sample ~half_life ~early ~late =
  if early < 1 || late <= early then failwith "the interval does not start after the start, or does not end after it starts";
  let whole_sample = of_int sample in
  if not (positive whole_sample) then failwith "there is no sample";
  let at_start = later ~half_life ~time:early whole_sample and at_end = later ~half_life ~time:late whole_sample in
  let right = minus at_start at_end in
  if right = whole_sample then failwith read_off;
  (* the whole sample is stepped through the length of the interval *)
  let from_start = minus whole_sample (later ~half_life ~time:(late - early) whole_sample) in
  (right, [ ("left_given", Some at_end); ("interval_from_start", Some from_start) ])

let examine_between prompt =
  match one_wording between_sentences prompt with
  | span, [ sample; half_life; early; late ] ->
      let sample = integer sample and half_life = integer half_life and early = integer early and late = integer late in
      note "decayed_between: unit" span;
      note_number "decayed_between: half-life" half_life;
      note_number "decayed_between: sample" sample;
      note "decayed_between: half-life and sample" (pair_name half_life sample);
      let found = work_between ~sample ~half_life ~early ~late in
      let before = half_lives ~half_life ~time:early and within = half_lives ~half_life ~time:(late - early) in
      note "decayed_between: half-lives before the interval and in it" (pair_name before within);
      if comes_right found "left_given" then note_number "decayed_between: left_given comes to the right answer with so many half-lives in the interval" within;
      found
  | _ -> failwith "four fields were expected"

let later_sentences =
  in_each_unit (fun span ->
      Printf.sprintf
        "The count rate of a radioactive source falls from [`#`] to [`#`] counts a second in [`#`] %s. What will it be after another [`#`] %s, in counts a second?"
        span span)

let same_time_again = "the further time is the time of the first fall"

let work_later ~first ~second ~time ~further =
  if first < 1 || second < 1 || further < 1 then failwith "a count rate or a time that is not above nothing";
  if further = time then turn_away same_time_again;
  let half_life = half_life_between ~first:(of_int first) ~second:(of_int second) ~time in
  let right = later ~half_life ~time:further (of_int second) in
  if right = of_int second then failwith read_off;
  (* the number by which the rate fell in the first time; in the further
     time it is taken to be as many times larger as that time is longer, or
     to be the same again *)
  let factor = over (of_int first) (of_int second) in
  let in_proportion = times factor (over (of_int further) (of_int time)) in
  (right, [ ("proportional_time", Some (over (of_int second) in_proportion)); ("first_factor_again", Some (over (of_int second) factor)) ])

let examine_later prompt =
  match one_wording later_sentences prompt with
  | span, [ first; second; time; further ] ->
      let first = integer first and second = integer second and time = integer time and further = integer further in
      note "later_count_rate: unit" span;
      let ((right, _) as found) = work_later ~first ~second ~time ~further in
      let half_life = half_life_between ~first:(of_int first) ~second:(of_int second) ~time in
      note_number "later_count_rate: half-life" half_life;
      let numbers = pair_name (half_lives ~half_life ~time) (half_lives ~half_life ~time:further) in
      note "later_count_rate: half-lives of the first fall and after it" numbers;
      note_number "later_count_rate: count rate at the end" (whole "the count rate" right);
      if comes_right found "proportional_time" then note "later_count_rate: proportional_time comes to the right answer with" numbers;
      found
  | _ -> failwith "four fields were expected"

(* The right answer of a question and what each mistake that bears on it
   makes of it, found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match
    match kind q with
    | "fraction_left" -> examine_left prompt
    | "mass_left" -> examine_mass prompt
    | "half_life_found" -> examine_half_life prompt
    | ("alpha_decay" | "beta_decay") as k -> examine_nucleus k prompt
    | "time_until_decayed" -> examine_until prompt
    | "activity_before" -> examine_before prompt
    | "counter_reading" -> examine_counter prompt
    | ("alpha_particles" | "beta_particles") as k -> examine_chain k prompt
    | "nuclei_ratio" -> examine_ratio prompt
    | "decayed_between" -> examine_between prompt
    | "later_count_rate" -> examine_later prompt
    | k -> failwith ("unknown kind " ^ k)
  with
  | found -> found
  | exception Turned_away reason -> failwith ("this is asked although " ^ reason)

(* ---- Every combination of numbers ------------------------------------------- *)

(* The particles as the questions print them. *)
let alpha_printed = { protons = 2; neutrons = 2 }
let beta_step_printed = 1

(* Every combination of numbers of each kind, as a working that gives the
   right answer and the mistakes, or turns the combination away. The unit of
   time is no number. *)
let combinations () =
  let each list rest = List.concat_map rest list in
  let whole_rate = whole "a count rate" in
  let chains work =
    each (ints 220 238) (fun nucleon_number ->
        each (ints 86 92) (fun proton_number ->
            each (ints 2 7) (fun alphas ->
                each (ints 1 4) (fun betas ->
                    let first = nucleus_of ~nucleon_number ~proton_number in
                    let last = repeated betas (repeated beta_step_printed neutron_to_proton) (repeated alphas (gives_off alpha_printed) first) in
                    [ (fun () -> work ~alpha:alpha_printed ~beta_step:beta_step_printed ~first ~last) ]))))
  in
  let nuclei work = each (ints 82 92) (fun protons -> each (ints 124 146) (fun neutrons -> each asked_offered (fun (asked, _) -> [ (fun () -> work { protons; neutrons } asked) ]))) in
  [ ( "fraction_left",
      each (ints 2 12) (fun half_life -> each (ints 2 5) (fun count -> [ (fun () -> work_remaining ~amount:1 ~half_life ~time:(time_of ~half_life count)) ])) );
    ( "mass_left",
      each (ints 2 12) (fun half_life ->
          each (ints 2 5) (fun count -> each (by 16 1 10) (fun sample -> [ (fun () -> work_remaining ~amount:sample ~half_life ~time:(time_of ~half_life count)) ]))) );
    ( "half_life_found",
      each (ints 2 12) (fun half_life ->
          each (ints 2 5) (fun count ->
              each (by 5 1 12) (fun second ->
                  let time = time_of ~half_life count in
                  let first = whole_rate (earlier ~half_life ~time (of_int second)) in
                  [ (fun () -> work_half_life ~first ~second ~time) ]))) );
    ("alpha_decay", nuclei (fun nucleus asked -> work_alpha ~nucleus ~alpha:alpha_printed ~asked));
    ("beta_decay", nuclei (fun nucleus asked -> work_beta ~nucleus ~asked));
    ( "time_until_decayed",
      each (ints 2 12) (fun half_life ->
          each (ints 2 5) (fun count ->
              let decayed = minus one (later ~half_life ~time:(time_of ~half_life count) one) in
              [ (fun () -> work_until ~half_life ~decayed) ])) );
    ( "activity_before",
      each (ints 2 12) (fun half_life ->
          each (ints 2 4) (fun count -> each (by 5 2 20) (fun present -> [ (fun () -> work_before ~half_life ~present ~time:(time_of ~half_life count)) ]))) );
    ( "counter_reading",
      each (ints 2 12) (fun half_life ->
          each (ints 2 4) (fun count ->
              each (by 5 2 6) (fun background ->
                  each (by 5 2 12) (fun remains ->
                      let time = time_of ~half_life count in
                      let reading = background + whole_rate (earlier ~half_life ~time (of_int remains)) in
                      [ (fun () -> work_counter ~background ~half_life ~reading ~time) ])))) );
    ("alpha_particles", chains work_alphas);
    ("beta_particles", chains work_betas);
    ( "nuclei_ratio",
      each (ints 2 6) (fun first_life ->
          each (ints 2 3) (fun longer ->
              each (ints 1 3) (fun rounds ->
                  let second_life = time_of ~half_life:first_life longer in
                  [ (fun () -> work_ratio ~first_life ~second_life ~time:(time_of ~half_life:second_life rounds)) ]))) );
    ( "decayed_between",
      each (ints 2 12) (fun half_life ->
          each (ints 1 3) (fun before ->
              each (ints 1 3) (fun within ->
                  each (by 64 1 6) (fun sample ->
                      [ (fun () -> work_between ~sample ~half_life ~early:(time_of ~half_life before) ~late:(time_of ~half_life (before + within))) ])))) );
    ( "later_count_rate",
      each (ints 2 6) (fun half_life ->
          each (ints 2 3) (fun once ->
              each (ints 1 4) (fun more ->
                  each (by 5 1 8) (fun final ->
                      let time = time_of ~half_life once and further = time_of ~half_life more in
                      let second = whole_rate (earlier ~half_life ~time:further (of_int final)) in
                      let first = whole_rate (earlier ~half_life ~time (of_int second)) in
                      [ (fun () -> work_later ~first ~second ~time ~further) ])))) ) ]

(* How many combinations of each kind are asked and how many are turned
   away, and on how many of those asked each mistake that bears on the kind
   is listed. *)
let combinations_counted =
  [ ("fraction_left", (44, 0, [ 33; 44 ])); ("mass_left", (440, 0, [ 330; 440 ])); ("half_life_found", (528, 0, [ 528 ])); ("alpha_decay", (759, 0, [ 759 ]));
    ("beta_decay", (759, 0, [ 506; 253 ])); ("time_until_decayed", (44, 0, [ 44 ])); ("activity_before", (627, 0, [ 418; 627 ]));
    ("counter_reading", (1815, 0, [ 1815; 1815 ])); ("alpha_particles", (2793, 399, [ 2793; 1330 ])); ("beta_particles", (2793, 399, [ 2394; 2394 ]));
    ("nuclei_ratio", (30, 0, [ 25; 30 ])); ("decayed_between", (594, 0, [ 396; 594 ])); ("later_count_rate", (240, 80, [ 200; 240 ])) ]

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
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  let turned reason work = match work () with _ -> false | exception Turned_away why -> why = reason in
  let some n = Some (of_int n) in
  List.iter (fun text -> expect ("this number should be refused: " ^ text) (refused (fun () -> integer text))) [ "01"; ""; "+3"; "-0"; "3 "; "3.0"; "x" ];
  expect "a number is read" (integer "36" = 36 && integer "0" = 0);
  expect "a fraction is read" (a_fraction "3/4" = fraction 3 4 && a_fraction "31/32" = fraction 31 32);
  List.iter (fun text -> expect ("this fraction should be refused: " ^ text) (refused (fun () -> a_fraction text))) [ "6/8"; "3/1"; "3"; "3/0"; "03/4"; "3/4/5"; "3/ 4"; "" ];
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
  expect "the one thing found" (the_one "it" [ 3 ] = 3 && refused (fun () -> the_one "it" [ 3; 3 ]) && refused (fun () -> the_one "it" ([] : int list)));
  expect "the whole numbers between two" (ints 3 6 = [ 3; 4; 5; 6 ] && ints 4 4 = [ 4 ] && by 16 2 4 = [ 32; 48; 64 ]);
  expect "names" (pair_name 2 9 = "2 and 9" && triple_name 2 3 1 = "2, 3 and 1");
  (* decay: iodine-131 has a half-life of 8 days, so after 24 days an eighth
     of it is left, 10 of 80 milligrams *)
  expect "halving and doubling" (halve (of_int 5) = fraction 5 2 && double (fraction 5 2) = of_int 5);
  expect "the half-lives in a time" (half_lives ~half_life:8 ~time:24 = 3 && half_lives ~half_life:8 ~time:0 = 0 && time_of ~half_life:8 3 = 24 && time_of ~half_life:8 0 = 0);
  expect "a time that is no whole number of half-lives is refused"
    (refused (fun () -> half_lives ~half_life:8 ~time:25) && refused (fun () -> later ~half_life:8 ~time:20 one) && refused (fun () -> later ~half_life:8 ~time:(-8) one));
  expect "a half-life of nothing is refused" (refused (fun () -> half_lives ~half_life:0 ~time:0) && refused (fun () -> later ~half_life:(-2) ~time:4 one));
  expect "too many half-lives are refused" (refused (fun () -> later ~half_life:1 ~time:41 one) && later ~half_life:1 ~time:40 (of_int 4) = fraction 1 274877906944);
  expect "iodine-131 after 24 days"
    (later ~half_life:8 ~time:24 one = fraction 1 8
    && later ~half_life:8 ~time:24 (of_int 80) = of_int 10
    && later ~half_life:8 ~time:0 (of_int 80) = of_int 80
    && later ~half_life:8 ~time:8 (of_int 5) = fraction 5 2);
  expect "iodine-131 24 days ago" (earlier ~half_life:8 ~time:24 (of_int 10) = of_int 80 && earlier ~half_life:8 ~time:8 (fraction 5 2) = of_int 5);
  expect "whether an amount becomes another"
    (falls_to ~half_life:8 ~time:24 ~from:(of_int 800) ~towards:(of_int 100)
    && (not (falls_to ~half_life:12 ~time:24 ~from:(of_int 800) ~towards:(of_int 100)))
    && (not (falls_to ~half_life:6 ~time:24 ~from:(of_int 800) ~towards:(of_int 100)))
    && (not (falls_to ~half_life:7 ~time:24 ~from:(of_int 800) ~towards:(of_int 100)))
    && (not (falls_to ~half_life:0 ~time:24 ~from:(of_int 800) ~towards:(of_int 100)))
    && not (falls_to ~half_life:1 ~time:60 ~from:(of_int 800) ~towards:(of_int 100)));
  expect "a half-life from two amounts"
    (half_life_between ~first:(of_int 800) ~second:(of_int 100) ~time:24 = 8
    && half_life_between ~first:(of_int 800) ~second:(of_int 400) ~time:24 = 24
    && half_life_between ~first:(of_int 1920) ~second:(of_int 60) ~time:60 = 12);
  expect "a fall that no whole half-life gives is refused"
    (refused (fun () -> half_life_between ~first:(of_int 800) ~second:(of_int 100) ~time:25)
    && refused (fun () -> half_life_between ~first:(of_int 800) ~second:(of_int 300) ~time:24)
    && refused (fun () -> half_life_between ~first:(of_int 100) ~second:(of_int 100) ~time:24)
    && refused (fun () -> half_life_between ~first:(of_int 100) ~second:(of_int 800) ~time:24));
  (* carbon-14 has a half-life of 5730 years: three quarters are gone after
     11460 *)
  expect "the time until a part has decayed"
    (time_until ~half_life:5730 (fraction 3 4) = 11460 && time_until ~half_life:8 (fraction 1 2) = 8 && time_until ~half_life:3 (fraction 31 32) = 15);
  expect "a part that no whole number of half-lives leaves is refused"
    (refused (fun () -> time_until ~half_life:8 (fraction 2 3))
    && refused (fun () -> time_until ~half_life:8 one)
    && refused (fun () -> time_until ~half_life:8 nothing)
    && refused (fun () -> time_until ~half_life:0 (fraction 3 4)));
  (* nuclei: radium-226 gives off an alpha particle and is radon-222;
     carbon-14 gives off a beta particle and is nitrogen-14 *)
  let radium = nucleus_of ~nucleon_number:226 ~proton_number:88 and carbon = nucleus_of ~nucleon_number:14 ~proton_number:6 in
  expect "a nucleus from its two numbers" (radium = { protons = 88; neutrons = 138 } && nucleons radium = 226 && refused (fun () -> nucleus_of ~nucleon_number:5 ~proton_number:6));
  expect "radium-226 gives off an alpha particle" (gives_off alpha_printed radium = nucleus_of ~nucleon_number:222 ~proton_number:86);
  expect "a particle that the nucleus does not hold is refused"
    (refused (fun () -> gives_off { protons = 7; neutrons = 0 } carbon) && refused (fun () -> gives_off { protons = 0; neutrons = 9 } carbon)
    && refused (fun () -> gives_off { protons = -1; neutrons = 0 } carbon));
  expect "carbon-14 gives off a beta particle"
    (neutron_to_proton carbon = nucleus_of ~nucleon_number:14 ~proton_number:7
    && proton_to_neutron carbon = nucleus_of ~nucleon_number:14 ~proton_number:5
    && refused (fun () -> neutron_to_proton { protons = 1; neutrons = 0 })
    && refused (fun () -> proton_to_neutron { protons = 0; neutrons = 1 }));
  expect "something done several times" (repeated 3 (fun n -> n + 2) 1 = 7 && repeated 0 (fun n -> n + 2) 1 = 1);
  expect "what is counted" (counted Protons radium = 88 && counted Neutrons radium = 138 && counted Together radium = 226);
  (* uranium-238 becomes lead-206 with 8 alpha and 6 beta particles, and
     thorium-232 becomes lead-208 with 6 and 4 *)
  let uranium = nucleus_of ~nucleon_number:238 ~proton_number:92 and thorium = nucleus_of ~nucleon_number:232 ~proton_number:90 in
  let lead number = nucleus_of ~nucleon_number:number ~proton_number:82 in
  expect "the chains to lead"
    (ways ~alpha:alpha_printed ~beta_step:1 ~first:uranium ~last:(lead 206) = [ (8, 6) ]
    && ways ~alpha:alpha_printed ~beta_step:1 ~first:thorium ~last:(lead 208) = [ (6, 4) ]
    && ways ~alpha:alpha_printed ~beta_step:1 ~first:uranium ~last:uranium = [ (0, 0) ]
    && ways ~alpha:alpha_printed ~beta_step:1 ~first:uranium ~last:(lead 207) = []
    && ways ~alpha:alpha_printed ~beta_step:1 ~first:(lead 206) ~last:uranium = []
    && ways ~alpha:alpha_printed ~beta_step:2 ~first:uranium ~last:(lead 206) = [ (8, 3) ]
    && ways ~alpha:{ protons = 2; neutrons = 0 } ~beta_step:1 ~first:uranium ~last:(lead 206) = [ (16, 22) ]
    && ways ~alpha:{ protons = 1; neutrons = 1 } ~beta_step:1 ~first:uranium ~last:(lead 206) = [ (16, 6) ]
    && refused (fun () -> ways ~alpha:alpha_printed ~beta_step:0 ~first:uranium ~last:(lead 206))
    && refused (fun () -> ways ~alpha:{ protons = 0; neutrons = 0 } ~beta_step:1 ~first:uranium ~last:(lead 206)));
  expect "alpha particles for the proton numbers alone"
    (alphas_for_protons ~alpha:alpha_printed ~first:uranium ~last:(lead 206) = Some 5
    && alphas_for_protons ~alpha:alpha_printed ~first:uranium ~last:(nucleus_of ~nucleon_number:206 ~proton_number:83) = None
    && alphas_for_protons ~alpha:alpha_printed ~first:uranium ~last:uranium = Some 0
    && refused (fun () -> alphas_for_protons ~alpha:{ protons = 0; neutrons = 4 } ~first:uranium ~last:(lead 206)));
  (* the forms, on questions whose answers are known *)
  expect "a half-life of 5 minutes, after 15"
    (work_remaining ~amount:1 ~half_life:5 ~time:15 = (fraction 1 8, [ ("halvings_added", Some (fraction 1 6)); ("decayed_given", Some (fraction 7 8)) ]));
  expect "after 2 half-lives twice their number is right"
    (let found = work_remaining ~amount:1 ~half_life:9 ~time:18 in
     found = (fraction 1 4, [ ("halvings_added", Some (fraction 1 4)); ("decayed_given", Some (fraction 3 4)) ]) && comes_right found "halvings_added"
     && (not (comes_right found "decayed_given"))
     && not (comes_right found "another"));
  expect "112 milligrams with a half-life of 3 years, after 12"
    (work_remaining ~amount:112 ~half_life:3 ~time:12 = (of_int 7, [ ("halvings_added", some 14); ("decayed_given", some 105) ])
    && work_remaining ~amount:96 ~half_life:8 ~time:40 = (of_int 3, [ ("halvings_added", Some (fraction 48 5)); ("decayed_given", some 93) ])
    && work_remaining ~amount:16 ~half_life:8 ~time:40 = (fraction 1 2, [ ("halvings_added", Some (fraction 8 5)); ("decayed_given", Some (fraction 31 2)) ]));
  expect "a sample that is not left to decay is refused"
    (refused (fun () -> work_remaining ~amount:16 ~half_life:8 ~time:0) && refused (fun () -> work_remaining ~amount:0 ~half_life:8 ~time:8));
  expect "a count rate that falls from 240 to 60 in 18 minutes"
    (work_half_life ~first:240 ~second:60 ~time:18 = (of_int 9, [ ("factor_as_count", Some (fraction 9 2)) ])
    && work_half_life ~first:160 ~second:10 ~time:32 = (of_int 8, [ ("factor_as_count", some 2) ]));
  expect "a count rate that is halved once is refused" (refused (fun () -> work_half_life ~first:240 ~second:120 ~time:18));
  expect "a nucleus of 87 protons and 134 neutrons gives off an alpha particle"
    (let nucleus = { protons = 87; neutrons = 134 } in
     work_alpha ~nucleus ~alpha:alpha_printed ~asked:Together = (of_int 217, [ ("alpha_miscounted", some 219) ])
     && work_alpha ~nucleus ~alpha:alpha_printed ~asked:Protons = (of_int 85, [ ("alpha_miscounted", some 83) ])
     && work_alpha ~nucleus ~alpha:alpha_printed ~asked:Neutrons = (of_int 132, [ ("alpha_miscounted", some 130) ]));
  expect "half an alpha particle that is not one number is refused"
    (refused (fun () -> work_alpha ~nucleus:{ protons = 87; neutrons = 134 } ~alpha:{ protons = 2; neutrons = 3 } ~asked:Together));
  expect "a nucleus of 91 protons and 136 neutrons gives off a beta particle"
    (let nucleus = { protons = 91; neutrons = 136 } in
     work_beta ~nucleus ~asked:Protons = (of_int 92, [ ("beta_reversed", some 90); ("nucleon_lost", None) ])
     && work_beta ~nucleus ~asked:Neutrons = (of_int 135, [ ("beta_reversed", some 137); ("nucleon_lost", None) ])
     && work_beta ~nucleus ~asked:Together = (of_int 227, [ ("beta_reversed", some 227); ("nucleon_lost", some 226) ]));
  expect "a half-life of 3 hours, until 31/32 has decayed"
    (work_until ~half_life:3 ~decayed:(fraction 31 32) = (of_int 15, [ ("factor_as_count", some 96) ])
    && work_until ~half_life:9 ~decayed:(fraction 3 4) = (of_int 18, [ ("factor_as_count", some 36) ]));
  expect "half a sample that has decayed is refused" (refused (fun () -> work_until ~half_life:3 ~decayed:(fraction 1 2)));
  expect "an activity of 55 becquerels, 16 days ago with a half-life of 4"
    (work_before ~half_life:4 ~present:55 ~time:16 = (of_int 880, [ ("halvings_added", some 440); ("time_run_forward", Some (fraction 55 16)) ])
    && work_before ~half_life:10 ~present:80 ~time:20 = (of_int 320, [ ("halvings_added", some 320); ("time_run_forward", some 20) ]));
  expect "an activity no time ago is refused" (refused (fun () -> work_before ~half_life:4 ~present:55 ~time:0));
  expect "a counter that reads 240 with a background of 20"
    (work_counter ~background:20 ~half_life:9 ~reading:240 ~time:18 = (of_int 75, [ ("background_halved", some 60); ("background_left_out", some 55) ])
    && work_counter ~background:15 ~half_life:11 ~reading:255 ~time:44 = (of_int 30, [ ("background_halved", Some (fraction 255 16)); ("background_left_out", some 15) ]));
  expect "a counter without a source or without a background is refused"
    (refused (fun () -> work_counter ~background:20 ~half_life:9 ~reading:20 ~time:18) && refused (fun () -> work_counter ~background:0 ~half_life:9 ~reading:240 ~time:18));
  (let first = nucleus_of ~nucleon_number:223 ~proton_number:90 and last = nucleus_of ~nucleon_number:203 ~proton_number:84 in
   expect "a nucleus of 223 and 90 that becomes one of 203 and 84"
     (chain ~alpha:alpha_printed ~beta_step:1 ~first ~last = (5, 4)
     && work_alphas ~alpha:alpha_printed ~beta_step:1 ~first ~last = (of_int 5, [ ("nucleons_halved", some 10); ("protons_alone", some 3) ])
     && work_betas ~alpha:alpha_printed ~beta_step:1 ~first ~last = (of_int 4, [ ("proton_change_given", some 6); ("alphas_given", some 5) ])));
  (let first = nucleus_of ~nucleon_number:234 ~proton_number:92 and last = nucleus_of ~nucleon_number:210 ~proton_number:81 in
   expect "a nucleus of 234 and 92 that becomes one of 210 and 81"
     (work_alphas ~alpha:alpha_printed ~beta_step:1 ~first ~last = (of_int 6, [ ("nucleons_halved", some 12); ("protons_alone", None) ])
     && work_betas ~alpha:alpha_printed ~beta_step:1 ~first ~last = (of_int 1, [ ("proton_change_given", some 11); ("alphas_given", some 6) ])));
  (let first = nucleus_of ~nucleon_number:230 ~proton_number:90 and last = nucleus_of ~nucleon_number:218 ~proton_number:87 in
   expect "as many beta as alpha particles"
     (let found = work_betas ~alpha:alpha_printed ~beta_step:1 ~first ~last in
      found = (of_int 3, [ ("proton_change_given", some 3); ("alphas_given", some 3) ]) && comes_right found "proton_change_given" && comes_right found "alphas_given"));
  expect "the chains to lead are not asked: they give off more than 7 alpha particles, but they are worked"
    (work_betas ~alpha:alpha_printed ~beta_step:1 ~first:uranium ~last:(lead 206) = (of_int 6, [ ("proton_change_given", some 10); ("alphas_given", some 8) ]));
  expect "more beta than alpha particles are turned away"
    (turned more_betas (fun () ->
         work_alphas ~alpha:alpha_printed ~beta_step:1 ~first:(nucleus_of ~nucleon_number:230 ~proton_number:90) ~last:(nucleus_of ~nucleon_number:222 ~proton_number:89)));
  expect "a chain that cannot be is refused"
    (refused (fun () -> work_alphas ~alpha:alpha_printed ~beta_step:1 ~first:uranium ~last:(lead 207))
    && refused (fun () -> work_betas ~alpha:alpha_printed ~beta_step:1 ~first:uranium ~last:(nucleus_of ~nucleon_number:234 ~proton_number:90)));
  expect "two substances with half-lives of 3 and 6 minutes, after 18"
    (work_ratio ~first_life:3 ~second_life:6 ~time:18 = (of_int 8, [ ("half_lives_ratio", some 2); ("ratio_inverted", Some (fraction 1 8)) ])
    && work_ratio ~first_life:6 ~second_life:18 ~time:36 = (of_int 16, [ ("half_lives_ratio", some 3); ("ratio_inverted", Some (fraction 1 16)) ])
    && work_ratio ~first_life:2 ~second_life:4 ~time:4 = (of_int 2, [ ("half_lives_ratio", some 2); ("ratio_inverted", Some (fraction 1 2)) ]));
  expect "two substances of one half-life are refused" (refused (fun () -> work_ratio ~first_life:3 ~second_life:3 ~time:18));
  expect "192 milligrams with a half-life of 6 years, between 6 and 24"
    (work_between ~sample:192 ~half_life:6 ~early:6 ~late:24 = (of_int 84, [ ("left_given", some 12); ("interval_from_start", some 168) ])
    && work_between ~sample:128 ~half_life:2 ~early:2 ~late:4 = (of_int 32, [ ("left_given", some 32); ("interval_from_start", some 64) ]));
  expect "an interval that does not end after it starts is refused"
    (refused (fun () -> work_between ~sample:192 ~half_life:6 ~early:6 ~late:6) && refused (fun () -> work_between ~sample:192 ~half_life:6 ~early:0 ~late:6));
  expect "a count rate that falls from 2560 to 320 in 12 minutes, after another 16"
    (work_later ~first:2560 ~second:320 ~time:12 ~further:16 = (of_int 20, [ ("proportional_time", some 30); ("first_factor_again", some 40) ])
    && work_later ~first:400 ~second:50 ~time:9 ~further:3 = (of_int 25, [ ("proportional_time", Some (fraction 75 4)); ("first_factor_again", Some (fraction 25 4)) ])
    && work_later ~first:160 ~second:40 ~time:10 ~further:5 = (of_int 20, [ ("proportional_time", some 20); ("first_factor_again", some 10) ]));
  expect "the same time again is turned away" (turned same_time_again (fun () -> work_later ~first:160 ~second:40 ~time:10 ~further:10));
  expect "a further time that is no whole number of half-lives is refused" (refused (fun () -> work_later ~first:160 ~second:40 ~time:10 ~further:7));
  expect "mistakes that share a value"
    (sharing one [ ("a", Some (of_int 2)); ("b", None); ("c", Some (of_int 2)) ] = Some ("a", "c", of_int 2)
    && sharing one [ ("a", Some one); ("b", Some one); ("c", Some (of_int 2)) ] = None
    && sharing one [ ("a", None); ("b", None) ] = None
    && listed_of one [ ("a", Some one); ("b", None); ("c", Some (of_int 2)) ] = [ ("c", of_int 2) ]);
  (* reading *)
  expect "the fields of a sentence" (fields "a [`#`] b [`~`] c [`#`]?" "a [`3`] b [`31/32`] c [`12`]?" = [ "3"; "31/32"; "12" ]);
  List.iter
    (fun prompt -> expect ("this sentence should be refused: " ^ prompt) (refused (fun () -> fields "a [`#`] b [`#`] c." prompt)))
    [ "a [`3`] b [`1`] c"; "a [`3`] b [`2`] c.."; "a [`3`] b [`x`] c."; " a [`3`] b [`2`] c."; "a [`-3`] b [`2`] c."; "a [`3`] b [`2`] cx"; "a [`3`] b [`1/2`] c.";
      "a [`3`] b [`2.5`] c." ];
  expect "a whole number is no fraction" (refused (fun () -> fields "a [`~`]." "a [`4`]."));
  expect "one wording of several"
    (one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "b [`7`]." = ("that", [ "7" ])
    && refused (fun () -> one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "c [`7`].")
    && refused (fun () -> one_wording [ ("this", "a [`#`]."); ("that", "a [`#`].") ] "a [`7`]."));
  expect "a wording for each unit"
    (in_each_unit (fun span -> "[`#`] " ^ span) = [ ("minutes", "[`#`] minutes"); ("hours", "[`#`] hours"); ("days", "[`#`] days"); ("years", "[`#`] years") ]
    && List.length nucleus_sentences = 6 && List.length chain_sentences = 2);
  expect "a plural after the number 1"
    (plural_after_one "It takes [`1`] minutes."
    && (not (plural_after_one "the proton number [`1`] larger, in [`11`] minutes"))
    && (not (plural_after_one "[`21`] days and [`10`] years"))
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

(* How many questions are generated at each budget. *)
let questions_at = function 1 -> 8000 | 2 -> 8000 | _ -> 8000
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ("halvings_added", "multiplies or divides by twice the number of half-lives, where the amount is doubled or halved that many times");
    ("decayed_given", "gives the part that has decayed, not the part that is left");
    ("factor_as_count", "takes the factor of the fall for the number of half-lives");
    ("alpha_miscounted", "takes 4 from the protons or from the neutrons for an alpha particle, or 2 from the two together");
    ("beta_reversed", "takes a proton to turn into a neutron"); ("nucleon_lost", "takes the nucleus to lose a nucleon with the beta particle");
    ("time_run_forward", "lets the source decay further, where an earlier time is asked");
    ("background_halved", "halves the background with the rest of the reading"); ("background_left_out", "leaves the background out of the reading");
    ("nucleons_halved", "takes an alpha particle to carry 2 nucleons"); ("protons_alone", "finds the alpha particles from the proton numbers alone");
    ("proton_change_given", "gives the fall of the proton number"); ("alphas_given", "gives the number of alpha particles");
    ("half_lives_ratio", "gives the ratio of the two half-lives"); ("ratio_inverted", "turns the ratio over");
    ("left_given", "gives what is left at the end of the interval"); ("interval_from_start", "takes the whole sample to be there when the interval starts");
    ("proportional_time", "lets the factor of the fall grow in proportion to the time");
    ("first_factor_again", "divides by the first factor again, whatever the time") ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* The kinds, their prices, the mistakes that bear on them, and the type of
   their answers (a whole number, a fraction below 1 that is not whole, or a
   number that is whole in some questions and a fraction in others). Every
   answer is positive. *)
type shape = Whole | Fraction | Whole_or_fraction

let kinds =
  [ ("fraction_left", 1, [ "halvings_added"; "decayed_given" ], Fraction); ("mass_left", 1, [ "halvings_added"; "decayed_given" ], Whole_or_fraction);
    ("half_life_found", 1, [ "factor_as_count" ], Whole); ("alpha_decay", 1, [ "alpha_miscounted" ], Whole);
    ("beta_decay", 1, [ "beta_reversed"; "nucleon_lost" ], Whole); ("time_until_decayed", 2, [ "factor_as_count" ], Whole);
    ("activity_before", 2, [ "halvings_added"; "time_run_forward" ], Whole); ("counter_reading", 2, [ "background_halved"; "background_left_out" ], Whole);
    ("alpha_particles", 2, [ "nucleons_halved"; "protons_alone" ], Whole); ("beta_particles", 3, [ "proton_change_given"; "alphas_given" ], Whole);
    ("nuclei_ratio", 3, [ "half_lives_ratio"; "ratio_inverted" ], Whole); ("decayed_between", 3, [ "left_given"; "interval_from_start" ], Whole);
    ("later_count_rate", 3, [ "proportional_time"; "first_factor_again" ], Whole) ]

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
  if List.length said <> 19 then fail "the header speaks of nineteen mistakes";
  if List.length kinds <> 13 then fail "thirteen kinds are expected";
  let base = load_file "radioactivity.rhm" in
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
  let any _ _ = true in
  let sorts =
    List.filter_map
      (fun (k, _, _, shape) -> if shape = Whole_or_fraction then Some (k ^ ": the answer is", [ "a whole number"; "a fraction" ]) else None)
      kinds
  in
  let timed k half_lives_offered counts =
    [ (k ^ ": unit", units_offered); (k ^ ": half-life", alone half_lives_offered); (k ^ ": half-lives", alone counts);
      (k ^ ": half-life and half-lives", pairs half_lives_offered counts any) ]
  in
  let nucleus k =
    [ (k ^ ": protons", alone (ints 82 92)); (k ^ ": neutrons", alone (ints 124 146)); (k ^ ": what is asked", List.map (fun (asked, _) -> asked_name asked) asked_offered) ]
  in
  let chained k =
    [ (k ^ ": nucleon number", alone (ints 220 238)); (k ^ ": proton number", alone (ints 86 92));
      (k ^ ": the nucleons of an alpha particle and its protons", [ pair_name (nucleons alpha_printed) alpha_printed.protons ]);
      (k ^ ": a beta particle makes the proton number larger by", alone [ beta_step_printed ]);
      (k ^ ": alpha and beta particles", pairs (ints 2 7) (ints 1 4) (fun alphas betas -> betas <= alphas)) ]
  in
  let ratios allowed =
    List.concat_map
      (fun life -> List.concat_map (fun longer -> List.filter_map (fun rounds -> if allowed longer rounds then Some (triple_name life longer rounds) else None) (ints 1 3)) (ints 2 3))
      (ints 2 6)
  in
  let parts = [ "3/4"; "7/8"; "15/16"; "31/32" ] in
  let choices =
    timed "fraction_left" (ints 2 12) (ints 2 5)
    @ [ (twice_is_right "fraction_left", alone [ 2 ]) ]
    @ timed "mass_left" (ints 2 12) (ints 2 5)
    @ [ ("mass_left: sample", alone (by 16 1 10)); ("mass_left: half-lives and sample", pairs (ints 2 5) (by 16 1 10) any); (twice_is_right "mass_left", alone [ 2 ]) ]
    @ timed "half_life_found" (ints 2 12) (ints 2 5)
    @ [ ("half_life_found: count rate at the end", alone (by 5 1 12)) ]
    @ nucleus "alpha_decay"
    @ [ ("alpha_decay: the protons and the neutrons of an alpha particle", [ pair_name alpha_printed.protons alpha_printed.neutrons ]) ]
    @ nucleus "beta_decay"
    @ [ ("beta_decay: beta_reversed comes to the right answer for", [ asked_name Together ]); ("time_until_decayed: unit", units_offered);
        ("time_until_decayed: half-life", alone (ints 2 12)); ("time_until_decayed: part that has decayed", parts);
        ("time_until_decayed: half-life and part that has decayed", List.concat_map (fun life -> List.map (fun part -> Printf.sprintf "%d and %s" life part) parts) (ints 2 12)) ]
    @ timed "activity_before" (ints 2 12) (ints 2 4)
    @ [ ("activity_before: activity now", alone (by 5 2 20)); (twice_is_right "activity_before", alone [ 2 ]) ]
    @ timed "counter_reading" (ints 2 12) (ints 2 4)
    @ [ ("counter_reading: background", alone (by 5 2 6)); ("counter_reading: counts from the source at the end", alone (by 5 2 12));
        ("counter_reading: background and counts from the source at the end", pairs (by 5 2 6) (by 5 2 12) any) ]
    @ chained "alpha_particles"
    @ [ ("alpha_particles: protons_alone is listed with so many beta particles", alone [ 2; 4 ]) ]
    @ chained "beta_particles"
    @ [ ("beta_particles: the two mistakes come to the right answer with", [ pair_name 2 2; pair_name 3 3; pair_name 4 4 ]); ("nuclei_ratio: unit", units_offered);
        ("nuclei_ratio: half-life, times as long for the second, half-lives of the second", ratios any);
        ("nuclei_ratio: half_lives_ratio comes to the right answer with", ratios (fun longer rounds -> longer = 2 && rounds = 1));
        ("decayed_between: unit", units_offered); ("decayed_between: half-life", alone (ints 2 12)); ("decayed_between: sample", alone (by 64 1 6));
        ("decayed_between: half-life and sample", pairs (ints 2 12) (by 64 1 6) any);
        ("decayed_between: half-lives before the interval and in it", pairs (ints 1 3) (ints 1 3) any);
        ("decayed_between: left_given comes to the right answer with so many half-lives in the interval", alone [ 1 ]); ("later_count_rate: unit", units_offered);
        ("later_count_rate: half-life", alone (ints 2 6));
        ("later_count_rate: half-lives of the first fall and after it", pairs (ints 2 3) (ints 1 4) (fun once more -> once <> more));
        ("later_count_rate: count rate at the end", alone (by 5 1 8)); ("later_count_rate: proportional_time comes to the right answer with", [ pair_name 2 1 ]) ]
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
  if !failures = 0 then print_endline "Rhema radioactivity tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d radioactivity test(s) failed." !failures);
    exit 1
  end
