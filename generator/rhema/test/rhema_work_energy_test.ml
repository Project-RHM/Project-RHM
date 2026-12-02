(* Independent checks for work_energy.rhm. Nothing here uses the grammar's
   formulas. Every question is matched against the whole sentence of its
   form, each number in the sentence is read from a group, and the answer is
   found again from what was read by acting the question out: the bodies are
   moved along a line in small steps under the forces on them (the classical
   Runge-Kutta rule, which is exact for a constant force up to rounding),
   and with each body go the impulse it has received, the integral of the
   force over the time, and the work done on it, the integral of the force
   times the velocity. The moment at which something happens (the crate
   stands, the two trucks move at one speed, the spring is back at its
   natural length) is found by stepping until a sign has changed and halving
   the last step. A kinetic energy is nowhere m v^2 / 2: it is the work that
   brings the body from rest to its speed. The engine's exact answer must
   agree with what is found to one part in a thousand million. Form by form:

   - work_at_angle: the part of the printed force along the ground is
     integrated over the printed distance; the cosine of the 60 degrees is
     the float cosine, and the other angles are told by their cosines. The
     promise: the force is a multiple of the denominator of the cosine. The
     mistake angle_ignored integrates the whole force.
   - kinetic_energy: the body is pushed from rest until it has the printed
     speed, and the work done on it is read. The mistake half_forgotten
     gives twice as much, and speed_not_squared one factor of the speed
     less.
   - speed_from_force: the body is acted out from rest under the printed
     force for the printed time, and its speed is read; the impulse it has
     received, which must be its mass times that speed, is what the mistake
     mass_forgotten gives. The promise: the force gives the body a whole
     number of metres per second squared.
   - lifting_power: the crane holds the weight of the load, its mass times
     the printed gravity, and the load rises at the printed height over the
     printed time; the power is the force times the speed, and its integral
     over the time must be the weight times the height, which is what the
     mistake time_forgotten gives. The mistake gravity_forgotten does the
     same with the mass for the weight. The promise: the height is a
     multiple of the time.
   - stopping_distance: the crate is acted out under the friction until it
     stands, and its place is read. The work of the friction must have taken
     the kinetic energy away, and the distance over which the friction does
     that much work, found by halving, must be the same; the mistakes
     half_forgotten and speed_not_squared are the distances over which it
     does twice that work and that work less one factor of the speed.
   - coupled_speed: the two trucks are acted out with a constant force
     between them, forward on the one at rest and back on the other, until
     they move at one speed. The impulses on the two must be equal and
     opposite and the momentum the same as before. The mistake
     mass_not_added divides the momentum by the mass that was at rest. The
     promises: no truck rolls at more than 30 metres per second, and the
     speed is a multiple of the least one at which the answer is whole.
   - wall_impulse: the ball is acted out under a constant force from the
     wall until it moves back at the printed speed, and the impulse it has
     received is read. The mistake speeds_subtracted stops when the ball
     still moves forward at that speed.
   - bounce_height: the ball is let fall from the printed height until it is
     on the floor, sent up at the printed fraction of the speed it has
     there, and followed until it stands. No gravity is printed, and none
     matters. The mistake ratio_not_squared takes the fraction of the height
     itself. The promise: the height is a multiple of the square of the
     denominator of the fraction.
   - energy_lost: the work of the weight over the printed height, which a
     body let fall through that height must have as kinetic energy at the
     bottom, less the kinetic energy at the printed speed. The mistake
     half_forgotten takes twice the kinetic energy off, and
     final_energy_given gives the kinetic energy. The promise: something is
     lost, even where the half is left out, so that the mistaken loss is a
     positive number too.
   - coupling_loss: the trucks are acted out as for coupled_speed, with
     their masses in kilograms; the loss is the kinetic energy before less
     the kinetic energy after, and it must be the work that the force
     between the trucks has taken out of them. The promise: something is
     lost. The mistake half_forgotten gives twice the loss and
     final_energy_given the kinetic energy after, which is the loss itself
     where the two trucks are equally heavy, and is not listed there.
   - elastic_first, elastic_second: the two balls are acted out with a
     spring between them that pushes them apart while it is squeezed, until
     it is at its natural length again; the velocities are read. They must
     keep the momentum and the kinetic energy, and the balls must part as
     fast as they met. The promises: the masses differ, and the speed is a
     multiple of the sum of the masses. The mistake stick_together acts the
     two balls out as the trucks.
   - car_acceleration: the driving force is the printed power over the
     printed speed, and Newton's second law is applied to what is left of it
     after the resistance. With that acceleration the kinetic energy must
     grow at the rate at which the engine works less the rate at which the
     resistance takes energy away. The mistake resistance_forgotten applies
     the law to the whole driving force. The promise: the acceleration is
     1/2, 1, 3/2 or 2.
   - spring_launch: the block is acted out under the force of the spring,
     the printed stiffness times what the spring is still squeezed by, until
     the spring is at its natural length. The work done on the block must be
     the energy the spring held, the integral of its force over the squeeze,
     and the kinetic energy of the block. The mistake root_not_taken gives
     twice that energy over the mass, which must be the square of the speed;
     where the speed is 1 this is the right answer and is not listed.

   The answers of a kinetic energy, a stopping distance and an acceleration
   are whole numbers in some questions and fractions in others; every other
   answer is a whole number. Every answer but the velocity of the first ball
   after a collision is positive. No lone 1 stands before a unit, so that no
   unit is in the plural after a 1.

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

   The working of this file is itself tried first: the integration, the
   halving and the stepping on examples with known answers, and each motion
   against a textbook exercise whose answer is known. *)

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
    if h > 1e9 then failwith "the sign never changes"
    else
      let later = g (start +. h) in
      if later = 0.0 || later > 0.0 <> (at_start > 0.0) then start +. h else stride (2.0 *. h)
  in
  root g start (stride 1.0)

(* ---- Bodies on a line, acted out ------------------------------------------- *)

(* A body: where it is, how fast it moves, the impulse it has received so
   far (the integral of the force on it over the time) and the work done on
   it so far (the integral of the force times its velocity). *)
type body = { mass : float; place : float; speed : float; impulse : float; work : float }

let body ?(place = 0.0) ?(speed = 0.0) mass = { mass; place; speed; impulse = 0.0; work = 0.0 }

(* The rates at which the four change, under the forces that a law gives for
   the bodies as they are: Newton's second law and the two definitions. *)
let rates forces bodies =
  let pushes = forces bodies in
  Array.mapi (fun i b -> (b.speed, pushes.(i) /. b.mass, pushes.(i), pushes.(i) *. b.speed)) bodies

let moved bodies changes h =
  Array.mapi
    (fun i b ->
      let place, speed, impulse, work = changes.(i) in
      { b with place = b.place +. (h *. place); speed = b.speed +. (h *. speed); impulse = b.impulse +. (h *. impulse); work = b.work +. (h *. work) })
    bodies

(* One step of the classical Runge-Kutta rule. *)
let step forces bodies h =
  let first = rates forces bodies in
  let second = rates forces (moved bodies first (h /. 2.0)) in
  let third = rates forces (moved bodies second (h /. 2.0)) in
  let fourth = rates forces (moved bodies third h) in
  let mean =
    Array.mapi
      (fun i (p1, v1, i1, w1) ->
        let p2, v2, i2, w2 = second.(i) and p3, v3, i3, w3 = third.(i) and p4, v4, i4, w4 = fourth.(i) in
        let blend a b c d = (a +. (2.0 *. b) +. (2.0 *. c) +. d) /. 6.0 in
        (blend p1 p2 p3 p4, blend v1 v2 v3 v4, blend i1 i2 i3 i4, blend w1 w2 w3 w4))
      first
  in
  moved bodies mean h

(* The bodies after a time, in a number of equal steps. *)
let during ~steps forces duration bodies =
  let h = duration /. float_of_int steps in
  let rec go bodies left = if left = 0 then bodies else go (step forces bodies h) (left - 1) in
  go bodies steps

(* The bodies at the first moment after the first step at which a quantity
   that is read off them is 0: steps of one stride until it is 0 or has
   changed sign, and the last step is halved. *)
let until ~stride forces quantity bodies =
  let rec go bodies before count =
    if count > 20000 then failwith "nothing happens"
    else
      let next = step forces bodies stride in
      let after = quantity next in
      if after = 0.0 then next
      else if before <> 0.0 && after > 0.0 <> (before > 0.0) then
        step forces bodies (root (fun h -> quantity (step forces bodies h)) 0.0 stride)
      else go next after (count + 1)
  in
  go bodies (quantity bodies) 0

(* The kinetic energy of a body: the work that brings it from rest to its
   speed. It is pushed with a force, which gives it `push` metres per second
   squared, until it has the speed. *)
let kinetic_energy ?(push = 1.0) ~mass speed =
  let speed = Float.abs speed in
  if speed = 0.0 then 0.0
  else (until ~stride:1.0 (fun _ -> [| push *. mass |]) (fun b -> b.(0).speed -. speed) [| body mass |]).(0).work

(* A body under a constant force for a time: the speed it has and the
   impulse it has received, which must be its momentum. *)
let driven ~mass ~force ~duration =
  let after = (during ~steps:8 (fun _ -> [| force |]) duration [| body mass |]).(0) in
  if not (same after.impulse (mass *. after.speed)) then failwith "the impulse is not the momentum";
  (after.speed, after.impulse)

(* The distance over which a constant force does a given work. *)
let distance_for ~work ~force = zero_after (fun s -> work -. integral (fun _ -> force) 0.0 s) 0.0

(* A crate that slides at a speed against a constant friction: how far it
   goes before it stands. The friction must have taken its kinetic energy
   away. *)
let slid_to_rest ~mass ~speed ~friction =
  let crate = (until ~stride:0.25 (fun _ -> [| -.friction |]) (fun b -> b.(0).speed) [| body ~speed mass |]).(0) in
  let energy = kinetic_energy ~mass speed in
  if not (same (-.crate.work) energy) then failwith "the work of the friction is not the kinetic energy";
  if not (same crate.place (distance_for ~work:energy ~force:friction)) then failwith "the friction does not do its work over the distance slid";
  crate.place

(* A body that runs into a body at rest and goes on together with it: a
   constant force between the two, forward on the one and back on the other,
   until they move at one speed. The speed, and the kinetic energy lost. *)
let coupled ?(buffer = 1.0) ~moving ~speed ~resting () =
  let force = buffer *. moving in
  let after =
    until ~stride:1.0 (fun _ -> [| -.force; force |]) (fun b -> b.(0).speed -. b.(1).speed) [| body ~speed moving; body resting |]
  in
  let together = after.(0).speed in
  if not (same after.(1).speed together) then failwith "the two do not move at one speed";
  if not (same (-.after.(0).impulse) after.(1).impulse) then failwith "the impulses on the two are not equal and opposite";
  if not (same (moving *. speed) ((moving +. resting) *. together)) then failwith "the momentum is not kept";
  let lost = kinetic_energy ~mass:moving speed -. kinetic_energy ~mass:(moving +. resting) together in
  if not (same lost (-.(after.(0).work +. after.(1).work))) then failwith "the loss is not the work of the force between the two";
  (together, lost)

(* A ball that hits a ball at rest with no loss: a spring between the two
   pushes them apart while it is squeezed, until it is at its natural length
   again. The velocities of the two, which must keep the momentum and the
   kinetic energy; and the balls must part as fast as they met. *)
let bounced_apart ?(stiffness = 100.0) ~first ~speed ~second () =
  let squeeze b = b.(0).place -. b.(1).place in
  let law b =
    let force = stiffness *. squeeze b in
    [| -.force; force |]
  in
  let after = until ~stride:5e-4 law squeeze [| body ~speed first; body second |] in
  let v1 = after.(0).speed and v2 = after.(1).speed in
  if not (same (first *. speed) ((first *. v1) +. (second *. v2))) then failwith "the momentum is not kept";
  if not (same (kinetic_energy ~mass:first speed) (kinetic_energy ~mass:first v1 +. kinetic_energy ~mass:second v2)) then
    failwith "the kinetic energy is not kept";
  if not (same (v2 -. v1) speed) then failwith "the balls do not part as fast as they met";
  (v1, v2)

(* A ball turned from one velocity to another by a constant force against
   its motion: the size of the impulse it receives. *)
let turned ~mass ~from ~into =
  if not (from > into) then failwith "the ball is not slowed down";
  let ball = (until ~stride:0.25 (fun _ -> [| -10.0 *. mass |]) (fun b -> b.(0).speed -. into) [| body ~speed:from mass |]).(0) in
  Float.abs ball.impulse

(* A body let fall from rest through a height: as it is at the bottom. *)
let fallen ~mass ~gravity ~height =
  (until ~stride:0.05 (fun _ -> [| -.mass *. gravity |]) (fun b -> b.(0).place) [| body ~place:height mass |]).(0)

(* A ball let fall from a height onto a floor that sends it back at a
   fraction of its speed: how high it rises. *)
let bounce ?(gravity = 10.0) ~height ~restitution () =
  let down = fallen ~mass:1.0 ~gravity ~height in
  if not (down.speed < 0.0) then failwith "the ball does not come down";
  let up = (until ~stride:0.05 (fun _ -> [| -.gravity |]) (fun b -> b.(0).speed) [| body ~speed:(-.restitution *. down.speed) 1.0 |]).(0) in
  up.place

(* The work of a weight over a height. A body let fall through the height
   must have that much kinetic energy at the bottom. *)
let potential_energy ~mass ~gravity ~height =
  let energy = integral (fun _ -> mass *. gravity) 0.0 height in
  let down = fallen ~mass ~gravity ~height in
  if not (same down.work energy && same (kinetic_energy ~mass down.speed) energy) then
    failwith "a body let fall does not have the work of its weight as kinetic energy";
  energy

(* A block thrown off by a spring that was squeezed against it: its speed
   when the spring is at its natural length again, and twice the energy of
   the spring over the mass, which must be the square of that speed. *)
let thrown_off ~stiffness ~squeezed ~mass =
  let block =
    (until ~stride:1e-4 (fun b -> [| -.stiffness *. b.(0).place |]) (fun b -> b.(0).place) [| body ~place:(-.squeezed) mass |]).(0)
  in
  let stored = integral (fun x -> stiffness *. x) 0.0 squeezed in
  if not (same block.work stored) then failwith "the work done on the block is not the energy of the spring";
  if not (same (kinetic_energy ~mass block.speed) stored) then failwith "the block does not carry the energy of the spring off";
  let square = 2.0 *. stored /. mass in
  if not (same (block.speed *. block.speed) square) then failwith "the square of the speed is not twice the energy over the mass";
  (block.speed, square)

(* The acceleration of a car whose engine works at a power, at a speed and
   against a resistance: Newton's second law on the driving force less the
   resistance. With it the kinetic energy must grow at the rate at which the
   engine works less the rate at which the resistance takes energy away; the
   rate is a difference quotient over a second each way, which is exact for
   a constant acceleration. *)
let acceleration ~mass ~power ~speed ~resistance =
  let a = ((power /. speed) -. resistance) /. mass in
  let growth = (kinetic_energy ~mass (speed +. a) -. kinetic_energy ~mass (speed -. a)) /. 2.0 in
  if not (same growth (power -. (resistance *. speed))) then failwith "the kinetic energy does not grow at the rate of the power left over";
  a

(* The work of a force over a distance along the ground, the force making
   an angle of a given cosine with the ground: only its part along the
   ground works. *)
let work_done ~force ~cosine ~distance = integral (fun _ -> force *. cosine) 0.0 distance

(* The least whole speed at which a body of a whole mass can run into
   another at rest for the speed of the two together to be whole. *)
let least_speed ~moving ~resting =
  let rec from u = if moving * u mod (moving + resting) = 0 then u else from (u + 1) in
  from 1

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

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

(* Whether a text has a lone 1 before a word, which is then a unit in the
   plural. *)
let one_before_a_unit =
  let pattern = Str.regexp (words "[`1`] " ^ "[a-z]") in
  fun text -> match Str.search_forward pattern text 0 with _ -> true | exception Not_found -> false

(* What was generated besides the kinds: each choice the grammar offers. *)
let noted : (string, string list) Hashtbl.t = Hashtbl.create 64

let note topic choice =
  let so_far = Option.value ~default:[] (Hashtbl.find_opt noted topic) in
  if not (List.mem choice so_far) then Hashtbl.replace noted topic (choice :: so_far)

let note_number topic n = note topic (string_of_int n)

(* The whole number of times one whole number goes into another. *)
let times_in ~what part total = if part > 0 && total mod part = 0 then total / part else failwith what

(* Whether WeBWorK, which grades to one part in a thousand, tells a mistaken
   answer from the right one: it is more than 1% away. A right answer that
   is a whole number is graded more tightly by the engine (no other whole
   number passes), so there a different number is enough, more than 0.2%
   away below 1000. *)
let told_apart ~whole right slip =
  if whole then (not (same slip right)) && (Float.abs right >= 1000.0 || Float.abs (slip -. right) > 0.002 *. Float.abs right)
  else Float.abs (slip -. right) > 0.01 *. Float.abs right

let gravity_sentence = words "Take the acceleration of gravity to be [`" ^ a_number ^ words "`] metres per second squared. "

(* ---- Price 1 ---------------------------------------------------------------- *)

let work_sentence =
  words "A sledge is pulled [`" ^ a_number ^ words "`] metres along level ground by a rope with a force of [`" ^ a_number
  ^ words "`] newtons. The rope makes "
  ^ "\\(" ^ words "an angle of [`" ^ a_number ^ words "`] degrees with the ground" ^ "\\|"
  ^ words "an angle with the ground whose cosine is [`\\frac{" ^ a_number ^ words "}{" ^ a_number ^ words "}`]" ^ "\\)"
  ^ words ". Find the work done by the force, in joules."

let examine_work prompt =
  match read 6 work_sentence prompt with
  | [ Some d; Some force; Some _; degrees; above; below ] ->
      let d = integer d and force = integer force in
      let cosine, below =
        match (degrees, above, below) with
        | Some degrees, None, None -> (
            note "work_at_angle: the rope makes" (degrees ^ " degrees");
            let cosine = cos (float_of_int (integer degrees) *. Float.pi /. 180.0) in
            match whole (1.0 /. cosine) with Some below -> (cosine, below) | None -> failwith "the cosine of the angle is not one over a whole number")
        | None, Some above, Some below ->
            note "work_at_angle: the rope makes" ("an angle of cosine " ^ above ^ "/" ^ below);
            (float_of_int (integer above) /. float_of_int (integer below), integer below)
        | _ -> failwith "the angle is told in two ways or in none"
      in
      note_number "work_at_angle: distance" d;
      note_number "work_at_angle: force over the denominator of the cosine"
        (times_in ~what:"the force is not a multiple of the denominator of the cosine" below force);
      let force = float_of_int force and distance = float_of_int d in
      (work_done ~force ~cosine ~distance, [ ("angle_ignored", work_done ~force ~cosine:1.0 ~distance) ])
  | _ -> failwith "six fields were expected"

let kinetic_sentence =
  words "A body of mass [`" ^ a_number ^ words "`] kilograms moves at [`" ^ a_number
  ^ words "`] metres per second. Find its kinetic energy, in joules."

let examine_kinetic prompt =
  match numbers 2 kinetic_sentence prompt with
  | [ m; v ] ->
      note_number "kinetic_energy: mass" m;
      note_number "kinetic_energy: speed" v;
      let speed = float_of_int v in
      let energy = kinetic_energy ~mass:(float_of_int m) speed in
      (energy, [ ("half_forgotten", 2.0 *. energy); ("speed_not_squared", energy /. speed) ])
  | _ -> failwith "two fields were expected"

let push_sentence =
  words "A force of [`" ^ a_number ^ words "`] newtons acts for [`" ^ a_number ^ words "`] seconds on a body of mass [`" ^ a_number
  ^ words "`] kilograms that starts at rest. Find the speed it reaches, in metres per second."

let examine_push prompt =
  match numbers 3 push_sentence prompt with
  | [ force; t; m ] ->
      note_number "speed_from_force: mass" m;
      note_number "speed_from_force: time" t;
      note_number "speed_from_force: acceleration" (times_in ~what:"the force does not give a whole acceleration" m force);
      let speed, momentum = driven ~mass:(float_of_int m) ~force:(float_of_int force) ~duration:(float_of_int t) in
      (speed, [ ("mass_forgotten", momentum) ])
  | _ -> failwith "three fields were expected"

let crane_sentence =
  gravity_sentence ^ words "A crane lifts a load of mass [`" ^ a_number ^ words "`] kilograms through [`" ^ a_number
  ^ words "`] metres at a steady speed in [`" ^ a_number ^ words "`] seconds. Find the power it works at, in watts."

(* The power at which a force lifts a load through a height in a time at a
   steady speed, and the work it does, the integral of the power over the
   time, which must be the force times the height. *)
let lifting ~force ~height ~time =
  let power = force *. (height /. time) in
  let work = integral (fun _ -> power) 0.0 time in
  if not (same work (integral (fun _ -> force) 0.0 height)) then failwith "the work is not the force times the height";
  (power, work)

let examine_crane prompt =
  match numbers 4 crane_sentence prompt with
  | [ g; m; h; t ] ->
      note_number "lifting_power: gravity" g;
      note_number "lifting_power: mass" m;
      note_number "lifting_power: time" t;
      note_number "lifting_power: speed" (times_in ~what:"the height is not a multiple of the time" t h);
      let mass = float_of_int m and height = float_of_int h and time = float_of_int t in
      let power, work = lifting ~force:(mass *. float_of_int g) ~height ~time in
      (* the mass for the weight *)
      let light, _ = lifting ~force:mass ~height ~time in
      (power, [ ("time_forgotten", work); ("gravity_forgotten", light) ])
  | _ -> failwith "four fields were expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

let braking_sentence =
  words "A crate of mass [`" ^ a_number ^ words "`] kilograms slides along a floor at [`" ^ a_number
  ^ words "`] metres per second and is brought to rest by a constant friction force of [`"
  ^ a_number ^ words "`] newtons. How far does it slide, in metres?"

let examine_braking prompt =
  match numbers 3 braking_sentence prompt with
  | [ m; u; force ] ->
      let deceleration = times_in ~what:"the friction does not give a whole deceleration" m force in
      note_number "stopping_distance: mass" m;
      note_number "stopping_distance: deceleration" deceleration;
      note_number "stopping_distance: time to stop" (times_in ~what:"the crate does not stop after a whole number of seconds" deceleration u);
      let mass = float_of_int m and speed = float_of_int u and friction = float_of_int force in
      let energy = kinetic_energy ~mass speed in
      ( slid_to_rest ~mass ~speed ~friction,
        [ ("half_forgotten", distance_for ~work:(2.0 *. energy) ~force:friction);
          ("speed_not_squared", distance_for ~work:(energy /. speed) ~force:friction) ] )
  | _ -> failwith "three fields were expected"

let trucks_sentence asked =
  words "A truck of mass [`" ^ a_number ^ words "`] tonnes rolling at [`" ^ a_number
  ^ words "`] metres per second runs into a truck of mass [`"
  ^ a_number
  ^ words "`] tonnes that stands at rest, and the two couple and roll on together. "
  ^ asked

(* What is read of two trucks, noted; no truck rolls at more than 30 metres
   per second. *)
let note_trucks k ~moving ~speed ~resting =
  if speed > 30 then failwith "a truck rolls at more than 30 metres per second";
  note_number (k ^ ": mass of the rolling truck") moving;
  note_number (k ^ ": mass of the truck at rest") resting;
  note_number (k ^ ": speed") speed;
  note_number (k ^ ": speed over the least speed with a whole answer")
    (times_in ~what:"the speed is not a multiple of the least one with a whole answer" (least_speed ~moving ~resting) speed)

let examine_couple prompt =
  match numbers 3 (trucks_sentence (words "Find their speed, in metres per second.")) prompt with
  | [ m1; u; m2 ] ->
      note_trucks "coupled_speed" ~moving:m1 ~speed:u ~resting:m2;
      let moving = float_of_int m1 and speed = float_of_int u and resting = float_of_int m2 in
      let together, _ = coupled ~moving ~speed ~resting () in
      (together, [ ("mass_not_added", moving *. speed /. resting) ])
  | _ -> failwith "three fields were expected"

let wall_sentence =
  words "A ball of mass [`" ^ a_number ^ words "`] kilograms hits a wall squarely at [`" ^ a_number
  ^ words "`] metres per second and comes straight back at [`"
  ^ a_number
  ^ words "`] metres per second. Find the size of the impulse that the wall gives the ball, in newton seconds."

let examine_wall prompt =
  match numbers 3 wall_sentence prompt with
  | [ m; u; back ] ->
      if not (u > back) then failwith "the ball does not come back more slowly than it went";
      note_number "wall_impulse: mass" m;
      note_number "wall_impulse: speed back" back;
      note_number "wall_impulse: speed lost" (u - back);
      let mass = float_of_int m and from = float_of_int u and back = float_of_int back in
      (* the ball has turned round: it moves the other way; the student has
         it still moving forward *)
      (turned ~mass ~from ~into:(-.back), [ ("speeds_subtracted", turned ~mass ~from ~into:back) ])
  | _ -> failwith "three fields were expected"

let bounce_sentence =
  words "A ball is dropped from a height of [`" ^ a_number
  ^ words "`] centimetres onto a hard floor. The coefficient of restitution between the ball and the floor is [`\\frac{"
  ^ a_number ^ words "}{" ^ a_number
  ^ words "}`]. How high does the ball rise after its first bounce, in centimetres?"

let examine_bounce prompt =
  match read 3 bounce_sentence prompt with
  | [ Some h; Some top; Some bottom ] ->
      note "bounce_height: coefficient of restitution" (top ^ "/" ^ bottom);
      let h = integer h and e = float_of_int (integer top) /. float_of_int (integer bottom) in
      if h mod (integer bottom * integer bottom) <> 0 then failwith "the height is not a multiple of the square of the denominator";
      note_number ("bounce_height: height, with the denominator " ^ bottom) h;
      (* in metres, and back *)
      (100.0 *. bounce ~height:(float_of_int h /. 100.0) ~restitution:e (), [ ("ratio_not_squared", e *. float_of_int h) ])
  | _ -> failwith "three fields were expected"

let slide_sentence =
  gravity_sentence ^ words "A child of mass [`" ^ a_number ^ words "`] kilograms starts from rest at the top of a slide [`" ^ a_number
  ^ words "`] metres high and reaches the bottom at [`"
  ^ a_number
  ^ words "`] metres per second. How much energy is lost to friction on the way, in joules?"

let examine_slide prompt =
  match numbers 4 slide_sentence prompt with
  | [ g; m; h; v ] ->
      note_number "energy_lost: gravity" g;
      note_number "energy_lost: mass" m;
      note_number "energy_lost: height" h;
      note_number "energy_lost: speed" v;
      let mass = float_of_int m in
      let at_top = potential_energy ~mass ~gravity:(float_of_int g) ~height:(float_of_int h) in
      let at_bottom = kinetic_energy ~mass (float_of_int v) in
      if not (at_top > at_bottom) then failwith "no energy is lost on the slide";
      (* without the half the kinetic energy counts twice, and even so
         something must be left: a loss that is not positive is no answer *)
      let without_half = at_top -. (2.0 *. at_bottom) in
      if not (without_half > 0.0) then failwith "nothing is lost on the slide where the half is left out";
      (at_top -. at_bottom, [ ("half_forgotten", without_half); ("final_energy_given", at_bottom) ])
  | _ -> failwith "four fields were expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

let coupling_sentence =
  trucks_sentence (words "How much kinetic energy is lost in the coupling, in kilojoules? A tonne is [`" ^ a_number ^ words "`] kilograms.")

let examine_coupling prompt =
  match numbers 4 coupling_sentence prompt with
  | [ m1; u; m2; tonne ] ->
      note_trucks "coupling_loss" ~moving:m1 ~speed:u ~resting:m2;
      note_number "coupling_loss: kilograms in a tonne" tonne;
      note "coupling_loss: the energy at the end is" (if m1 = m2 then "the energy lost" else "another number");
      (* in kilograms and joules, and back to kilojoules *)
      let moving = float_of_int (m1 * tonne) and resting = float_of_int (m2 * tonne) and speed = float_of_int u in
      let together, lost = coupled ~moving ~speed ~resting () in
      if not (lost > 0.0) then failwith "no energy is lost in the coupling";
      let kilo joules = joules /. 1000.0 in
      (kilo lost, [ ("half_forgotten", kilo (2.0 *. lost)); ("final_energy_given", kilo (kinetic_energy ~mass:(moving +. resting) together)) ])
  | _ -> failwith "four fields were expected"

let elastic_sentence which =
  words "A ball of mass [`" ^ a_number ^ words "`] kilograms moving at [`" ^ a_number
  ^ words "`] metres per second hits squarely a ball of mass [`"
  ^ a_number
  ^ words
      ("`] kilograms that is at rest. No kinetic energy is lost in the collision. Find the velocity of the " ^ which
     ^ " ball afterwards, in metres per second, counted in the direction in which the first ball was moving.")

let examine_elastic k prompt =
  let asked_first = k = "elastic_first" in
  match numbers 3 (elastic_sentence (if asked_first then "first" else "second")) prompt with
  | [ m1; u; m2 ] ->
      if m1 = m2 then failwith "the two balls have the same mass";
      note_number (k ^ ": mass of the first ball") m1;
      note_number (k ^ ": mass of the second ball") m2;
      note_number (k ^ ": speed over the sum of the masses") (times_in ~what:"the speed is not a multiple of the sum of the masses" (m1 + m2) u);
      let first = float_of_int m1 and second = float_of_int m2 and speed = float_of_int u in
      let v1, v2 = bounced_apart ~first ~speed ~second () in
      if asked_first then note "elastic_first: the first ball" (if v1 > 0.0 then "goes on" else "comes back");
      let together, _ = coupled ~moving:first ~speed ~resting:second () in
      ((if asked_first then v1 else v2), [ ("stick_together", together) ])
  | _ -> failwith "three fields were expected"

let engine_sentence =
  words "A car of mass [`" ^ a_number ^ words "`] kilograms has an engine that works at [`" ^ a_number
  ^ words "`] watts, and it moves against a resistance of [`"
  ^ a_number
  ^ words "`] newtons. Find its acceleration, in metres per second squared, at the moment when its speed is [`"
  ^ a_number ^ words "`] metres per second."

let examine_engine prompt =
  match numbers 4 engine_sentence prompt with
  | [ m; p; r; v ] ->
      note_number "car_acceleration: mass" m;
      note_number "car_acceleration: resistance" r;
      note_number "car_acceleration: speed" v;
      let mass = float_of_int m and power = float_of_int p and speed = float_of_int v in
      let a = acceleration ~mass ~power ~speed ~resistance:(float_of_int r) in
      (match whole (2.0 *. a) with
       | Some halves -> note_number "car_acceleration: twice the acceleration" halves
       | None -> failwith "the acceleration is not a whole number of halves");
      (a, [ ("resistance_forgotten", acceleration ~mass ~power ~speed ~resistance:0.0) ])
  | _ -> failwith "four fields were expected"

let spring_sentence =
  words "A spring of stiffness [`" ^ a_number ^ words "`] newtons per metre is squeezed by [`0." ^ "\\([1-9]\\)"
  ^ words "`] metres against a block of mass [`"
  ^ a_number
  ^ words "`] kilograms on a smooth table, and let go. Find the speed, in metres per second, at which the block leaves the spring."

let examine_spring prompt =
  match numbers 3 spring_sentence prompt with
  | [ stiffness; tenths; m ] ->
      note_number "spring_launch: mass" m;
      note_number "spring_launch: tenths of a metre" tenths;
      note_number "spring_launch: stiffness over the mass" (times_in ~what:"the stiffness is not a multiple of the mass" m stiffness);
      let speed, square =
        thrown_off ~stiffness:(float_of_int stiffness) ~squeezed:(float_of_int tenths /. 10.0) ~mass:(float_of_int m)
      in
      note "spring_launch: the square of the speed is" (if same square speed then "the speed" else "another number");
      (speed, [ ("root_not_taken", square) ])
  | _ -> failwith "three fields were expected"

(* The right answer of a question and what each mistake that bears on its
   form makes of it, found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match kind q with
  | "work_at_angle" -> examine_work prompt
  | "kinetic_energy" -> examine_kinetic prompt
  | "speed_from_force" -> examine_push prompt
  | "lifting_power" -> examine_crane prompt
  | "stopping_distance" -> examine_braking prompt
  | "coupled_speed" -> examine_couple prompt
  | "wall_impulse" -> examine_wall prompt
  | "bounce_height" -> examine_bounce prompt
  | "energy_lost" -> examine_slide prompt
  | "coupling_loss" -> examine_coupling prompt
  | ("elastic_first" | "elastic_second") as k -> examine_elastic k prompt
  | "car_acceleration" -> examine_engine prompt
  | "spring_launch" -> examine_spring prompt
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
    (one_before_a_unit "at [`1`] metres per second" && one_before_a_unit "of mass [`1`] kilograms, and" && one_before_a_unit "[`1`] newtons"
    && (not (one_before_a_unit "at [`11`] metres per second by [`0.1`] metres"))
    && not (one_before_a_unit "is [`\\frac{1}{2}`]. How high"));
  expect "whole numbers are told from others" (whole 3.0 = Some 3 && whole 2.5 = None && whole (-4.0) = Some (-4) && whole 0.999 = None);
  expect "sameness" (same 0.0 1e-12 && same 2.4 (12.0 /. 5.0) && (not (same 100.0 100.001)) && not (same 0.0 0.001));
  expect "one number in another" (times_in ~what:"" 4 12 = 3 && refused (fun () -> times_in ~what:"no" 5 12) && refused (fun () -> times_in ~what:"no" 0 12));
  (* the integration and the halving *)
  expect "the integral of x^6 from 0 to 2" (same (integral (fun x -> x ** 6.0) 0.0 2.0) (128.0 /. 7.0));
  expect "the integral of 3 from 1 to 5" (same (integral (fun _ -> 3.0) 1.0 5.0) 12.0);
  expect "the cube root of 27" (same (root (fun x -> (x *. x *. x) -. 27.0) 0.0 10.0) 3.0);
  expect "a root at an end" (root (fun x -> x -. 2.0) 2.0 5.0 = 2.0 && root (fun x -> x -. 5.0) 2.0 5.0 = 5.0);
  expect "no change of sign is refused" (refused (fun () -> root (fun x -> (x *. x) +. 1.0) 0.0 10.0));
  expect "the first zero of the cosine" (same (zero_after cos 0.0) (Float.pi /. 2.0));
  expect "a search from a zero is refused" (refused (fun () -> zero_after sin 0.0));
  expect "a sign that never changes is refused" (refused (fun () -> zero_after (fun x -> x +. 1.0) 0.0));
  (* bodies acted out: textbook exercises with known answers *)
  (let after = (during ~steps:3 (fun _ -> [| 4.0 |]) 4.0 [| body ~speed:3.0 2.0 |]).(0) in
   expect "2 kg from 3 under 4 N for 4 s: speed 11, 28 on, impulse 16, work 112"
     (same after.speed 11.0 && same after.place 28.0 && same after.impulse 16.0 && same after.work 112.0));
  (let after = (during ~steps:2000 (fun b -> [| -4.0 *. b.(0).place |]) (Float.pi /. 4.0) [| body ~place:3.0 1.0 |]).(0) in
   expect "a quarter of a swing on a spring" (same after.place 0.0 && same after.speed (-6.0) && same after.work 18.0));
  (let after = (until ~stride:0.3 (fun _ -> [| -10.0 |]) (fun b -> b.(0).speed) [| body ~speed:20.0 2.0 |]).(0) in
   expect "2 kg at 20 against 10 N stands after 40" (same after.place 40.0 && same after.speed 0.0 && same after.impulse (-40.0)));
  (let after = (until ~stride:0.5 (fun _ -> [| -10.0 |]) (fun b -> b.(0).speed) [| body ~speed:20.0 2.0 |]).(0) in
   expect "the same when a step ends on the moment" (same after.place 40.0 && same after.speed 0.0));
  expect "what never happens is refused"
    (refused (fun () -> until ~stride:1000.0 (fun _ -> [| 1.0 |]) (fun b -> b.(0).speed +. 1.0) [| body 1.0 |]));
  expect "the kinetic energy of 4 kg at 3" (same (kinetic_energy ~mass:4.0 3.0) 18.0 && same (kinetic_energy ~mass:4.0 (-3.0)) 18.0);
  expect "the kinetic energy of 7 kg at 2.5, however it is pushed"
    (same (kinetic_energy ~mass:7.0 2.5) 21.875 && same (kinetic_energy ~push:0.3 ~mass:7.0 2.5) 21.875 && kinetic_energy ~mass:7.0 0.0 = 0.0);
  expect "3 kg under 12 N for 5 s: 20 and 60" (driven ~mass:3.0 ~force:12.0 ~duration:5.0 |> fun (speed, impulse) -> same speed 20.0 && same impulse 60.0);
  expect "a force of 8 does a work of 100 over 12.5" (same (distance_for ~work:100.0 ~force:8.0) 12.5);
  expect "3 kg at 6 against 9 N slides 6" (same (slid_to_rest ~mass:3.0 ~speed:6.0 ~friction:9.0) 6.0);
  (let together, lost = coupled ~moving:3.0 ~speed:8.0 ~resting:1.0 () in
   expect "3 kg at 8 into 1 kg: on at 6, and 24 lost" (same together 6.0 && same lost 24.0));
  (let together, lost = coupled ~buffer:0.37 ~moving:2.0 ~speed:10.0 ~resting:3.0 () in
   expect "2 kg at 10 into 3 kg: on at 4, and 60 lost, whatever the force between them" (same together 4.0 && same lost 60.0));
  (let v1, v2 = bounced_apart ~first:1.0 ~speed:3.0 ~second:2.0 () in
   expect "1 kg at 3 on 2 kg without loss: back at 1, on at 2" (same v1 (-1.0) && same v2 2.0));
  (let v1, v2 = bounced_apart ~stiffness:37.0 ~first:5.0 ~speed:14.0 ~second:2.0 () in
   expect "5 kg at 14 on 2 kg without loss: 6 and 20, whatever the spring" (same v1 6.0 && same v2 20.0));
  (let v1, v2 = bounced_apart ~first:4.0 ~speed:7.0 ~second:4.0 () in
   expect "equal balls: the first stops" (same v1 0.0 && same v2 7.0));
  expect "2 kg from 5 to 3 back: 16; to 3 on: 4" (same (turned ~mass:2.0 ~from:5.0 ~into:(-3.0)) 16.0 && same (turned ~mass:2.0 ~from:5.0 ~into:3.0) 4.0);
  expect "a ball that is not slowed is refused" (refused (fun () -> turned ~mass:2.0 ~from:3.0 ~into:5.0));
  (let down = fallen ~mass:2.0 ~gravity:10.0 ~height:5.0 in
   expect "a fall of 5 ends at 10, with a work of 100" (same down.speed (-10.0) && same down.work 100.0 && same down.place 0.0));
  expect "a bounce at a half from 1 rises a quarter, whatever the gravity"
    (same (bounce ~height:1.0 ~restitution:0.5 ()) 0.25 && same (bounce ~gravity:1.62 ~height:1.0 ~restitution:0.5 ()) 0.25);
  expect "a bounce at 3/4 from 1.6 rises 0.9" (same (bounce ~height:1.6 ~restitution:0.75 ()) 0.9);
  expect "the weight of 3 kg over 7 m" (same (potential_energy ~mass:3.0 ~gravity:10.0 ~height:7.0) 210.0);
  (let speed, square = thrown_off ~stiffness:100.0 ~squeezed:0.2 ~mass:1.0 in
   expect "a spring of 100 squeezed 0.2 throws 1 kg off at 2" (same speed 2.0 && same square 4.0));
  (let speed, square = thrown_off ~stiffness:8100.0 ~squeezed:0.9 ~mass:9.0 in
   expect "a spring of 8100 squeezed 0.9 throws 9 kg off at 27" (same speed 27.0 && same square 729.0));
  expect "1000 kg, 30 kW at 20 against 500 N: 1" (same (acceleration ~mass:1000.0 ~power:30000.0 ~speed:20.0 ~resistance:500.0) 1.0);
  expect "800 kg, 12 kW at 10 against no resistance: 3/2" (same (acceleration ~mass:800.0 ~power:12000.0 ~speed:10.0 ~resistance:0.0) 1.5);
  expect "10 N over 5 m at 60 degrees: 25" (same (work_done ~force:10.0 ~cosine:(cos (Float.pi /. 3.0)) ~distance:5.0) 25.0);
  expect "a crane: 500 N through 12 m in 4 s" (lifting ~force:500.0 ~height:12.0 ~time:4.0 |> fun (power, work) -> same power 1500.0 && same work 6000.0);
  expect "least speeds"
    (least_speed ~moving:6 ~resting:4 = 5 && least_speed ~moving:7 ~resting:5 = 12 && least_speed ~moving:5 ~resting:5 = 2
    && least_speed ~moving:4 ~resting:8 = 3);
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
  [ ("angle_ignored", "multiplies the force by the distance as they stand, as if the force pointed along the motion");
    ("half_forgotten", "leaves out the half of m v^2 / 2"); ("speed_not_squared", "leaves the speed unsquared in the kinetic energy");
    ("mass_forgotten", "gives the force times the time, the momentum, where the speed is asked");
    ("time_forgotten", "gives the work done, without dividing by the time");
    ("gravity_forgotten", "takes the mass for the weight, leaving out the acceleration of gravity");
    ("mass_not_added", "divides the momentum by the mass of the truck that was at rest, where the two move on together");
    ("speeds_subtracted", "takes the difference of the two speeds, though the ball has turned round");
    ("ratio_not_squared", "multiplies the height by the coefficient of restitution once, where its square belongs");
    ("final_energy_given", "gives the kinetic energy at the end, where the energy lost is asked");
    ("stick_together", "lets the two balls go on together at one speed"); ("resistance_forgotten", "leaves out the resistance");
    ("root_not_taken", "does not take the square root, and gives the square of the speed") ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* The kinds, their prices, the mistakes that bear on them, the type of
   their answers (a whole number, or a number that is whole in some
   questions and a fraction in others), and whether the answer is a positive
   number in every question. *)
type shape = Whole | Whole_or_fraction

let kinds =
  [ ("work_at_angle", 1, [ "angle_ignored" ], Whole, true);
    ("kinetic_energy", 1, [ "half_forgotten"; "speed_not_squared" ], Whole_or_fraction, true);
    ("speed_from_force", 1, [ "mass_forgotten" ], Whole, true); ("lifting_power", 1, [ "time_forgotten"; "gravity_forgotten" ], Whole, true);
    ("stopping_distance", 2, [ "half_forgotten"; "speed_not_squared" ], Whole_or_fraction, true);
    ("coupled_speed", 2, [ "mass_not_added" ], Whole, true); ("wall_impulse", 2, [ "speeds_subtracted" ], Whole, true);
    ("bounce_height", 2, [ "ratio_not_squared" ], Whole, true); ("energy_lost", 2, [ "half_forgotten"; "final_energy_given" ], Whole, true);
    ("coupling_loss", 3, [ "half_forgotten"; "final_energy_given" ], Whole, true); ("elastic_first", 3, [ "stick_together" ], Whole, false);
    ("elastic_second", 3, [ "stick_together" ], Whole, true); ("car_acceleration", 3, [ "resistance_forgotten" ], Whole_or_fraction, true);
    ("spring_launch", 3, [ "root_not_taken" ], Whole, true) ]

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
  let base = load_file "work_energy.rhm" in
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
  let multiples factor first last = List.map (fun n -> string_of_int (factor * n)) (ints first last) in
  (* two trucks of 2 to 9 tonnes: the mass of each, how many times the least
     speed with a whole answer the speed is, and the speeds that this makes
     up to 30 metres per second *)
  let trucks k most =
    let speeds =
      List.concat_map
        (fun moving -> List.concat_map (fun resting -> List.map (fun n -> n * least_speed ~moving ~resting) (ints 1 most)) (ints 2 9))
        (ints 2 9)
    in
    [ (k ^ ": mass of the rolling truck", range 2 9); (k ^ ": mass of the truck at rest", range 2 9);
      (k ^ ": speed over the least speed with a whole answer", range 1 most);
      (k ^ ": speed", List.map string_of_int (List.sort_uniq compare (List.filter (fun u -> u <= 30) speeds))) ]
  in
  let balls k =
    [ (k ^ ": mass of the first ball", range 2 8); (k ^ ": mass of the second ball", range 2 8);
      (k ^ ": speed over the sum of the masses", range 1 3) ]
  in
  let sorts =
    List.filter_map
      (fun (k, _, _, shape, _) -> if shape = Whole_or_fraction then Some (k ^ ": the answer is", [ "a whole number"; "a fraction" ]) else None)
      kinds
  in
  let choices =
    [ ( "work_at_angle: the rope makes",
        [ "60 degrees"; "an angle of cosine 3/5"; "an angle of cosine 4/5"; "an angle of cosine 5/13"; "an angle of cosine 12/13" ] );
      ("work_at_angle: distance", range 2 20); ("work_at_angle: force over the denominator of the cosine", range 1 8);
      ("kinetic_energy: mass", range 2 20); ("kinetic_energy: speed", range 2 12); ("speed_from_force: mass", range 2 10);
      ("speed_from_force: time", range 2 8); ("speed_from_force: acceleration", range 2 6); ("lifting_power: gravity", [ "10" ]);
      ("lifting_power: mass", multiples 5 1 10); ("lifting_power: time", range 2 10); ("lifting_power: speed", range 2 4);
      ("stopping_distance: mass", range 2 10); ("stopping_distance: deceleration", range 2 5); ("stopping_distance: time to stop", range 2 5) ]
    @ trucks "coupled_speed" 4
    @ [ ("wall_impulse: mass", range 2 9); ("wall_impulse: speed back", range 2 10); ("wall_impulse: speed lost", range 1 8);
        ("bounce_height: coefficient of restitution", [ "1/2"; "1/3"; "2/3"; "1/4"; "3/4"; "2/5"; "3/5"; "4/5" ]);
        ("bounce_height: height, with the denominator 2", multiples 40 1 6); ("bounce_height: height, with the denominator 3", multiples 45 1 6);
        ("bounce_height: height, with the denominator 4", multiples 32 1 6); ("bounce_height: height, with the denominator 5", multiples 25 1 6);
        ("energy_lost: gravity", [ "10" ]); ("energy_lost: mass", multiples 2 5 25); ("energy_lost: height", range 5 10);
        ("energy_lost: speed", range 2 7) ]
    @ trucks "coupling_loss" 3
    @ [ ("coupling_loss: kilograms in a tonne", [ "1000" ]); ("coupling_loss: the energy at the end is", [ "the energy lost"; "another number" ]) ]
    @ balls "elastic_first" @ balls "elastic_second"
    @ [ ("elastic_first: the first ball", [ "goes on"; "comes back" ]); ("car_acceleration: mass", multiples 100 6 15);
        ("car_acceleration: resistance", multiples 100 2 10); ("car_acceleration: speed", multiples 5 2 6);
        ("car_acceleration: twice the acceleration", range 1 4); ("spring_launch: mass", range 2 9);
        ("spring_launch: tenths of a metre", range 1 9); ("spring_launch: stiffness over the mass", [ "100"; "400"; "900" ]);
        ("spring_launch: the square of the speed is", [ "the speed"; "another number" ]) ]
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
  if !failures = 0 then print_endline "Rhema work_energy tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d work_energy test(s) failed." !failures);
    exit 1
  end
