(* Independent checks for waves.rhm. Nothing here uses the grammar's
   formulas. Every question is matched against the whole sentence of its
   form, each number in the sentence is read from its place, and the answer
   is found again from what a wave is, in exact fractions wherever that can
   be done:

   - a travelling wave is a row of crests, a spacing apart, that all move
     at one speed. Its frequency is the number of crests that pass a point
     in a second, counted here one by one, and its period the time from one
     crest's passing to the next;
   - a standing wave has a node or an antinode every quarter of a wave,
     turn and turn about. It fits a string or a pipe where the right thing
     stands at each end: a node at a fixed or closed end, an antinode at an
     open one. The patterns that fit are listed by the number of quarter
     waves they hold, 1, 2, 3 and so on, and the note of each is the
     frequency of the travelling wave of its wavelength;
   - a pulse of sound and a listener are two things that move steadily
     along a line, and the pulse is heard when it has closed the gap.

   Form by form:

   - wave_speed: the crests pass evenly, so a period is the stated part of
     a second, and in it every crest comes to where the one before it was:
     the speed is one spacing in one period. The wave of that speed is then
     seen to send the stated number of crests past a point in a second, the
     last just as the second ends, a slower one fewer, and a faster one to
     have its last crest pass early. The mistake divided_for_multiplied
     divides the frequency by the wavelength.
   - wave_frequency: the crests of the wave of that speed and spacing are
     counted as they pass a point in one second; the last must pass just as
     the second ends. The mistake multiplied_for_divided multiplies the two
     printed numbers and ratio_inverted divides the wavelength by the speed.
   - wave_length: in one second the crest that was at the point has gone
     on by the speed, and the stated number of crests have followed it
     evenly, so that distance holds as many spacings; the wave is then
     counted as before, and a longer or a shorter spacing is seen not to
     do. The mistakes multiply the two printed numbers, and divide the
     frequency by the speed. The promises of these three kinds: the
     frequency is 2 to 50, the wavelength one of seven (never 1 metre,
     where the speed would be the number of the frequency), and the
     frequency is never the number of the wavelength.
   - speed_from_period: a crest goes one spacing in one period; the wave
     of that speed is then seen to have the stated period at a point. The
     mistakes multiply the two printed numbers, and divide the period by
     the distance between the crests. The promises: the period is one of
     six, the crests are 2 to 12 metres apart, and the two numbers differ.
   - echo_distance: the pulse covers the same ground twice, so the cliff
     is half as far as the pulse goes in the time; the pulse is then
     followed out and back and seen to return at the stated time, sooner
     from a nearer cliff and later from a further one. The mistake
     return_trip_forgotten gives all that the pulse covers. The promises:
     the time is 1 to 12 half seconds, the speed 340 in air and 1500 in
     sea water.
   - string_harmonic: the standing waves with a node at each end are
     listed, and the note asked for is the one in that place of the list.
     The mistake two_forgotten puts as many whole waves on the string as
     the pattern has half waves, fundamental_given gives the first note of
     the list (and is not listed where the first is asked), and
     centimetres_kept lists the notes of a string as many metres long as
     this one has centimetres. The promises: the four lengths, and a speed
     that is a multiple of 20.
   - open_pipe, closed_pipe: the standing waves with an antinode at each
     end, or with a node at one end and an antinode at the other, are
     listed, and the first is the lowest note. The mistake other_pipe_rule
     gives the lowest note of the other pipe, and length_as_wavelength the
     note of a wave as long as the pipe. The promise: the eight lengths,
     for each of which both notes are whole.
   - beating_note: the two notes are added as two turning arrows, the
     loudness of the sum is followed through one second, and the times it
     swells are counted. The string is the one whole number of hertz, on
     the stated side of the fork, that beats so many times with it. The
     mistake wrong_side gives the one on the other side, and beats_doubled
     the note twice as far from the fork. The promise: the six forks.
   - wavelength_in_medium: the light is a travelling wave in air, of any
     speed; its crests enter the glass as often as they arrive, and there
     they go the index times as slowly, so each is so far on when the next
     enters. Two speeds of light must give the same. The mistake
     index_multiplied lets the light go the index times as fast. The
     promises: the four indices, and a wavelength that is a multiple of 20.
   - inverse_square: the power that crosses the sphere through the first
     place is the intensity there times the area of that sphere, and the
     same power crosses the sphere through the second place; two stand-ins
     for pi must give the same. The mistake inverse_linear multiplies by
     the ratio of the distances, not by its square, and
     grows_with_distance by the square of the ratio turned over. The
     promises: one distance is 2 to 5 times the other.
   - moving_siren: the siren sends a pulse every period from where it
     then is, each pulse is followed to the listener, and the note heard is
     1 over the time between two arrivals, the same for six pulses and for
     two distances. The mistake direction_reversed moves the siren the
     other way, and observer_formula lets the siren stand and moves the
     listener, whose meetings with the pulses are timed in the same way.
     The promises: the six notes and the five speeds, for which the answers
     for a siren that moves and for a listener who moves are more than 1%
     apart (at 20 metres per second they would not be).
   - resonance_speed: the air in the tube has a node at the bottom and an
     antinode a little above the top. For each speed of sound the
     correction is taken that makes the first printed length the shortest
     at which a pattern fits, the next length at which one fits is found
     from the list of patterns, and the speed is the one, of the whole
     numbers below 1000, at which that is the second printed length. The
     mistake difference_as_wavelength takes the difference of the lengths
     for a wavelength, and first_length_only four times the first length.
     The promises: the speed is 320 to 360, a quarter of a wave 10, 25 or
     50 centimetres, and the correction 1 or 2 centimetres.
   - lowest_from_neighbours: the notes of the resonator are listed as
     multiples of its lowest; each pair of neighbours in the list is tried:
     the lowest note that puts the lower printed note in the first place of
     the pair must put the higher in the second. One pair does. The mistake
     neighbours_rule_confused divides the difference of the two notes by
     the step between neighbours of the other resonator's list. The
     promises: the lowest note is 20 to 120 in tens, and the lower printed
     note is the second to the fifth of the list.

   Every answer is a positive whole number or fraction: whole in the kinds
   that the table below marks so, and of both sorts in the others.

   Besides the answers: the mistakes that bear on a question are listed, in
   the order of their declarations, each with the value found here,
   described in the words of the header's list, and far enough from the
   right answer for WeBWorK's grading (one part in a thousand) not to take
   it for right: more than 1% away, or, where the right answer is a whole
   number, which the engine has graded more tightly, a different number
   more than 0.2% away below 1000; a mistake that comes to the right answer
   is left out, and no other. That is seen on the questions generated and,
   before them, on every combination of numbers that the grammar offers,
   2135 in all, which are set and worked out here. Each of the nineteen
   mistakes is listed on some question of each kind it bears on. Each kind
   appears at its price alone and spends its budget; a budget outside 1..3
   gives no question; the budget the grammar sets itself is the middle
   price; no unit is in the plural after a 1; and the numbers each form is
   asked with are exactly those the grammar offers, none missing and none
   more: for the forms of fewer than a hundred questions, every one of
   them comes up. The ranges and the descriptions are the only things taken
   from the grammar. The weights are not looked at.

   The working of this file is itself tried first: the fractions, the
   reading of a sentence, and the waves against textbook exercises whose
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
let minus a b = fraction ((a.top * b.bottom) - (b.top * a.bottom)) (a.bottom * b.bottom)
let times a b = fraction (a.top * b.top) (a.bottom * b.bottom)
let over a b = fraction (a.top * b.bottom) (a.bottom * b.top)
let opposite a = minus nothing a
let positive a = a.top > 0
let less a b = positive (minus b a)
let size_of a = if a.top < 0 then opposite a else a
let is_whole a = a.bottom = 1
let worth a = float_of_int a.top /. float_of_int a.bottom
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom

(* The whole number that a fraction is. *)
let whole_of what a = if is_whole a then a.top else failwith (Printf.sprintf "%s is %s, not a whole number" what (show a))

(* ---- Things that move steadily ---------------------------------------------- *)

(* How far a thing goes at a speed in a time, and how long it takes over a
   distance: what a speed is. *)
let covered ~speed time = times speed time

let time_over ~speed distance =
  if not (positive speed) then failwith "a thing that does not move covers no distance";
  over distance speed

(* The places of a grid, after one end and before the other, at which a
   quantity is exactly nothing. Between two neighbouring places of the grid
   it must not change its sign unseen. *)
let zeros_on_grid quantity ~after ~before ~step =
  if not (positive step) then failwith "a step that is not positive";
  let rec go x previous found =
    if not (less x before) then List.rev found
    else begin
      let sign = compare (quantity x).top 0 in
      (match previous with Some earlier when earlier * sign < 0 -> failwith "the quantity passes nothing between two places of the grid" | _ -> ());
      go (plus x step) (Some sign) (if sign = 0 then x :: found else found)
    end
  in
  go (plus after step) None []

(* ---- A travelling wave ------------------------------------------------------- *)

(* A row of crests, a spacing apart, that all move at one speed. *)
type wave = { speed : fraction; spacing : fraction }

let travelling ~speed ~spacing =
  if not (positive speed && positive spacing) then failwith "a wave must move, and its crests must be apart";
  { speed; spacing }

(* When the crest that is so many crests behind a point at the start
   reaches the point. *)
let passing wave behind = time_over ~speed:wave.speed (times (of_int behind) wave.spacing)

(* The crests that pass a point during a time, counted one by one (the one
   that is at the point as the time starts is not counted, one that arrives
   as it ends is), and whether the last arrives just as the time ends. *)
let crests_passing wave ~during =
  let rec count so_far =
    if so_far > 100000 then failwith "too many crests to count";
    if less during (passing wave (so_far + 1)) then so_far else count (so_far + 1)
  in
  let counted = count 0 in
  (counted, counted > 0 && passing wave counted = during)

(* The frequency of a wave whose crests pass a whole number of times in a
   second: that number. *)
let frequency_of wave =
  match crests_passing wave ~during:one with
  | counted, true -> counted
  | _ -> failwith "the crests do not pass a whole number of times in a second"

(* The period of a wave at a point: the time from one crest to the next. *)
let period_of wave = minus (passing wave 2) (passing wave 1)

(* The frequency of any wave, whole or not: 1 over its period. *)
let frequency_from ~speed ~wavelength = over one (period_of (travelling ~speed ~spacing:wavelength))

(* The speed at which a crest goes one spacing in one period, the period
   being 1 over the frequency. *)
let speed_with ~frequency ~spacing = over spacing (over one frequency)

(* The speed of the wave of which so many crests, so far apart, pass a
   point in a second. They pass evenly, so the period is that part of a
   second, and in one period every crest comes to where the one before it
   was. The wave found is then counted; a slower one must let fewer crests
   pass, and a faster one must have its last crest pass early. *)
let speed_of_wave ~frequency ~spacing =
  if frequency < 1 then failwith "a wave of no frequency";
  let speed = speed_with ~frequency:(of_int frequency) ~spacing in
  let wave = travelling ~speed ~spacing in
  if frequency_of wave <> frequency then failwith "the wave found does not let the stated crests pass in a second";
  if times (period_of wave) (of_int frequency) <> one then failwith "the periods of the wave found do not fill a second";
  let nudge = fraction 1 1000 in
  (match
     (crests_passing (travelling ~speed:(minus speed nudge) ~spacing) ~during:one, crests_passing (travelling ~speed:(plus speed nudge) ~spacing) ~during:one)
   with
   | (fewer, _), (as_many, false) when fewer = frequency - 1 && as_many = frequency -> ()
   | _ -> failwith "another speed lets as many crests pass in a second");
  speed

(* The spacing of the crests of a wave of a speed of which so many pass a
   point in a second. In that second the crest that was at the point goes
   on by the speed, and the crests that follow it evenly, the last of them
   just at the point, divide that distance into as many spacings. The wave
   is then counted; a longer spacing must let fewer crests pass, and a
   shorter one must have the last crest pass early. *)
let spacing_of_wave ~speed ~frequency =
  if frequency < 1 then failwith "a wave of no frequency";
  let spacing = over (covered ~speed one) (of_int frequency) in
  if frequency_of (travelling ~speed ~spacing) <> frequency then failwith "the wave found does not let the stated crests pass in a second";
  let nudge = over spacing (of_int 1000) in
  (match
     (crests_passing (travelling ~speed ~spacing:(plus spacing nudge)) ~during:one, crests_passing (travelling ~speed ~spacing:(minus spacing nudge)) ~during:one)
   with
   | (fewer, _), (as_many, false) when fewer = frequency - 1 && as_many = frequency -> ()
   | _ -> failwith "another spacing lets as many crests pass in a second");
  spacing

(* The speed of the wave whose crests are so far apart and at a point of
   which the water goes up and down once in the period: a crest goes one
   spacing in one period. The wave found must have that period. *)
let speed_from_period ~period ~spacing =
  if not (positive period) then failwith "a period that is not positive";
  let speed = over spacing period in
  if period_of (travelling ~speed ~spacing) <> period then failwith "the wave found has another period";
  speed

(* ---- An echo ------------------------------------------------------------------ *)

(* When the echo is heard from a thing so far away: the pulse is followed
   there, and back. *)
let echo_after ~speed ~distance = plus (time_over ~speed distance) (time_over ~speed distance)

(* How far away the thing is whose echo is heard after a time. The pulse
   covers the same ground twice, so it is half as far as the pulse goes in
   the time. The pulse is then followed there and back; from a nearer thing
   it must be back sooner, from a further one later. *)
let distance_of_echo ~speed ~after =
  if not (positive after) then failwith "an echo that takes no time";
  let distance = over (covered ~speed after) (of_int 2) in
  if echo_after ~speed ~distance <> after then failwith "the echo from the place found is not heard at the stated time";
  let step = fraction 1 7 in
  if not (less (echo_after ~speed ~distance:(minus distance step)) after && less after (echo_after ~speed ~distance:(plus distance step))) then
    failwith "another place gives its echo at the stated time";
  distance

(* ---- Standing waves ------------------------------------------------------------ *)

(* What stands at a place of a standing wave: a node, where nothing moves,
   or an antinode, where the movement is greatest. A quarter of a wave
   further on stands the other. *)
type stands = Node | Antinode

let a_quarter_on = function Node -> Antinode | Antinode -> Node
let rec stands_after quarters from = if quarters <= 0 then from else stands_after (quarters - 1) (a_quarter_on from)

(* A string or a pipe, by what must stand at its two ends: a node at a
   fixed or a closed end, an antinode at an open one. *)
type resonator = { near : stands; far : stands }

let string_fixed = { near = Node; far = Node }
let open_pipe = { near = Antinode; far = Antinode }
let closed_pipe = { near = Node; far = Antinode }

(* The standing waves that fit a resonator, by the number of quarter waves
   that they hold: the first so many, from the longest wave down. *)
let fitting resonator count =
  let rec go quarters found left =
    if left <= 0 then List.rev found
    else if stands_after quarters resonator.near = resonator.far then go (quarters + 1) (quarters :: found) (left - 1)
    else go (quarters + 1) found left
  in
  go 1 [] count

(* The wavelength of the pattern that holds so many quarter waves in a
   length. *)
let wavelength_with ~length quarters = over (times (of_int 4) length) (of_int quarters)

(* The notes of a resonator of a length, on or in which waves go at a
   speed: the first so many, from the lowest up. *)
let notes resonator ~speed ~length count = List.map (fun quarters -> frequency_from ~speed ~wavelength:(wavelength_with ~length quarters)) (fitting resonator count)

(* The notes of a resonator as multiples of its lowest note, whatever its
   length and the speed. *)
let multiples resonator count =
  let with_notes = function lowest :: _ as all -> List.map (fun note -> over note lowest) all | [] -> failwith "no notes" in
  let found = with_notes (notes resonator ~speed:(of_int 7) ~length:(of_int 3) count) in
  if with_notes (notes resonator ~speed:one ~length:(fraction 5 2) count) <> found then failwith "the multiples depend on the length or on the speed";
  found

(* The pairs of neighbours of a list. *)
let rec neighbours = function a :: (b :: _ as rest) -> (a, b) :: neighbours rest | _ -> []

(* The step between two neighbouring notes of a resonator, in lowest notes:
   the same all along the list. *)
let step_of resonator =
  match List.map (fun (a, b) -> minus b a) (neighbours (multiples resonator 12)) with
  | step :: others ->
      if List.exists (fun other -> other <> step) others then failwith "the notes are not evenly apart";
      step
  | [] -> failwith "no notes"

(* The lowest note of the resonator that sounds at two notes and at none
   between them, and the place of the lower of the two in the list of its
   notes. Each pair of neighbours of the list is tried: the lowest note that
   puts the lower note in the first place of the pair must put the higher
   one in the second. *)
let lowest_of_neighbours resonator ~lower ~higher =
  if not (less lower higher) then failwith "the two notes are not in their order";
  let found =
    List.filter_map
      (fun (place, (first, second)) ->
        let lowest = over lower first in
        if times lowest second = higher then Some (lowest, place) else None)
      (List.mapi (fun n pair -> (n + 1, pair)) (neighbours (multiples resonator 60)))
  in
  match found with
  | [ (lowest, place) ] ->
      (* the rule of this resonator says the same *)
      if over (minus higher lower) (step_of resonator) <> lowest then failwith "the difference of the two notes does not agree with the lowest note found";
      (lowest, place)
  | [] -> failwith "no lowest note makes the two notes neighbours"
  | _ -> failwith "more than one lowest note makes the two notes neighbours"

(* ---- Beats ---------------------------------------------------------------------- *)

(* Two notes of the same strength sounded together, each a turning arrow of
   length 1: the square of the length of their sum, which is the loudness,
   is followed through one second in steps, and the times that it rises
   through half of its greatest value, 4, are counted. The number of steps
   is odd, so that no step falls where the loudness is just at that half. *)
let steps_in_a_second = 4001
let beats_counted : (int * int, int) Hashtbl.t = Hashtbl.create 512

let beats_between first second =
  match Hashtbl.find_opt beats_counted (first, second) with
  | Some counted -> counted
  | None ->
      let loudness step =
        let time = float_of_int step /. float_of_int steps_in_a_second in
        let turned frequency = 2.0 *. Float.pi *. float_of_int frequency *. time in
        let across = cos (turned first) +. cos (turned second) and up = sin (turned first) +. sin (turned second) in
        (across *. across) +. (up *. up)
      in
      let counted = ref 0 and before = ref (loudness 0) in
      for step = 1 to steps_in_a_second do
        let now = loudness step in
        if !before < 2.0 && now >= 2.0 then incr counted;
        before := now
      done;
      Hashtbl.replace beats_counted (first, second) !counted;
      !counted

(* The whole numbers of hertz near a fork, on one side of it, that pass a
   test: there must be just one. *)
let one_note_near fork ~higher test =
  let reach = 25 in
  match List.filter (fun note -> note > 0 && (note > fork) = higher && note <> fork && test note) (ints (fork - reach) (fork + reach)) with
  | [ note ] -> note
  | [] -> failwith "no note near the fork does"
  | _ -> failwith "more than one note near the fork does"

(* The note, on one side of a fork, that beats so many times a second with
   it. *)
let note_beating fork ~beats ~higher = one_note_near fork ~higher (fun note -> beats_between fork note = beats)

(* ---- Light in glass ------------------------------------------------------------- *)

(* The wavelength in a medium of light that has a wavelength in air, where
   it goes at some speed, and that goes so many times as slowly (or as
   fast) in the medium. The crests enter the medium as often as they arrive,
   one in each period, and each is as far on as it goes in a period when the
   next enters. The wave in the medium must have the period of the wave in
   air. *)
let wavelength_inside ~light ~in_air ~slower_by =
  let period = period_of (travelling ~speed:light ~spacing:in_air) in
  let inside = over light slower_by in
  let spacing = covered ~speed:inside period in
  if period_of (travelling ~speed:inside ~spacing) <> period then failwith "the light changes its frequency in the glass";
  spacing

(* The same whatever the speed of light is taken to be. *)
let wavelength_in_glass ~in_air ~slower_by =
  let found = wavelength_inside ~light:(of_int 299792458) ~in_air ~slower_by in
  if wavelength_inside ~light:(of_int 3) ~in_air ~slower_by <> found then failwith "the wavelength in the glass depends on the speed of light";
  found

(* ---- Loudness ------------------------------------------------------------------- *)

(* The area of a sphere, with a number in the place of pi. *)
let sphere ~pi radius = times (times (of_int 4) pi) (times radius radius)

(* The intensity at a distance from a small source, from the intensity at
   another distance: the power that crosses the sphere through the first
   place crosses the sphere through the second. Two numbers in the place of
   pi must give the same. *)
let intensity_at ~from ~intensity ~at =
  let with_pi pi =
    let power = times intensity (sphere ~pi from) in
    over power (sphere ~pi at)
  in
  let found = with_pi (fraction 22 7) in
  if with_pi (fraction 355 113) <> found then failwith "the intensity depends on the value of pi";
  found

(* ---- A siren and a listener ------------------------------------------------------ *)

(* A thing that moves steadily along a line: where it is at the time 0, and
   its velocity. *)
type motion = { start : fraction; velocity : fraction }

let at_rest start = { start; velocity = nothing }
let place motion time = plus motion.start (times motion.velocity time)

(* When a pulse of sound, sent at a time from where the source then is, is
   heard by the listener. The pulse sets out towards the listener, and the
   gap between the two closes at the speed of the pulse less the velocity
   of the listener; the two are then seen to be in one place. *)
let heard_at ~sound ~source ~listener sent =
  let from = place source sent and ahead = place listener sent in
  if from = ahead then failwith "the source is at the listener";
  let towards = if less from ahead then sound else opposite sound in
  let after = over (minus ahead from) (minus towards listener.velocity) in
  if not (positive after) then failwith "the pulse never reaches the listener";
  let time = plus sent after in
  if plus from (times towards after) <> place listener time then failwith "the pulse and the listener are not in one place";
  time

(* The note that the listener hears: the source sends a pulse in every one
   of its periods, and the note is 1 over the time between two arrivals,
   which must be the same for six pulses. *)
let note_heard ~sound ~source ~listener ~frequency =
  let period = over one frequency in
  let arrivals = List.map (fun pulse -> heard_at ~sound ~source ~listener (times (of_int pulse) period)) (ints 0 5) in
  match List.map (fun (earlier, later) -> minus later earlier) (neighbours arrivals) with
  | gap :: others ->
      if List.exists (fun other -> other <> gap) others then failwith "the pulses do not arrive evenly";
      if not (positive gap) then failwith "the pulses arrive out of their order";
      over one gap
  | [] -> failwith "no pulses"

(* Which of the two moves. *)
type mover = Siren | Listener

(* The note heard from a siren when one of the two moves at a speed along
   the line that joins them, so that they come nearer or go apart. The
   siren is behind the listener on the line. Two distances must give the
   same. *)
let siren_heard ~sound ~frequency ~speed ~nearer mover =
  let from distance =
    let forward = if nearer then speed else opposite speed in
    match mover with
    | Siren -> note_heard ~sound ~source:{ start = opposite distance; velocity = forward } ~listener:(at_rest nothing) ~frequency
    | Listener -> note_heard ~sound ~source:(at_rest (opposite distance)) ~listener:{ start = nothing; velocity = opposite forward } ~frequency
  in
  let found = from (of_int 1000) in
  if from (of_int 2500) <> found then failwith "the note heard depends on how far the siren is";
  found

(* ---- A tube that resonates -------------------------------------------------------- *)

(* The lengths of a tube, closed at the bottom, at which the air in it
   sounds to a wave: the pattern has a node at the bottom and an antinode
   the correction above the open top, so the tube is that much shorter than
   the patterns that fit. The first so many, from the shortest. *)
let loud_lengths ~wavelength ~correction count =
  List.map (fun quarters -> minus (times (of_int quarters) (over wavelength (of_int 4))) correction) (fitting closed_pipe count)

let speeds_found : (fraction * fraction * fraction, fraction * fraction) Hashtbl.t = Hashtbl.create 64

(* The speed of sound for which a tube sounds to a fork at a first length,
   and next at a second, and the correction for the open end. For each
   speed the correction is taken that makes the first length the shortest
   at which the air sounds; the second length at which it then sounds is
   found from the patterns, and the speed is the one, of the whole numbers
   below 1000, at which that is the second length stated. *)
let speed_in_tube ~frequency ~first ~second =
  let key = (frequency, first, second) in
  match Hashtbl.find_opt speeds_found key with
  | Some found -> found
  | None ->
      if not (positive first && less first second) then failwith "the two lengths are not in their order";
      let correction_at speed = minus (over (over speed frequency) (of_int 4)) first in
      let beyond speed =
        match loud_lengths ~wavelength:(over speed frequency) ~correction:(correction_at speed) 2 with
        | [ shortest; next ] ->
            if shortest <> first then failwith "the correction does not make the first length the shortest";
            minus next second
        | _ -> failwith "two lengths were expected"
      in
      let found =
        match zeros_on_grid beyond ~after:nothing ~before:(of_int 1000) ~step:one with
        | [ speed ] ->
            let correction = correction_at speed in
            if not (positive correction) then failwith "the antinode is not above the top of the tube";
            (speed, correction)
        | [] -> failwith "no whole speed below 1000 makes the tube sound at the two lengths"
        | _ -> failwith "more than one speed makes the tube sound at the two lengths"
      in
      Hashtbl.replace speeds_found key found;
      found

(* ---- Units ----------------------------------------------------------------------- *)

let metres_of_centimetres centimetres = over centimetres (of_int 100)
let centimetres_of_metres metres = times metres (of_int 100)

(* ---- What the grammar offers ------------------------------------------------------ *)

let frequencies_offered = ints 2 50
let wavelengths_offered = [ fraction 1 2; fraction 3 2; of_int 2; fraction 5 2; of_int 3; of_int 4; of_int 5 ]
let periods_offered = [ fraction 1 10; fraction 1 5; fraction 1 4; fraction 1 2; of_int 2; of_int 4 ]
let crests_offered = ints 2 12
let half_seconds_offered = ints 1 12
let media_offered = [ ("air", 340); ("sea water", 1500) ]
let string_lengths_offered = [ 50; 80; 100; 125 ]
let string_speeds_offered = List.map (fun n -> 20 * n) (ints 5 20)
let harmonics_offered = ints 1 4
let pipe_lengths_offered = [ 10; 17; 20; 25; 34; 50; 85; 170 ]
let forks_offered = [ 256; 288; 320; 384; 440; 512 ]
let beats_offered = ints 2 8
let indices_offered = [ fraction 4 3; fraction 3 2; fraction 5 3; of_int 2 ]
let light_offered = List.map (fun n -> 20 * n) (ints 20 35)
let ratios_offered = ints 2 5
let nearer_offered = ints 1 6
let weaker_offered = ints 1 9
let sirens_offered = [ 200; 300; 400; 500; 600; 800 ]
let siren_speeds_offered = [ 40; 60; 80; 100; 170 ]
let quarters_offered = [ 10; 25; 50 ]
let tube_speeds_offered = [ 320; 330; 340; 350; 360 ]
let corrections_offered = [ 1; 2 ]
let lowest_offered = List.map (fun n -> 10 * n) (ints 2 12)
let places_offered = ints 2 5
let speed_of_sound = 340

(* The names of the questions of the small forms, each by its numbers. *)
let period_name period crests = Printf.sprintf "%s and %d" (show period) crests
let echo_name medium half_seconds = Printf.sprintf "%s and %d" medium half_seconds
let side_name higher = if higher then "higher" else "lower"
let beats_name fork beats higher = Printf.sprintf "%d, %d and %s" fork beats (side_name higher)
let glass_name index in_air = Printf.sprintf "%s and %d" (show index) in_air
let way_name nearer = if nearer then "towards" else "away from"
let siren_name frequency speed nearer = Printf.sprintf "%d, %d and %s" frequency speed (way_name nearer)
let tube_name quarter speed correction = Printf.sprintf "%d, %d and %d" quarter speed correction
let resonator_name pipe = if pipe then "pipe" else "string"
let neighbours_name pipe lowest place = Printf.sprintf "%s, %d and %d" (resonator_name pipe) lowest place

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

(* A sentence is written here with # where a whole number stands, with @
   where a number stands as LaTeX writes it, and with ~ where the s of a
   plural stands or does not. The fields of a prompt that is the sentence
   from end to end, as they are written. *)
let read sentence prompt =
  let buffer = Buffer.create 256 and fields = ref 0 in
  let literal = Buffer.create 64 in
  let flush () =
    Buffer.add_string buffer (Str.quote (Buffer.contents literal));
    Buffer.clear literal
  in
  let field pattern =
    flush ();
    incr fields;
    Buffer.add_string buffer pattern
  in
  String.iter
    (fun c ->
      match c with
      | '#' -> field "\\([0-9]+\\)"
      | '@' -> field "\\([0-9]+\\|\\\\frac{[0-9]+}{[0-9]+}\\)"
      | '~' -> field "\\(s?\\)"
      | c -> Buffer.add_char literal c)
    sentence;
  flush ();
  if Str.string_match (Str.regexp (Buffer.contents buffer)) prompt 0 && Str.match_end () = String.length prompt then
    List.init !fields (fun n -> Str.matched_group (n + 1) prompt)
  else failwith "the wording is not the expected one"

(* The one of several wordings that a prompt has, by its name, and its
   fields. *)
let one_wording wordings prompt =
  match
    List.filter_map (fun (name, sentence) -> match read sentence prompt with found -> Some (name, found) | exception Failure _ -> None) wordings
  with
  | [ found ] -> found
  | _ -> failwith "the wording is not one of those expected"

(* A unit is in the plural after every number but 1. *)
let plural_after number plural what =
  if (plural = "s") <> (number <> "1") then failwith (Printf.sprintf "%s %s%s is not English" number what plural)

(* Whether a text has a 1 before a unit that is in the plural. *)
let one_before_a_unit =
  let pattern = Str.regexp (Str.quote "[`1`] " ^ "\\(metres\\|seconds\\|centimetres\\|nanometres\\|microwatts\\|beats\\)") in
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

(* More than one hundredth of the first apart, exactly. *)
let more_than_a_hundredth_apart a b = less (over (size_of a) (of_int 100)) (size_of (minus a b))

(* ---- Price 1 ---------------------------------------------------------------- *)

(* What a question of the first form states, and what it asks for. *)
type asked = Speed_of of int * fraction | Frequency_of of fraction * fraction | Spacing_of of fraction * int

(* The right answer and what each mistake that bears on the question makes
   of it. *)
let solve_wave = function
  | Speed_of (frequency, spacing) -> (speed_of_wave ~frequency ~spacing, [ ("divided_for_multiplied", over (of_int frequency) spacing) ])
  | Frequency_of (speed, spacing) ->
      ( of_int (frequency_of (travelling ~speed ~spacing)),
        [ ("multiplied_for_divided", times speed spacing); (* the ratio the right way up is the speed over the wavelength *) ("ratio_inverted", over spacing speed) ] )
  | Spacing_of (speed, frequency) ->
      ( spacing_of_wave ~speed ~frequency,
        [ ("multiplied_for_divided", times speed (of_int frequency)); (* the ratio the right way up is the speed over the frequency *)
          ("ratio_inverted", over (of_int frequency) speed) ] )

let wave_sentences =
  [ ("wave_speed", "A wave on a rope has a frequency of [`#`] hertz and a wavelength of [`@`] metres. Find its speed, in metres per second.");
    ("wave_frequency", "A wave travels along a rope at [`@`] metre~ per second with a wavelength of [`@`] metres. Find its frequency, in hertz.");
    ("wave_length", "A wave travels along a rope at [`@`] metre~ per second with a frequency of [`#`] hertz. Find its wavelength, in metres.") ]

let examine_wave k prompt =
  let asked, fields = one_wording wave_sentences prompt in
  if asked <> k then failwith "the wording is that of another kind";
  let stated =
    match (k, fields) with
    | "wave_speed", [ frequency; spacing ] -> Speed_of (integer frequency, latex_number spacing)
    | "wave_frequency", [ speed; plural; spacing ] ->
        plural_after speed plural "metre";
        if speed = "1" then note "wave_frequency: the speed is" "1 metre per second";
        Frequency_of (latex_number speed, latex_number spacing)
    | "wave_length", [ speed; plural; frequency ] ->
        plural_after speed plural "metre";
        if speed = "1" then note "wave_length: the speed is" "1 metre per second";
        Spacing_of (latex_number speed, integer frequency)
    | _ -> failwith "other fields were expected"
  in
  let right, slips = solve_wave stated in
  let frequency, spacing =
    match stated with
    | Speed_of (frequency, spacing) -> (frequency, spacing)
    | Frequency_of (_, spacing) -> (whole_of "the frequency" right, spacing)
    | Spacing_of (_, frequency) -> (frequency, right)
  in
  if spacing = one then failwith "the wavelength is 1 metre, and the speed is the number of the frequency";
  if of_int frequency = spacing then failwith "the frequency is the number of the wavelength";
  note_number (k ^ ": frequency") frequency;
  note (k ^ ": wavelength") (show spacing);
  (right, slips)

let solve_period ~period ~crests =
  let spacing = of_int crests in
  (speed_from_period ~period ~spacing, [ ("multiplied_for_divided", times spacing period); ("ratio_inverted", over period spacing) ])

let period_sentence =
  "Every point of a water wave moves up and down once in [`@`] seconds, and its crests are [`#`] metres apart. Find the speed of the wave, in metres per second."

let examine_period prompt =
  match read period_sentence prompt with
  | [ period; crests ] ->
      let period = latex_number period and crests = integer crests in
      if period = of_int crests then failwith "the period is the number of the distance between the crests";
      note "speed_from_period: period and distance between crests" (period_name period crests);
      solve_period ~period ~crests
  | _ -> failwith "two fields were expected"

let solve_echo ~speed ~after =
  let speed = of_int speed in
  let all_the_way = covered ~speed after in
  (* the place that the sound reaches in the time, with no way back *)
  if time_over ~speed all_the_way <> after then failwith "the sound does not reach that far in the time";
  (distance_of_echo ~speed ~after, [ ("return_trip_forgotten", all_the_way) ])

let echo_sentences =
  [ ( "air",
      "Take the speed of sound in air to be [`#`] metres per second. A walker claps and hears the echo from a cliff [`@`] second~ later. How far away is the cliff, in metres?"
    );
    ( "sea water",
      "Sound travels at [`#`] metres per second in sea water. A ship sends a sound straight down and hears the echo from the sea bed [`@`] second~ later. How deep is the sea there, in metres?"
    ) ]

let examine_echo prompt =
  match one_wording echo_sentences prompt with
  | medium, [ speed; time; plural ] ->
      plural_after time plural "second";
      let speed = integer speed and after = latex_number time in
      if List.assoc medium media_offered <> speed then failwith (Printf.sprintf "sound does not go at %d metres per second in %s" speed medium);
      note "echo_distance: medium and half seconds" (echo_name medium (whole_of "the number of half seconds" (times after (of_int 2))));
      solve_echo ~speed ~after
  | _ -> failwith "three fields were expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

let solve_string ~centimetres ~speed ~harmonic =
  let speed = of_int speed in
  let nth_note length = List.nth (notes string_fixed ~speed ~length harmonic) (harmonic - 1) in
  let length = metres_of_centimetres (of_int centimetres) in
  let quarters = List.nth (fitting string_fixed harmonic) (harmonic - 1) in
  if quarters mod 2 <> 0 then failwith "a pattern with a node at each end holds half waves";
  let half_waves = quarters / 2 in
  ( nth_note length,
    [ (* as many whole waves on the string as the pattern has half waves *)
      ("two_forgotten", frequency_from ~speed ~wavelength:(over length (of_int half_waves)));
      ("fundamental_given", List.hd (notes string_fixed ~speed ~length 1));
      (* a string as many metres long as this one has centimetres *)
      ("centimetres_kept", nth_note (of_int centimetres)) ] )

let harmonic_words = [ (1, "lowest note"); (2, "second harmonic"); (3, "third harmonic"); (4, "fourth harmonic") ]

let string_sentences =
  List.map
    (fun (harmonic, words) ->
      ( string_of_int harmonic,
        "A string [`#`] centimetres long is fixed at both ends, and waves run along it at [`#`] metres per second. Find the frequency of its " ^ words ^ ", in hertz." ))
    harmonic_words

let examine_string prompt =
  match one_wording string_sentences prompt with
  | harmonic, [ centimetres; speed ] ->
      let harmonic = integer harmonic and centimetres = integer centimetres and speed = integer speed in
      note_number "string_harmonic: length" centimetres;
      note_number "string_harmonic: speed" speed;
      note_number "string_harmonic: harmonic" harmonic;
      solve_string ~centimetres ~speed ~harmonic
  | _ -> failwith "two fields were expected"

let solve_pipe ~sound ~centimetres ~closed =
  let speed = of_int sound and length = metres_of_centimetres (of_int centimetres) in
  let lowest pipe = List.hd (notes pipe ~speed ~length 1) in
  let this, other = if closed then (closed_pipe, open_pipe) else (open_pipe, closed_pipe) in
  (lowest this, [ ("other_pipe_rule", lowest other); ("length_as_wavelength", frequency_from ~speed ~wavelength:length) ])

let sound_said = "Take the speed of sound in air to be [`#`] metres per second. "

let pipe_sentences =
  List.map
    (fun (name, ends) -> (name, sound_said ^ "An organ pipe [`#`] centimetres long is " ^ ends ^ ". Find the frequency of its lowest note, in hertz."))
    [ ("open_pipe", "open at both ends"); ("closed_pipe", "closed at one end and open at the other") ]

(* The speed of sound that a sentence states is the one of the header. *)
let sound_of text =
  let sound = integer text in
  if sound <> speed_of_sound then failwith (Printf.sprintf "the speed of sound is said to be %d metres per second" sound);
  sound

let examine_pipe k prompt =
  match one_wording pipe_sentences prompt with
  | asked, [ sound; centimetres ] ->
      if asked <> k then failwith "the wording is that of the other kind";
      let centimetres = integer centimetres in
      note_number (k ^ ": length") centimetres;
      solve_pipe ~sound:(sound_of sound) ~centimetres ~closed:(k = "closed_pipe")
  | _ -> failwith "two fields were expected"

let solve_beats ~fork ~beats ~higher =
  ( of_int (note_beating fork ~beats ~higher),
    [ ("wrong_side", of_int (note_beating fork ~beats ~higher:(not higher)));
      (* the note of which half the difference from the fork is the number of beats *)
      ("beats_doubled", of_int (one_note_near fork ~higher (fun note -> abs (note - fork) = 2 * beats))) ] )

let beats_sentences =
  List.map
    (fun side ->
      ( side,
        "A tuning fork of [`#`] hertz is sounded together with a string, and [`#`] beats are heard every second. The string sounds the " ^ side
        ^ " of the two notes. Find the frequency of the string, in hertz." ))
    [ "lower"; "higher" ]

let examine_beats prompt =
  match one_wording beats_sentences prompt with
  | side, [ fork; beats ] ->
      let fork = integer fork and beats = integer beats and higher = side = "higher" in
      note "beating_note: fork, beats and side" (beats_name fork beats higher);
      solve_beats ~fork ~beats ~higher
  | _ -> failwith "two fields were expected"

let solve_glass ~in_air ~index =
  let in_air = of_int in_air in
  (* light that went the index times as fast in the glass: 1 over the index
     times as slowly *)
  (wavelength_in_glass ~in_air ~slower_by:index, [ ("index_multiplied", wavelength_in_glass ~in_air ~slower_by:(over one index)) ])

let glass_sentence =
  "Light with a wavelength of [`#`] nanometres in air enters a block of glass of refractive index [`@`]. Find its wavelength in the glass, in nanometres."

let examine_glass prompt =
  match read glass_sentence prompt with
  | [ in_air; index ] ->
      let in_air = integer in_air and index = latex_number index in
      if not (less one index) then failwith "light does not go more slowly in this glass";
      note "wavelength_in_medium: index and wavelength" (glass_name index in_air);
      solve_glass ~in_air ~index
  | _ -> failwith "two fields were expected"

let solve_loudness ~from ~intensity ~at =
  let from = of_int from and intensity = of_int intensity and at = of_int at in
  let ratio = over from at in
  ( intensity_at ~from ~intensity ~at,
    [ ("inverse_linear", times intensity ratio);
      (* the ratio turned over, so that the sound is louder further away *)
      ("grows_with_distance", times intensity (times (over one ratio) (over one ratio))) ] )

let loudness_sentence =
  "At [`#`] metre~ from a small loudspeaker the sound has an intensity of [`#`] microwatt~ per square metre. Find its intensity at [`#`] metre~ from the loudspeaker, in the same unit."

let examine_loudness prompt =
  match read loudness_sentence prompt with
  | [ from; first_plural; intensity; second_plural; at; third_plural ] ->
      plural_after from first_plural "metre";
      plural_after intensity second_plural "microwatt";
      plural_after at third_plural "metre";
      let count text = if text = "1" then "1" else "more" in
      note "inverse_square: the first distance is" (count from);
      note "inverse_square: the stated intensity is" (count intensity);
      note "inverse_square: the second distance is" (count at);
      let from = integer from and intensity = integer intensity and at = integer at in
      if from = at then failwith "the two distances are one";
      let further = at > from in
      let right, slips = solve_loudness ~from ~intensity ~at in
      let near = min from at and far = max from at in
      if far mod near <> 0 then failwith "one distance is not a whole number of times the other";
      note "inverse_square: the intensity is asked" (if further then "further away" else "nearer");
      note_number "inverse_square: one distance is so many times the other" (far / near);
      note_number "inverse_square: nearer distance" near;
      note_number "inverse_square: weaker intensity" (if further then whole_of "the intensity further away" right else intensity);
      (right, slips)
  | _ -> failwith "six fields were expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

let solve_siren ~sound ~frequency ~speed ~nearer =
  let heard = siren_heard ~sound:(of_int sound) ~frequency:(of_int frequency) ~speed:(of_int speed) in
  (heard ~nearer Siren, [ ("direction_reversed", heard ~nearer:(not nearer) Siren); ("observer_formula", heard ~nearer Listener) ])

let siren_sentences =
  List.map
    (fun way ->
      ( way,
        sound_said ^ "A siren of [`#`] hertz moves straight " ^ way ^ " a listener at [`#`] metres per second. Find the frequency that the listener hears, in hertz." ))
    [ "towards"; "away from" ]

let examine_siren prompt =
  match one_wording siren_sentences prompt with
  | way, [ sound; frequency; speed ] ->
      let frequency = integer frequency and speed = integer speed and nearer = way = "towards" in
      note "moving_siren: frequency, speed and direction" (siren_name frequency speed nearer);
      let right, slips = solve_siren ~sound:(sound_of sound) ~frequency ~speed ~nearer in
      (* the promise of the form: the rule for a listener who moves gives an
         answer more than one per cent away *)
      if not (more_than_a_hundredth_apart right (List.assoc "observer_formula" slips)) then
        failwith "the answers for a siren that moves and for a listener who moves are within one per cent";
      (right, slips)
  | _ -> failwith "three fields were expected"

(* The right answer, the mistakes, and the correction for the open end, in
   centimetres. *)
let solve_tube ~fork ~first ~second =
  let frequency = of_int fork in
  let first = metres_of_centimetres (of_int first) and second = metres_of_centimetres (of_int second) in
  let speed, correction = speed_in_tube ~frequency ~first ~second in
  ( speed,
    [ (* the distance between the two lengths taken for a whole wave *)
      ("difference_as_wavelength", speed_with ~frequency ~spacing:(minus second first));
      (* the first length taken for a quarter of a wave *)
      ("first_length_only", speed_with ~frequency ~spacing:(times (of_int 4) first)) ],
    centimetres_of_metres correction )

let tube_sentence =
  "A tuning fork of [`#`] hertz is held over a tube of air whose length can be changed. The air sounds loudest when the tube is [`#`] centimetres long, and next when it is [`#`] centimetres long. Find the speed of sound in the air, in metres per second."

let examine_tube prompt =
  match List.map integer (read tube_sentence prompt) with
  | [ fork; first; second ] ->
      let right, slips, correction = solve_tube ~fork ~first ~second in
      let correction = whole_of "the correction in centimetres" correction in
      note "resonance_speed: quarter wave, speed and correction" (tube_name (first + correction) (whole_of "the speed" right) correction);
      (right, slips)
  | _ -> failwith "three fields were expected"

(* The right answer, the mistake, and the place of the lower note in the
   list of the notes. *)
let solve_neighbours ~pipe ~lower ~higher =
  let this, other = if pipe then (closed_pipe, string_fixed) else (string_fixed, closed_pipe) in
  let lower = of_int lower and higher = of_int higher in
  let lowest, place = lowest_of_neighbours this ~lower ~higher in
  (lowest, [ ("neighbours_rule_confused", over (minus higher lower) (step_of other)) ], place)

let neighbours_sentences =
  List.map
    (fun (name, resonator) ->
      ( name,
        resonator ^ " sounds at [`#`] hertz and at [`#`] hertz, and at no frequency between the two. Find the frequency of its lowest note, in hertz." ))
    [ ("pipe", "A pipe closed at one end and open at the other"); ("string", "A string fixed at both ends") ]

let examine_neighbours prompt =
  match one_wording neighbours_sentences prompt with
  | name, [ lower; higher ] ->
      let pipe = name = "pipe" in
      let right, slips, place = solve_neighbours ~pipe ~lower:(integer lower) ~higher:(integer higher) in
      note "lowest_from_neighbours: resonator, lowest note and place" (neighbours_name pipe (whole_of "the lowest note" right) place);
      (right, slips)
  | _ -> failwith "two fields were expected"

(* The right answer of a question and what each mistake that bears on it
   makes of it, found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match kind q with
  | ("wave_speed" | "wave_frequency" | "wave_length") as k -> examine_wave k prompt
  | "speed_from_period" -> examine_period prompt
  | "echo_distance" -> examine_echo prompt
  | "string_harmonic" -> examine_string prompt
  | ("open_pipe" | "closed_pipe") as k -> examine_pipe k prompt
  | "beating_note" -> examine_beats prompt
  | "wavelength_in_medium" -> examine_glass prompt
  | "inverse_square" -> examine_loudness prompt
  | "moving_siren" -> examine_siren prompt
  | "resonance_speed" -> examine_tube prompt
  | "lowest_from_neighbours" -> examine_neighbours prompt
  | k -> failwith ("unknown kind " ^ k)

(* ---- The engine's answer ------------------------------------------------------ *)

(* The fraction that a value is: every answer of this grammar is a number. *)
let reading = function
  | Rhema_engine.Num n -> fraction n.Rhema_number.numerator n.Rhema_number.denominator
  | other -> failwith ("an answer of an unexpected type: " ^ Rhema_engine.describe_value other)

(* ---- Every question that the grammar offers ----------------------------------- *)

(* How many questions each form has, by its numbers. *)
let combinations = [ ("wave", 1017); ("period", 64); ("echo", 24); ("string", 256); ("pipe", 16); ("beats", 84); ("glass", 64); ("loudness", 432); ("siren", 60); ("tube", 30); ("neighbours", 88) ]

(* Each form is set with every combination of the numbers that the grammar
   offers and worked out as a generated question is. No mistake may be too
   near the right answer for the grading; the only one that comes to the
   right answer is the lowest note of a string where the lowest is asked.
   Where a question is set from its answer, the answer must come back. *)
let sweep () =
  let looked = Hashtbl.create 16 in
  let look form name (right, slips) =
    Hashtbl.replace looked form (1 + Option.value ~default:0 (Hashtbl.find_opt looked form));
    if not (positive right) then fail (Printf.sprintf "sweep: %s %s: the answer %s is not positive" form name (show right));
    List.iter
      (fun (mistake, slip) ->
        if not (positive slip) then fail (Printf.sprintf "sweep: %s %s: %s gives %s, which is not positive" form name mistake (show slip));
        if slip = right then begin
          if not (form = "string" && mistake = "fundamental_given") then fail (Printf.sprintf "sweep: %s %s: %s comes to the right answer %s" form name mistake (show right));
          Hashtbl.replace looked "the lowest note for the lowest note" (1 + Option.value ~default:0 (Hashtbl.find_opt looked "the lowest note for the lowest note"))
        end
        else if not (told_apart ~whole:(is_whole right) (worth right) (worth slip)) then
          fail (Printf.sprintf "sweep: %s %s: %s gives %s, too near the answer %s" form name mistake (show slip) (show right)))
      slips;
    right
  in
  let attempt form name work = match work () with () -> () | exception Failure m -> fail (Printf.sprintf "sweep: %s %s: %s" form name m) in
  let expect form name what condition = if not condition then fail (Printf.sprintf "sweep: %s %s: %s" form name what) in
  (* waves: the speed is found from the frequency and the wavelength, and
     the two other questions are set with it *)
  List.iter
    (fun frequency ->
      List.iter
        (fun spacing ->
          if of_int frequency <> spacing then begin
            let name = Printf.sprintf "%d and %s" frequency (show spacing) in
            attempt "wave" name (fun () ->
                let speed = look "wave" name (solve_wave (Speed_of (frequency, spacing))) in
                expect "wave" name "the frequency does not come back" (look "wave" name (solve_wave (Frequency_of (speed, spacing))) = of_int frequency);
                expect "wave" name "the wavelength does not come back" (look "wave" name (solve_wave (Spacing_of (speed, frequency))) = spacing))
          end)
        wavelengths_offered)
    frequencies_offered;
  List.iter
    (fun period ->
      List.iter
        (fun crests ->
          if period <> of_int crests then
            attempt "period" (period_name period crests) (fun () -> ignore (look "period" (period_name period crests) (solve_period ~period ~crests))))
        crests_offered)
    periods_offered;
  List.iter
    (fun (medium, speed) ->
      List.iter
        (fun half_seconds ->
          let name = echo_name medium half_seconds in
          attempt "echo" name (fun () ->
              let right = look "echo" name (solve_echo ~speed ~after:(fraction half_seconds 2)) in
              expect "echo" name "the distance is not a whole number of metres" (is_whole right)))
        half_seconds_offered)
    media_offered;
  List.iter
    (fun centimetres ->
      List.iter
        (fun speed ->
          List.iter
            (fun harmonic ->
              let name = Printf.sprintf "%d, %d and %d" centimetres speed harmonic in
              attempt "string" name (fun () ->
                  let right, slips = solve_string ~centimetres ~speed ~harmonic in
                  ignore (look "string" name (right, slips));
                  expect "string" name "the lowest note is the right answer elsewhere than where it is asked" (List.assoc "fundamental_given" slips = right = (harmonic = 1))))
            harmonics_offered)
        string_speeds_offered)
    string_lengths_offered;
  List.iter
    (fun centimetres ->
      List.iter
        (fun closed ->
          let name = Printf.sprintf "%d %s" centimetres (if closed then "closed" else "open") in
          attempt "pipe" name (fun () ->
              let right = look "pipe" name (solve_pipe ~sound:speed_of_sound ~centimetres ~closed) in
              expect "pipe" name "the lowest note is not a whole number of hertz" (is_whole right)))
        [ false; true ])
    pipe_lengths_offered;
  List.iter
    (fun fork ->
      List.iter
        (fun beats ->
          List.iter
            (fun higher -> attempt "beats" (beats_name fork beats higher) (fun () -> ignore (look "beats" (beats_name fork beats higher) (solve_beats ~fork ~beats ~higher))))
            [ false; true ])
        beats_offered)
    forks_offered;
  List.iter
    (fun index ->
      List.iter (fun in_air -> attempt "glass" (glass_name index in_air) (fun () -> ignore (look "glass" (glass_name index in_air) (solve_glass ~in_air ~index)))) light_offered)
    indices_offered;
  (* loudness: the intensity nearer by is found from the weaker one, and the
     other question is set with it *)
  List.iter
    (fun ratio ->
      List.iter
        (fun near ->
          List.iter
            (fun weak ->
              let name = Printf.sprintf "%d, %d and %d" ratio near weak in
              attempt "loudness" name (fun () ->
                  let strong = look "loudness" name (solve_loudness ~from:(ratio * near) ~intensity:weak ~at:near) in
                  let strong = whole_of "the intensity nearer by" strong in
                  expect "loudness" name "the weaker intensity does not come back" (look "loudness" name (solve_loudness ~from:near ~intensity:strong ~at:(ratio * near)) = of_int weak)))
            weaker_offered)
        nearer_offered)
    ratios_offered;
  (* sirens: the promise of the form is looked at for every one *)
  List.iter
    (fun frequency ->
      List.iter
        (fun speed ->
          List.iter
            (fun nearer ->
              let name = siren_name frequency speed nearer in
              attempt "siren" name (fun () ->
                  let right, slips = solve_siren ~sound:speed_of_sound ~frequency ~speed ~nearer in
                  ignore (look "siren" name (right, slips));
                  expect "siren" name "the answers for a siren that moves and for a listener who moves are within one per cent"
                    (more_than_a_hundredth_apart right (List.assoc "observer_formula" slips))))
            [ true; false ])
        siren_speeds_offered)
    sirens_offered;
  (* a siren at 20 metres per second, which the grammar does not offer, would
     break that promise *)
  List.iter
    (fun nearer ->
      attempt "siren" "at 20 metres per second" (fun () ->
          let right, slips = solve_siren ~sound:speed_of_sound ~frequency:400 ~speed:20 ~nearer in
          expect "siren" "at 20 metres per second" "the two rules are more than one per cent apart" (not (more_than_a_hundredth_apart right (List.assoc "observer_formula" slips)))))
    [ true; false ];
  (* tubes: the fork is the one of which a quarter of a wave has the stated
     length at the speed, and the two lengths are those at which the air
     sounds with the correction *)
  List.iter
    (fun quarter ->
      List.iter
        (fun speed ->
          List.iter
            (fun correction ->
              let name = tube_name quarter speed correction in
              attempt "tube" name (fun () ->
                  let wavelength = metres_of_centimetres (of_int (4 * quarter)) in
                  let fork = whole_of "the fork" (frequency_from ~speed:(of_int speed) ~wavelength) in
                  match
                    List.map
                      (fun length -> whole_of "a length in centimetres" (centimetres_of_metres length))
                      (loud_lengths ~wavelength ~correction:(metres_of_centimetres (of_int correction)) 2)
                  with
                  | [ first; second ] ->
                      let right, slips, found = solve_tube ~fork ~first ~second in
                      ignore (look "tube" name (right, slips));
                      expect "tube" name "the speed does not come back" (right = of_int speed);
                      expect "tube" name "the correction does not come back" (found = of_int correction)
                  | _ -> failwith "two lengths were expected"))
            corrections_offered)
        tube_speeds_offered)
    quarters_offered;
  (* neighbours: the two notes are those in the stated place of the list of
     the resonator and in the next *)
  List.iter
    (fun pipe ->
      List.iter
        (fun lowest ->
          List.iter
            (fun place ->
              let name = neighbours_name pipe lowest place in
              attempt "neighbours" name (fun () ->
                  let all = List.map (fun multiple -> whole_of "a note" (times (of_int lowest) multiple)) (multiples (if pipe then closed_pipe else string_fixed) (place + 1)) in
                  let right, slips, found = solve_neighbours ~pipe ~lower:(List.nth all (place - 1)) ~higher:(List.nth all place) in
                  ignore (look "neighbours" name (right, slips));
                  expect "neighbours" name "the lowest note does not come back" (right = of_int lowest);
                  expect "neighbours" name "the place does not come back" (found = place)))
            places_offered)
        lowest_offered)
    [ false; true ];
  List.iter
    (fun (form, count) ->
      let found = Option.value ~default:0 (Hashtbl.find_opt looked form) in
      if found <> count then fail (Printf.sprintf "sweep: %s has %d questions, not %d" form found count))
    (combinations @ [ ("the lowest note for the lowest note", 64) ]);
  if List.fold_left (fun sum (_, count) -> sum + count) 0 combinations <> 2135 then fail "sweep: the header speaks of 2135 questions"

(* ---- The working of this file, tried on examples --------------------------- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  List.iter
    (fun text -> expect ("this number should be refused: " ^ text) (refused (fun () -> integer text)))
    [ "01"; ""; "+3"; "-3"; "3 "; "3.0"; "x" ];
  expect "a number is read" (integer "36" = 36 && integer "0" = 0);
  expect "sameness" (same 0.0 1e-12 && same 2.4 (12.0 /. 5.0) && (not (same 100.0 100.001)) && not (same 0.0 0.001));
  expect "the whole numbers between two" (ints 3 6 = [ 3; 4; 5; 6 ] && ints 4 4 = [ 4 ]);
  (* fractions *)
  expect "fractions are in lowest terms" (fraction 6 (-4) = { top = -3; bottom = 2 } && fraction 0 5 = { top = 0; bottom = 1 });
  expect "a fraction over 0 is refused" (refused (fun () -> fraction 1 0));
  expect "the arithmetic of fractions"
    (plus (fraction 1 2) (fraction 1 3) = fraction 5 6
    && minus (fraction 1 2) (fraction 1 3) = fraction 1 6
    && times (fraction 2 3) (fraction 3 4) = fraction 1 2
    && over (fraction 2 3) (fraction 4 9) = fraction 3 2
    && opposite (fraction 2 3) = fraction (-2) 3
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
  expect "whole numbers are told from others" (whole_of "it" (fraction 8 4) = 2 && refused (fun () -> whole_of "it" (fraction 8 3)));
  (* things that move *)
  expect "a thing at 3 metres per second" (covered ~speed:(of_int 3) (of_int 4) = of_int 12 && time_over ~speed:(of_int 3) (of_int 12) = of_int 4);
  expect "a thing that stands covers nothing" (refused (fun () -> time_over ~speed:nothing one));
  (let product x = times (minus x (of_int 2)) (minus x (of_int 5)) in
   expect "the places where a quantity is nothing" (zeros_on_grid product ~after:nothing ~before:(of_int 10) ~step:(fraction 1 2) = [ of_int 2; of_int 5 ]);
   expect "the ends are not places" (zeros_on_grid product ~after:(of_int 2) ~before:(of_int 5) ~step:(fraction 1 2) = []);
   expect "a place between those of the grid is refused"
     (refused (fun () -> zeros_on_grid (fun x -> minus x (fraction 7 3)) ~after:nothing ~before:(of_int 10) ~step:(fraction 1 2)));
   expect "a step that is nothing is refused" (refused (fun () -> zeros_on_grid product ~after:nothing ~before:(of_int 10) ~step:nothing)));
  (* a wave of 6 metres per second whose crests are 3 metres apart *)
  (let wave = travelling ~speed:(of_int 6) ~spacing:(of_int 3) in
   expect "the crests pass one after the other" (passing wave 1 = fraction 1 2 && passing wave 4 = of_int 2);
   expect "two crests pass in a second" (crests_passing wave ~during:one = (2, true) && frequency_of wave = 2);
   expect "three crests pass in a second and three quarters, the last before the end" (crests_passing wave ~during:(fraction 7 4) = (3, false));
   expect "no crest passes in a quarter of a second" (crests_passing wave ~during:(fraction 1 4) = (0, false));
   expect "its period is half a second" (period_of wave = fraction 1 2);
   expect "a wave whose crests do not fill a second has no whole frequency" (refused (fun () -> frequency_of (travelling ~speed:(of_int 7) ~spacing:(of_int 3))));
   expect "a wave that does not move is refused" (refused (fun () -> travelling ~speed:nothing ~spacing:one) && refused (fun () -> travelling ~speed:one ~spacing:nothing)));
  expect "the frequency of any wave" (frequency_from ~speed:(of_int 7) ~wavelength:(of_int 3) = fraction 7 3 && frequency_from ~speed:(of_int 340) ~wavelength:(of_int 2) = of_int 170);
  expect "a wave of 2 hertz and 3 metres" (speed_of_wave ~frequency:2 ~spacing:(of_int 3) = of_int 6 && speed_with ~frequency:(of_int 2) ~spacing:(of_int 3) = of_int 6);
  expect "a wave of 29 hertz and 5/2 metres" (speed_of_wave ~frequency:29 ~spacing:(fraction 5 2) = fraction 145 2);
  expect "a wave of 6 metres per second and 2 hertz" (spacing_of_wave ~speed:(of_int 6) ~frequency:2 = of_int 3);
  expect "a wave of 1 metre per second and 2 hertz" (spacing_of_wave ~speed:one ~frequency:2 = fraction 1 2);
  expect "a wave of no frequency is refused" (refused (fun () -> speed_of_wave ~frequency:0 ~spacing:one) && refused (fun () -> spacing_of_wave ~speed:one ~frequency:0));
  expect "crests 12 metres apart and a period of 1/5 second" (speed_from_period ~period:(fraction 1 5) ~spacing:(of_int 12) = of_int 60);
  expect "crests 11 metres apart and a period of 4 seconds" (speed_from_period ~period:(of_int 4) ~spacing:(of_int 11) = fraction 11 4);
  expect "the three questions of a wave"
    (solve_wave (Speed_of (4, fraction 3 2)) = (of_int 6, [ ("divided_for_multiplied", fraction 8 3) ])
    && solve_wave (Frequency_of (of_int 6, fraction 3 2)) = (of_int 4, [ ("multiplied_for_divided", of_int 9); ("ratio_inverted", fraction 1 4) ])
    && solve_wave (Spacing_of (of_int 6, 4)) = (fraction 3 2, [ ("multiplied_for_divided", of_int 24); ("ratio_inverted", fraction 2 3) ]));
  (* an echo *)
  expect "a cliff 340 metres away" (echo_after ~speed:(of_int 340) ~distance:(of_int 340) = of_int 2);
  expect "an echo after 2 seconds" (distance_of_echo ~speed:(of_int 340) ~after:(of_int 2) = of_int 340);
  expect "an echo after 3/2 seconds" (distance_of_echo ~speed:(of_int 340) ~after:(fraction 3 2) = of_int 255);
  expect "an echo that takes no time is refused" (refused (fun () -> distance_of_echo ~speed:(of_int 340) ~after:nothing));
  (* standing waves, against the sine and the cosine: with a node at 0 the
     wave is the sine of a quarter turn for each quarter wave along, with an
     antinode there the cosine *)
  List.iter
    (fun quarters ->
      let turned = float_of_int quarters *. Float.pi /. 2.0 in
      let found swing = if same swing 0.0 then Node else if same (Float.abs swing) 1.0 then Antinode else failwith "neither a node nor an antinode" in
      expect
        (Printf.sprintf "what stands %d quarter waves along" quarters)
        (stands_after quarters Node = found (sin turned) && stands_after quarters Antinode = found (cos turned)))
    (ints 0 12);
  expect "the patterns that fit a string" (fitting string_fixed 4 = [ 2; 4; 6; 8 ]);
  expect "the patterns that fit an open pipe" (fitting open_pipe 4 = [ 2; 4; 6; 8 ]);
  expect "the patterns that fit a pipe closed at one end" (fitting closed_pipe 4 = [ 1; 3; 5; 7 ] && fitting closed_pipe 0 = []);
  expect "a wavelength from the quarter waves in a length" (wavelength_with ~length:(of_int 3) 2 = of_int 6 && wavelength_with ~length:(of_int 3) 5 = fraction 12 5);
  expect "a string of 1 metre with waves at 200 metres per second" (notes string_fixed ~speed:(of_int 200) ~length:one 3 = [ of_int 100; of_int 200; of_int 300 ]);
  expect "an open pipe of 1 metre" (notes open_pipe ~speed:(of_int 340) ~length:one 3 = [ of_int 170; of_int 340; of_int 510 ]);
  expect "a pipe of 1 metre closed at one end" (notes closed_pipe ~speed:(of_int 340) ~length:one 3 = [ of_int 85; of_int 255; of_int 425 ]);
  expect "the notes as multiples of the lowest"
    (multiples string_fixed 4 = List.map of_int [ 1; 2; 3; 4 ] && multiples closed_pipe 4 = List.map of_int [ 1; 3; 5; 7 ] && multiples open_pipe 3 = List.map of_int [ 1; 2; 3 ]);
  expect "the step between neighbouring notes" (step_of string_fixed = one && step_of closed_pipe = of_int 2);
  expect "the neighbours of a list" (neighbours [ 1; 2; 3 ] = [ (1, 2); (2, 3) ] && neighbours [ 1 ] = []);
  expect "a string that sounds at 300 and 400" (lowest_of_neighbours string_fixed ~lower:(of_int 300) ~higher:(of_int 400) = (of_int 100, 3));
  expect "a pipe that sounds at 300 and 500" (lowest_of_neighbours closed_pipe ~lower:(of_int 300) ~higher:(of_int 500) = (of_int 100, 2));
  expect "a string that sounds at 50 and 75" (lowest_of_neighbours string_fixed ~lower:(of_int 50) ~higher:(of_int 75) = (of_int 25, 2));
  expect "a string does not sound at 300 and 500 alone" (refused (fun () -> lowest_of_neighbours string_fixed ~lower:(of_int 300) ~higher:(of_int 500)));
  expect "a pipe does not sound at 300 and 400 alone" (refused (fun () -> lowest_of_neighbours closed_pipe ~lower:(of_int 300) ~higher:(of_int 400)));
  expect "notes out of their order are refused" (refused (fun () -> lowest_of_neighbours string_fixed ~lower:(of_int 400) ~higher:(of_int 300)));
  expect "a string of 80 centimetres at 220 metres per second, second harmonic"
    (solve_string ~centimetres:80 ~speed:220 ~harmonic:2 = (of_int 275, [ ("two_forgotten", of_int 550); ("fundamental_given", fraction 275 2); ("centimetres_kept", fraction 11 4) ]));
  expect "an open pipe of 50 centimetres"
    (solve_pipe ~sound:340 ~centimetres:50 ~closed:false = (of_int 340, [ ("other_pipe_rule", of_int 170); ("length_as_wavelength", of_int 680) ]));
  expect "a closed pipe of 25 centimetres"
    (solve_pipe ~sound:340 ~centimetres:25 ~closed:true = (of_int 340, [ ("other_pipe_rule", of_int 680); ("length_as_wavelength", of_int 1360) ]));
  (* beats *)
  expect "440 and 444 hertz beat 4 times a second" (beats_between 440 444 = 4 && beats_between 444 440 = 4);
  expect "a note does not beat with itself" (beats_between 256 256 = 0);
  expect "300 and 290 hertz beat 10 times a second" (beats_between 300 290 = 10);
  expect "512 and 528 hertz beat 16 times a second" (beats_between 512 528 = 16);
  expect "the note that beats with a fork" (note_beating 320 ~beats:3 ~higher:false = 317 && note_beating 320 ~beats:3 ~higher:true = 323);
  expect "no note beats 40 times within reach" (refused (fun () -> note_beating 320 ~beats:40 ~higher:true));
  expect "more than one note is refused" (refused (fun () -> one_note_near 320 ~higher:true (fun note -> note < 323)));
  (* light in glass *)
  expect "light of 600 nanometres in glass of index 3/2" (wavelength_in_glass ~in_air:(of_int 600) ~slower_by:(fraction 3 2) = of_int 400);
  expect "light of 520 nanometres in glass of index 3/2" (wavelength_in_glass ~in_air:(of_int 520) ~slower_by:(fraction 3 2) = fraction 1040 3);
  (* loudness *)
  expect "the area of a sphere" (sphere ~pi:(of_int 3) (of_int 2) = of_int 48);
  expect "twice as far, a quarter as loud" (intensity_at ~from:one ~intensity:(of_int 8) ~at:(of_int 2) = of_int 2);
  expect "a third as far, nine times as loud" (intensity_at ~from:(of_int 6) ~intensity:(of_int 2) ~at:(of_int 2) = of_int 18);
  expect "a loudspeaker 2 and 10 metres away"
    (solve_loudness ~from:2 ~intensity:175 ~at:10 = (of_int 7, [ ("inverse_linear", of_int 35); ("grows_with_distance", of_int 4375) ])
    && solve_loudness ~from:4 ~intensity:2 ~at:1 = (of_int 32, [ ("inverse_linear", of_int 8); ("grows_with_distance", fraction 1 8) ]));
  (* a siren of 100 hertz, with sound at 340 metres per second and a speed of
     170: the siren comes at half the speed of sound and its note is heard
     an octave up; a listener who comes at that speed hears a fifth up *)
  (let heard = siren_heard ~sound:(of_int 340) ~frequency:(of_int 100) ~speed:(of_int 170) in
   expect "a siren that comes nearer" (heard ~nearer:true Siren = of_int 200);
   expect "a siren that goes away" (heard ~nearer:false Siren = fraction 200 3);
   expect "a listener who comes nearer" (heard ~nearer:true Listener = of_int 150);
   expect "a listener who goes away" (heard ~nearer:false Listener = of_int 50);
   let still = siren_heard ~sound:(of_int 340) ~frequency:(of_int 100) ~speed:nothing in
   expect "a siren that stands is heard as it is" (still ~nearer:true Siren = of_int 100 && still ~nearer:false Listener = of_int 100));
  expect "a pulse sent from 680 metres behind" (heard_at ~sound:(of_int 340) ~source:(at_rest (of_int (-680))) ~listener:(at_rest nothing) one = of_int 3);
  expect "a pulse sent from ahead" (heard_at ~sound:(of_int 340) ~source:(at_rest (of_int 340)) ~listener:(at_rest nothing) nothing = one);
  expect "a listener who flees faster than sound is never reached"
    (refused (fun () -> heard_at ~sound:(of_int 340) ~source:(at_rest (of_int (-10))) ~listener:{ start = nothing; velocity = of_int 400 } nothing));
  expect "a source at the listener is refused" (refused (fun () -> heard_at ~sound:(of_int 340) ~source:(at_rest nothing) ~listener:(at_rest nothing) nothing));
  expect "where a thing is" (place { start = of_int 3; velocity = of_int (-2) } (of_int 4) = of_int (-5));
  (* a tube: at 340 metres per second a fork of 340 hertz has a quarter wave
     of 25 centimetres *)
  expect "the lengths at which a tube sounds"
    (loud_lengths ~wavelength:one ~correction:(fraction 1 100) 3 = [ fraction 24 100; fraction 74 100; fraction 124 100 ]);
  expect "a tube that sounds at 24 and 74 centimetres to 340 hertz"
    (speed_in_tube ~frequency:(of_int 340) ~first:(fraction 24 100) ~second:(fraction 74 100) = (of_int 340, fraction 1 100));
  expect "the same, as a question"
    (solve_tube ~fork:350 ~first:24 ~second:74 = (of_int 350, [ ("difference_as_wavelength", of_int 175); ("first_length_only", of_int 336) ], one));
  expect "a tube whose speed is not whole is refused" (refused (fun () -> speed_in_tube ~frequency:(of_int 341) ~first:(fraction 24 100) ~second:(fraction 77 100)));
  expect "a tube whose first length is too long is refused" (refused (fun () -> speed_in_tube ~frequency:(of_int 340) ~first:(fraction 26 100) ~second:(fraction 76 100)));
  expect "lengths out of their order are refused" (refused (fun () -> speed_in_tube ~frequency:(of_int 340) ~first:(fraction 74 100) ~second:(fraction 24 100)));
  (* units *)
  expect "centimetres and metres" (metres_of_centimetres (of_int 80) = fraction 4 5 && centimetres_of_metres (fraction 4 5) = of_int 80);
  (* reading *)
  expect "a sentence is read" (read "a [`#`] b [`@`] c~ [`@`] d~." "a [`3`] b [`12`] cs [`\\frac{1}{2}`] d." = [ "3"; "12"; "s"; "\\frac{1}{2}"; "" ]);
  List.iter
    (fun prompt -> expect ("this sentence should be refused: " ^ prompt) (refused (fun () -> read "a [`#`] b [`#`] c." prompt)))
    [ "a [`3`] b [`1`] c"; "a [`3`] b [`2`] c.."; "a [`3`] b [`x`] c."; " a [`3`] b [`2`] c."; "a [`3`] b [`\\frac{1}{2}`] c."; "a [`3`] b [`2`] cx" ];
  expect "a number in LaTeX" (latex_number "4" = of_int 4 && latex_number "\\frac{1}{3}" = fraction 1 3 && latex_number "\\frac{7}{2}" = fraction 7 2);
  List.iter
    (fun text -> expect ("this number in LaTeX should be refused: " ^ text) (refused (fun () -> latex_number text)))
    [ "\\frac{2}{4}"; "\\frac{3}{1}"; "\\frac{01}{2}"; "-\\frac{1}{2}"; "1/2"; "\\frac{1}{2} "; "0.5"; "02" ];
  expect "one wording of several"
    (one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "b [`7`]." = ("that", [ "7" ])
    && refused (fun () -> one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "c [`7`].")
    && refused (fun () -> one_wording [ ("this", "a [`#`]."); ("that", "a [`#`].") ] "a [`7`]."));
  expect "the plural after a number"
    (refused (fun () -> plural_after "1" "s" "metre")
    && refused (fun () -> plural_after "2" "" "metre")
    && refused (fun () -> plural_after "\\frac{1}{2}" "" "second")
    && (plural_after "1" "" "metre"; plural_after "12" "s" "metre"; plural_after "\\frac{1}{2}" "s" "second"; true));
  expect "a 1 before a unit in the plural is seen"
    (one_before_a_unit "At [`1`] metres from" && one_before_a_unit "bed [`1`] seconds later"
    && (not (one_before_a_unit "At [`1`] metre from"))
    && not (one_before_a_unit "At [`11`] metres from [`21`] seconds"));
  expect "the wave sentences with 1 metre per second"
    (read (List.assoc "wave_frequency" wave_sentences)
       "A wave travels along a rope at [`1`] metre per second with a wavelength of [`\\frac{1}{2}`] metres. Find its frequency, in hertz."
     = [ "1"; ""; "\\frac{1}{2}" ]
    && read (List.assoc "wave_length" wave_sentences) "A wave travels along a rope at [`1`] metre per second with a frequency of [`2`] hertz. Find its wavelength, in metres."
       = [ "1"; ""; "2" ]);
  (* what WeBWorK tells apart *)
  expect "1% away is not enough" (not (told_apart ~whole:false 100.0 101.0));
  expect "more than 1% away is" (told_apart ~whole:false 100.0 101.1 && told_apart ~whole:false 12.5 (-12.5));
  expect "a whole answer and another number" (told_apart ~whole:true 100.0 100.5 && told_apart ~whole:true 0.0 3.0);
  expect "a whole answer and a number too near" (not (told_apart ~whole:true 100.0 100.1));
  expect "a whole answer and itself" ((not (told_apart ~whole:true 2000.0 2000.0)) && not (told_apart ~whole:true 0.0 0.0));
  expect "a large whole answer and another number" (told_apart ~whole:true 2000.0 2001.0);
  expect "more than a hundredth apart"
    (more_than_a_hundredth_apart (of_int 100) (fraction 1011 10)
    && (not (more_than_a_hundredth_apart (of_int 100) (of_int 101)))
    && more_than_a_hundredth_apart (of_int 100) (fraction 989 10)
    && not (more_than_a_hundredth_apart (of_int 100) (of_int 100)));
  (* answers as they are written *)
  expect "numbers are read"
    (reading (Rhema_engine.Num (Rhema_number.make 6 2)) = of_int 3 && reading (Rhema_engine.Num (Rhema_number.make 7 2)) = fraction 7 2);
  List.iter
    (fun (name, value) -> expect (name ^ " is refused") (refused (fun () -> reading value)))
    [ ("a text", Rhema_engine.Text "3"); ("a plain number", Rhema_engine.Plain (Rhema_engine.Num (Rhema_number.of_int 3))) ]

(* ---- The questions ----------------------------------------------------------- *)

(* How many questions are generated at each budget: enough for every
   question of the small forms to come up. *)
let questions_at = function 1 -> 9000 | 2 -> 12000 | _ -> 6000
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ("divided_for_multiplied", "divides the frequency by the wavelength, where the two are to be multiplied");
    ("multiplied_for_divided", "multiplies the two quantities, where one is to be divided by the other"); ("ratio_inverted", "turns the ratio over");
    ("return_trip_forgotten", "forgets that the sound goes there and back");
    ("two_forgotten", "takes the string to hold a whole wave, where it holds half a wave");
    ("fundamental_given", "gives the lowest note, whatever harmonic is asked"); ("centimetres_kept", "leaves the length in centimetres");
    ("other_pipe_rule", "uses the rule of the other kind of pipe"); ("length_as_wavelength", "takes the length of the pipe for the wavelength");
    ("wrong_side", "goes to the wrong side of the note of the fork");
    ("beats_doubled", "takes the number of beats for half the difference of the two notes");
    ("index_multiplied", "multiplies by the refractive index, where it is to be divided by");
    ("inverse_linear", "lets the loudness change with the distance, not with its square"); ("grows_with_distance", "lets the sound grow louder further away");
    ("direction_reversed", "moves the siren the other way"); ("observer_formula", "uses the rule for a listener who moves and a siren that stands still");
    ("difference_as_wavelength", "takes the distance between the two lengths for a whole wavelength");
    ("first_length_only", "takes the first length for a quarter of a wavelength exactly");
    ( "neighbours_rule_confused",
      "uses the rule of the other resonator: half the difference for a string, or the whole difference for a pipe closed at one end" ) ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* The kinds, their prices, the mistakes that bear on them, and the type of
   their answers (a whole number, or a number that is whole in some
   questions and a fraction in others). Every answer is positive. *)
type shape = Whole | Whole_or_fraction

let kinds =
  [ ("wave_speed", 1, [ "divided_for_multiplied" ], Whole_or_fraction); ("wave_frequency", 1, [ "multiplied_for_divided"; "ratio_inverted" ], Whole);
    ("wave_length", 1, [ "multiplied_for_divided"; "ratio_inverted" ], Whole_or_fraction);
    ("speed_from_period", 1, [ "multiplied_for_divided"; "ratio_inverted" ], Whole_or_fraction); ("echo_distance", 1, [ "return_trip_forgotten" ], Whole);
    ("string_harmonic", 2, [ "two_forgotten"; "fundamental_given"; "centimetres_kept" ], Whole_or_fraction);
    ("open_pipe", 2, [ "other_pipe_rule"; "length_as_wavelength" ], Whole); ("closed_pipe", 2, [ "other_pipe_rule"; "length_as_wavelength" ], Whole);
    ("beating_note", 2, [ "wrong_side"; "beats_doubled" ], Whole); ("wavelength_in_medium", 2, [ "index_multiplied" ], Whole_or_fraction);
    ("inverse_square", 2, [ "inverse_linear"; "grows_with_distance" ], Whole); ("moving_siren", 3, [ "direction_reversed"; "observer_formula" ], Whole_or_fraction);
    ("resonance_speed", 3, [ "difference_as_wavelength"; "first_length_only" ], Whole); ("lowest_from_neighbours", 3, [ "neighbours_rule_confused" ], Whole) ]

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
           | Whole_or_fraction -> note (k ^ ": the answer is") (if is_whole got then "a whole number" else "a fraction"));
          if not (positive got) then fail (Printf.sprintf "%s: the answer %s is not a positive number, for %S" k (show got) p);
          match expected q with
          | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
          | want, slips ->
              if got <> want then fail (Printf.sprintf "%s: answer %s, worked out %s, for %S" k (show got) (show want) p);
              if List.map fst slips <> bearing then fail (Printf.sprintf "%s: the mistakes worked out are not those that bear on it" k);
              (* a mistake that comes to the right answer is not one here *)
              let slips = List.filter (fun (_, slip) -> slip <> want) slips in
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
  sweep ();
  (* the mistakes that bear on a kind are in the order of their declarations *)
  List.iter
    (fun (k, _, bearing, _) -> if those_of declared_order bearing <> bearing then fail (k ^ ": its mistakes are not in the order of the header"))
    kinds;
  if List.length said <> 19 then fail "the header speaks of nineteen mistakes";
  let base = load_file "waves.rhm" in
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
  let numbers = List.map string_of_int in
  let both = [ false; true ] in
  let wave k = [ (k ^ ": frequency", numbers frequencies_offered); (k ^ ": wavelength", List.map show wavelengths_offered) ] in
  (* A speed of 1 metre per second is that of one wave in 339: it is
     offered, and need not come up. *)
  let seldom = [ ("wave_frequency: the speed is", [ "1 metre per second" ]); ("wave_length: the speed is", [ "1 metre per second" ]) ] in
  let sorts =
    List.filter_map
      (fun (k, _, _, shape) -> if shape = Whole_or_fraction then Some (k ^ ": the answer is", [ "a whole number"; "a fraction" ]) else None)
      kinds
  in
  let one_or_more = [ "1"; "more" ] in
  let choices =
    wave "wave_speed" @ wave "wave_frequency" @ wave "wave_length"
    @ [ ("wave_frequency: the speed is", []); ("wave_length: the speed is", []);
        ( "speed_from_period: period and distance between crests",
          List.concat_map
            (fun period -> List.filter_map (fun crests -> if period = of_int crests then None else Some (period_name period crests)) crests_offered)
            periods_offered );
        ( "echo_distance: medium and half seconds",
          List.concat_map (fun (medium, _) -> List.map (fun half_seconds -> echo_name medium half_seconds) half_seconds_offered) media_offered );
        ("string_harmonic: length", numbers string_lengths_offered); ("string_harmonic: speed", numbers string_speeds_offered);
        ("string_harmonic: harmonic", numbers harmonics_offered); ("open_pipe: length", numbers pipe_lengths_offered);
        ("closed_pipe: length", numbers pipe_lengths_offered);
        ( "beating_note: fork, beats and side",
          List.concat_map (fun fork -> List.concat_map (fun beats -> List.map (fun higher -> beats_name fork beats higher) both) beats_offered) forks_offered );
        ("wavelength_in_medium: index and wavelength", List.concat_map (fun index -> List.map (fun in_air -> glass_name index in_air) light_offered) indices_offered);
        ("inverse_square: the first distance is", one_or_more); ("inverse_square: the stated intensity is", one_or_more);
        ("inverse_square: the second distance is", one_or_more); ("inverse_square: the intensity is asked", [ "further away"; "nearer" ]);
        ("inverse_square: one distance is so many times the other", numbers ratios_offered); ("inverse_square: nearer distance", numbers nearer_offered);
        ("inverse_square: weaker intensity", numbers weaker_offered);
        ( "moving_siren: frequency, speed and direction",
          List.concat_map
            (fun frequency -> List.concat_map (fun speed -> List.map (fun nearer -> siren_name frequency speed nearer) both) siren_speeds_offered)
            sirens_offered );
        ( "resonance_speed: quarter wave, speed and correction",
          List.concat_map
            (fun quarter -> List.concat_map (fun speed -> List.map (fun correction -> tube_name quarter speed correction) corrections_offered) tube_speeds_offered)
            quarters_offered );
        ( "lowest_from_neighbours: resonator, lowest note and place",
          List.concat_map (fun pipe -> List.concat_map (fun lowest -> List.map (fun place -> neighbours_name pipe lowest place) places_offered) lowest_offered) both ) ]
    @ sorts
  in
  List.iter
    (fun (topic, offered) ->
      let met = Option.value ~default:[] (Hashtbl.find_opt noted topic) in
      List.iter (fun choice -> if not (List.mem choice met) then fail (Printf.sprintf "never generated: %s %s" topic choice)) offered;
      let offered = offered @ Option.value ~default:[] (List.assoc_opt topic seldom) in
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
  if !failures = 0 then print_endline "Rhema waves tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d waves test(s) failed." !failures);
    exit 1
  end
