(* Independent checks for projectiles.rhm. Nothing here uses the grammar's
   formulas of motion. Every question is matched against the whole sentence
   of its form, each number in the sentence is read from a group (the sine
   and the cosine as LaTeX writes them, and gravity too), and the answer is
   found again from what was read by acting the flight out: the parts of
   the velocity are searched for among the whole numbers, as the pair whose
   squares add up to the square of the speed and that points the way the
   sine and the cosine say; the ball is then moved with gravity integrated
   numerically into the upward velocity and the velocity into a height (a
   four-point Gauss-Legendre rule, which is exact for these motions up to
   rounding), and with the part along the ground integrated into a distance;
   and each moment at which something happens (the ball is at the top, back
   at the height it started from, on the ground, at the wall) is found by
   stepping forward until a sign has changed and halving the interval. The
   engine's exact answer must agree with what is found to one part in a
   thousand million. Form by form:

   - horizontal_part, vertical_part: the part of the velocity found by the
     search. The mistake sine_cosine_swapped runs the search with the sine
     and the cosine exchanged and takes the same part of what it finds.
   - time_to_top: the moment at which the upward velocity of the ball with
     the printed parts is 0. The mistake whole_flight_given gives the moment
     at which it is on the ground again.
   - greatest_height: the height of the ball at the top. The mistake
     half_forgotten: the ball falls from the top to the ground in the rest of
     its flight, and the distance a ball at rest falls in that time, which
     must be the greatest height, is doubled, as one half of g t^2 without
     its half.
   - speed_at_top: the size of the velocity at the top, both parts put
     together. The mistake vertical_given gives the upward part found by the
     search.
   - time_of_flight: the moment at which the ball is on the ground again
     after the top. The mistake sine_cosine_swapped flies the ball whose
     parts the exchanged search gives; time_to_top_given gives the moment at
     the top.
   - range: the distance along the ground at the moment of landing. The
     mistake time_to_top_given gives the distance at the top; speed_used
     moves the ball along the ground at the whole speed for the whole flight.
   - height_at_time: the height at the printed moment, at which the ball
     must be in the air. The mistake half_forgotten takes from the height
     the ball would have without gravity twice what gravity takes away, one
     half of g t^2 without its half, and is listed only where that is above
     the ground (the grammar's comment: a height below the ground is not
     listed; nor is one on it); gravity_forgotten moves the ball without
     gravity.
   - cliff_time, cliff_distance: the ball is started at the printed height
     and its landing is the moment it is on the ground; the answer is that
     moment or the distance along the ground then. The promises: it lands
     after a whole number of seconds, later than the moment at which it is
     back at the height it started from; the cliff is more than a metre
     high; and the distance asked is not the height of the cliff. The
     mistake cliff_ignored gives that moment, or the distance at it.
   - wall_height: the moment at which the ball has gone the printed
     distance along the ground is found by halving, and the answer is the
     height then; the promise: the ball is still in the air there. The
     mistakes are those of height_at_time, worked out at that moment.

   Every launch is from the triangles 3, 4, 5 or 5, 12, 13: the sine and the
   cosine are fractions over 5 or 13 whose squares add up to 1, and the
   parts of the velocity are whole numbers. Every answer is positive; the
   parts, the speed at the top and the answers at price 3 and of
   height_at_time are whole numbers, and every other form gives answers of
   both sorts. Where the same sort of quantity stands in the question (a
   speed, a distance), the answer is not that number. No prompt has a unit
   in the plural after the number 1.

   Besides the answers: the mistakes that bear on a question are listed, in
   the order of their declarations, each with the value found here,
   described in the words of the header's list, and far enough from the
   right answer for WeBWorK's grading (one part in a thousand) not to take
   it for right: more than 1% away, or, where the right answer is a whole
   number, which the engine has graded more tightly, a different number
   more than 0.2% away below 1000; a mistake that comes to the right answer
   or that is not listed for the question's numbers is left out, and no
   other; no two mistakes listed on a question give one number. That
   distance is not left to the questions that happen to be drawn: every
   combination of numbers of every form is worked through, and the number of
   combinations that are asked and that are turned away is fixed for each
   kind, with the number on which each mistake is listed. Each kind appears
   at its price alone and spends its budget; a budget outside 1..3 gives no
   question; the budget the grammar sets itself is the middle price; and the
   numbers each form is asked with are exactly those of the combinations
   that the working through asks, none missing and none more: each number by
   itself, and the launch and the time together where a form has a time.
   The ranges and the descriptions are the only things taken from the
   grammar. The weights are not looked at.

   The working of this file is itself tried first: the integration and the
   halving on functions with known answers, the search on known launches,
   and each flight against a textbook exercise whose answer is known. *)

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
  if Float.abs (x -. nearest) <= 1e-9 *. Float.max 1.0 (Float.abs x) then Some (int_of_float nearest) else None

(* A combination of numbers that the grammar does not ask, and why. *)
exception Turned_away of string

let turn_away why = raise (Turned_away why)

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

(* ---- A flight, acted out -------------------------------------------------------- *)

(* Where something is along a line and how fast it moves. *)
type state = { place : float; speed : float }

(* The state after a time under a constant acceleration: the acceleration is
   integrated into the velocity, and the velocity into the place. *)
let advance state ~acceleration ~duration =
  let velocity t = state.speed +. integral (fun _ -> acceleration) 0.0 t in
  { place = state.place +. integral velocity 0.0 duration; speed = velocity duration }

(* A ball: the height above the ground from which it starts, the parts of
   its velocity along the ground and upwards, and gravity. *)
type ball = { start : float; across : float; up : float; gravity : float }

let upright ball t = advance { place = ball.start; speed = ball.up } ~acceleration:(-.ball.gravity) ~duration:t
let sideways ball t = advance { place = 0.0; speed = ball.across } ~acceleration:0.0 ~duration:t
let height ball t = (upright ball t).place
let along ball t = (sideways ball t).place

(* The size of the velocity, both parts put together. *)
let speed_at ball t =
  let v = (upright ball t).speed and h = (sideways ball t).speed in
  sqrt ((h *. h) +. (v *. v))

(* The moments at which the ball is at the top, back at the height it
   started from, on the ground, and at a distance along the ground. *)
let at_top ball = zero_after (fun t -> (upright ball t).speed) 0.0
let back_at_start ball = zero_after (fun t -> height ball t -. ball.start) (at_top ball)
let on_the_ground ball = zero_after (height ball) (at_top ball)
let reaches ball distance = zero_after (fun t -> along ball t -. distance) 0.0

(* How far a ball let go at rest falls in a time. *)
let fallen ~gravity duration = (advance { place = 0.0; speed = 0.0 } ~acceleration:gravity ~duration).place

(* ---- Exact fractions -------------------------------------------------------- *)

let rec gcd a b = if b = 0 then abs a else gcd b (a mod b)

(* A fraction in lowest terms with a positive denominator. *)
type fraction = { top : int; bottom : int }

let fraction n d =
  if d = 0 then failwith "a fraction over 0";
  let g = gcd n d * if d < 0 then -1 else 1 in
  { top = n / g; bottom = d / g }

let of_int n = fraction n 1
let plus a b = fraction ((a.top * b.bottom) + (b.top * a.bottom)) (a.bottom * b.bottom)
let times a b = fraction (a.top * b.top) (a.bottom * b.bottom)
let worth a = float_of_int a.top /. float_of_int a.bottom
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom

(* ---- The launches -------------------------------------------------------------- *)

(* A launch as the question prints it: the speed, and the sine and the cosine
   of the angle above the horizontal. *)
type launch = { speed : int; sine : fraction; cosine : fraction }

let launch_name l = Printf.sprintf "%d at %s, %s" l.speed (show l.sine) (show l.cosine)

(* The parts of the velocity along the ground and upwards: the whole numbers
   whose squares add up to the square of the speed, in the ratio of the
   cosine to the sine, searched for. *)
let parts ~speed ~sine ~cosine =
  let candidates = List.init (speed + 1) (fun h -> h) in
  let found =
    List.filter_map
      (fun h ->
        let square = (speed * speed) - (h * h) in
        let v = int_of_float (Float.round (sqrt (float_of_int square))) in
        if v * v = square && v * cosine.top * sine.bottom = h * sine.top * cosine.bottom then Some (h, v) else None)
      candidates
  in
  match found with
  | [ found ] -> found
  | [] -> failwith "the parts of the velocity are not whole numbers"
  | _ -> failwith "more than one velocity points that way"

(* What a launch is checked for: an angle above the horizontal, from the
   triangles 3, 4, 5 and 5, 12, 13; and the parts of its velocity, and those
   with the sine and the cosine exchanged. *)
let parts_of l =
  if not (l.sine.top > 0 && l.cosine.top > 0) then failwith "the angle is not above the horizontal";
  if plus (times l.sine l.sine) (times l.cosine l.cosine) <> of_int 1 then failwith "the squares of the sine and the cosine do not add up to 1";
  if not (List.mem l.sine.bottom [ 5; 13 ] && l.sine.bottom = l.cosine.bottom) then failwith "the angle is not from the triangles 3, 4, 5 and 5, 12, 13";
  (parts ~speed:l.speed ~sine:l.sine ~cosine:l.cosine, parts ~speed:l.speed ~sine:l.cosine ~cosine:l.sine)

(* The launches that the grammar offers: the triangle 3, 4, 5 either way up,
   at 1 to 10 times its size, and 5, 12, 13 at 1 to 4 times. *)
let launches_offered =
  List.concat_map
    (fun (first, second, side, most) ->
      List.init most (fun n -> { speed = side * (n + 1); sine = fraction first side; cosine = fraction second side }))
    [ (3, 4, 5, 10); (4, 3, 5, 10); (5, 12, 13, 4); (12, 5, 13, 4) ]

let ball_of ?(start = 0.0) ~gravity (across, up) = { start; across = float_of_int across; up = float_of_int up; gravity = float_of_int gravity }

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

(* The whole number a field read as a whole number is. *)
let count f = if f.bottom = 1 then f.top else failwith "a whole number was expected"

(* Whether a text has a 1 before a unit that is in the plural. *)
let one_before_a_unit =
  let pattern = Str.regexp (Str.quote "[`1`] " ^ "\\(metres\\|seconds\\)") in
  fun text -> match Str.search_forward pattern text 0 with _ -> true | exception Not_found -> false

(* What was generated besides the kinds, and what the working through of
   every combination asks: each choice the grammar offers. *)
let noted : (string, string list) Hashtbl.t = Hashtbl.create 64
let offered : (string, string list) Hashtbl.t = Hashtbl.create 64
let noting = ref noted

let note topic choice =
  let so_far = Option.value ~default:[] (Hashtbl.find_opt !noting topic) in
  if not (List.mem choice so_far) then Hashtbl.replace !noting topic (choice :: so_far)

let note_number topic n = note topic (string_of_int n)

(* Whether WeBWorK, which grades to one part in a thousand, tells a mistaken
   answer from the right one: it is more than 1% away. A right answer that
   is a whole number is graded more tightly by the engine (no other whole
   number passes), so there a different number is enough, more than 0.2%
   away below 1000. *)
let told_apart ~whole right slip =
  if whole then (not (same slip right)) && (Float.abs right >= 1000.0 || Float.abs (slip -. right) > 0.002 *. Float.abs right)
  else Float.abs (slip -. right) > 0.01 *. Float.abs right

(* An answer that is a number of the same sort printed in the question. *)
let not_printed what right printed = if List.exists (fun n -> same right (float_of_int n)) printed then turn_away (what ^ " stands in the question")

(* ---- The sentences ------------------------------------------------------------ *)

let launch_text =
  "A ball is launched from level ground at [`#`] metres per second, at an angle above the horizontal whose sine is [`@`] and whose cosine is [`@`]."

let gravity_text = " Take gravity to be [`#`] metres per second each second, and leave out the resistance of the air."
let parts_text = "A ball is launched from level ground with a velocity of [`#`] metres per second along the ground and [`#`] metres per second upwards."

let launch_of = function
  | speed :: sine :: cosine :: rest -> ({ speed = count speed; sine; cosine }, rest)
  | _ -> failwith "a launch was expected"

let read_gravity g = count g
let note_gravity k gravity = note_number (k ^ ": gravity") gravity

(* ---- Price 1 ---------------------------------------------------------------- *)

let work_part k l =
  note (k ^ ": launch") (launch_name l);
  let (across, up), (swapped_across, swapped_up) = parts_of l in
  let right, slip = if k = "horizontal_part" then (across, swapped_across) else (up, swapped_up) in
  not_printed "the part of the velocity" (float_of_int right) [ l.speed ];
  (float_of_int right, [ ("sine_cosine_swapped", Some (float_of_int slip)) ])

let examine_part k prompt =
  let asked = if k = "horizontal_part" then " Find the part of its velocity along the ground, in metres per second." else " Find the upward part of its velocity, in metres per second." in
  let l, rest = launch_of (read (launch_text ^ asked) prompt) in
  if rest <> [] then failwith "three fields were expected";
  work_part k l

let note_parts k ~across ~up =
  note_number (k ^ ": along the ground") across;
  note_number (k ^ ": upwards") up

let work_top ~across ~up ~gravity =
  note_parts "time_to_top" ~across ~up;
  note_gravity "time_to_top" gravity;
  let ball = ball_of ~gravity (across, up) in
  (at_top ball, [ ("whole_flight_given", Some (on_the_ground ball)) ])

let work_height ~across ~up ~gravity =
  note_parts "greatest_height" ~across ~up;
  note_gravity "greatest_height" gravity;
  let ball = ball_of ~gravity (across, up) in
  let top = at_top ball in
  let right = height ball top in
  (* the way down from the top is a fall from rest *)
  let down = fallen ~gravity:ball.gravity (on_the_ground ball -. top) in
  if not (same down right) then failwith "the ball does not fall from the top as far as it rose";
  (right, [ ("half_forgotten", Some (2.0 *. down)) ])

let examine_given k prompt =
  let asked = if k = "time_to_top" then " How long does it take to reach the top of its path, in seconds?" else " Find the greatest height that it reaches, in metres." in
  match read (parts_text ^ gravity_text ^ asked) prompt with
  | [ across; up; g ] ->
      let gravity = read_gravity g and across = count across and up = count up in
      if k = "time_to_top" then work_top ~across ~up ~gravity else work_height ~across ~up ~gravity
  | _ -> failwith "three fields were expected"

let work_fastest l ~gravity =
  note "speed_at_top: launch" (launch_name l);
  note_gravity "speed_at_top" gravity;
  let (across, up), _ = parts_of l in
  let ball = ball_of ~gravity (across, up) in
  let right = speed_at ball (at_top ball) in
  not_printed "the speed at the top" right [ l.speed ];
  (right, [ ("vertical_given", Some (float_of_int up)) ])

(* A launch from level ground and gravity, followed by what is asked. *)
let examine_launched asked prompt =
  let l, rest = launch_of (read (launch_text ^ gravity_text ^ asked) prompt) in
  match rest with [ g ] -> (l, g) | _ -> failwith "four fields were expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

let work_flight l ~gravity =
  note "time_of_flight: launch" (launch_name l);
  note_gravity "time_of_flight" gravity;
  let parts, swapped = parts_of l in
  let ball = ball_of ~gravity parts in
  (on_the_ground ball, [ ("sine_cosine_swapped", Some (on_the_ground (ball_of ~gravity swapped))); ("time_to_top_given", Some (at_top ball)) ])

let work_range l ~gravity =
  note "range: launch" (launch_name l);
  note_gravity "range" gravity;
  let parts, _ = parts_of l in
  let ball = ball_of ~gravity parts in
  let landing = on_the_ground ball in
  let at_full_speed = (advance { place = 0.0; speed = float_of_int l.speed } ~acceleration:0.0 ~duration:landing).place in
  (along ball landing, [ ("time_to_top_given", Some (along ball (at_top ball))); ("speed_used", Some at_full_speed) ])

(* The height of a ball at a moment at which it must be in the air, and what
   the two mistakes make of it: half_forgotten, listed only where it is above
   the ground, and gravity_forgotten; and where half_forgotten's height is. *)
let height_then ball t =
  let above = height ball t in
  if same above 0.0 || not (above > 0.0 && t < on_the_ground ball) then turn_away "the ball is not in the air then";
  let right = height ball t in
  let without = height { ball with gravity = 0.0 } t in
  (* what gravity takes away is the half of g t^2; without the half, twice it *)
  let student = without -. (2.0 *. (without -. right)) in
  let listed, where =
    if same student 0.0 then (None, "on the ground") else if student < 0.0 then (None, "below the ground") else (Some student, "above the ground")
  in
  (right, [ ("half_forgotten", listed); ("gravity_forgotten", Some without) ], where)

let work_when l ~gravity ~time =
  let parts, _ = parts_of l in
  let right, slips, where = height_then (ball_of ~gravity parts) (float_of_int time) in
  note "height_at_time: launch" (launch_name l);
  note_number "height_at_time: time" time;
  note_gravity "height_at_time" gravity;
  note "height_at_time: launch and time" (launch_name l ^ " for " ^ string_of_int time);
  note "height_at_time: half_forgotten's height is" where;
  (right, slips)

let when_wordings =
  List.map
    (fun unit -> (unit, launch_text ^ gravity_text ^ " How high above the ground is it [`#`] " ^ unit ^ " after it is launched, in metres?"))
    [ "second"; "seconds" ]

let examine_when prompt =
  match one_wording when_wordings prompt with
  | unit, numbers -> (
      let l, rest = launch_of numbers in
      match rest with
      | [ g; time ] ->
          let time = count time in
          if (unit = "second") <> (time = 1) then failwith "the second is not in the singular after 1 alone";
          work_when l ~gravity:(read_gravity g) ~time
      | _ -> failwith "five fields were expected")

(* ---- Price 3 ---------------------------------------------------------------- *)

let work_cliff k l ~gravity ~high =
  if high < 2 then turn_away "a cliff of one metre";
  let parts, _ = parts_of l in
  let ball = ball_of ~start:(float_of_int high) ~gravity parts in
  let landing = on_the_ground ball and level = back_at_start ball in
  if not (landing > level) then failwith "the ball does not land later than it is back at the height it started from";
  let time = match whole landing with Some t -> t | None -> failwith "the ball does not land after a whole number of seconds" in
  let found =
    if k = "cliff_time" then (landing, [ ("cliff_ignored", Some level) ])
    else begin
      let right = along ball landing in
      not_printed "the distance from the foot of the cliff" right [ high ];
      (right, [ ("cliff_ignored", Some (along ball level)) ])
    end
  in
  note (k ^ ": launch") (launch_name l);
  note_number (k ^ ": time of the flight") time;
  note_gravity k gravity;
  note (k ^ ": launch and time") (launch_name l ^ " for " ^ string_of_int time);
  found

let examine_cliff k prompt =
  let asked = if k = "cliff_time" then " How long is it in the air, in seconds?" else " How far from the foot of the cliff does it land, in metres?" in
  let sentence =
    "A ball is launched from the top of a cliff [`#`] metres high at [`#`] metres per second, at an angle above the horizontal whose sine is [`@`] and whose cosine is [`@`]. It lands on the level ground at the foot of the cliff."
    ^ gravity_text ^ asked
  in
  match read sentence prompt with
  | high :: rest -> (
      let l, rest = launch_of rest in
      match rest with [ g ] -> work_cliff k l ~gravity:(read_gravity g) ~high:(count high) | _ -> failwith "five fields were expected")
  | [] -> failwith "five fields were expected"

let work_wall l ~gravity ~far =
  let parts, _ = parts_of l in
  let ball = ball_of ~gravity parts in
  let t = reaches ball (float_of_int far) in
  let time = match whole t with Some t -> t | None -> failwith "the ball does not reach the wall after a whole number of seconds" in
  let right, slips, where = height_then ball t in
  not_printed "the height on the wall" right [ far ];
  note "wall_height: launch" (launch_name l);
  note "wall_height: half_forgotten's height is" where;
  note_number "wall_height: time to the wall" time;
  note_gravity "wall_height" gravity;
  note "wall_height: launch and time" (launch_name l ^ " for " ^ string_of_int time);
  (right, slips)

let examine_wall prompt =
  let sentence = launch_text ^ " A tall wall stands [`#`] metres away from where it is launched." ^ gravity_text ^ " How high up the wall does the ball hit it, in metres?" in
  let l, rest = launch_of (read sentence prompt) in
  match rest with [ far; g ] -> work_wall l ~gravity:(read_gravity g) ~far:(count far) | _ -> failwith "five fields were expected"

(* The right answer of a question and what each mistake that bears on its
   form makes of it (None where it is not listed for these numbers), found
   again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match kind q with
  | ("horizontal_part" | "vertical_part") as k -> examine_part k prompt
  | ("time_to_top" | "greatest_height") as k -> examine_given k prompt
  | "speed_at_top" ->
      let l, g = examine_launched " Find its speed at the top of its path, in metres per second." prompt in
      work_fastest l ~gravity:(read_gravity g)
  | "time_of_flight" ->
      let l, g = examine_launched " How long is it in the air, in seconds?" prompt in
      work_flight l ~gravity:(read_gravity g)
  | "range" ->
      let l, g = examine_launched " How far from where it started does it land, in metres?" prompt in
      work_range l ~gravity:(read_gravity g)
  | "height_at_time" -> examine_when prompt
  | ("cliff_time" | "cliff_distance") as k -> examine_cliff k prompt
  | "wall_height" -> examine_wall prompt
  | k -> failwith ("unknown kind " ^ k)

(* ---- Every combination, worked through ---------------------------------------- *)

let range first last = List.init (last - first + 1) (fun n -> first + n)

(* Each combination of numbers that the grammar's ranges give each kind, as a
   working of what would be printed. *)
let combinations () =
  let each_launch work = List.map (fun l () -> work l) launches_offered in
  let given ups work = List.concat_map (fun across -> List.map (fun up () -> work ~across ~up ~gravity:10) ups) (range 5 30) in
  (* the drop below where the ball started after a whole number of seconds *)
  let cliff k =
    List.concat_map
      (fun l ->
        List.map
          (fun time () ->
            let parts, _ = parts_of l in
            let drop = -.height (ball_of ~gravity:10 parts) (float_of_int time) in
            if not (drop > 0.0) then turn_away "the ball is not below where it started then";
            match whole drop with Some high -> work_cliff k l ~gravity:10 ~high | None -> failwith "the drop is not a whole number of metres")
          (range 1 12))
      launches_offered
  in
  let wall =
    List.concat_map
      (fun l ->
        List.map
          (fun time () ->
            let parts, _ = parts_of l in
            match whole (along (ball_of ~gravity:10 parts) (float_of_int time)) with
            | Some far -> work_wall l ~gravity:10 ~far
            | None -> failwith "the wall is not a whole number of metres away")
          (range 1 10))
      launches_offered
  in
  [ ("horizontal_part", each_launch (work_part "horizontal_part")); ("vertical_part", each_launch (work_part "vertical_part"));
    ("time_to_top", given (List.map (fun n -> 5 * n) (range 1 12)) work_top);
    ("greatest_height", given (List.map (fun n -> 2 * n) (range 2 30)) work_height);
    ("speed_at_top", each_launch (work_fastest ~gravity:10)); ("time_of_flight", each_launch (work_flight ~gravity:10));
    ("range", each_launch (work_range ~gravity:10));
    ("height_at_time", List.concat_map (fun l -> List.map (fun time () -> work_when l ~gravity:10 ~time) (range 1 10)) launches_offered);
    ("cliff_time", cliff "cliff_time"); ("cliff_distance", cliff "cliff_distance"); ("wall_height", wall) ]

(* The mistakes that are listed with a working: those listed for its numbers
   that do not come to the right answer. *)
let listed_of right slips = List.filter_map (fun (name, slip) -> match slip with Some slip when not (same slip right) -> Some (name, slip) | _ -> None) slips

(* Two mistakes that are listed with one value, if there are any. *)
let sharing right slips =
  let rec go = function
    | [] -> None
    | (name, slip) :: rest -> (
        match List.find_opt (fun (_, other) -> same other slip) rest with Some (other, _) -> Some (name, other) | None -> go rest)
  in
  go (listed_of right slips)

(* For each kind: the combinations asked, those turned away, and on how many
   of those asked each mistake is listed, in the order of the declarations. *)
let combinations_counted =
  [ ("horizontal_part", (28, 0, [ 28 ])); ("vertical_part", (28, 0, [ 28 ])); ("time_to_top", (312, 0, [ 312 ]));
    ("greatest_height", (754, 0, [ 754 ])); ("speed_at_top", (28, 0, [ 28 ])); ("time_of_flight", (28, 0, [ 28; 28 ]));
    ("range", (28, 0, [ 28; 28 ])); ("height_at_time", (93, 187, [ 39; 93 ])); ("cliff_time", (234, 102, [ 234 ]));
    ("cliff_distance", (232, 104, [ 232 ])); ("wall_height", (91, 189, [ 37; 91 ])) ]

(* Why combinations are turned away, and how many for each kind. *)
let turned_counted =
  let in_the_air = "the ball is not in the air then" and below = "the ball is not below where it started then" in
  [ ("height_at_time", [ (in_the_air, 187) ]); ("cliff_time", [ ("a cliff of one metre", 1); (below, 101) ]);
    ("cliff_distance", [ ("a cliff of one metre", 1); (below, 101); ("the distance from the foot of the cliff stands in the question", 2) ]);
    ("wall_height", [ (in_the_air, 187); ("the height on the wall stands in the question", 2) ]) ]

let sweep () =
  noting := offered;
  List.iter
    (fun (k, workings) ->
      let asked = ref 0 and turned = ref [] and times_listed = ref [] in
      List.iter
        (fun working ->
          match working () with
          | exception Turned_away why ->
              turned := (match List.assoc_opt why !turned with Some n -> (why, n + 1) :: List.remove_assoc why !turned | None -> (why, 1) :: !turned)
          | exception Failure m -> fail (Printf.sprintf "%s: a combination of its numbers fails: %s" k m)
          | right, slips ->
              incr asked;
              note (k ^ ": the answer is") (if whole right = None then "a fraction" else "a whole number");
              if not (right > 0.0) then fail (Printf.sprintf "%s: a combination of its numbers has the answer %.12g" k right);
              (match sharing right slips with
               | Some (name, other) -> fail (Printf.sprintf "%s: with some combination of its numbers %s and %s give one number" k name other)
               | None -> ());
              if !times_listed = [] then times_listed := List.map (fun (name, _) -> (name, ref 0)) slips;
              List.iter
                (fun (name, slip) ->
                  (match List.assoc_opt name !times_listed with Some count -> incr count | None -> fail (k ^ ": its workings do not name the same mistakes"));
                  if not (told_apart ~whole:(whole right <> None) right slip) then
                    fail (Printf.sprintf "%s: with some combination of its numbers %s gives %.12g, too near the answer %.12g" k name slip right))
                (listed_of right slips))
        workings;
      let counts = List.map (fun (_, count) -> !count) !times_listed in
      let turned_in_all = List.fold_left (fun sum (_, n) -> sum + n) 0 !turned in
      if List.assoc_opt k combinations_counted <> Some (!asked, turned_in_all, counts) then
        fail
          (Printf.sprintf "%s: %d combinations of its numbers are asked and %d are turned away, and its mistakes are listed on [%s] of them" k !asked
             turned_in_all (String.concat "; " (List.map string_of_int counts)));
      let reasons = List.sort compare !turned in
      if Option.value ~default:[] (List.assoc_opt k turned_counted) <> reasons then
        fail
          (Printf.sprintf "%s: turned away: [%s]" k (String.concat "; " (List.map (fun (why, n) -> Printf.sprintf "%S, %d" why n) reasons))))
    (combinations ());
  noting := noted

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
  let turned work = match work () with _ -> false | exception Turned_away _ -> true in
  List.iter (fun text -> expect ("this number should be refused: " ^ text) (refused (fun () -> integer text))) [ "01"; ""; "+3"; "-3"; "3 "; "3.0"; "x" ];
  expect "a number is read" (integer "36" = 36 && integer "0" = 0);
  expect "a number in LaTeX is read" (latex_number "\\frac{3}{5}" = fraction 3 5 && latex_number "12" = of_int 12 && latex_number "\\frac{12}{13}" = fraction 12 13);
  List.iter
    (fun text -> expect ("this LaTeX number should be refused: " ^ text) (refused (fun () -> latex_number text)))
    [ "\\frac{6}{10}"; "\\frac{3}{1}"; "\\frac{3}{0}"; "\\frac{03}{5}"; "3/5"; "\\frac{3}{5}x"; "" ];
  expect "a sentence is read"
    (read "at [`#`] and [`@`]." "at [`12`] and [`\\frac{4}{5}`]." = [ of_int 12; fraction 4 5 ]
    && refused (fun () -> read "at [`#`]." "at [`12`]. More")
    && refused (fun () -> read "at [`#`]." "at [`x`]."));
  expect "a 1 before a unit is seen"
    (one_before_a_unit "a cliff [`1`] metres high" && one_before_a_unit "is it [`1`] seconds after"
    && (not (one_before_a_unit "a cliff [`11`] metres high, [`1`] second after"))
    && not (one_before_a_unit "at [`21`] metres per second"));
  expect "whole numbers are told from others" (whole 3.0 = Some 3 && whole 2.5 = None && whole (-4.0) = Some (-4) && whole 0.999 = None);
  expect "sameness" (same 0.0 1e-12 && same 2.4 (12.0 /. 5.0) && (not (same 100.0 100.001)) && not (same 0.0 0.001));
  expect "fractions" (fraction 6 (-4) = { top = -3; bottom = 2 } && plus (fraction 9 25) (fraction 16 25) = of_int 1 && times (fraction 2 3) (fraction 3 4) = fraction 1 2
                      && show (fraction 12 5) = "12/5" && show (of_int 7) = "7" && worth (fraction 7 4) = 1.75);
  expect "a fraction over 0 is refused" (refused (fun () -> fraction 1 0));
  (* the integration and the halving *)
  expect "the integral of x^6 from 0 to 2" (same (integral (fun x -> x ** 6.0) 0.0 2.0) (128.0 /. 7.0));
  expect "the cube root of 27" (same (root (fun x -> (x *. x *. x) -. 27.0) 0.0 10.0) 3.0);
  expect "no change of sign is refused" (refused (fun () -> root (fun x -> (x *. x) +. 1.0) 0.0 10.0));
  expect "the first zero of the cosine" (same (zero_after cos 0.0) (Float.pi /. 2.0));
  expect "the next zero of the sine after 1" (same (zero_after sin 1.0) Float.pi);
  expect "a search from a zero is refused" (refused (fun () -> zero_after sin 0.0));
  (* the search for the parts of the velocity *)
  expect "20 at 3/5, 4/5 is 16 along and 12 up" (parts ~speed:20 ~sine:(fraction 3 5) ~cosine:(fraction 4 5) = (16, 12));
  expect "26 at 12/13, 5/13 is 10 along and 24 up" (parts ~speed:26 ~sine:(fraction 12 13) ~cosine:(fraction 5 13) = (10, 24));
  expect "parts that are not whole are refused" (refused (fun () -> parts ~speed:7 ~sine:(fraction 3 5) ~cosine:(fraction 4 5)));
  expect "an angle whose squares do not add up to 1 is refused"
    (refused (fun () -> parts_of { speed = 10; sine = fraction 3 5; cosine = fraction 3 5 }));
  expect "an angle from another triangle is refused" (refused (fun () -> parts_of { speed = 17; sine = fraction 8 17; cosine = fraction 15 17 }));
  expect "the launches offered" (List.length launches_offered = 28 && List.length (List.sort_uniq compare launches_offered) = 28);
  (* textbook exercises with known answers *)
  (let ball = ball_of ~gravity:10 (16, 12) in
   expect "20 at 3/5 from level ground: top at 1.2 and 7.2 high, down at 2.4 and 38.4 away, 16 at the top"
     (same (at_top ball) 1.2 && same (height ball (at_top ball)) 7.2 && same (on_the_ground ball) 2.4 && same (along ball (on_the_ground ball)) 38.4
     && same (speed_at ball (at_top ball)) 16.0 && same (speed_at ball 0.0) 20.0));
  (let ball = ball_of ~gravity:10 (15, 20) in
   expect "25 at 4/5 at a wall 30 away: there after 2, 20 high" (same (reaches ball 30.0) 2.0 && same (height ball 2.0) 20.0));
  (let ball = ball_of ~start:140.0 ~gravity:10 (20, 15) in
   expect "25 at 3/5 from a cliff 140 high: back at the top's height at 3, down at 7, 140 away"
     (same (back_at_start ball) 3.0 && same (on_the_ground ball) 7.0 && same (along ball 7.0) 140.0));
  expect "a ball let go falls 45 in 3" (same (fallen ~gravity:10.0 3.0) 45.0);
  (* the forms' workings *)
  (let right, slips = work_height ~across:10 ~up:20 ~gravity:10 in
   expect "a ball 20 up rises 20, and 40 without the half" (same right 20.0 && match slips with [ ("half_forgotten", Some slip) ] -> same slip 40.0 | _ -> false));
  (let right, slips = work_when { speed = 50; sine = fraction 4 5; cosine = fraction 3 5 } ~gravity:10 ~time:3 in
   expect "40 up after 3: 75 high, 30 without the half, 120 without gravity"
     (same right 75.0 && match slips with [ ("half_forgotten", Some a); ("gravity_forgotten", Some b) ] -> same a 30.0 && same b 120.0 | _ -> false));
  (let _, slips = work_when { speed = 50; sine = fraction 4 5; cosine = fraction 3 5 } ~gravity:10 ~time:4 in
   expect "40 up after 4: half_forgotten is on the ground and not listed" (match slips with ("half_forgotten", None) :: _ -> true | _ -> false));
  expect "a ball on the ground is turned away" (turned (fun () -> work_when { speed = 50; sine = fraction 4 5; cosine = fraction 3 5 } ~gravity:10 ~time:8));
  expect "a cliff whose landing is not a whole number of seconds is refused"
    (refused (fun () -> work_cliff "cliff_time" { speed = 25; sine = fraction 3 5; cosine = fraction 4 5 } ~gravity:10 ~high:100));
  expect "a distance equal to the cliff is turned away"
    (turned (fun () -> work_cliff "cliff_distance" { speed = 25; sine = fraction 3 5; cosine = fraction 4 5 } ~gravity:10 ~high:140));
  (* what WeBWorK tells apart *)
  expect "1% away is not enough" (not (told_apart ~whole:false 100.0 101.0));
  expect "more than 1% away is" (told_apart ~whole:false 100.0 101.1);
  expect "a whole answer and another number" (told_apart ~whole:true 100.0 100.5 && told_apart ~whole:true 3.0 2.4);
  expect "a whole answer and a number too near" (not (told_apart ~whole:true 100.0 100.1));
  expect "a large whole answer and another number" (told_apart ~whole:true 2000.0 2001.0);
  (* answers as they are written *)
  expect "numbers are read"
    (reading (Rhema_engine.Num (Rhema_number.make 6 2)) = (3.0, true) && reading (Rhema_engine.Num (Rhema_number.make 7 2)) = (3.5, false));
  List.iter
    (fun (name, value) -> expect (name ^ " is refused") (refused (fun () -> reading value)))
    [ ("a text", Rhema_engine.Text "3"); ("a plain number", Rhema_engine.Plain (Rhema_engine.Num (Rhema_number.of_int 3))) ]

(* ---- The questions ----------------------------------------------------------- *)

let questions_at_each_budget = 12000
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ("sine_cosine_swapped", "exchanges the sine and the cosine of the angle");
    ("whole_flight_given", "gives the time of the whole flight, not the time to the top");
    ("time_to_top_given", "gives the time to the top, not the time of the whole flight");
    ("half_forgotten", "leaves out the half in the distance fallen, one half of g t squared"); ("gravity_forgotten", "leaves out gravity");
    ("vertical_given", "gives the upward part of the velocity, not the speed at the top");
    ("speed_used", "uses the whole speed for the motion along the ground");
    ("cliff_ignored", "leaves the cliff out, as if the ball landed at the height it started from") ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* The kinds, their prices, the mistakes that bear on them, and the type of
   their answers (a whole number, or a number that is whole in some
   questions and a fraction in others). *)
type shape = Whole | Whole_or_fraction

let kinds =
  [ ("horizontal_part", 1, [ "sine_cosine_swapped" ], Whole); ("vertical_part", 1, [ "sine_cosine_swapped" ], Whole);
    ("time_to_top", 1, [ "whole_flight_given" ], Whole_or_fraction); ("greatest_height", 1, [ "half_forgotten" ], Whole_or_fraction);
    ("speed_at_top", 1, [ "vertical_given" ], Whole);
    ("time_of_flight", 2, [ "sine_cosine_swapped"; "time_to_top_given" ], Whole_or_fraction);
    ("range", 2, [ "time_to_top_given"; "speed_used" ], Whole_or_fraction);
    ("height_at_time", 2, [ "half_forgotten"; "gravity_forgotten" ], Whole); ("cliff_time", 3, [ "cliff_ignored" ], Whole);
    ("cliff_distance", 3, [ "cliff_ignored" ], Whole); ("wall_height", 3, [ "half_forgotten"; "gravity_forgotten" ], Whole) ]

let lookup k = List.find_opt (fun (name, _, _, _) -> name = k) kinds

let examine k p (q : Rhema_engine.question) =
  let bearing, shape = match lookup k with Some (_, _, bearing, shape) -> (bearing, shape) | None -> ([], Whole) in
  match q.Rhema_engine.answers with
  | [] | _ :: _ :: _ -> fail (Printf.sprintf "%s: one answer was expected for %S" k p)
  | [ answer ] -> (
      match reading answer with
      | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
      | got, is_whole -> (
          if q.Rhema_engine.answer <> answer then fail (Printf.sprintf "%s: the first answer is not the answer, for %S" k p);
          (match shape with
           | Whole -> if not is_whole then fail (Printf.sprintf "%s: the answer %.12g is not a whole number, for %S" k got p)
           | Whole_or_fraction -> ());
          note (k ^ ": the answer is") (if is_whole then "a whole number" else "a fraction");
          if not (got > 0.0) then fail (Printf.sprintf "%s: the answer %.12g is not a positive number, for %S" k got p);
          match expected q with
          | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
          | exception Turned_away why -> fail (Printf.sprintf "%s: a question the grammar should turn away (%s): %S" k why p)
          | want, slips ->
              if not (same got want) then fail (Printf.sprintf "%s: answer %.12g, worked out %.12g, for %S" k got want p);
              if List.map fst slips <> bearing then fail (Printf.sprintf "%s: the mistakes worked out are not those that bear on it" k);
              (* a mistake that comes to the right answer, or that is not
                 listed for these numbers, is not one here *)
              let slips = listed_of want slips in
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
    (fun (k, _, bearing, _) ->
      if List.filter (fun name -> List.mem name bearing) declared_order <> bearing then fail (k ^ ": its mistakes are not in the order of the header"))
    kinds;
  sweep ();
  let base = load_file "projectiles.rhm" in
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
          | Some (_, price, _, _) -> if price <> cost then fail (Printf.sprintf "%s at cost %d" k cost) else examine k p q)
    done
  done;
  for cost = 1 to 3 do
    let count = Option.value ~default:0 (Hashtbl.find_opt generated cost) in
    if count < questions_at_each_budget / 2 then fail (Printf.sprintf "only %d questions at cost %d" count cost)
  done;
  List.iter (fun (k, _, _, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) kinds;
  (* Every choice that the working through of the grammar's ranges asks is
     taken at least once, and no other. *)
  let topics = Hashtbl.fold (fun topic _ all -> if List.mem topic all then all else topic :: all) offered [] in
  let topics = Hashtbl.fold (fun topic _ all -> if List.mem topic all then all else topic :: all) noted topics in
  List.iter
    (fun topic ->
      let met = Option.value ~default:[] (Hashtbl.find_opt noted topic) and asked = Option.value ~default:[] (Hashtbl.find_opt offered topic) in
      List.iter (fun choice -> if not (List.mem choice met) then fail (Printf.sprintf "never generated: %s %s" topic choice)) asked;
      List.iter (fun choice -> if not (List.mem choice asked) then fail (Printf.sprintf "not offered: %s %s" topic choice)) met)
    (List.sort compare topics);
  (* and the working through asks what the grammar's ranges say *)
  let numbers topic = List.sort compare (List.map int_of_string (Option.value ~default:[] (Hashtbl.find_opt offered topic))) in
  let pinned topic values = if numbers topic <> values then fail ("the working through asks other numbers for " ^ topic) in
  pinned "time_to_top: along the ground" (range 5 30);
  pinned "time_to_top: upwards" (List.map (fun n -> 5 * n) (range 1 12));
  pinned "greatest_height: along the ground" (range 5 30);
  pinned "greatest_height: upwards" (List.map (fun n -> 2 * n) (range 2 30));
  pinned "height_at_time: time" (range 1 9);
  pinned "cliff_time: time of the flight" (range 1 12);
  pinned "wall_height: time to the wall" (range 1 9);
  List.iter (fun (k, _, _, _) -> if k <> "horizontal_part" && k <> "vertical_part" then pinned (k ^ ": gravity") [ 10 ]) kinds;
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
  if !failures = 0 then print_endline "Rhema projectiles tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d projectiles test(s) failed." !failures);
    exit 1
  end
