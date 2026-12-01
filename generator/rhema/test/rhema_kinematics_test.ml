(* Independent checks for kinematics.rhm. Nothing here uses the grammar's
   formulas of motion. Every question is matched against the whole sentence
   of its form, each number in the sentence is read from a group, and the
   answer is found again from what was read by acting the motion out: an
   acceleration is integrated numerically into a velocity and the velocity
   into a place (a four-point Gauss-Legendre rule, which is exact for the
   motions asked about up to rounding), and the moment at which something
   happens (the car stands, the stone is at the top or on the ground, one
   car is level with the other) is found by stepping forward until a sign
   has changed and halving the interval. The engine's exact answer must
   agree with what is found to one part in a thousand million. Form by form:

   - final_velocity: the velocity after the printed time of a particle that
     starts at the printed velocity under the printed acceleration, taken
     with a minus sign where the particle slows down. The promise: a slowing
     particle still moves forward at the end. The mistake deceleration_added
     acts the same motion out with the acceleration added in every case; on
     a particle that speeds up this is the right answer, and the mistake must
     not be listed there.
   - distance_covered: the place of the same particle after the printed
     time. The mistake half_forgotten: the part of the distance that the
     acceleration adds (the distance less what the particle would cover at
     its first velocity) is the a t^2 / 2, and without its half it is twice
     as much.
   - mean_speed: the time of each part is its printed distance over its
     printed speed, and the mean speed is the whole distance over the whole
     time, in exact fractions. The promises: the two times are different,
     and the plain mean of the two speeds, which is what the mistake
     speeds_averaged gives, is more than 2% away from the answer.
   - stopping_distance: the car is acted out under its deceleration until
     its velocity is 0, and its place is read there. The law v^2 = u^2 +
     2 a s, solved for s by halving with v = 0, must give the same distance;
     the mistake two_forgotten solves the law without its 2 in the same way.
   - velocity_from_position, acceleration_from_position: the printed cubic
     is read into a list of coefficients, which is differentiated once or
     twice term by term and evaluated at the printed time; this must agree
     with symmetric difference quotients of the position itself. The mistake
     differentiated_once gives the velocity where the acceleration is asked;
     where the two happen to be equal it must not be listed, and the form
     that asks for the velocity lists no mistake.
   - greatest_height, time_of_flight: the stone is acted out under the
     printed gravity; the top is where its velocity is 0, and it is back
     where its height is 0 again after the top. The mistake two_forgotten
     solves v^2 = u^2 + a s for the height, as for the car; way_up_only
     gives the time to the top, which must be half the time of flight. The
     grammar makes both mistakes in one rule; each bears on one of the two
     questions and leaves the other as it is, so each question lists one.
   - distance_travelled: the printed velocity is looked at on a fine grid,
     the moment at which it changes sign is found by halving, and its
     integral is taken piece by piece; the distance is the sum of the sizes
     of the pieces, and the mistake displacement_given is their plain sum.
     The promises: the motion turns round once, at a whole number of
     seconds, before the printed time.
   - horizontal_throw: a stone at rest at the printed height is acted out
     under the printed gravity until its height is 0; in that time it goes
     forward at the printed speed. The promise: it falls for a whole number
     of seconds, the square root of 2 h / g. The mistake root_forgotten goes
     forward for 2 h / g seconds.
   - three_stages: the train is acted out stage by stage: from rest under
     the printed acceleration, then at the speed reached, then under the
     constant deceleration that takes that speed away in the printed time,
     at the end of which it must be at rest; the place at the end is the
     area under the graph of its velocity. The mistake full_speed_throughout
     runs a train at the speed reached for all three times.
   - catching_time, catching_distance: both cars are acted out, the first at
     its constant speed and the second from rest under its acceleration. The
     moment at which their speeds are equal is found first, at which the
     first car must still be ahead; the moment after that at which they are
     level is the answer, or the place of the second car then. The mistake
     speeds_equal gives the first of the two moments, or the place of the
     second car at it.

   Every answer is a whole number or a fraction; the velocities, the
   accelerations and the distance of the horizontal throw are whole numbers,
   and every other form gives answers of both sorts. Every answer but a
   velocity or an acceleration read from a position is positive. No number
   that stands before a unit is 1, so that no unit is in the plural after a
   1: a particle passes a point at 2 metres per second or more, or starts
   from rest.

   Besides the answers: the mistakes a form declares are listed on each of
   its questions, in the order of their declarations, each with the value
   found here, described in the words of the header's list, and far enough
   from the right answer for WeBWorK's grading (one part in a thousand) not
   to take it for right: more than 1% away, or, where the right answer is a
   whole number, which the engine has graded more tightly, a different number
   more than 0.2% away below 1000; a mistake that comes to the right answer
   is left out, and only then. Each kind appears at its price alone and
   spends its budget; a budget outside 1..3 gives no question; the budget the
   grammar sets itself is the middle price; and the numbers each form is
   asked with are exactly those the grammar offers, none missing and none
   more. The ranges and the descriptions are the only things taken from the
   grammar. The weights are not looked at.

   The working of this file is itself tried first: the integration and the
   halving on functions with known answers, and each motion against a
   textbook exercise whose answer is known. *)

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

(* The whole number that a number is, if it is one. *)
let whole x =
  let nearest = Float.round x in
  if Float.abs (x -. nearest) <= 1e-9 then Some (int_of_float nearest) else None

(* ---- Numerical working ---------------------------------------------------- *)

(* The integral of g from a to b by the four-point Gauss-Legendre rule,
   which is exact for a polynomial of degree 7 or less. *)
let integral g a b =
  let nodes = [ (-0.8611363115940526, 0.3478548451374538); (-0.3399810435848563, 0.6521451548625461);
                (0.3399810435848563, 0.6521451548625461); (0.8611363115940526, 0.3478548451374538) ] in
  let middle = (a +. b) /. 2.0 and half = (b -. a) /. 2.0 in
  half *. List.fold_left (fun sum (t, w) -> sum +. (w *. g (middle +. (half *. t)))) 0.0 nodes

(* Where g, which has one sign at `low` and the other at `high`, is 0
   between them: by halving the interval until it cannot be halved. *)
let root g low high =
  let at_low = g low and at_high = g high in
  if at_low = 0.0 then low
  else if at_high = 0.0 then high
  else if at_low > 0.0 = (at_high > 0.0) then failwith "the sign does not change in the interval"
  else begin
    let a = ref low and b = ref high and found = ref None in
    while !found = None do
      let m = (!a +. !b) /. 2.0 in
      if m <= !a || m >= !b then found := Some !a
      else
        let at_m = g m in
        if at_m = 0.0 then found := Some m else if at_m > 0.0 = (at_low > 0.0) then a := m else b := m
    done;
    match !found with Some x -> x | None -> low
  end

(* The first moment after `start` at which g, which is not 0 at `start`,
   comes to 0: strides forward, each twice the one before, until the sign
   has changed, and the interval is halved. *)
let zero_after g start =
  let at_start = g start in
  if at_start = 0.0 then failwith "the search starts on a zero";
  let rec stride h =
    if h > 1e6 then failwith "the sign never changes"
    else
      let later = g (start +. h) in
      if later = 0.0 || later > 0.0 <> (at_start > 0.0) then start +. h else stride (2.0 *. h)
  in
  root g start (stride 1.0)

(* ---- Motion in a line, acted out ---------------------------------------------- *)

(* Where a particle is and how fast it moves. *)
type state = { place : float; speed : float }

let at_rest = { place = 0.0; speed = 0.0 }
let moving_at speed = { place = 0.0; speed }

(* The particle after a time under a constant acceleration: the acceleration
   is integrated into the velocity, and the velocity into the place. *)
let advance state ~acceleration ~duration =
  let velocity t = state.speed +. integral (fun _ -> acceleration) 0.0 t in
  { place = state.place +. integral velocity 0.0 duration; speed = velocity duration }

(* A particle that moves at `speed` and loses `deceleration` of it a second:
   the moment at which it stands, and how far it has gone by then. *)
let brought_to_rest ~speed ~deceleration =
  let after t = advance (moving_at speed) ~acceleration:(-.deceleration) ~duration:t in
  let stop = zero_after (fun t -> (after t).speed) 0.0 in
  (stop, (after stop).place)

(* The distance s at which the law v^2 = u^2 + k a s gives the velocity 0
   under a deceleration: with the factor 2 this is the law of motion, with
   the factor 1 the law without its 2. *)
let distance_by_law ~factor ~speed ~deceleration =
  zero_after (fun s -> (speed *. speed) -. (factor *. deceleration *. s)) 0.0

(* A stone thrown straight up from the ground: the moment at which it is at
   the top, the height of the top, and the moment at which it is on the
   ground again. *)
let thrown_up ~speed ~gravity =
  let top, height = brought_to_rest ~speed ~deceleration:gravity in
  let after t = advance (moving_at speed) ~acceleration:(-.gravity) ~duration:t in
  (top, height, zero_after (fun t -> (after t).place) top)

(* How long a stone let go at a height falls. *)
let time_of_fall ~height ~gravity =
  zero_after (fun t -> (advance { place = height; speed = 0.0 } ~acceleration:(-.gravity) ~duration:t).place) 0.0

(* The moments before `until` at which a velocity changes sign: it is looked
   at on a fine grid, and the interval in which the sign changes is halved. *)
let turns velocity until =
  let steps = 600 in
  let at i = until *. float_of_int i /. float_of_int steps in
  let rec from i found =
    if i >= steps then List.rev found
    else
      let before = velocity (at i) and after = velocity (at (i + 1)) in
      if (before > 0.0 && after <= 0.0) || (before < 0.0 && after >= 0.0) then
        from (i + 1) (root velocity (at i) (at (i + 1)) :: found)
      else from (i + 1) found
  in
  from 0 []

(* The displacement of a particle with the given velocity over each stretch
   of the time up to `until` in which it moves one way, and the moments at
   which it turns. *)
let stretches velocity until =
  let moments = List.filter (fun t -> t < until) (turns velocity until) in
  let rec pieces start = function
    | [] -> [ integral velocity start until ]
    | turn :: rest -> integral velocity start turn :: pieces turn rest
  in
  (moments, pieces 0.0 moments)

(* A train that starts from rest, speeds up for a time, keeps its speed for a
   time and slows down at a constant rate to rest in a time: the speed it
   reaches and how far it goes. *)
let three_stages ~acceleration ~speeding ~steady ~slowing =
  let first = advance at_rest ~acceleration ~duration:speeding in
  let second = advance first ~acceleration:0.0 ~duration:steady in
  (* the constant rate that takes the whole speed away in the time *)
  let third = advance second ~acceleration:(-.(second.speed /. slowing)) ~duration:slowing in
  if not (same third.speed 0.0) then failwith "the train is not at rest at the end";
  (first.speed, third.place)

(* A car at a constant speed passes a second car, which starts from rest at
   that moment under a constant acceleration: the moment at which the speeds
   are equal, the moment at which the second car is level with the first,
   and the place of the second car at any moment. *)
let chase ~speed ~acceleration =
  let first t = advance (moving_at speed) ~acceleration:0.0 ~duration:t in
  let second t = advance at_rest ~acceleration ~duration:t in
  let equal = zero_after (fun t -> (first t).speed -. (second t).speed) 0.0 in
  if not ((first equal).place > (second equal).place) then failwith "the first car is not ahead when the speeds are equal";
  let level = zero_after (fun t -> (first t).place -. (second t).place) equal in
  (equal, level, fun t -> (second t).place)

(* ---- Polynomials as lists of coefficients, the constant first ------------- *)

let derivative = function [] -> [] | _ :: higher -> List.mapi (fun i c -> (i + 1) * c) higher
let value coefficients t = List.fold_right (fun c above -> c + (t * above)) coefficients 0

(* The first and the second rate of change of a cubic at a point, from the
   cubic itself: symmetric difference quotients at the steps 1 and 1/2,
   whose error for a cubic is a multiple of the square of the step and is
   taken out between the two; and the second difference, which is exact for
   a cubic. Every number in it is a whole number of eighths, so nothing is
   rounded. *)
let rates_by_differences coefficients t =
  let s x = List.fold_right (fun c above -> float_of_int c +. (x *. above)) coefficients 0.0 in
  let t = float_of_int t in
  let quotient h = (s (t +. h) -. s (t -. h)) /. (2.0 *. h) in
  (((4.0 *. quotient 0.5) -. quotient 1.0) /. 3.0, s (t +. 1.0) -. (2.0 *. s t) +. s (t -. 1.0))

(* ---- Exact fractions -------------------------------------------------------- *)

(* A fraction in lowest terms with a positive denominator. *)
type fraction = { top : int; bottom : int }

let fraction n d =
  if d = 0 then failwith "a fraction over 0";
  let rec gcd a b = if b = 0 then abs a else gcd b (a mod b) in
  let g = gcd n d * if d < 0 then -1 else 1 in
  { top = n / g; bottom = d / g }

let plus a b = fraction ((a.top * b.bottom) + (b.top * a.bottom)) (a.bottom * b.bottom)
let minus a b = fraction ((a.top * b.bottom) - (b.top * a.bottom)) (a.bottom * b.bottom)
let times a b = fraction (a.top * b.top) (a.bottom * b.bottom)
let over a b = fraction (a.top * b.bottom) (a.bottom * b.top)
let size a = { a with top = abs a.top }
let more a b = a.top * b.bottom > b.top * a.bottom
let worth a = float_of_int a.top /. float_of_int a.bottom

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

(* A coefficient in front of a letter: left out when it is 1, and never 0. *)
let coefficient text =
  if text = "" then 1
  else
    let n = integer text in
    if n < 2 then failwith ("a coefficient that is not written so: " ^ text) else n

let words = Str.quote

(* The groups of a sentence that is matched from end to end; a group in a
   part of the sentence that is not there is None. *)
let read count pattern prompt =
  if Str.string_match (Str.regexp pattern) prompt 0 && Str.match_end () = String.length prompt then
    List.init count (fun n -> match Str.matched_group (n + 1) prompt with text -> Some text | exception Not_found -> None)
  else failwith "the wording is not the expected one"

(* The numbers of a sentence all of whose groups are numbers. *)
let numbers count pattern prompt =
  List.map (function Some text -> integer text | None -> failwith "a number is missing") (read count pattern prompt)

let a_number = "\\([0-9]+\\)"
let a_factor = "\\([0-9]*\\)"

(* Whether a text has a 1 before a unit, which is then in the plural. *)
let one_before_a_unit =
  let pattern = Str.regexp (words "[`1`] " ^ "\\(metres\\|seconds\\|kilometres\\)") in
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

(* ---- Price 1 ---------------------------------------------------------------- *)

let final_velocity_sentence =
  words "A particle moving in a straight line at [`" ^ a_number ^ words "`] metres per second "
  ^ "\\(speeds up\\|slows down\\)"
  ^ words " at a constant [`" ^ a_number ^ words "`] metres per second squared. Find its velocity [`" ^ a_number
  ^ words "`] seconds later, in metres per second."

let examine_final_velocity prompt =
  match read 4 final_velocity_sentence prompt with
  | [ Some u; Some change; Some a; Some t ] ->
      let u = integer u and a = integer a and t = integer t in
      note "final_velocity: the particle" change;
      note_number "final_velocity: velocity" u;
      note_number "final_velocity: acceleration" a;
      note_number "final_velocity: time" t;
      let later acceleration = (advance (moving_at (float_of_int u)) ~acceleration ~duration:(float_of_int t)).speed in
      let a = float_of_int a in
      let slowing = change = "slows down" in
      let right = later (if slowing then -.a else a) in
      if slowing then begin
        match whole right with
        | Some left when left > 0 -> note_number "final_velocity: velocity left when slowing, up to 3" (min left 3)
        | _ -> failwith "the slowing particle does not move forward at the end"
      end;
      (* the student adds whatever the particle does *)
      (right, [ ("deceleration_added", later a) ])
  | _ -> failwith "four fields were expected"

let distance_sentence =
  words "A particle " ^ "\\(" ^ words "starts from rest" ^ "\\|" ^ words "passes a point at [`" ^ a_number
  ^ words "`] metres per second" ^ "\\)"
  ^ words " and moves in a straight line with a constant acceleration of [`"
  ^ a_number
  ^ words "`] metres per second squared. How far does it go in the next [`"
  ^ a_number ^ words "`] seconds, in metres?"

let examine_distance prompt =
  match read 4 distance_sentence prompt with
  | [ Some _; passing; Some a; Some t ] ->
      let u =
        match passing with
        | None -> 0
        | Some text ->
            let u = integer text in
            if u < 2 then failwith "a particle that passes a point at less than 2 metres per second" else u
      in
      let a = integer a and t = integer t in
      note_number "distance_covered: velocity" u;
      note_number "distance_covered: acceleration" a;
      note_number "distance_covered: time" t;
      let gone acceleration = (advance (moving_at (float_of_int u)) ~acceleration ~duration:(float_of_int t)).place in
      let right = gone (float_of_int a) and steady = gone 0.0 in
      (* what the acceleration adds to the distance is the a t^2 / 2: without
         its half it is twice as much *)
      (right, [ ("half_forgotten", steady +. (2.0 *. (right -. steady))) ])
  | _ -> failwith "four fields were expected"

let mean_sentence =
  words "A car covers [`" ^ a_number ^ words "`] kilometres at [`" ^ a_number ^ words "`] kilometres per hour and then [`"
  ^ a_number ^ words "`] kilometres at [`" ^ a_number
  ^ words "`] kilometres per hour. Find its mean speed for the whole journey, in kilometres per hour."

(* The mean speed of a journey in two parts, each given by its distance and
   its speed, and the plain mean of the two speeds. *)
let mean_speeds (distance1, speed1) (distance2, speed2) =
  let time1 = fraction distance1 speed1 and time2 = fraction distance2 speed2 in
  (over (fraction (distance1 + distance2) 1) (plus time1 time2), over (fraction (speed1 + speed2) 1) (fraction 2 1), time1, time2)

let examine_mean prompt =
  match numbers 4 mean_sentence prompt with
  | [ distance1; speed1; distance2; speed2 ] ->
      let mean, plain, time1, time2 = mean_speeds (distance1, speed1) (distance2, speed2) in
      if time1.bottom <> 1 || time2.bottom <> 1 then failwith "a part does not take a whole number of hours";
      if time1 = time2 then failwith "the two parts take the same time";
      let apart = size (minus mean plain) in
      if not (more apart (times mean (fraction 1 50))) then failwith "the plain mean of the speeds is within 2% of the answer";
      note_number "mean_speed: first speed" speed1;
      note_number "mean_speed: second speed" speed2;
      note_number "mean_speed: first time" time1.top;
      note_number "mean_speed: second time" time2.top;
      note "mean_speed: the plain mean is" (if more apart (times mean (fraction 1 40)) then "more than 2.5% away" else "2% to 2.5% away");
      (worth mean, [ ("speeds_averaged", worth plain) ])
  | _ -> failwith "four fields were expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

let stopping_sentence =
  words "A car moving at [`" ^ a_number ^ words "`] metres per second brakes with a constant deceleration of [`" ^ a_number
  ^ words "`] metres per second squared. How far does it go before it stops, in metres?"

(* The distance in which a speed is lost under a deceleration, and what the
   law without its 2 makes of it. The law with its 2 must give the distance
   that the motion gives. *)
let stopping_values ~speed ~deceleration =
  let _, right = brought_to_rest ~speed ~deceleration in
  if not (same right (distance_by_law ~factor:2.0 ~speed ~deceleration)) then
    failwith "the law v^2 = u^2 + 2 a s does not give the distance of the motion";
  (right, distance_by_law ~factor:1.0 ~speed ~deceleration)

let examine_stopping prompt =
  match numbers 2 stopping_sentence prompt with
  | [ u; a ] ->
      note_number "stopping_distance: speed" u;
      note_number "stopping_distance: deceleration" a;
      let right, slip = stopping_values ~speed:(float_of_int u) ~deceleration:(float_of_int a) in
      (right, [ ("two_forgotten", slip) ])
  | _ -> failwith "two fields were expected"

let position_sentence asked =
  words "The position of a particle on a straight line after [`t`] seconds is [`s = " ^ a_factor ^ words "t^3 " ^ "\\([-+]\\) "
  ^ a_factor ^ words "t^2" ^ "\\( \\+ " ^ a_factor ^ "t\\)?"
  ^ words ("`] metres. Find its " ^ asked ^ " when [`t = ")
  ^ a_number ^ words "`]."

let examine_position k prompt =
  let asked = if k = "velocity_from_position" then "velocity, in metres per second," else "acceleration, in metres per second squared," in
  match read 6 (position_sentence asked) prompt with
  | [ Some cubic; Some sign; Some square; linear_term; linear; Some t ] ->
      let a = coefficient cubic in
      let b = coefficient square * if sign = "-" then -1 else 1 in
      let c = match (linear_term, linear) with None, _ -> 0 | Some _, Some text -> coefficient text | Some _, None -> failwith "a term without its coefficient" in
      let t = integer t in
      note_number (k ^ ": coefficient of t^3") a;
      note_number (k ^ ": coefficient of t^2") b;
      note_number (k ^ ": coefficient of t") c;
      note_number (k ^ ": time") t;
      let position = [ 0; c; b; a ] in
      let velocity = value (derivative position) t and acceleration = value (derivative (derivative position)) t in
      let first_rate, second_rate = rates_by_differences position t in
      if not (same first_rate (float_of_int velocity) && same second_rate (float_of_int acceleration)) then
        failwith "the derivatives are not the rates of change of the position";
      if k = "velocity_from_position" then (float_of_int velocity, [])
      else begin
        note "acceleration_from_position: the velocity is" (if velocity = acceleration then "the acceleration" else "another number");
        (float_of_int acceleration, [ ("differentiated_once", float_of_int velocity) ])
      end
  | _ -> failwith "six fields were expected"

let thrown_sentence asked =
  words "A stone is thrown straight up from the ground at [`" ^ a_number
  ^ words "`] metres per second. Take the acceleration of gravity to be [`" ^ a_number
  ^ words ("`] metres per second squared. " ^ asked)

let examine_thrown k prompt =
  let asked = if k = "greatest_height" then "How high does it rise, in metres?" else "After how many seconds is it back on the ground?" in
  match numbers 2 (thrown_sentence asked) prompt with
  | [ u; g ] ->
      note_number (k ^ ": speed") u;
      note_number (k ^ ": gravity") g;
      let speed = float_of_int u and gravity = float_of_int g in
      let top, height, back = thrown_up ~speed ~gravity in
      if k = "greatest_height" then begin
        let by_law, slip = stopping_values ~speed ~deceleration:gravity in
        if not (same by_law height) then failwith "the stone does not rise as far as a car braking so hard goes";
        (height, [ ("two_forgotten", slip) ])
      end
      else begin
        if not (same (2.0 *. top) back) then failwith "the time to the top is not half the time of flight";
        (back, [ ("way_up_only", top) ])
      end
  | _ -> failwith "two fields were expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

let turning_sentence =
  words "The velocity of a particle on a straight line after [`t`] seconds is [`v = " ^ a_number ^ " - " ^ a_factor
  ^ words "t`] metres per second. Find the distance it travels in the first [`"
  ^ a_number ^ words "`] seconds, in metres."

(* The distance travelled and the displacement of a particle with the
   velocity start - slope t in a time, and the moments at which it turns. *)
let turning_values ~start ~slope ~until =
  let moments, pieces = stretches (fun t -> start -. (slope *. t)) until in
  (List.fold_left (fun sum piece -> sum +. Float.abs piece) 0.0 pieces, List.fold_left ( +. ) 0.0 pieces, moments)

let examine_turning prompt =
  match read 3 turning_sentence prompt with
  | [ Some start; Some slope; Some until ] -> (
      let start = integer start and slope = coefficient slope and until = integer until in
      let travelled, displacement, moments =
        turning_values ~start:(float_of_int start) ~slope:(float_of_int slope) ~until:(float_of_int until)
      in
      match List.map whole moments with
      | [ Some turn ] when turn > 0 && turn < until ->
          note_number "distance_travelled: deceleration" slope;
          note_number "distance_travelled: time of the turn" turn;
          note_number "distance_travelled: time after the turn" (until - turn);
          (travelled, [ ("displacement_given", displacement) ])
      | [ _ ] -> failwith "the particle does not turn at a whole number of seconds"
      | _ -> failwith "the particle does not turn round once in the time")
  | _ -> failwith "three fields were expected"

let horizontal_sentence =
  words "A stone is thrown horizontally at [`" ^ a_number ^ words "`] metres per second from a point [`" ^ a_number
  ^ words "`] metres above level ground. Take the acceleration of gravity to be [`"
  ^ a_number
  ^ words "`] metres per second squared. How far from the point below the throw does it land, in metres?"

let examine_horizontal prompt =
  match numbers 3 horizontal_sentence prompt with
  | [ u; h; g ] ->
      note_number "horizontal_throw: speed" u;
      note_number "horizontal_throw: height" h;
      note_number "horizontal_throw: gravity" g;
      let height = float_of_int h and gravity = float_of_int g in
      let fall = time_of_fall ~height ~gravity in
      if whole fall = None then failwith "the stone does not fall for a whole number of seconds";
      (* what the mistake leaves the root out of *)
      let unrooted = 2.0 *. height /. gravity in
      if not (same (fall *. fall) unrooted) then failwith "the time of the fall is not the square root of 2 h / g";
      let forward duration = (advance (moving_at (float_of_int u)) ~acceleration:0.0 ~duration).place in
      (forward fall, [ ("root_forgotten", forward unrooted) ])
  | _ -> failwith "three fields were expected"

let stages_sentence =
  words "A train starts from rest and speeds up at a constant [`" ^ a_number ^ words "`] metres per second squared for [`"
  ^ a_number
  ^ words "`] seconds, keeps the speed it has reached for [`"
  ^ a_number
  ^ words "`] seconds, and then slows down at a constant rate to rest in [`"
  ^ a_number
  ^ words "`] seconds. How far does it go in all, in metres?"

let examine_stages prompt =
  match numbers 4 stages_sentence prompt with
  | [ a; p; q; r ] ->
      note_number "three_stages: acceleration" a;
      note_number "three_stages: time of speeding up" p;
      note_number "three_stages: time at full speed" q;
      note_number "three_stages: time of slowing down" r;
      let speeding = float_of_int p and steady = float_of_int q and slowing = float_of_int r in
      let full_speed, right = three_stages ~acceleration:(float_of_int a) ~speeding ~steady ~slowing in
      (* a train at the full speed for all three times *)
      let slip = (advance (moving_at full_speed) ~acceleration:0.0 ~duration:(speeding +. steady +. slowing)).place in
      (right, [ ("full_speed_throughout", slip) ])
  | _ -> failwith "four fields were expected"

let chase_sentence asked =
  words "A car moving at a constant [`" ^ a_number
  ^ words "`] metres per second passes a second car at rest. At that moment the second car starts after it with a constant acceleration of [`"
  ^ a_number
  ^ words ("`] metres per second squared. " ^ asked)

let examine_chase k prompt =
  let asked =
    if k = "catching_time" then "After how many seconds does the second car catch the first?"
    else "How far has the second car gone when it catches the first, in metres?"
  in
  match numbers 2 (chase_sentence asked) prompt with
  | [ v; a ] ->
      note_number (k ^ ": speed") v;
      note_number (k ^ ": acceleration") a;
      let equal, level, gone = chase ~speed:(float_of_int v) ~acceleration:(float_of_int a) in
      if k = "catching_time" then (level, [ ("speeds_equal", equal) ]) else (gone level, [ ("speeds_equal", gone equal) ])
  | _ -> failwith "two fields were expected"

(* The right answer of a question and what each mistake that bears on its
   form makes of it, found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match kind q with
  | "final_velocity" -> examine_final_velocity prompt
  | "distance_covered" -> examine_distance prompt
  | "mean_speed" -> examine_mean prompt
  | "stopping_distance" -> examine_stopping prompt
  | ("velocity_from_position" | "acceleration_from_position") as k -> examine_position k prompt
  | ("greatest_height" | "time_of_flight") as k -> examine_thrown k prompt
  | "distance_travelled" -> examine_turning prompt
  | "horizontal_throw" -> examine_horizontal prompt
  | "three_stages" -> examine_stages prompt
  | ("catching_time" | "catching_distance") as k -> examine_chase k prompt
  | k -> failwith ("unknown kind " ^ k)

(* ---- The engine's answer ------------------------------------------------------ *)

(* What a value is worth, and whether it is a whole number: every answer of
   this grammar is a number. *)
let reading = function
  | Rhema_engine.Num n -> (Rhema_number.to_float n, Rhema_number.is_integer n)
  | other -> failwith ("an answer of an unexpected type: " ^ Rhema_engine.describe_value other)

(* ---- The working of this file, tried on examples --------------------------- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  List.iter
    (fun text -> expect ("this number should be refused: " ^ text) (refused (fun () -> integer text)))
    [ "01"; ""; "+3"; "3 "; "3.0"; "x" ];
  expect "a number is read" (integer "36" = 36 && integer "0" = 0);
  expect "a 1 before a unit is seen"
    (one_before_a_unit "at [`1`] metres per second" && one_before_a_unit "in [`1`] seconds, and" && one_before_a_unit "[`1`] kilometres"
    && (not (one_before_a_unit "at [`11`] metres per second, when [`t = 1`]"))
    && not (one_before_a_unit "is [`v = 1 - t`] metres per second"));
  expect "coefficients are read" (coefficient "" = 1 && coefficient "7" = 7);
  List.iter
    (fun text -> expect ("this coefficient should be refused: " ^ text) (refused (fun () -> coefficient text)))
    [ "1"; "0"; "02" ];
  expect "whole numbers are told from others" (whole 3.0 = Some 3 && whole 2.5 = None && whole (-4.0) = Some (-4) && whole 0.999 = None);
  expect "sameness" (same 0.0 1e-12 && same 2.4 (12.0 /. 5.0) && (not (same 100.0 100.001)) && not (same 0.0 0.001));
  (* the integration and the halving *)
  expect "the integral of x^6 from 0 to 2" (same (integral (fun x -> x ** 6.0) 0.0 2.0) (128.0 /. 7.0));
  expect "the integral of 3 from 1 to 5" (same (integral (fun _ -> 3.0) 1.0 5.0) 12.0);
  expect "the cube root of 27" (same (root (fun x -> (x *. x *. x) -. 27.0) 0.0 10.0) 3.0);
  expect "a root at an end" (root (fun x -> x -. 2.0) 2.0 5.0 = 2.0 && root (fun x -> x -. 5.0) 2.0 5.0 = 5.0);
  expect "no change of sign is refused" (refused (fun () -> root (fun x -> (x *. x) +. 1.0) 0.0 10.0));
  expect "the first zero of the cosine" (same (zero_after cos 0.0) (Float.pi /. 2.0));
  expect "the next zero of the sine after 1" (same (zero_after sin 1.0) Float.pi);
  expect "a search from a zero is refused" (refused (fun () -> zero_after sin 0.0));
  expect "a sign that never changes is refused" (refused (fun () -> zero_after (fun x -> x +. 1.0) 0.0));
  (* textbook exercises with known answers *)
  (let after = advance (moving_at 3.0) ~acceleration:2.0 ~duration:4.0 in
   expect "from 3 at 2 for 4: 11 and 28" (same after.speed 11.0 && same after.place 28.0));
  (let after = advance { place = 5.0; speed = 12.0 } ~acceleration:(-3.0) ~duration:6.0 in
   expect "from 12 at -3 for 6: -6 and 18 further" (same after.speed (-6.0) && same after.place 23.0));
  (let stop, distance = brought_to_rest ~speed:20.0 ~deceleration:5.0 in
   expect "a car at 20 braking at 5 stops after 4 and 40" (same stop 4.0 && same distance 40.0));
  expect "the law of motion and the law without its 2"
    (same (distance_by_law ~factor:2.0 ~speed:20.0 ~deceleration:5.0) 40.0 && same (distance_by_law ~factor:1.0 ~speed:20.0 ~deceleration:5.0) 80.0);
  (let top, height, back = thrown_up ~speed:15.0 ~gravity:10.0 in
   expect "a stone thrown up at 15: 1.5 to the top, 11.25 high, back after 3" (same top 1.5 && same height 11.25 && same back 3.0));
  (let top, height, back = thrown_up ~speed:49.0 ~gravity:9.8 in
   expect "a stone thrown up at 49 under 9.8: 5, 122.5, 10" (same top 5.0 && same height 122.5 && same back 10.0));
  expect "a fall of 45 takes 3, a fall of 10 the root of 2"
    (same (time_of_fall ~height:45.0 ~gravity:10.0) 3.0 && same (time_of_fall ~height:10.0 ~gravity:10.0) (sqrt 2.0));
  (let travelled, displacement, moments = turning_values ~start:6.0 ~slope:2.0 ~until:5.0 in
   expect "v = 6 - 2t for 5: 13 travelled, 5 from the start, a turn at 3"
     (same travelled 13.0 && same displacement 5.0 && List.map whole moments = [ Some 3 ]));
  (let travelled, displacement, moments = turning_values ~start:6.0 ~slope:2.0 ~until:2.0 in
   expect "v = 6 - 2t for 2: 8 either way, no turn" (same travelled 8.0 && same displacement 8.0 && moments = []));
  (let travelled, _, moments = turning_values ~start:5.0 ~slope:2.0 ~until:4.0 in
   expect "v = 5 - 2t for 4: 8.5 travelled, a turn at 2.5" (same travelled 8.5 && List.map whole moments = [ None ]));
  (let moments, pieces = stretches (fun t -> (t -. 1.0) *. (t -. 3.0)) 4.0 in
   expect "a velocity that turns twice"
     (List.length moments = 2 && List.length pieces = 3 && same (List.fold_left (fun sum piece -> sum +. Float.abs piece) 0.0 pieces) 4.0));
  (let full_speed, distance = three_stages ~acceleration:2.0 ~speeding:5.0 ~steady:10.0 ~slowing:4.0 in
   expect "a train: 2 for 5, 10 at speed, 4 to rest: 10 and 145" (same full_speed 10.0 && same distance 145.0));
  (let equal, level, gone = chase ~speed:10.0 ~acceleration:2.0 in
   expect "a car at 10 and one that starts at 2: equal at 5, level at 10 and 100"
     (same equal 5.0 && same level 10.0 && same (gone level) 100.0 && same (gone equal) 25.0));
  (* polynomials *)
  expect "the derivative of 2t^3 - 5t^2 + 7t + 1" (derivative [ 1; 7; -5; 2 ] = [ 7; -10; 6 ] && derivative [ 4 ] = [] && derivative [] = []);
  expect "a value" (value [ 1; 7; -5; 2 ] 3 = 31 && value [] 5 = 0);
  expect "the rates of 2t^3 - 5t^2 + 7t at 3" (rates_by_differences [ 0; 7; -5; 2 ] 3 = (31.0, 26.0));
  (* fractions *)
  expect "fractions are in lowest terms" (fraction 6 (-4) = { top = -3; bottom = 2 } && fraction 0 5 = { top = 0; bottom = 1 });
  expect "a fraction over 0 is refused" (refused (fun () -> fraction 1 0));
  expect "the arithmetic of fractions"
    (plus (fraction 1 2) (fraction 1 3) = fraction 5 6
    && minus (fraction 1 2) (fraction 1 3) = fraction 1 6
    && times (fraction 2 3) (fraction 3 4) = fraction 1 2
    && over (fraction 2 3) (fraction 4 9) = fraction 3 2
    && size (fraction (-2) 3) = fraction 2 3
    && more (fraction 2 3) (fraction 3 5)
    && (not (more (fraction 1 2) (fraction 2 4)))
    && worth (fraction 7 4) = 1.75);
  (let mean, plain, time1, time2 = mean_speeds (120, 60) (40, 40) in
   expect "120 at 60 and 40 at 40: 160 in 3 hours" (mean = fraction 160 3 && plain = fraction 50 1 && time1 = fraction 2 1 && time2 = fraction 1 1));
  (* what WeBWorK tells apart *)
  expect "1% away is not enough" (not (told_apart ~whole:false 100.0 101.0));
  expect "more than 1% away is" (told_apart ~whole:false 100.0 101.1 && told_apart ~whole:false 12.5 (-12.5));
  expect "a whole answer and another number" (told_apart ~whole:true 100.0 100.5 && told_apart ~whole:true 0.0 3.0);
  expect "a whole answer and a number too near" (not (told_apart ~whole:true 100.0 100.1));
  expect "a whole answer and itself" (not (told_apart ~whole:true 2000.0 2000.0) && not (told_apart ~whole:true 0.0 0.0));
  expect "a large whole answer and another number" (told_apart ~whole:true 2000.0 2001.0);
  (* answers as they are written *)
  expect "numbers are read"
    (reading (Rhema_engine.Num (Rhema_number.make 6 2)) = (3.0, true) && reading (Rhema_engine.Num (Rhema_number.make 7 2)) = (3.5, false));
  List.iter
    (fun (name, value) -> expect (name ^ " is refused") (refused (fun () -> reading value)))
    [ ("a text", Rhema_engine.Text "3"); ("a plain number", Rhema_engine.Plain (Rhema_engine.Num (Rhema_number.of_int 3))) ]

(* ---- The questions ----------------------------------------------------------- *)

let questions_at_each_budget = 6000
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ("deceleration_added", "adds a t where the particle slows down and a t is to be taken away");
    ("half_forgotten", "leaves out the half of a t^2 / 2");
    ("speeds_averaged", "averages the two speeds as they stand, where the whole distance is to be divided by the whole time");
    ("two_forgotten", "leaves out the 2 of v^2 = u^2 + 2 a s");
    ("differentiated_once", "differentiates the position once and gives the velocity, where the acceleration is asked");
    ("way_up_only", "gives the time to the highest point, half the time of flight");
    ("displacement_given", "gives the displacement, in which the way back is taken off the way out");
    ("root_forgotten", "takes the time of the fall to be 2 h / g, without the square root");
    ( "full_speed_throughout",
      "counts the times of speeding up and slowing down at the full speed, where the mean speed there is half of it" );
    ("speeds_equal", "gives the time at which the two speeds are equal, when the car in front is still ahead") ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* The kinds, their prices, the mistakes that bear on them, the type of
   their answers (a whole number, or a number that is whole in some
   questions and a fraction in others), and whether the answer is a positive
   number in every question. *)
type shape = Whole | Whole_or_fraction

let kinds =
  [ ("final_velocity", 1, [ "deceleration_added" ], Whole, true); ("distance_covered", 1, [ "half_forgotten" ], Whole_or_fraction, true);
    ("mean_speed", 1, [ "speeds_averaged" ], Whole_or_fraction, true);
    ("stopping_distance", 2, [ "two_forgotten" ], Whole_or_fraction, true); ("velocity_from_position", 2, [], Whole, false);
    ("acceleration_from_position", 2, [ "differentiated_once" ], Whole, false);
    ("greatest_height", 2, [ "two_forgotten" ], Whole_or_fraction, true); ("time_of_flight", 2, [ "way_up_only" ], Whole_or_fraction, true);
    ("distance_travelled", 3, [ "displacement_given" ], Whole_or_fraction, true); ("horizontal_throw", 3, [ "root_forgotten" ], Whole, true);
    ("three_stages", 3, [ "full_speed_throughout" ], Whole_or_fraction, true);
    ("catching_time", 3, [ "speeds_equal" ], Whole_or_fraction, true); ("catching_distance", 3, [ "speeds_equal" ], Whole_or_fraction, true) ]

let lookup k = List.find_opt (fun (name, _, _, _, _) -> name = k) kinds

let examine k p (q : Rhema_engine.question) =
  let bearing, shape, positive = match lookup k with Some (_, _, bearing, shape, positive) -> (bearing, shape, positive) | None -> ([], Whole, false) in
  match q.Rhema_engine.answers with
  | [] | _ :: _ :: _ -> fail (Printf.sprintf "%s: one answer was expected for %S" k p)
  | [ answer ] -> (
      match reading answer with
      | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
      | got, is_whole -> (
          if q.Rhema_engine.answer <> answer then fail (Printf.sprintf "%s: the first answer is not the answer, for %S" k p);
          (match shape with
           | Whole -> if not is_whole then fail (Printf.sprintf "%s: the answer %.12g is not a whole number, for %S" k got p)
           | Whole_or_fraction -> note (k ^ ": the answer is") (if is_whole then "a whole number" else "a fraction"));
          if positive && not (got > 0.0) then fail (Printf.sprintf "%s: the answer %.12g is not a positive number, for %S" k got p);
          match expected q with
          | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
          | want, slips ->
              if not (same got want) then fail (Printf.sprintf "%s: answer %.12g, worked out %.12g, for %S" k got want p);
              if List.map fst slips <> bearing then fail (Printf.sprintf "%s: the mistakes worked out are not those that bear on it" k);
              (* a mistake that comes to the right answer is not one here *)
              let slips = List.filter (fun (_, slip) -> not (same slip want)) slips in
              List.iter
                (fun (name, slip) ->
                  if not (told_apart ~whole:is_whole want slip) then
                    fail (Printf.sprintf "%s: %s, worked out %.12g, is too near the answer %.12g, for %S" k name slip want p))
                slips;
              let due = List.map fst slips in
              let made = q.Rhema_engine.mistakes in
              let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) made in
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
                      | given, _ -> (
                          if not (told_apart ~whole:is_whole got given) then
                            fail (Printf.sprintf "%s: %s gives %.12g, too near the answer %.12g, for %S" k m.mistake given got p);
                          match List.assoc_opt m.mistake slips with
                          | Some slip when not (same given slip) ->
                              fail (Printf.sprintf "%s: %s gives %.12g, worked out %.12g, for %S" k m.mistake given slip p)
                          | _ -> ()))
                  | _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                made))

let () =
  trials ();
  (* the mistakes that bear on a kind are in the order of their declarations *)
  List.iter
    (fun (k, _, bearing, _, _) ->
      if List.filter (fun name -> List.mem name bearing) declared_order <> bearing then fail (k ^ ": its mistakes are not in the order of the header"))
    kinds;
  let base = load_file "kinematics.rhm" in
  let seen = Hashtbl.create 16 and generated = Hashtbl.create 4 in
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at_each_budget - 1 do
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
          | Some (_, price, _, _, _) -> if price <> cost then fail (Printf.sprintf "%s at cost %d" k cost) else examine k p q)
    done
  done;
  for cost = 1 to 3 do
    let count = Option.value ~default:0 (Hashtbl.find_opt generated cost) in
    if count < questions_at_each_budget / 2 then fail (Printf.sprintf "only %d questions at cost %d" count cost)
  done;
  List.iter (fun (k, _, _, _, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) kinds;
  (* Every choice the grammar offers is taken at least once, and no other. *)
  let ints first last = List.init (last - first + 1) (fun n -> first + n) in
  let range first last = List.map string_of_int (ints first last) in
  let fives = List.map (fun n -> string_of_int (5 * n)) (ints 2 12) in
  let position k =
    [ (k ^ ": coefficient of t^3", range 1 4); (k ^ ": coefficient of t^2", range (-6) (-1) @ range 1 6);
      (k ^ ": coefficient of t", range 0 9); (k ^ ": time", range 1 5) ]
  in
  let thrown k = [ (k ^ ": speed", range 2 60); (k ^ ": gravity", [ "10" ]) ] in
  let chased k = [ (k ^ ": speed", range 4 30); (k ^ ": acceleration", range 2 6) ] in
  let sorts =
    List.filter_map
      (fun (k, _, _, shape, _) -> if shape = Whole_or_fraction then Some (k ^ ": the answer is", [ "a whole number"; "a fraction" ]) else None)
      kinds
  in
  let choices =
    [ ("final_velocity: the particle", [ "speeds up"; "slows down" ]); ("final_velocity: velocity", range 2 30);
      ("final_velocity: acceleration", range 2 6); ("final_velocity: time", range 2 10);
      ("final_velocity: velocity left when slowing, up to 3", range 1 3); ("distance_covered: velocity", "0" :: range 2 20);
      ("distance_covered: acceleration", range 2 8); ("distance_covered: time", range 2 10); ("mean_speed: first speed", fives);
      ("mean_speed: second speed", fives); ("mean_speed: first time", range 1 6); ("mean_speed: second time", range 1 6);
      ("mean_speed: the plain mean is", [ "2% to 2.5% away"; "more than 2.5% away" ]); ("stopping_distance: speed", range 2 30);
      ("stopping_distance: deceleration", range 2 8) ]
    @ position "velocity_from_position" @ position "acceleration_from_position"
    @ [ ("acceleration_from_position: the velocity is", [ "the acceleration"; "another number" ]) ]
    @ thrown "greatest_height" @ thrown "time_of_flight"
    @ [ ("distance_travelled: deceleration", range 1 6); ("distance_travelled: time of the turn", range 1 6);
        ("distance_travelled: time after the turn", range 1 6); ("horizontal_throw: speed", range 2 30);
        (* the heights from which a stone falls for 2 to 6 seconds, found by halving *)
        ( "horizontal_throw: height",
          List.filter
            (fun h -> match whole (time_of_fall ~height:(float_of_int h) ~gravity:10.0) with Some k -> 2 <= k && k <= 6 | None -> false)
            (ints 1 200)
          |> List.map string_of_int );
        ("horizontal_throw: gravity", [ "10" ]); ("three_stages: acceleration", range 2 5); ("three_stages: time of speeding up", range 2 10);
        ("three_stages: time at full speed", range 2 30); ("three_stages: time of slowing down", range 2 10) ]
    @ chased "catching_time" @ chased "catching_distance" @ sorts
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
        | Some (_, 2, _, _, _) when Rhema_engine.consumption q.Rhema_engine.tree "cost" = 2 -> ()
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
  if !failures = 0 then print_endline "Rhema kinematics tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d kinematics test(s) failed." !failures);
    exit 1
  end
