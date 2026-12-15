(* Independent checks for refraction.rhm. Nothing here uses the grammar's
   formulas: no speed is found as 300000 / n, no sine as sin(i) / n or
   n1 sin(i) / n2, no index as sin(i) / sin(r), no critical sine as
   n2 / n1, no depth as d / n, and no time lost as 10 L (n - 1) / 3. Every
   question is matched against the whole sentence of its form, each number
   in the sentence is read from its place (the speed of light in air too),
   and the answer is found again from what light does:

   - a refractive index says how many times as slowly light goes in a
     material as in air. A speed in a material is searched for, by halving
     the whole numbers from 1 to the speed in air, as the one with which
     light goes as many times as slowly as the index says; an index is how
     many times as long light takes over a kilometre in the material as in
     air;
   - light takes the quickest way (Fermat's principle). Between two
     materials it crosses the boundary where the time it takes from a
     point in the first to a point in the second, each stretch at its own
     slowness, is least; that place is found by halving, from whether the
     time is shorter a little to the one side or a little to the other.
     The sine of the angle of refraction is that of the way out of the
     place where the light comes in, for the point in the second material
     that is searched for, again by halving, as the one whose quickest way
     crosses where the light does. Where no point does, the light is
     reflected whole. A refractive index from two sines is searched for in
     the same way: the slowness of the second material with which the
     quickest way from a point on the one ray to a point on the other
     crosses where the two meet;
   - the critical angle is that of the quickest way from a point in the
     material to a point far along the boundary, which goes the rest of
     the way along the boundary in the faster material; above it no way
     crosses (that is tried, a thousandth on either side). Where no such
     quickest way exists the other material is not the faster, and there
     is no critical angle;
   - a depth seen from straight above is found by following a ray that
     leaves the bottom very nearly straight upwards: it is bent at each
     boundary (the index times the sine of the angle is the same in every
     layer and in air), and where it seems to come from is where it meets
     the line straight below the eye when it is drawn back. A real depth is
     the depth that is searched for, by halving, as the one that seems the
     depth the question prints;
   - a time is a distance over a speed: the nanoseconds light takes over the
     fibre, and over as much air.

   What the searches find is a number with a fraction of a millionth of a
   millionth of error; it is taken to be the one fraction with a small
   denominator that is within a hundred millionth of it, and there must be
   one. The engine's answer must be the very fraction found. Form by form:

   - speed_in_material: the speed by the search. The mistake
     index_multiplied multiplies the speed in air by the index.
   - index_from_speed: the times over a kilometre. The mistake
     ratio_inverted gives the time in air over the time in the liquid. The
     promise: the speed in the liquid is 120000 to 250000 kilometres per
     second, a multiple of 5000.
   - refracted_sine: the quickest way from air into the material. The
     mistake index_multiplied multiplies the sine by the index, and is
     listed where that is a sine below 1, and nowhere else.
   - apparent_depth, real_depth: the ray from the bottom, and the depth
     that seems the one printed. The mistake index_multiplied multiplies
     the real depth by the index, index_divided divides the depth it seems
     to have by the index; each bears on its own kind alone. The promises:
     the depth and the depth it seems to have are whole numbers of
     centimetres, and the liquids are water (4/3), glycerine (3/2) and a
     sugar solution (7/5).
   - index_from_sines: the slowness by the search. The mistake
     ratio_inverted gives the sine of the angle of refraction over that of
     the angle of incidence. The promises: both sines are tenths, the index
     is from 6/5 to 5/2.
   - critical_into_air, critical_between: the critical angle as above. The
     mistake air_assumed finds it with air for the other material; into air
     that is the right answer, so there it is never listed.
   - sine_between: the quickest way between the two materials. The mistake
     ratio_inverted lets the light go the other way, from the second
     material into the first, and is listed where that gives a sine below 1
     and nowhere else; air_assumed lets it come from air. The promise: the
     two materials are different, and the light is not reflected whole (at
     the critical angle itself it is not asked).
   - time_lost: the nanoseconds over the fibre less those over as much air.
     The mistake whole_time_given gives the first, air_time_given the
     second, which in a fibre of index 2 is the right answer, and nowhere
     else. The promise: the fibre is 3 to 60 metres long, a multiple of 3.
   - two_layers: the ray from the bottom through the block and the liquid.
     The mistake lower_layer_unchanged follows the ray through the liquid
     alone and adds the thickness of the block; one_index follows it through
     both with the index of the liquid, which where the block and the liquid
     have one index is the right answer (glycerine on crown glass), and
     nowhere else. The promises: each layer is so deep that the depth it
     seems to have is whole; the answer is neither the depth of the liquid
     nor the thickness of the block; and one_index is more than 1% away
     from the answer where it is listed (which, the answer being whole, is
     more than WeBWorK needs).
   - sine_from_speeds: the quickest way, with the slownesses of the two
     speeds. The mistake ratio_inverted lets the light go the other way, and
     is listed where that gives a sine below 1, and nowhere else. The
     promise as for sine_between.

   Where the same sort of quantity stands in the question (a sine, a depth,
   a speed), the answer is not that number. No prompt has a unit in the
   plural after the number 1.

   Besides the answers: the mistakes that bear on a question are listed, in
   the order of their declarations, each with the value found here,
   described in the words of the header's list, and far enough from the
   right answer for WeBWorK's grading (one part in a thousand) not to take
   it for right: more than 1% away, or, where the right answer is a whole
   number, which the engine has graded more tightly, a different number
   more than 0.2% away below 1000; a mistake that comes to the right answer
   or that is not listed for the question's numbers is left out, and no
   other; no two mistakes that are listed on a question give one number;
   each of the eight mistakes is listed on some question of each kind it
   bears on (but air_assumed into air). That distance is not left to the
   questions that happen to be drawn: every combination of numbers of every
   form is worked through, the number of combinations that are asked and
   that are turned away is fixed for each kind, with the number on which
   each mistake is listed, and each mistake of each is looked at. Each kind
   appears at its price alone and spends its budget; a budget outside 1..3
   gives no question; the budget the grammar sets itself is the middle
   price; and the numbers each form is asked with are exactly those the
   grammar offers, none missing and none more: each number by itself, and
   two of them together where a form has few enough combinations for all of
   them to come up. The ranges, the materials with their indices and the
   descriptions are the only things taken from the grammar, and the indices
   only to say what is offered: the working uses what the question prints.
   The weights are not looked at.

   The working of this file is itself tried first: the fractions, the
   reading of a sentence, and the light against textbook cases whose
   answers are known (water, crown glass, a pool 4 metres deep). *)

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

(* The fraction with the smallest denominator, up to a bound, that is within
   a hundred millionth of a number that a search has found. Two fractions
   with denominators up to 2000 are more than twice that apart, so there is
   at most one. *)
let fraction_near ~most x =
  if most > 2000 then failwith "a bound on the denominator that is too large";
  let rec go d =
    if d > most then failwith (Printf.sprintf "no fraction with a denominator up to %d is %.15g" most x)
    else
      let n = Float.round (x *. float_of_int d) in
      if Float.abs (x -. (n /. float_of_int d)) <= 1e-8 then fraction (int_of_float n) d else go (d + 1)
  in
  go 1

(* ---- A question that is not to be asked ---------------------------------------- *)

(* Numbers that a form promises not to be asked with. *)
exception Turned_away of string

let turn_away reason = raise (Turned_away reason)

(* ---- Speeds and times ------------------------------------------------------------ *)

(* The speed in a material, as a whole number of the units of the speed in
   air: the one with which light goes as many times as slowly as the index
   says, searched for by halving. *)
let speed_in ~light ~index =
  if not (less one index) then failwith "an index that is not above 1";
  let as_slowly speed = times (of_int speed) index in
  let rec go low high =
    (* the speed is above low and at most high *)
    if high - low = 1 then if as_slowly high = of_int light then high else failwith "the speed in the material is not a whole number"
    else
      let middle = (low + high) / 2 in
      if less (as_slowly middle) (of_int light) then go middle high else go low middle
  in
  go 0 light

(* The time light takes over a distance at a speed. *)
let time_over ~distance ~speed = over distance speed

(* ---- Light that takes the quickest way ----------------------------------------- *)

type point = { x : float; y : float }

let distance a b = sqrt (((a.x -. b.x) *. (a.x -. b.x)) +. ((a.y -. b.y) *. (a.y -. b.y)))

(* Where between two places a function that falls and then rises is least:
   the interval is halved, by whether the function is smaller a little to
   the right of the middle than a little to the left. *)
let least f low high =
  let h = 1e-5 in
  let rec go low high steps =
    let middle = (low +. high) /. 2.0 in
    if steps = 0 then middle else if f (middle +. h) < f (middle -. h) then go middle high (steps - 1) else go low middle (steps - 1)
  in
  go low high 70

(* The boundary is the line y = 0; the first material is above it. Where
   light from a to b crosses the boundary: the place where the time it takes,
   each stretch at the slowness of its material, is least. *)
let crossing ~slow_above ~slow_below a b =
  let time p =
    let on = { x = p; y = 0.0 } in
    (slow_above *. distance a on) +. (slow_below *. distance on b)
  in
  least time (Float.min a.x b.x) (Float.max a.x b.x)

(* The place where a value that grows with a number is nothing, between two
   numbers: by halving. *)
let root_of_growing g low high =
  let rec go low high steps =
    let middle = (low +. high) /. 2.0 in
    if steps = 0 then middle else if g middle < 0.0 then go middle high (steps - 1) else go low middle (steps - 1)
  in
  go low high 60

(* How far it is to a point in the second material, below the boundary. *)
let far = 1e4

(* The sine of the angle of refraction of light that comes to the boundary
   at the origin with an angle of incidence of a sine: the point one unit
   below the boundary whose quickest way from a point on the incoming ray
   crosses at the origin, searched for along that line; its way out of the
   origin. Nothing, where no point's quickest way crosses there: the light
   is reflected whole. *)
let refract_now ~slow_from ~slow_into sine =
  if not (sine > 0.0 && sine < 1.0) then failwith "a sine of incidence that is not between 0 and 1";
  let start = { x = -.sine; y = sqrt (1.0 -. (sine *. sine)) } in
  let crosses u = crossing ~slow_above:slow_from ~slow_below:slow_into start { x = u; y = -1.0 } in
  if crosses far < 0.0 then None
  else
    let u = root_of_growing crosses 0.0 far in
    Some (u /. sqrt ((u *. u) +. 1.0))

(* The searches are made once for each set of numbers. *)
let refracted_before : (float * float * float, float option) Hashtbl.t = Hashtbl.create 4096

let refract ~slow_from ~slow_into sine =
  let key = (slow_from, slow_into, sine) in
  match Hashtbl.find_opt refracted_before key with
  | Some found -> found
  | None ->
      let found = refract_now ~slow_from ~slow_into sine in
      Hashtbl.replace refracted_before key found;
      found

(* The slowness of a second material, where the first has the slowness 1:
   that with which the quickest way from a point on the ray that comes in to
   a point on the ray that goes out crosses where the two rays meet. *)
let slowness_between ~incidence ~refraction =
  if not (incidence > 0.0 && incidence < 1.0 && refraction > 0.0 && refraction < 1.0) then failwith "a sine that is not between 0 and 1";
  let start = { x = -.incidence; y = sqrt (1.0 -. (incidence *. incidence)) } in
  let finish = { x = refraction; y = -.sqrt (1.0 -. (refraction *. refraction)) } in
  let crosses slow = crossing ~slow_above:1.0 ~slow_below:slow start finish in
  let low = 1e-2 and high = 1e2 in
  if not (crosses low < 0.0 && crosses high > 0.0) then failwith "no slowness makes the light cross where the rays meet";
  root_of_growing crosses low high

(* The sine of the critical angle: that of the quickest way from a point one
   unit inside the first material to a point far along the boundary, which
   goes the rest of the way along the boundary in the second. Nothing where
   no such way is quickest, the time falling still far along: the second
   material is not the faster. *)
let critical_sine ~slow_inside ~slow_outside =
  let time p = (slow_inside *. sqrt ((p *. p) +. 1.0)) -. (slow_outside *. p) in
  (* the time keeps falling, far along, where no way is quickest *)
  if not (time far > time (far /. 2.0)) then None
  else
    let p = least time 0.0 far in
    Some (p /. sqrt ((p *. p) +. 1.0))

(* ---- Depths seen from straight above ------------------------------------------ *)

(* Where the bottom of a stack of layers (each a thickness and an index, from
   the top down) seems to be, seen from straight above: a ray that leaves
   the eye with a very small angle is followed down, bent at each boundary,
   and the depth at which it meets the line straight below the eye is where
   the bottom seems to be. *)
let seeming_depth layers =
  let in_air = 1e-6 in
  let tangent sine = sine /. sqrt (1.0 -. (sine *. sine)) in
  let across = List.fold_left (fun across (thick, index) -> across +. (thick *. tangent (in_air /. index))) 0.0 layers in
  across /. tangent in_air

(* The depth of a layer that seems to be as deep as a number. *)
let real_depth ~index seems = root_of_growing (fun depth -> seeming_depth [ (depth, index) ] -. seems) 0.0 1e5

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when n >= 0 && string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

(* A number as LaTeX writes it: a whole number, or \frac{n}{d} in lowest
   terms with a denominator that is not 1. *)
let latex_number =
  let pattern = Str.regexp "\\\\frac{\\([0-9]+\\)}{\\([0-9]+\\)}" in
  fun text ->
    if Str.string_match pattern text 0 && Str.match_end () = String.length text then begin
      let n = integer (Str.matched_group 1 text) and d = integer (Str.matched_group 2 text) in
      if d < 2 || gcd n d <> 1 then failwith ("a fraction that is not in lowest terms: " ^ text);
      fraction n d
    end
    else of_int (integer text)

(* A sentence is written here with # where a whole number stands and with @
   where a number stands as LaTeX writes it. The numbers of a prompt that is
   the sentence from end to end. *)
let read sentence prompt =
  let buffer = Buffer.create 256 and fields = ref [] in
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
          fields := `Whole :: !fields;
          Buffer.add_string buffer "\\([0-9]+\\)"
      | '@' ->
          flush ();
          fields := `Latex :: !fields;
          Buffer.add_string buffer "\\([0-9]+\\|\\\\frac{[0-9]+}{[0-9]+}\\)"
      | c -> Buffer.add_char literal c)
    sentence;
  flush ();
  if Str.string_match (Str.regexp (Buffer.contents buffer)) prompt 0 && Str.match_end () = String.length prompt then
    let texts = List.mapi (fun n field -> (field, Str.matched_group (n + 1) prompt)) (List.rev !fields) in
    List.map (fun (field, text) -> match field with `Whole -> of_int (integer text) | `Latex -> latex_number text) texts
  else failwith "the wording is not the expected one"

(* The one of several wordings that a prompt has, by its name, and its
   numbers. *)
let one_wording wordings prompt =
  match List.filter_map (fun (name, sentence) -> match read sentence prompt with found -> Some (name, found) | exception Failure _ -> None) wordings with
  | [ found ] -> found
  | _ -> failwith "the wording is not one of those expected"

(* Whether a text has a 1 before a unit that is in the plural. *)
let one_before_a_unit =
  let pattern = Str.regexp (Str.quote "[`1`] " ^ "[a-z]*metres") in
  fun text -> match Str.search_forward pattern text 0 with _ -> true | exception Not_found -> false

(* What was generated besides the kinds: each choice the grammar offers. *)
let noted : (string, string list) Hashtbl.t = Hashtbl.create 64

let note topic choice =
  let so_far = Option.value ~default:[] (Hashtbl.find_opt noted topic) in
  if not (List.mem choice so_far) then Hashtbl.replace noted topic (choice :: so_far)

let note_number topic n = note topic (string_of_int n)
let pair_name a b = a ^ " and " ^ b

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

let read_off = "the answer is a number of the question"

(* ---- What the forms are asked with ---------------------------------------------- *)

(* The refractive indices the grammar offers, from 6/5 to 5/2. *)
let indices_offered =
  [ fraction 6 5; fraction 5 4; fraction 4 3; fraction 10 7; fraction 3 2; fraction 8 5; fraction 5 3; fraction 12 7; fraction 15 8; of_int 2; fraction 12 5; fraction 5 2 ]

(* The liquids and the glasses, with their indices. *)
let liquids = [ ("water", fraction 4 3); ("glycerine", fraction 3 2); ("a sugar solution", fraction 7 5) ]
let glasses = [ ("crown glass", fraction 3 2); ("flint glass", fraction 8 5); ("dense flint glass", fraction 5 3) ]

(* A sine of a tenth to nine tenths. *)
let tenths = List.map (fun n -> fraction n 10) (ints 1 9)

(* How many tenths a sine is; it must be a whole number of them. *)
let in_tenths sine = whole "the sine in tenths" (times sine (of_int 10))

(* The speed of light in air, in kilometres per second, as the questions
   print it, and in metres per second. *)
let light_km = 300000
let light_m = 300000000

(* A sine from a search, as a fraction. *)
let sine_found what = function Some sine -> fraction_near ~most:2000 sine | None -> failwith ("the light is reflected whole, for " ^ what)

(* The slowness of a material whose light goes at a speed, in a unit that
   keeps the numbers near 1. *)
let slowness_of_speed speed = 100000.0 /. worth speed

(* A mistaken sine, which is listed where it is below 1. *)
let a_sine value = if less value one then Some value else None

(* ---- Price 1 ---------------------------------------------------------------- *)

let speed_sentence = "Light travels at [`#`] kilometres per second in air. Find its speed in a material of refractive index [`@`], in kilometres per second."

let work_speed ~light ~index =
  let right = of_int (speed_in ~light ~index) in
  if right = of_int light then failwith read_off;
  (right, [ ("index_multiplied", Some (times (of_int light) index)) ])

let examine_speed prompt =
  match read speed_sentence prompt with
  | [ light; index ] ->
      note "speed_in_material: speed in air" (show light);
      note "speed_in_material: index" (show index);
      work_speed ~light:(whole "the speed in air" light) ~index
  | _ -> failwith "two fields were expected"

let index_sentence =
  "Light travels at [`#`] kilometres per second in air. In a liquid it travels at [`#`] kilometres per second. Find the refractive index of the liquid."

(* How many times as long light takes over a kilometre in the liquid as in
   air. *)
let work_index ~light ~slow =
  if slow < 1 || slow >= light then failwith "the light does not go more slowly in the liquid";
  let kilometre = one in
  let in_liquid = time_over ~distance:kilometre ~speed:(of_int slow) and in_air = time_over ~distance:kilometre ~speed:(of_int light) in
  (over in_liquid in_air, [ ("ratio_inverted", Some (over in_air in_liquid)) ])

let examine_index prompt =
  match read index_sentence prompt with
  | [ light; slow ] ->
      let slow = whole "the speed" slow in
      note "index_from_speed: speed in air" (show light);
      if slow mod 5000 <> 0 || slow < 120000 || slow > 250000 then failwith "the speed in the liquid is not a multiple of 5000 from 120000 to 250000";
      note_number "index_from_speed: speed in the liquid" slow;
      work_index ~light:(whole "the speed in air" light) ~slow
  | _ -> failwith "two fields were expected"

let entering_sentence =
  "Light passes from air into a material of refractive index [`@`]. The sine of the angle of incidence is [`@`]. Find the sine of the angle of refraction."

let work_entering ~index ~incidence =
  let right = sine_found "light from air" (refract ~slow_from:1.0 ~slow_into:(worth index) (worth incidence)) in
  if right = incidence then failwith read_off;
  (right, [ ("index_multiplied", a_sine (times incidence index)) ])

let examine_entering prompt =
  match read entering_sentence prompt with
  | [ index; incidence ] ->
      note "refracted_sine: index" (show index);
      note_number "refracted_sine: tenths" (in_tenths incidence);
      note "refracted_sine: index and tenths" (pair_name (show index) (string_of_int (in_tenths incidence)));
      work_entering ~index ~incidence
  | _ -> failwith "two fields were expected"

(* The two wordings of the pool, for each liquid. *)
let pool_sentences =
  List.concat_map
    (fun (liquid, _) ->
      let opening = Printf.sprintf "A pool is filled with %s, whose refractive index is [`@`]. Seen from straight above, " liquid in
      [ (("apparent_depth", liquid), opening ^ "how deep does the pool seem to be, if it is [`#`] centimetres deep? Give the answer in centimetres.");
        (("real_depth", liquid), opening ^ "the pool seems to be [`#`] centimetres deep. How deep is it, in centimetres?") ])
    liquids

(* A depth that a search has found, as a fraction. *)
let depth_found depth = fraction_near ~most:100 depth

let work_apparent ~index ~deep =
  let right = depth_found (seeming_depth [ (worth deep, worth index) ]) in
  if right = deep then failwith read_off;
  ignore (whole "the depth the pool seems to have" right);
  (right, [ ("index_multiplied", Some (times deep index)) ])

let work_real ~index ~seems =
  let right = depth_found (real_depth ~index:(worth index) (worth seems)) in
  if right = seems then failwith read_off;
  ignore (whole "the depth of the pool" right);
  (right, [ ("index_divided", Some (over seems index)) ])

let examine_pool k prompt =
  let (wording, liquid), numbers = one_wording pool_sentences prompt in
  if wording <> k then failwith "the wording is that of the other kind";
  match numbers with
  | [ index; depth ] ->
      note (k ^ ": liquid") (pair_name liquid (show index));
      let ((right, _) as found) = if k = "apparent_depth" then work_apparent ~index ~deep:depth else work_real ~index ~seems:depth in
      (* the depth the pool has, over the numerator of its index *)
      let deep = if k = "apparent_depth" then depth else right in
      let steps = whole "the depth over the numerator of the index" (over deep (of_int index.top)) in
      note_number (k ^ ": depth over the numerator of the index") steps;
      note (k ^ ": liquid and depth over the numerator of the index") (pair_name liquid (string_of_int steps));
      found
  | _ -> failwith "two fields were expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

let sines_sentence =
  "Light passes from air into a block of a clear material. The sine of the angle of incidence is [`@`] and the sine of the angle of refraction is [`@`]. Find the refractive index of the material."

let index_out_of_range = "the index is not from 6/5 to 5/2"

let work_sines ~incidence ~refracted =
  let right = fraction_near ~most:100 (slowness_between ~incidence:(worth incidence) ~refraction:(worth refracted)) in
  if less right (fraction 6 5) || less (fraction 5 2) right then turn_away index_out_of_range;
  (right, [ ("ratio_inverted", Some (over refracted incidence)) ])

let examine_sines prompt =
  match read sines_sentence prompt with
  | [ incidence; refracted ] ->
      let pair = pair_name (string_of_int (in_tenths incidence)) (string_of_int (in_tenths refracted)) in
      note "index_from_sines: tenths of the two sines" pair;
      work_sines ~incidence ~refracted
  | _ -> failwith "two fields were expected"

let critical_sentences =
  [ ("critical_into_air", "Light travels inside a material of refractive index [`@`] towards its boundary with air. Find the sine of the critical angle.");
    ( "critical_between",
      "Light travels inside a material of refractive index [`@`] towards its boundary with a material of refractive index [`@`]. Find the sine of the critical angle." )
  ]

let no_critical_angle = "the other material is not the faster, and there is no critical angle"

(* The critical sine, which must be that above which no light crosses. *)
let critical_of ~inside ~outside =
  match critical_sine ~slow_inside:(worth inside) ~slow_outside:(worth outside) with
  | None -> None
  | Some sine ->
      let below = refract ~slow_from:(worth inside) ~slow_into:(worth outside) (sine *. 0.999) in
      let above = if sine *. 1.001 < 1.0 then refract ~slow_from:(worth inside) ~slow_into:(worth outside) (sine *. 1.001) else None in
      if below = None || above <> None then failwith "light is not reflected whole just above the critical angle alone";
      Some (fraction_near ~most:2000 sine)

let work_critical ~inside ~outside =
  match critical_of ~inside ~outside with
  | None -> turn_away no_critical_angle
  | Some right -> (
      match critical_of ~inside ~outside:one with
      | None -> failwith "no critical angle into air"
      | Some into_air -> (right, [ ("air_assumed", Some into_air) ]))

let examine_critical k prompt =
  let wording, numbers = one_wording critical_sentences prompt in
  if wording <> k then failwith "the wording is that of the other kind";
  match numbers with
  | [ inside ] ->
      note "critical_into_air: index" (show inside);
      work_critical ~inside ~outside:one
  | [ inside; outside ] ->
      note "critical_between: indices" (pair_name (show inside) (show outside));
      work_critical ~inside ~outside
  | _ -> failwith "one or two fields were expected"

let between_sentence =
  "Light passes from a material of refractive index [`@`] into a material of refractive index [`@`]. The sine of the angle of incidence is [`@`]. Find the sine of the angle of refraction."

let same_material = "the two materials are the same"
let reflected_whole = "the light is reflected whole, or goes along the boundary"

(* Light from a material of one slowness into another, which must cross and
   not go along the boundary. *)
let crossing_sine ~slow_from ~slow_into incidence =
  if slow_from = slow_into then turn_away same_material;
  (match critical_sine ~slow_inside:slow_from ~slow_outside:slow_into with
   | Some sine when not (less incidence (fraction_near ~most:2000 sine)) -> turn_away reflected_whole
   | _ -> ());
  let right = sine_found "light between two materials" (refract ~slow_from ~slow_into (worth incidence)) in
  if right = incidence then failwith read_off;
  right

let work_between ~first ~second ~incidence =
  let right = crossing_sine ~slow_from:(worth first) ~slow_into:(worth second) incidence in
  (* the light let go the other way, and let come from air *)
  let back = times incidence (over second first) in
  let from_air = sine_found "light from air" (refract ~slow_from:1.0 ~slow_into:(worth second) (worth incidence)) in
  (right, [ ("ratio_inverted", a_sine back); ("air_assumed", Some from_air) ])

let examine_between prompt =
  match read between_sentence prompt with
  | [ first; second; incidence ] ->
      note "sine_between: indices" (pair_name (show first) (show second));
      note_number "sine_between: tenths" (in_tenths incidence);
      work_between ~first ~second ~incidence
  | _ -> failwith "three fields were expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

let fibre_sentence =
  "Light travels at [`#`] metres per second in air. An optical fibre [`#`] metres long has a refractive index of [`@`]. How much longer does light take to pass along the fibre than to cover the same distance in air? Give the answer in nanoseconds."

let nanoseconds_in_a_second = 1_000_000_000

let work_fibre ~light ~long ~index =
  let speed = of_int (speed_in ~light ~index) in
  let nanoseconds seconds = times seconds (of_int nanoseconds_in_a_second) in
  let in_fibre = nanoseconds (time_over ~distance:(of_int long) ~speed) and in_air = nanoseconds (time_over ~distance:(of_int long) ~speed:(of_int light)) in
  let right = minus in_fibre in_air in
  (right, [ ("whole_time_given", Some in_fibre); ("air_time_given", Some in_air) ])

let examine_fibre prompt =
  match read fibre_sentence prompt with
  | [ light; long; index ] ->
      let long = whole "the length" long in
      note "time_lost: speed in air" (show light);
      if long mod 3 <> 0 || long < 3 || long > 60 then failwith "the fibre is not a multiple of 3 metres from 3 to 60";
      note "time_lost: index" (show index);
      note_number "time_lost: length" long;
      note "time_lost: index and length" (pair_name (show index) (string_of_int long));
      let found = work_fibre ~light:(whole "the speed in air" light) ~long ~index in
      if comes_right found "air_time_given" then note "time_lost: air_time_given comes to the right answer with the index" (show index);
      found
  | _ -> failwith "three fields were expected"

(* The wordings of the tank, for each glass and each liquid. *)
let layers_sentences =
  List.concat_map
    (fun (glass, _) ->
      List.map
        (fun (liquid, _) ->
          ( (glass, liquid),
            Printf.sprintf
              "A flat block of %s [`#`] centimetres thick, of refractive index [`@`], lies on the bottom of a tank. Above it the tank holds %s [`#`] centimetres deep, of refractive index [`@`]. Seen from straight above, how far below the surface does the bottom of the tank seem to be? Give the answer in centimetres."
              glass liquid ))
        liquids)
    glasses

let too_near = "one_index is within 1% of the answer"
let depth_printed = "the answer is one of the two depths printed"

let work_layers ~upper ~upper_deep ~lower ~lower_deep =
  let layers lower = [ (worth upper_deep, worth upper); (worth lower_deep, worth lower) ] in
  let right = depth_found (seeming_depth (layers lower)) in
  ignore (whole "the depth the bottom seems to have" right);
  (* each layer by itself seems to be a whole number of centimetres deep *)
  ignore (whole "the depth the liquid seems to have" (depth_found (seeming_depth [ (worth upper_deep, worth upper) ])));
  ignore (whole "the depth the block seems to have" (depth_found (seeming_depth [ (worth lower_deep, worth lower) ])));
  if right = upper_deep || right = lower_deep then turn_away depth_printed;
  let unchanged = plus (depth_found (seeming_depth [ (worth upper_deep, worth upper) ])) lower_deep in
  let one_index = depth_found (seeming_depth (layers upper)) in
  if one_index <> right && not (told_apart ~whole:false (worth right) (worth one_index)) then turn_away too_near;
  (right, [ ("lower_layer_unchanged", Some unchanged); ("one_index", Some one_index) ])

let examine_layers prompt =
  let (glass, liquid), numbers = one_wording layers_sentences prompt in
  match numbers with
  | [ lower_deep; lower; upper_deep; upper ] ->
      note "two_layers: glass" (pair_name glass (show lower));
      note "two_layers: liquid" (pair_name liquid (show upper));
      note "two_layers: glass and liquid" (pair_name glass liquid);
      let thickness = whole "the thickness over the numerator of the index" (over lower_deep (of_int lower.top)) in
      let deep = whole "the depth over the numerator of the index" (over upper_deep (of_int upper.top)) in
      note_number "two_layers: block over the numerator of its index" thickness;
      note_number "two_layers: liquid over the numerator of its index" deep;
      note "two_layers: liquid and block over the numerators" (pair_name (string_of_int deep) (string_of_int thickness));
      let found = work_layers ~upper ~upper_deep ~lower ~lower_deep in
      if comes_right found "one_index" then note "two_layers: one_index comes to the right answer with" (pair_name glass liquid);
      found
  | _ -> failwith "four fields were expected"

let speeds_sentence =
  "Light travels at [`#`] kilometres per second in one material and at [`#`] kilometres per second in another. It passes from the first material into the second, and the sine of the angle of incidence is [`@`]. Find the sine of the angle of refraction."

let work_speeds ~first ~second ~incidence =
  let right = crossing_sine ~slow_from:(slowness_of_speed first) ~slow_into:(slowness_of_speed second) incidence in
  (* the light let go the other way *)
  let back = times incidence (over first second) in
  (right, [ ("ratio_inverted", a_sine back) ])

let examine_speeds prompt =
  match read speeds_sentence prompt with
  | [ first; second; incidence ] ->
      note "sine_from_speeds: speeds" (pair_name (show first) (show second));
      note_number "sine_from_speeds: tenths" (in_tenths incidence);
      work_speeds ~first ~second ~incidence
  | _ -> failwith "three fields were expected"

(* The right answer of a question and what each mistake that bears on it
   makes of it, found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match
    match kind q with
    | "speed_in_material" -> examine_speed prompt
    | "index_from_speed" -> examine_index prompt
    | "refracted_sine" -> examine_entering prompt
    | ("apparent_depth" | "real_depth") as k -> examine_pool k prompt
    | "index_from_sines" -> examine_sines prompt
    | ("critical_into_air" | "critical_between") as k -> examine_critical k prompt
    | "sine_between" -> examine_between prompt
    | "time_lost" -> examine_fibre prompt
    | "two_layers" -> examine_layers prompt
    | "sine_from_speeds" -> examine_speeds prompt
    | k -> failwith ("unknown kind " ^ k)
  with
  | found -> found
  | exception Turned_away reason -> failwith ("this is asked although " ^ reason)

(* ---- Every combination of numbers ------------------------------------------- *)

(* Every combination of numbers of each kind, as a working that gives the
   right answer and the mistakes, or turns the combination away. The names
   of the materials are no numbers. *)
let combinations () =
  let each list rest = List.concat_map rest list in
  let speed_of index = of_int (speed_in ~light:light_km ~index) in
  let pool work = each liquids (fun (_, index) -> each (ints 2 30) (fun steps -> [ (fun () -> work index steps) ])) in
  [ ("speed_in_material", each indices_offered (fun index -> [ (fun () -> work_speed ~light:light_km ~index) ]));
    ("index_from_speed", each (by 5000 24 50) (fun slow -> [ (fun () -> work_index ~light:light_km ~slow) ]));
    ("refracted_sine", each indices_offered (fun index -> each tenths (fun incidence -> [ (fun () -> work_entering ~index ~incidence) ])));
    ("apparent_depth", pool (fun index steps -> work_apparent ~index ~deep:(of_int (index.top * steps))));
    ("real_depth", pool (fun index steps -> work_real ~index ~seems:(of_int (index.bottom * steps))));
    ( "index_from_sines",
      each (ints 2 9) (fun i -> each (ints 1 8) (fun r -> [ (fun () -> work_sines ~incidence:(fraction i 10) ~refracted:(fraction r 10)) ])) );
    ("critical_into_air", each indices_offered (fun inside -> [ (fun () -> work_critical ~inside ~outside:one) ]));
    ("critical_between", each indices_offered (fun inside -> each indices_offered (fun outside -> [ (fun () -> work_critical ~inside ~outside) ])));
    ( "sine_between",
      each indices_offered (fun first ->
          each indices_offered (fun second -> each tenths (fun incidence -> [ (fun () -> work_between ~first ~second ~incidence) ]))) );
    ( "time_lost",
      each indices_offered (fun index -> each (by 3 1 20) (fun long -> [ (fun () -> work_fibre ~light:light_m ~long ~index) ])) );
    ( "two_layers",
      each liquids (fun (_, upper) ->
          each glasses (fun (_, lower) ->
              each (ints 1 10) (fun deep ->
                  each (ints 1 10) (fun thick ->
                      [ (fun () ->
                          work_layers ~upper ~upper_deep:(of_int (upper.top * deep)) ~lower ~lower_deep:(of_int (lower.top * thick))) ])))) );
    ( "sine_from_speeds",
      each indices_offered (fun first ->
          each indices_offered (fun second ->
              each tenths (fun incidence -> [ (fun () -> work_speeds ~first:(speed_of first) ~second:(speed_of second) ~incidence) ]))) ) ]

(* How many combinations of each kind are asked and how many are turned
   away, and on how many of those asked each mistake that bears on the kind
   is listed. *)
let combinations_counted =
  [ ("speed_in_material", (12, 0, [ 12 ])); ("index_from_speed", (27, 0, [ 27 ])); ("refracted_sine", (108, 0, [ 66 ]));
    ("apparent_depth", (87, 0, [ 87 ])); ("real_depth", (87, 0, [ 87 ])); ("index_from_sines", (20, 44, [ 20 ]));
    ("critical_into_air", (12, 0, [ 0 ])); ("critical_between", (66, 78, [ 66 ])); ("sine_between", (1060, 236, [ 932; 1060 ]));
    ("time_lost", (240, 0, [ 240; 220 ])); ("two_layers", (804, 96, [ 804; 714 ])); ("sine_from_speeds", (1060, 236, [ 932 ])) ]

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
  let near a b = Float.abs (a -. b) < 1e-9 in
  List.iter (fun text -> expect ("this number should be refused: " ^ text) (refused (fun () -> integer text))) [ "01"; ""; "+3"; "-0"; "-3"; "3 "; "3.0"; "x" ];
  expect "a number is read" (integer "36" = 36 && integer "0" = 0);
  expect "a number in LaTeX is read" (latex_number "\\frac{3}{4}" = fraction 3 4 && latex_number "12" = of_int 12 && latex_number "\\frac{15}{8}" = fraction 15 8);
  List.iter
    (fun text -> expect ("this LaTeX number should be refused: " ^ text) (refused (fun () -> latex_number text)))
    [ "\\frac{6}{8}"; "\\frac{3}{1}"; "\\frac{3}{0}"; "\\frac{03}{4}"; "3/4"; "\\frac{3}{4}x"; "\\frac{-3}{4}"; "" ];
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
  expect "the fraction near a number"
    (fraction_near ~most:2000 (1.0 /. 3.0) = fraction 1 3
    && fraction_near ~most:2000 (144.0 /. 175.0) = fraction 144 175
    && fraction_near ~most:2000 (1199.0 /. 1200.0) = fraction 1199 1200
    && fraction_near ~most:10 7.0 = of_int 7
    && refused (fun () -> fraction_near ~most:100 (144.0 /. 175.0))
    && refused (fun () -> fraction_near ~most:10 0.123)
    && refused (fun () -> fraction_near ~most:3000 0.5));
  expect "the whole numbers between two" (ints 3 6 = [ 3; 4; 5; 6 ] && ints 4 4 = [ 4 ] && by 3 1 3 = [ 3; 6; 9 ]);
  expect "tenths" (in_tenths (fraction 3 10) = 3 && in_tenths (fraction 1 2) = 5 && refused (fun () -> in_tenths (fraction 1 3)) && List.length tenths = 9);
  expect "a mistaken sine" (a_sine (fraction 9 10) = Some (fraction 9 10) && a_sine one = None && a_sine (fraction 6 5) = None);
  (* speeds: light goes at 225000 kilometres per second in water and at
     200000 in crown glass *)
  expect "the speed in water and in glass"
    (speed_in ~light:300000 ~index:(fraction 4 3) = 225000
    && speed_in ~light:300000 ~index:(fraction 3 2) = 200000
    && speed_in ~light:300000 ~index:(of_int 2) = 150000
    && speed_in ~light:300000000 ~index:(fraction 12 7) = 175000000);
  expect "a speed that is no whole number is refused"
    (refused (fun () -> speed_in ~light:300000 ~index:(fraction 7 3)) && refused (fun () -> speed_in ~light:300000 ~index:one));
  expect "every index offered gives a whole speed" (List.for_all (fun index -> not (refused (fun () -> speed_in ~light:300000 ~index))) indices_offered);
  expect "a time over a distance" (time_over ~distance:(of_int 3) ~speed:(of_int 200000000) = fraction 3 200000000);
  (* the quickest way: from air into crown glass at a sine of 1/2, the sine
     of the angle of refraction is 1/3; from water into air at 3/5 it is
     4/5; from glass into air beyond 2/3 the light is reflected whole *)
  let sine_of = function Some sine -> sine | None -> -1.0 in
  expect "where light crosses"
    (near (crossing ~slow_above:1.0 ~slow_below:1.0 { x = -1.0; y = 1.0 } { x = 3.0; y = -1.0 }) 1.0
    && near (crossing ~slow_above:1.0 ~slow_below:1.0 { x = -2.0; y = 2.0 } { x = 2.0; y = -2.0 }) 0.0);
  expect "light from air into crown glass" (near (sine_of (refract_now ~slow_from:1.0 ~slow_into:1.5 0.5)) (1.0 /. 3.0));
  expect "light from water into air" (near (sine_of (refract_now ~slow_from:(4.0 /. 3.0) ~slow_into:1.0 0.6)) 0.8);
  expect "light from glass into water" (near (sine_of (refract_now ~slow_from:1.5 ~slow_into:(4.0 /. 3.0) 0.4)) 0.45);
  expect "light in one material goes straight on" (near (sine_of (refract_now ~slow_from:1.5 ~slow_into:1.5 0.7)) 0.7);
  expect "light from glass into air beyond the critical angle" (refract_now ~slow_from:1.5 ~slow_into:1.0 0.7 = None);
  expect "a sine of incidence that is not one is refused"
    (refused (fun () -> refract_now ~slow_from:1.0 ~slow_into:1.5 0.0) && refused (fun () -> refract_now ~slow_from:1.0 ~slow_into:1.5 1.0));
  expect "the refractions are kept" (refract ~slow_from:1.0 ~slow_into:1.5 0.5 = refract ~slow_from:1.0 ~slow_into:1.5 0.5 && Hashtbl.mem refracted_before (1.0, 1.5, 0.5));
  expect "an index from two sines" (near (slowness_between ~incidence:0.5 ~refraction:(1.0 /. 3.0)) 1.5 && near (slowness_between ~incidence:0.8 ~refraction:0.6) (4.0 /. 3.0));
  expect "sines that no index joins are refused" (refused (fun () -> slowness_between ~incidence:0.9 ~refraction:0.001));
  expect "the critical angle of glass and of water"
    (near (sine_of (critical_sine ~slow_inside:1.5 ~slow_outside:1.0)) (2.0 /. 3.0)
    && near (sine_of (critical_sine ~slow_inside:(4.0 /. 3.0) ~slow_outside:1.0)) 0.75
    && near (sine_of (critical_sine ~slow_inside:1.5 ~slow_outside:(4.0 /. 3.0))) (8.0 /. 9.0));
  expect "no critical angle into a slower material or the same one"
    (critical_sine ~slow_inside:1.0 ~slow_outside:1.5 = None && critical_sine ~slow_inside:1.5 ~slow_outside:1.5 = None);
  (* depths: a pool of water 4 metres deep seems 3 metres deep; on 3
     centimetres of crown glass under 4 of water the bottom seems 5 deep *)
  expect "a pool of water" (near (seeming_depth [ (400.0, 4.0 /. 3.0) ]) 300.0 && near (real_depth ~index:(4.0 /. 3.0) 300.0) 400.0);
  expect "two layers" (near (seeming_depth [ (4.0, 4.0 /. 3.0); (3.0, 1.5) ]) 5.0 && near (seeming_depth [ (4.0, 1.0); (3.0, 1.0) ]) 7.0);
  (* the forms, on questions whose answers are known *)
  expect "the speed in water"
    (work_speed ~light:300000 ~index:(fraction 4 3) = (of_int 225000, [ ("index_multiplied", some 400000) ]));
  expect "a liquid in which light goes at 200000"
    (work_index ~light:300000 ~slow:200000 = (fraction 3 2, [ ("ratio_inverted", Some (fraction 2 3)) ])
    && work_index ~light:300000 ~slow:150000 = (of_int 2, [ ("ratio_inverted", Some (fraction 1 2)) ]));
  expect "a liquid in which light goes no more slowly is refused" (refused (fun () -> work_index ~light:300000 ~slow:300000));
  expect "light from air into crown glass, as a question"
    (work_entering ~index:(fraction 3 2) ~incidence:(fraction 1 2) = (fraction 1 3, [ ("index_multiplied", Some (fraction 3 4)) ])
    && work_entering ~index:(of_int 2) ~incidence:(fraction 1 2) = (fraction 1 4, [ ("index_multiplied", None) ])
    && work_entering ~index:(fraction 5 2) ~incidence:(fraction 9 10) = (fraction 9 25, [ ("index_multiplied", None) ]));
  expect "a pool of water, as a question"
    (work_apparent ~index:(fraction 4 3) ~deep:(of_int 400) = (of_int 300, [ ("index_multiplied", Some (fraction 1600 3)) ])
    && work_real ~index:(fraction 4 3) ~seems:(of_int 300) = (of_int 400, [ ("index_divided", some 225) ]));
  expect "a pool whose depth seems no whole number is refused" (refused (fun () -> work_apparent ~index:(fraction 4 3) ~deep:(of_int 10)));
  expect "an index from two sines, as a question"
    (work_sines ~incidence:(fraction 1 2) ~refracted:(fraction 1 3) = (fraction 3 2, [ ("ratio_inverted", Some (fraction 2 3)) ])
    && work_sines ~incidence:(fraction 4 5) ~refracted:(fraction 2 5) = (of_int 2, [ ("ratio_inverted", Some (fraction 1 2)) ]));
  expect "an index out of the range is turned away"
    (turned index_out_of_range (fun () -> work_sines ~incidence:(fraction 9 10) ~refracted:(fraction 1 10))
    && turned index_out_of_range (fun () -> work_sines ~incidence:(fraction 1 2) ~refracted:(fraction 1 2)));
  expect "the critical angle of glass, as a question"
    (work_critical ~inside:(fraction 3 2) ~outside:one = (fraction 2 3, [ ("air_assumed", Some (fraction 2 3)) ])
    && work_critical ~inside:(fraction 3 2) ~outside:(fraction 4 3) = (fraction 8 9, [ ("air_assumed", Some (fraction 2 3)) ]));
  expect "no critical angle is turned away"
    (turned no_critical_angle (fun () -> work_critical ~inside:(fraction 4 3) ~outside:(fraction 3 2))
    && turned no_critical_angle (fun () -> work_critical ~inside:(fraction 4 3) ~outside:(fraction 4 3)));
  expect "light from glass into water, as a question"
    (work_between ~first:(fraction 3 2) ~second:(fraction 4 3) ~incidence:(fraction 2 5)
    = (fraction 9 20, [ ("ratio_inverted", Some (fraction 16 45)); ("air_assumed", Some (fraction 3 10)) ]));
  expect "light between two materials that goes back above a sine of 1"
    (work_between ~first:(fraction 6 5) ~second:(fraction 5 2) ~incidence:(fraction 1 2)
    = (fraction 6 25, [ ("ratio_inverted", None); ("air_assumed", Some (fraction 1 5)) ]));
  expect "light that would be reflected whole is turned away"
    (turned reflected_whole (fun () -> work_between ~first:(of_int 2) ~second:(fraction 6 5) ~incidence:(fraction 7 10))
    && turned reflected_whole (fun () -> work_between ~first:(of_int 2) ~second:(fraction 8 5) ~incidence:(fraction 4 5))
    && turned same_material (fun () -> work_between ~first:(of_int 2) ~second:(of_int 2) ~incidence:(fraction 1 10)));
  expect "a fibre of crown glass 3 metres long"
    (work_fibre ~light:300000000 ~long:3 ~index:(fraction 3 2) = (of_int 5, [ ("whole_time_given", some 15); ("air_time_given", some 10) ])
    && work_fibre ~light:300000000 ~long:30 ~index:(fraction 5 3) = (fraction 200 3, [ ("whole_time_given", Some (fraction 500 3)); ("air_time_given", some 100) ])
    && comes_right (work_fibre ~light:300000000 ~long:6 ~index:(of_int 2)) "air_time_given");
  expect "water on crown glass"
    (work_layers ~upper:(fraction 4 3) ~upper_deep:(of_int 8) ~lower:(fraction 3 2) ~lower_deep:(of_int 30)
    = (of_int 26, [ ("lower_layer_unchanged", some 36); ("one_index", Some (fraction 57 2)) ]));
  expect "a sugar solution on dense flint glass"
    (work_layers ~upper:(fraction 7 5) ~upper_deep:(of_int 14) ~lower:(fraction 5 3) ~lower_deep:(of_int 5)
    = (of_int 13, [ ("lower_layer_unchanged", some 15); ("one_index", Some (fraction 95 7)) ]));
  expect "glycerine on crown glass"
    (comes_right (work_layers ~upper:(fraction 3 2) ~upper_deep:(of_int 9) ~lower:(fraction 3 2) ~lower_deep:(of_int 6)) "one_index");
  expect "one_index too near is turned away"
    (turned too_near (fun () -> work_layers ~upper:(fraction 4 3) ~upper_deep:(of_int 40) ~lower:(fraction 3 2) ~lower_deep:(of_int 3)));
  expect "light from glass into water, by the speeds"
    (work_speeds ~first:(of_int 200000) ~second:(of_int 225000) ~incidence:(fraction 2 5) = (fraction 9 20, [ ("ratio_inverted", Some (fraction 16 45)) ]));
  expect "light that would be reflected whole, by the speeds, is turned away"
    (turned reflected_whole (fun () -> work_speeds ~first:(of_int 150000) ~second:(of_int 250000) ~incidence:(fraction 3 5)));
  expect "mistakes that share a value"
    (sharing one [ ("a", Some (of_int 2)); ("b", None); ("c", Some (of_int 2)) ] = Some ("a", "c", of_int 2)
    && sharing one [ ("a", Some one); ("b", Some one); ("c", Some (of_int 2)) ] = None
    && sharing one [ ("a", None); ("b", None) ] = None
    && listed_of one [ ("a", Some one); ("b", None); ("c", Some (of_int 2)) ] = [ ("c", of_int 2) ]);
  (* reading *)
  expect "the fields of a sentence" (read "a [`#`] b [`@`] c [`@`]?" "a [`3`] b [`\\frac{3}{4}`] c [`12`]?" = [ of_int 3; fraction 3 4; of_int 12 ]);
  List.iter
    (fun prompt -> expect ("this sentence should be refused: " ^ prompt) (refused (fun () -> read "a [`#`] b [`@`] c." prompt)))
    [ "a [`3`] b [`1`] c"; "a [`3`] b [`2`] c.."; "a [`3`] b [`x`] c."; " a [`3`] b [`2`] c."; "a [`-3`] b [`2`] c."; "a [`3`] b [`2`] cx";
      "a [`3`] b [`1/2`] c."; "a [`3`] b [`2.5`] c."; "a [`\\frac{1}{2}`] b [`2`] c."; "a [`3`] b [`\\frac{2}{4}`] c." ];
  expect "one wording of several"
    (one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "b [`7`]." = ("that", [ of_int 7 ])
    && refused (fun () -> one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "c [`7`].")
    && refused (fun () -> one_wording [ ("this", "a [`#`]."); ("that", "a [`#`].") ] "a [`7`].")
    && List.length pool_sentences = 6 && List.length layers_sentences = 9 && List.length critical_sentences = 2);
  expect "a plural after the number 1"
    (one_before_a_unit "It is [`1`] centimetres deep."
    && one_before_a_unit "[`1`] metres long"
    && (not (one_before_a_unit "[`11`] metres and [`21`] centimetres"))
    && not (one_before_a_unit "nothing"));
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
let questions_at = function 1 -> 5000 | 2 -> 5000 | _ -> 6000
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ("ratio_inverted", "turns the ratio over"); ("index_multiplied", "multiplies by the refractive index, where it is to be divided by");
    ("index_divided", "divides by the refractive index, where it is to be multiplied by"); ("air_assumed", "takes the other material to be air");
    ("whole_time_given", "gives the whole time that the light takes in the fibre, not the time it loses");
    ("air_time_given", "gives the time that the light would take in air, not the time it loses");
    ("lower_layer_unchanged", "leaves the thickness of the block as it is"); ("one_index", "uses the refractive index of the liquid for the block too") ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* The kinds, their prices, the mistakes that bear on them, and the type of
   their answers (a whole number, a fraction below 1 that is not whole, or a
   number that is whole in some questions and a fraction in others). Every
   answer is positive. *)
type shape = Whole | Fraction | Whole_or_fraction

let kinds =
  [ ("speed_in_material", 1, [ "index_multiplied" ], Whole); ("index_from_speed", 1, [ "ratio_inverted" ], Whole_or_fraction);
    ("refracted_sine", 1, [ "index_multiplied" ], Fraction); ("apparent_depth", 1, [ "index_multiplied" ], Whole);
    ("real_depth", 1, [ "index_divided" ], Whole); ("index_from_sines", 2, [ "ratio_inverted" ], Whole_or_fraction);
    ("critical_into_air", 2, [ "air_assumed" ], Fraction); ("critical_between", 2, [ "air_assumed" ], Fraction);
    ("sine_between", 2, [ "ratio_inverted"; "air_assumed" ], Fraction); ("time_lost", 3, [ "whole_time_given"; "air_time_given" ], Whole_or_fraction);
    ("two_layers", 3, [ "lower_layer_unchanged"; "one_index" ], Whole); ("sine_from_speeds", 3, [ "ratio_inverted" ], Fraction) ]

(* A mistake that bears on a kind but always comes to its right answer. *)
let never_listed = [ ("critical_into_air", "air_assumed") ]

let lookup k = List.find_opt (fun (name, _, _, _) -> name = k) kinds

(* The members of a list that are in another, in the order of the first. *)
let those_of all some = List.filter (fun name -> List.mem name some) all

(* The mistakes that some question of a kind has listed. *)
let listed : (string * string, unit) Hashtbl.t = Hashtbl.create 64

let examine k p (q : Rhema_engine.question) =
  let bearing, shape = match lookup k with Some (_, _, bearing, shape) -> (bearing, shape) | None -> ([], Whole) in
  if one_before_a_unit p then fail (Printf.sprintf "%s: a unit is in the plural after the number 1, in %S" k p);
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
  if List.length said <> 8 then fail "the header speaks of eight mistakes";
  if List.length kinds <> 12 then fail "twelve kinds are expected";
  let base = load_file "refraction.rhm" in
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
     where it always comes to the right answer *)
  List.iter
    (fun (k, _, bearing, _) ->
      List.iter
        (fun name ->
          let ever = Hashtbl.mem listed (k, name) in
          if List.mem (k, name) never_listed then (if ever then fail (Printf.sprintf "%s: a question lists the mistake %s" k name))
          else if not ever then fail (Printf.sprintf "%s: no question lists the mistake %s" k name))
        bearing)
    kinds;
  List.iter
    (fun name -> if not (List.exists (fun (_, _, bearing, _) -> List.mem name bearing) kinds) then fail ("a mistake that bears on no kind: " ^ name))
    declared_order;
  (* Every choice the grammar offers is taken at least once, and no other. *)
  let alone values = List.map string_of_int values in
  let shown = List.map show indices_offered in
  let pairs firsts seconds allowed =
    List.concat_map (fun a -> List.filter_map (fun b -> if allowed a b then Some (pair_name a b) else None) seconds) firsts
  in
  let any _ _ = true in
  let different a b = a <> b in
  let named list = List.map (fun (name, index) -> pair_name name (show index)) list in
  let sorts =
    List.filter_map
      (fun (k, _, _, shape) -> if shape = Whole_or_fraction then Some (k ^ ": the answer is", [ "a whole number"; "a fraction" ]) else None)
      kinds
  in
  let pool k =
    [ (k ^ ": liquid", named liquids); (k ^ ": depth over the numerator of the index", alone (ints 2 30));
      (k ^ ": liquid and depth over the numerator of the index", pairs (List.map fst liquids) (alone (ints 2 30)) any) ]
  in
  (* the pairs of tenths whose ratio is from 6/5 to 5/2 *)
  let in_range i r = 5 * i >= 6 * r && 2 * i <= 5 * r in
  let sine_pairs = List.concat_map (fun i -> List.filter_map (fun r -> if in_range i r then Some (pair_name (string_of_int i) (string_of_int r)) else None) (ints 1 8)) (ints 2 9) in
  let falling = List.concat_map (fun a -> List.filter_map (fun b -> if less b a then Some (pair_name (show a) (show b)) else None) indices_offered) indices_offered in
  let speeds = List.map (fun index -> show (of_int (speed_in ~light:light_km ~index))) indices_offered in
  let choices =
    [ ("speed_in_material: speed in air", alone [ light_km ]); ("speed_in_material: index", shown); ("index_from_speed: speed in air", alone [ light_km ]);
      ("index_from_speed: speed in the liquid", alone (by 5000 24 50)); ("refracted_sine: index", shown); ("refracted_sine: tenths", alone (ints 1 9));
      ("refracted_sine: index and tenths", pairs shown (alone (ints 1 9)) any) ]
    @ pool "apparent_depth" @ pool "real_depth"
    @ [ ("index_from_sines: tenths of the two sines", sine_pairs); ("critical_into_air: index", shown); ("critical_between: indices", falling);
        ("sine_between: indices", pairs shown shown different); ("sine_between: tenths", alone (ints 1 9)); ("time_lost: speed in air", alone [ light_m ]);
        ("time_lost: index", shown); ("time_lost: length", alone (by 3 1 20)); ("time_lost: index and length", pairs shown (alone (by 3 1 20)) any);
        ("time_lost: air_time_given comes to the right answer with the index", [ "2" ]); ("two_layers: glass", named glasses);
        ("two_layers: liquid", named liquids); ("two_layers: glass and liquid", pairs (List.map fst glasses) (List.map fst liquids) any);
        ("two_layers: block over the numerator of its index", alone (ints 1 10)); ("two_layers: liquid over the numerator of its index", alone (ints 1 10));
        ("two_layers: liquid and block over the numerators", pairs (alone (ints 1 10)) (alone (ints 1 10)) any);
        ("two_layers: one_index comes to the right answer with", [ pair_name "crown glass" "glycerine" ]);
        ("sine_from_speeds: speeds", pairs speeds speeds different); ("sine_from_speeds: tenths", alone (ints 1 9)) ]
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
  if !failures = 0 then print_endline "Rhema refraction tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d refraction test(s) failed." !failures);
    exit 1
  end
