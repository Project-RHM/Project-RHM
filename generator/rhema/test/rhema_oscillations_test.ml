(* Independent checks for oscillations.rhm. Nothing here uses the grammar's
   formulas. Every question is matched against the whole sentence of its
   form, each number in the sentence is read from a group, and the answer is
   found again from what was read by acting the motion out: a point is put
   on its circle and its places are differenced, or followed until it is
   back where it started; a block on a spring, a pendulum and a stone on a
   string are moved in small steps under the forces on them (the classical
   Runge-Kutta rule) and the moment at which something happens (the body is
   at rest again, it passes a place) is found by stepping until a sign has
   changed and halving the last step; a number that the question hides (a
   rate of turning, a speed, a stiffness) is found by halving between two
   guesses until the motion acted out does what the question says. The
   engine's exact answer must agree with what is found to one part in a
   thousand million. Form by form:

     angular_speed   a point on the wheel is followed round the circle at a
                     guessed rate, in steps of half a radian, until it is
                     back at its start for the printed number of times; the
                     rate is halved between two guesses until that takes
                     the printed time
     acceleration_from_speed, acceleration_from_angular
                     the point is put on the circle of the printed radius,
                     at the angle its arc (the speed times the time) over
                     the radius for a speed, at the rate times the time for
                     an angular speed; its two coordinates are differenced
                     twice about a moment, with four steps each half the one
                     before, extrapolated to a step of nothing. The
                     acceleration found must point at the centre, and for a
                     speed the first differences must give the printed speed
     turn_time       the same point is followed round until it is back
     spring_period   the block is hung on the spring, let go at rest where
                     the spring has its natural length, and moved under its
                     weight and the pull of the spring until it is at rest
                     for the second time, which must be where it started.
                     No gravity is printed and none matters: 10 is taken
     pendulum_time   the angle is moved under theta'' = -(g / l) theta, with
                     the printed gravity and the printed length in metres,
                     from rest at a small angle until the pendulum has been
                     at rest twice for every swing, back where it started
     greatest_speed, greatest_acceleration
                     the printed x = A cos(wt) is differenced once, or
                     twice, at 1025 moments of eight seconds, and the
                     greatest size is then closed in on between the
                     neighbours of the best moment
     bend_speed      the acceleration that the circle of the printed radius
                     asks of the car at a guessed speed is found by
                     differencing its places, as above, and the speed is
                     halved between two guesses until that acceleration is
                     the greatest that friction can give, the printed
                     coefficient times the printed gravity
     period_scaled   a pendulum (with gravity 10) or a block of mass 1 on a
                     spring is found that has the printed period: the length
                     or the stiffness is halved between two guesses until
                     the motion acted out takes that time. Then the length,
                     the mass or the stiffness is multiplied as the question
                     says and the motion is acted out again
     spring_energy   the force of the spring, the printed stiffness times
                     the stretch so far, is integrated over the printed
                     stretch in metres by Simpson's rule
     tension_lowest, tension_highest
                     the stone is moved on its circle under gravity (the
                     full equation, with the sine of the angle) for a short
                     time before and after the point, with the printed
                     speed there; its places are differenced twice, and
                     Newton's second law along the string, with the weight,
                     gives the tension: the mass times the acceleration less
                     the weight, taken towards the centre. The tension must
                     be positive
     speed_at_displacement
                     the moment at which the printed x = A cos(wt) first
                     comes down to the printed displacement is found by
                     stepping and halving, and x is differenced there
     time_between    the stiffness of a block of mass 1 that moves with the
                     printed period is found as for period_scaled; the block
                     is let go at one end and the moments at which it is
                     half way to the middle, in the middle and half way out
                     on the other side are found by stepping and halving

   How an answer is written. A time of turning, a period and an angular
   speed are `plain` formulas, a positive fraction in front of pi (or pi
   alone), worth less than 1000, since WeBWorK grades a formula to one part
   in a thousand. Every other answer is a number, not plain: a whole number
   for a greatest speed or acceleration, a speed on a bend, a tension, a
   speed at a displacement and a time between two places, as the comments
   promise; a whole number or a fraction for an acceleration towards the
   centre, a period after a change and an energy.

   The mistakes are worked out from what their descriptions say the student
   does:

     two_pi_forgotten        the turns in a second, one over the time in
                             which the point acted out comes back once; the
                             radius over the speed; the root of the mass
                             over the stiffness
     period_given            the time in which the point acted out comes
                             back once
     square_forgotten        the speed over the radius, or the rate times
                             the radius; the greatest speed found, for a
                             greatest acceleration; half the force of the
                             spring at its full stretch
     multiplied_for_divided  the square of the speed times the radius
     divided_for_multiplied  the square of the rate over the radius
     ratio_inverted          a turn round a circle with the radius and the
                             speed changed over, acted out; 2 pi times the
                             root of the stiffness over the mass, or of
                             gravity over the length; the period changed by
                             the root of the factor the other way
     root_forgotten          2 pi times the mass over the stiffness, or the
                             length over gravity; the period changed by the
                             whole factor
     square_added            the greatest acceleration found, for a greatest
                             speed
     root_not_taken          the square of the speed found
     half_forgotten          twice the energy found
     centimetres_kept        the force integrated over the stretch with the
                             centimetres taken for metres
     weight_sign             Newton's second law with the weight the other
                             way; at the lowest point it is listed exactly
                             where it leaves something positive, as the
                             comments say (not for 4 m/s on 2 or 4 metres,
                             nor for 6 m/s on 4 metres)
     weight_forgotten        the mass times the acceleration found
     displacement_ignored    the greatest speed of the printed motion, found
                             as for greatest_speed
     difference_not_squared  the rate times the root of the square of the
                             amplitude less the displacement
     uniform_motion          the distance between the two places over a
                             steady speed of four amplitudes in a period

   Each form must list exactly its mistakes, in the order of the
   declarations, with these values, written as their kind requires, each
   described word for word as the grammar declares it, and each more than 1%
   away from the right answer (where the right answer is a whole number,
   which the engine has graded more tightly, a different number, more than
   0.2% away below 1000). Leaving out the half and leaving out the square of
   an energy come to the same for a stretch of 50 centimetres; both are
   listed there.

   Besides the answers: every kind comes up at its price and at no other and
   spends its budget; the grammar's own budget gives a question of price 2;
   a budget outside 1 to 3 gives no question; every question has one blank.
   What each form is asked with is pinned: every combination of numbers the
   grammar offers must come up, and nothing else. The promises of the
   comments are checked: gravity is 10; n turns in 5n/2 seconds are not
   asked, and they are the only ones for which the time of one turn is
   within 1% of the angular speed; an angular speed is 9 at most; the
   amplitude and the displacement are two sides of a right-angled triangle
   with whole sides; a period is a multiple of 24; no unit is in the plural
   after a 1. Those ranges and the descriptions are the only things taken
   from the grammar. The working of this file is itself tried first on
   motions whose answers are known. The weights are not looked at. *)

module F = Rhema_formula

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

(* Two numbers that are the same to nine places of the larger. No answer of
   the grammar is nothing. *)
let near a b =
  let gap = Float.abs (a -. b) in
  gap <= 1e-9 *. Float.max (Float.abs a) (Float.abs b) || gap <= 1e-12

let range first last = List.init (max 0 (last - first + 1)) (fun i -> first + i)

(* The pi of this file. *)
let pi = 4.0 *. atan 1.0

let real = float_of_int

(* What is found for one set of numbers is kept, a failure too, so that a
   motion is acted out once however often it is asked. *)
let kept table key work =
  let outcome =
    match Hashtbl.find_opt table key with
    | Some outcome -> outcome
    | None ->
        let outcome = match work () with value -> Ok value | exception Failure message -> Error message in
        Hashtbl.add table key outcome;
        outcome
  in
  match outcome with Ok value -> value | Error message -> failwith message

(* ---- Halving, differencing, integrating ------------------------------------ *)

(* A place between two others where something stops holding: it holds at
   the first and not at the second. *)
let rec halve holds low high times =
  if times = 0 then (low +. high) /. 2.0
  else
    let middle = (low +. high) /. 2.0 in
    if holds middle then halve holds middle high (times - 1) else halve holds low middle (times - 1)

(* An estimate that depends on a step, with an error that is a series in
   even powers of the step, taken with the steps reach / 8, 16, 32 and 64
   and extrapolated to a step of nothing (Richardson's scheme). The last two
   extrapolations must agree, to nine places of what is found or of the
   size that such a thing has. *)
let extrapolated what estimate ~size reach =
  if not (reach > 0.0) then failwith ("no step to find " ^ what ^ " with");
  let levels = 4 in
  let table = Array.init levels (fun level -> estimate (reach /. real (8 lsl level))) in
  for column = 1 to levels - 1 do
    let gain = (4.0 ** real column) -. 1.0 in
    for level = levels - 1 downto column do
      table.(level) <- table.(level) +. ((table.(level) -. table.(level - 1)) /. gain)
    done
  done;
  let last = table.(levels - 1) and before = table.(levels - 2) in
  if not (Float.abs (last -. before) <= 1e-9 *. Float.max size (Float.max (Float.abs last) (Float.abs before))) then
    failwith ("the differences have not settled on " ^ what);
  last

(* The rate at which a function of the time changes, by central differences,
   and the rate at which that rate changes, by second differences. `size`
   is the size of the function and `reach` a time in which it changes by
   about as much. *)
let slope f t ~size reach = extrapolated "a slope" (fun h -> (f (t +. h) -. f (t -. h)) /. (2.0 *. h)) ~size:(size /. reach) reach

let second f t ~size reach =
  extrapolated "an acceleration" (fun h -> (f (t +. h) -. (2.0 *. f t) +. f (t -. h)) /. (h *. h)) ~size:(size /. (reach *. reach)) reach

(* Simpson's rule with 512 and with 1024 pieces, which must agree. *)
let integral f low high =
  let simpson pieces =
    let width = (high -. low) /. real pieces in
    let total = ref (f low +. f high) in
    for i = 1 to pieces - 1 do
      total := !total +. ((if i land 1 = 1 then 4.0 else 2.0) *. f (low +. (real i *. width)))
    done;
    !total *. width /. 3.0
  in
  let coarse = simpson 512 and fine = simpson 1024 in
  if not (near coarse fine) then failwith "Simpson's rule has not settled on an integral";
  fine

(* The greatest value of a function, which is not negative, between 0 and
   `span`: it is taken at 1025 moments, and the greatest is closed in on
   between the two neighbours of the best of them, a third at a time. *)
let greatest f span =
  let pieces = 1024 in
  let moment i = span *. real i /. real pieces in
  let best = ref 0 and value = ref (f 0.0) in
  for i = 1 to pieces do
    let here = f (moment i) in
    if here > !value then begin
      best := i;
      value := here
    end
  done;
  let rec close_in low high times =
    if times = 0 then f ((low +. high) /. 2.0)
    else
      let third = (high -. low) /. 3.0 in
      if f (low +. third) < f (high -. third) then close_in (low +. third) high (times - 1) else close_in low (high -. third) (times - 1)
  in
  close_in (moment (max 0 (!best - 1))) (moment (min pieces (!best + 1))) 60

(* ---- A point on a circle --------------------------------------------------- *)

(* The point of a circle about the origin at an angle: the angle, in
   radians, is the arc from the start over the radius. *)
let on_circle radius angle = (radius *. cos angle, radius *. sin angle)

(* The moment at which a point that goes round the origin, anticlockwise
   from a start on the x-axis, is back at its start for the given time: it
   is followed in steps, and where it comes up through the x-axis on the
   side of its start the moment is found by halving. *)
let time_of_return path step count =
  let rec follow index back below =
    if index > 1000000 then failwith "the point does not come back";
    let moment = real index *. step in
    let x, y = path moment in
    if below && y >= 0.0 && x > 0.0 then
      if back + 1 = count then halve (fun s -> snd (path s) < 0.0) (moment -. step) moment 60 else follow (index + 1) (back + 1) false
    else follow (index + 1) back (y < 0.0)
  in
  follow 1 0 false

(* The acceleration of a point on a circle about the origin, by second
   differences of its two coordinates at a moment that is nothing special.
   For a steady motion round the circle it must point at the centre; its
   size is given. `reach` is the time in which the point goes one radius. *)
let pull_to_centre path radius reach =
  let moment = 0.3 *. reach in
  let ax = second (fun s -> fst (path s)) moment ~size:radius reach and ay = second (fun s -> snd (path s)) moment ~size:radius reach in
  let x, y = path moment in
  let size = sqrt ((ax *. ax) +. (ay *. ay)) in
  if not (Float.abs ((ax *. y) -. (ay *. x)) <= 1e-8 *. size *. radius && (ax *. x) +. (ay *. y) < 0.0) then
    failwith "the acceleration does not point at the centre";
  size

(* The speed of such a point, by first differences. *)
let speed_of path radius reach =
  let moment = 0.3 *. reach in
  let vx = slope (fun s -> fst (path s)) moment ~size:radius reach and vy = slope (fun s -> snd (path s)) moment ~size:radius reach in
  sqrt ((vx *. vx) +. (vy *. vy))

(* A point that goes round a circle at a steady speed: after a time it has
   gone the arc speed times time. *)
let at_speed radius speed moment = on_circle radius (speed *. moment /. radius)

(* A point that goes round at a steady angular speed. *)
let at_rate radius rate moment = on_circle radius (rate *. moment)

(* The time of the first turn, or of some turns, round a circle at a steady
   speed: the point is followed in steps of the time in which it goes half
   a radius. *)
let turns_at_speed =
  let table = Hashtbl.create 256 in
  fun radius speed count ->
    kept table (radius, speed, count) (fun () -> time_of_return (at_speed radius speed) (0.5 *. radius /. speed) count)

(* The steady angular speed at which a wheel makes some turns in a time: a
   point on its rim (the radius does not matter; 1 is taken) is followed at
   a guessed rate until it is back for that number of times, and the rate
   is halved between a very slow one and a very fast one until that takes
   the time. *)
let rate_of_turning =
  let table = Hashtbl.create 256 in
  fun turns time ->
    kept table (turns, time) (fun () ->
        let taken rate = time_of_return (at_rate 1.0 rate) (0.5 /. rate) turns in
        if not (taken (1.0 /. 1024.0) > time && taken 1024.0 < time) then failwith "the rate of turning is out of reach";
        halve (fun rate -> taken rate > time) (1.0 /. 1024.0) 1024.0 64)

(* The acceleration towards the centre at a steady speed, with the speed
   found again by first differences. *)
let pull_at_speed =
  let table = Hashtbl.create 256 in
  fun radius speed ->
    kept table (radius, speed) (fun () ->
        let path = at_speed radius speed and reach = radius /. speed in
        if not (near (speed_of path radius reach) speed) then failwith "the point does not move at the printed speed";
        pull_to_centre path radius reach)

let pull_at_rate =
  let table = Hashtbl.create 256 in
  fun radius rate -> kept table (radius, rate) (fun () -> pull_to_centre (at_rate radius rate) radius (1.0 /. rate))

(* The greatest speed at which friction holds a car on a flat bend: the
   speed is halved between a crawl and 1000 metres per second until the
   acceleration that the circle asks for is the greatest that friction can
   give, the coefficient times gravity (the mass of the car goes out). *)
let speed_on_bend =
  let table = Hashtbl.create 64 in
  fun gravity radius friction ->
    kept table (gravity, radius, friction) (fun () ->
        let asked speed = pull_to_centre (at_speed radius speed) radius (radius /. speed) in
        let given = friction *. gravity in
        if not (asked 0.001 < given && asked 1000.0 > given) then failwith "the speed on the bend is out of reach";
        halve (fun speed -> asked speed < given) 0.001 1000.0 64)

(* ---- A body moved in steps ------------------------------------------------- *)

(* One step of the classical Runge-Kutta rule for a body whose acceleration
   depends on its place: the place and the velocity after the step. *)
let runge_kutta acceleration h (x, v) =
  let half = h /. 2.0 in
  let k1x = v and k1v = acceleration x in
  let k2x = v +. (half *. k1v) and k2v = acceleration (x +. (half *. k1x)) in
  let k3x = v +. (half *. k2v) and k3v = acceleration (x +. (half *. k2x)) in
  let k4x = v +. (h *. k3v) and k4v = acceleration (x +. (h *. k3x)) in
  (x +. (h /. 6.0 *. (k1x +. (2.0 *. k2x) +. (2.0 *. k3x) +. k4x)), v +. (h /. 6.0 *. (k1v +. (2.0 *. k2v) +. (2.0 *. k3v) +. k4v)))

let most_steps = 4000000

(* The moment at which a body let go at rest is at rest again for the given
   time, and where it is then: it is moved in steps until its velocity has
   changed sign, and the last step is halved. *)
let time_at_rest acceleration h start count =
  let rec follow index state rests =
    if index > most_steps then failwith "the body does not come to rest";
    let next = runge_kutta acceleration h state in
    let before = snd state and after = snd next in
    if (before > 0.0 && after <= 0.0) || (before < 0.0 && after >= 0.0) then
      if rests + 1 = count then begin
        let still_moving part =
          let v = snd (runge_kutta acceleration part state) in
          if before > 0.0 then v > 0.0 else v < 0.0
        in
        let part = halve still_moving 0.0 h 60 in
        ((real index *. h) +. part, fst (runge_kutta acceleration part state))
      end
      else follow (index + 1) next (rests + 1)
    else follow (index + 1) next rests
  in
  follow 0 start 0

(* The time of some swings to and fro: the body is at rest twice in each,
   at the far end and back where it started. *)
let time_of_swings acceleration h start count =
  let _, far = time_at_rest acceleration h start 1 in
  let time, place = time_at_rest acceleration h start (2 * count) in
  if not (Float.abs (place -. fst start) <= 1e-7 *. Float.abs (far -. fst start)) then failwith "the body is not back where it started";
  time

(* The moment at which a body that starts above a place first comes down to
   it. *)
let time_to_pass acceleration h start level =
  if not (fst start > level) then failwith "the body does not start above the place";
  let rec follow index state =
    if index > most_steps then failwith "the body does not come to the place";
    let next = runge_kutta acceleration h state in
    if fst next <= level then (real index *. h) +. halve (fun part -> fst (runge_kutta acceleration part state) > level) 0.0 h 60
    else follow (index + 1) next
  in
  follow 0 start

(* A body that is pulled back to the middle in proportion to how far out it
   is: x'' = -(ratio) x, where the ratio is the stiffness over the mass for
   a block on a spring, and gravity over the length for a pendulum at small
   angles. *)
let pulled_back ratio x = -.(ratio *. x)

(* The steps of the motions whose numbers are printed: 2048 to a second,
   which is fine enough for anything that swings less than a few hundred
   times a second. *)
let fine = 1.0 /. 2048.0

(* The period of a block of some mass that hangs from a spring of some
   stiffness, under its weight (any gravity will do) and the pull of the
   spring, let go at rest where the spring has its natural length. The
   place is the stretch of the spring. *)
let period_on_spring =
  let table = Hashtbl.create 256 in
  fun mass stiffness ->
    kept table (mass, stiffness) (fun () ->
        let gravity = 10.0 in
        time_of_swings (fun stretch -> gravity -. (stiffness *. stretch /. mass)) fine (0.0, 0.0) 1)

(* The time of some swings of a pendulum of some length in metres, let go
   at rest at a small angle. *)
let swings_of_pendulum =
  let table = Hashtbl.create 256 in
  fun gravity length count ->
    kept table (gravity, length, count) (fun () -> time_of_swings (pulled_back (gravity /. length)) fine (0.05, 0.0) count)

(* The ratio with which a body pulled back to the middle moves with a given
   period: it is halved between two guesses until one swing, acted out with
   2048 steps to that period, takes the period. The ratio is a number over
   the square of a time, so that the guesses are 1 and 400 over the square
   of the period. *)
let ratio_with_period =
  let table = Hashtbl.create 64 in
  fun period ->
    kept table period (fun () ->
        let swing ratio = fst (time_at_rest (pulled_back ratio) (period /. 2048.0) (1.0, 0.0) 2) in
        let slack = 1.0 /. (period *. period) and tight = 400.0 /. (period *. period) in
        if not (swing slack > period && swing tight < period) then failwith "the ratio for the period is out of reach";
        halve (fun ratio -> swing ratio > period) slack tight 56)

(* The period of a body pulled back to the middle with a ratio, acted out
   with 4096 steps to a period that is known to be near. *)
let period_with_ratio ratio ~about = time_of_swings (pulled_back ratio) (about /. 4096.0) (1.0, 0.0) 1

(* What a period becomes when one thing is multiplied. *)
type change = Length | Mass | Stiffness

let period_after =
  let table = Hashtbl.create 256 in
  fun change period factor ->
    kept table (change, period, factor) (fun () ->
        let ratio = ratio_with_period period in
        if not (near (period_with_ratio ratio ~about:period) period) then failwith "the body found does not move with the printed period";
        let changed =
          match change with
          | Length ->
              (* the pendulum that has the period, with gravity 10 *)
              let gravity = 10.0 in
              let length = gravity /. ratio in
              gravity /. (length *. factor)
          | Mass ->
              (* the spring that gives a block of mass 1 the period *)
              let stiffness = ratio in
              stiffness /. (1.0 *. factor)
          | Stiffness ->
              let stiffness = ratio in
              stiffness *. factor /. 1.0
        in
        period_with_ratio changed ~about:period)

(* The moments at which a body that moves with a period, let go at one end,
   is half way to the middle, in the middle, and half way out on the other
   side. The amplitude does not matter; 1 is taken. *)
let moments_of_passing =
  let table = Hashtbl.create 64 in
  fun period ->
    kept table period (fun () ->
        let ratio = ratio_with_period period in
        if not (near (period_with_ratio ratio ~about:period) period) then failwith "the body found does not move with the printed period";
        let passing level = time_to_pass (pulled_back ratio) (period /. 4096.0) (1.0, 0.0) level in
        (passing 0.5, passing 0.0, passing (-0.5)))

(* A stone on a string in a vertical circle. Its angle is counted from the
   lowest point, and gravity pulls it back there: angle'' = -(g / r) times
   the sine of the angle. Where the stone is a time after (or before) a
   moment at which its angle and its speed are given: 32 steps of the
   Runge-Kutta rule. The centre of the circle is the origin and up is the
   direction of y. *)
let stone_after gravity radius angle speed time =
  let pieces = 32 in
  let state = ref (angle, speed /. radius) in
  for _ = 1 to pieces do
    state := runge_kutta (fun angle -> -.(gravity /. radius) *. sin angle) (time /. real pieces) !state
  done;
  let angle = fst !state in
  (radius *. sin angle, -.(radius *. cos angle))

(* The tension in the string at the lowest point (the angle 0) or at the
   highest (half a turn on), where the stone has a given speed. The
   acceleration of the stone there is found by differencing its places
   twice. Newton's second law says that the mass times the acceleration is
   the pull of the string, which is towards the centre, and the weight,
   which is downwards; taken along the string towards the centre, that
   gives the tension. `weight` is the size of the weight that is taken into
   account, downwards: the mass times gravity as it should be, the same
   with a minus sign for a weight with the wrong sign, nothing for a weight
   left out. The two forces have nothing across the string at these two
   points, so the acceleration must have nothing across it either. *)
let tension_and_slips =
  let table = Hashtbl.create 256 in
  fun gravity mass radius speed highest ->
    kept table (gravity, mass, radius, speed, highest) (fun () ->
        let angle = if highest then pi else 0.0 in
        let place = stone_after gravity radius angle speed in
        (* a time in which the stone goes less than a radius, by its speed
           or by its fall *)
        let reach = radius /. (speed +. sqrt (gravity *. radius)) in
        let ax = second (fun s -> fst (place s)) 0.0 ~size:radius reach and ay = second (fun s -> snd (place s)) 0.0 ~size:radius reach in
        let x, y = place 0.0 in
        (* the direction from the stone to the centre *)
        let ux = -.x /. radius and uy = -.y /. radius in
        let size = sqrt ((ax *. ax) +. (ay *. ay)) in
        if not (Float.abs ((ax *. uy) -. (ay *. ux)) <= 1e-8 *. size) then failwith "the stone speeds up or slows down at the point";
        let along weight = (mass *. ax *. ux) +. (((mass *. ay) +. weight) *. uy) in
        (along (mass *. gravity), along (-.(mass *. gravity)), along 0.0))

(* ---- A motion x = A cos(wt) that is printed --------------------------------- *)

let printed_motion size rate t = size *. cos (rate *. t)

(* Eight seconds hold more than a period of any motion printed. *)
let greatest_speed =
  let table = Hashtbl.create 256 in
  fun size rate ->
    kept table (size, rate) (fun () -> greatest (fun t -> Float.abs (slope (printed_motion size rate) t ~size (1.0 /. rate))) 8.0)

let greatest_acceleration =
  let table = Hashtbl.create 256 in
  fun size rate ->
    kept table (size, rate) (fun () -> greatest (fun t -> Float.abs (second (printed_motion size rate) t ~size (1.0 /. rate))) 8.0)

(* The speed at the moment at which the motion first comes down to a
   displacement: the moment is found in steps of an eighth of the time
   1 / w, the last of them halved. *)
let speed_at_place =
  let table = Hashtbl.create 256 in
  fun size rate displacement ->
    kept table (size, rate, displacement) (fun () ->
        if not (displacement > 0.0 && displacement < size) then failwith "the displacement is not inside the motion";
        let motion = printed_motion size rate in
        let step = 0.125 /. rate in
        let rec follow index =
          if index > 1000 then failwith "the motion does not come to the displacement";
          if motion (real index *. step) <= displacement then
            halve (fun t -> motion t > displacement) (real (index - 1) *. step) (real index *. step) 60
          else follow (index + 1)
        in
        let moment = follow 1 in
        Float.abs (slope motion moment ~size (1.0 /. rate)))

(* ---- How an answer is written ---------------------------------------------- *)

type written =
  | Fraction of Rhema_number.t  (* a number: whole or a fraction *)
  | Pi_times of Rhema_number.t  (* one positive fraction in front of pi, or pi alone *)
  | Other

(* An answer of the engine: what it comes to, whether it is graded with the
   functions switched off, and how it is written. *)
type given = { number : float; plain : bool; written : written }

let written_of formula =
  let front c = Rhema_number.compare c Rhema_number.zero > 0 && not (Rhema_number.equal c (Rhema_number.of_int 1)) in
  match formula with
  | F.Pi -> Pi_times (Rhema_number.of_int 1)
  | F.Multiply (F.Constant c, F.Pi) when front c -> Pi_times c
  | _ -> Other

let given value =
  let inner plain = function
    | Rhema_engine.Num n -> { number = Rhema_number.to_float n; plain; written = Fraction n }
    | Rhema_engine.Formula f -> { number = F.evaluate_with (fun _ -> None) f; plain; written = written_of f }
    | other -> failwith ("not a number: " ^ Rhema_engine.describe_value other)
  in
  match value with Rhema_engine.Plain value -> inner true value | value -> inner false value

(* How an answer must be written. *)
type shape =
  | Whole  (* a whole number, not plain *)
  | Rational  (* a whole number or a fraction, not plain *)
  | Times_pi  (* a plain formula, a positive fraction in front of pi, worth less than 1000 *)

(* What is wrong with an answer of the engine that should come to `value`
   and be written in a shape; nothing when it is as it should be. *)
let objections got value shape =
  let said = ref [] in
  let say message = said := message :: !said in
  if not (near got.number value) then say (Printf.sprintf "comes to %.12g, found here %.12g" got.number value);
  (match (shape, got.written) with
  | Whole, Fraction n when not got.plain -> if not (Rhema_number.is_integer n) then say "is not a whole number"
  | Whole, _ -> say "is not a whole number"
  | Rational, Fraction _ when not got.plain -> ()
  | Rational, _ -> say "is not a fraction"
  | Times_pi, Pi_times _ when got.plain ->
      (* WeBWorK grades a formula to one part in a thousand *)
      if not (Float.abs got.number < 1000.0) then say "is a multiple of pi worth 1000 or more"
  | Times_pi, _ -> say "is not a plain fraction in front of pi");
  List.rev !said

(* Whether WeBWorK, which grades to one part in a thousand, tells a mistaken
   answer from the right one: it is more than 1% away. A right answer that
   is a whole number is graded more tightly by the engine (no other whole
   number passes), so there a different number is enough, more than 0.2%
   away below 1000. *)
let told_apart ~whole right slip =
  if whole then (not (near slip right)) && (Float.abs right >= 1000.0 || Float.abs (slip -. right) > 0.002 *. Float.abs right)
  else Float.abs (slip -. right) > 0.01 *. Float.abs right

(* ---- Reading a question ---------------------------------------------------- *)

(* The pattern of a prompt is the whole sentence, with a group wherever a
   number or a word that changes stands. A whole number is written without a
   sign and without a leading zero. *)
let words = Str.quote
let a_number = "\\([1-9][0-9]*\\)"
let one_of choices = "\\(" ^ String.concat "\\|" (List.map Str.quote choices) ^ "\\)"

(* The s of a plural, or nothing. *)
let a_plural = "\\(s?\\)"

let groups_of count pattern text =
  if Str.string_match (Str.regexp (pattern ^ "$")) text 0 && Str.match_end () = String.length text then
    Some (List.init count (fun n -> Str.matched_group (n + 1) text))
  else None

let exact = {| Give the exact value, with [`\pi`] written as pi.|}
let gravity_said = words "Take the acceleration of gravity to be [`" ^ a_number ^ words "`] metres per second squared. "

let motion_said =
  words "A point moves to and fro along a line so that its displacement from the middle is [`x = "
  ^ a_number ^ words {| \cos(|} ^ a_number
  ^ words "t)`] centimetres at the time [`t`] seconds. "

(* The header promises a gravity of 10. *)
let gravity_of text =
  if text <> "10" then failwith "the acceleration of gravity is not 10";
  10.0

(* A unit is in the plural after every number but 1. *)
let plural_after number plural what =
  if (plural = "s") <> (number <> "1") then failwith (Printf.sprintf "%s %s%s is not English" number what plural)

(* ---- What was generated ---------------------------------------------------- *)

(* What each form was asked with, to compare at the end with the choices the
   grammar offers: none may be missing and none may be new. *)
let noted : (string * string, unit) Hashtbl.t = Hashtbl.create 2048

let note label what = Hashtbl.replace noted (label, what) ()

(* ---- The answers, form by form --------------------------------------------- *)

(* The right answer found here, how it must be written, and the answer of
   each mistake that the question must list, in the order of the
   declarations. *)
type expected = { want : float; shape : shape; slips : (string * float * shape) list }

(* The three places a time is asked between: how far the point goes, in
   amplitudes, and the time taken from the three moments of passing. *)
let ways =
  [ ("from one end to the place half way between that end and the middle.", 0.5, fun (half, _, _) -> half);
    ("from the middle to the place half way between the middle and an end.", 0.5, fun (_, middle, far) -> far -. middle);
    ("from one end, through the middle, to the place half way between the middle and the other end.", 1.5, fun (_, _, far) -> far) ]

let expected (q : Rhema_engine.question) =
  let k = kind q and p = q.Rhema_engine.prompt in
  let read_if count parts = groups_of count (String.concat "" parts) p in
  let read count parts =
    match read_if count parts with Some values -> values | None -> failwith "the wording is not the expected one"
  in
  let number = float_of_string in
  match k with
  | "angular_speed" -> (
      match
        read 2
          [ words "A wheel turns at a steady rate and makes [`"; a_number; words "`] turns in [`"; a_number;
            words "`] seconds. Find its angular speed, in radians per second."; words exact ]
      with
      | [ turns; time ] ->
          note (k ^ ": turns, seconds") (turns ^ " " ^ time);
          let rate = rate_of_turning (int_of_string turns) (number time) in
          (* the time in which the point acted out comes back once *)
          let one_turn = time_of_return (at_rate 1.0 rate) (0.5 /. rate) 1 in
          { want = rate; shape = Times_pi; slips = [ ("two_pi_forgotten", 1.0 /. one_turn, Rational); ("period_given", one_turn, Rational) ] }
      | _ -> assert false)
  | "acceleration_from_speed" | "acceleration_from_angular" -> (
      match
        read 4
          [ words "A point moves round a circle of radius [`"; a_number; words "`] metres at a steady "; one_of [ "speed"; "angular speed" ];
            words " of [`"; a_number; words "`] "; one_of [ "metres"; "radians" ];
            words " per second. Find its acceleration, in metres per second squared." ]
      with
      | [ radius; what; value; unit ] ->
          let angular = what = "angular speed" in
          if k <> (if angular then "acceleration_from_angular" else "acceleration_from_speed") then
            failwith "what is given is not that of the kind";
          if unit <> (if angular then "radians" else "metres") then failwith "the unit is not that of what is given";
          note (k ^ ": radius, given") (radius ^ " " ^ value);
          let r = number radius and v = number value in
          if angular then
            (* the comment: an angular speed is 9 radians a second at most *)
            if v > 9.0 then failwith "an angular speed above 9"
            else
              { want = pull_at_rate r v;
                shape = Rational;
                slips = [ ("square_forgotten", v *. r, Rational); ("divided_for_multiplied", v *. v /. r, Rational) ] }
          else
            { want = pull_at_speed r v;
              shape = Rational;
              slips = [ ("square_forgotten", v /. r, Rational); ("multiplied_for_divided", v *. v *. r, Rational) ] }
      | _ -> assert false)
  | "turn_time" -> (
      match
        read 2
          [ words "A point moves round a circle of radius [`"; a_number; words "`] metres at a steady speed of [`"; a_number;
            words "`] metres per second. Find the time that one turn takes, in seconds."; words exact ]
      with
      | [ radius; speed ] ->
          note (k ^ ": radius, speed") (radius ^ " " ^ speed);
          let r = number radius and v = number speed in
          { want = turns_at_speed r v 1;
            shape = Times_pi;
            (* the ratio turned over: a turn of the radius v at the speed r *)
            slips = [ ("two_pi_forgotten", r /. v, Rational); ("ratio_inverted", turns_at_speed v r 1, Times_pi) ] }
      | _ -> assert false)
  | "spring_period" -> (
      match
        read 3
          [ words "A block of mass [`"; a_number; words "`] kilogram"; a_plural; words " hangs from a spring of stiffness [`"; a_number;
            words "`] newtons per metre and moves up and down. Find the period of its motion, in seconds."; words exact ]
      with
      | [ mass; plural; stiffness ] ->
          plural_after mass plural "kilogram";
          note (k ^ ": mass, stiffness") (mass ^ " " ^ stiffness);
          let m = number mass and s = number stiffness in
          { want = period_on_spring m s;
            shape = Times_pi;
            slips =
              [ ("two_pi_forgotten", sqrt (m /. s), Rational); ("ratio_inverted", 2.0 *. pi *. sqrt (s /. m), Times_pi);
                ("root_forgotten", 2.0 *. pi *. (m /. s), Times_pi) ] }
      | _ -> assert false)
  | "pendulum_time" -> (
      match
        read 3
          [ gravity_said; words "A simple pendulum is [`"; a_number; words "`] centimetres long. Find the time that it takes for [`"; a_number;
            words "`] swings to and fro, in seconds."; words exact ]
      with
      | [ gravity; centimetres; swings ] ->
          note (k ^ ": centimetres, swings") (centimetres ^ " " ^ swings);
          let g = gravity_of gravity and length = number centimetres /. 100.0 and count = int_of_string swings in
          { want = swings_of_pendulum g length count;
            shape = Times_pi;
            slips =
              [ ("ratio_inverted", real count *. 2.0 *. pi *. sqrt (g /. length), Times_pi);
                ("root_forgotten", real count *. 2.0 *. pi *. (length /. g), Times_pi) ] }
      | _ -> assert false)
  | "greatest_speed" | "greatest_acceleration" -> (
      match
        read 3
          [ motion_said; words "Find its greatest ";
            one_of [ "speed, in centimetres per second."; "acceleration, in centimetres per second squared." ] ]
      with
      | [ size; rate; asked ] ->
          let of_speed = asked = "speed, in centimetres per second." in
          if k <> (if of_speed then "greatest_speed" else "greatest_acceleration") then failwith "what is asked is not that of the kind";
          note (k ^ ": amplitude, rate") (size ^ " " ^ rate);
          let fastest = greatest_speed (number size) (number rate) and hardest = greatest_acceleration (number size) (number rate) in
          if of_speed then { want = fastest; shape = Whole; slips = [ ("square_added", hardest, Rational) ] }
          else { want = hardest; shape = Whole; slips = [ ("square_forgotten", fastest, Rational) ] }
      | _ -> assert false)
  | "bend_speed" -> (
      match
        read 4
          [ gravity_said; words "A car goes round a flat bend of radius [`"; a_number;
            words {|`] metres. The coefficient of friction between its tyres and the road is [`\frac{|}; a_number; words "}{"; a_number;
            words "}`]. Find the greatest speed at which it can go round without sliding, in metres per second." ]
      with
      | [ gravity; radius; above; below ] ->
          note (k ^ ": radius, friction") (String.concat " " [ radius; above ^ "/" ^ below ]);
          let speed = speed_on_bend (gravity_of gravity) (number radius) (number above /. number below) in
          { want = speed; shape = Whole; slips = [ ("root_not_taken", speed *. speed, Rational) ] }
      | _ -> assert false)
  | "period_scaled" ->
      let found =
        List.find_map
          (fun (change, parts) -> Option.map (fun values -> (change, values)) (read_if 2 parts))
          [ ( Length,
              [ words "A simple pendulum has a period of [`"; a_number; words "`] seconds. Find its period, in seconds, when its length is made [`";
                a_number; words "`] times as long." ] );
            ( Mass,
              [ words "A block on a spring moves up and down with a period of [`"; a_number;
                words "`] seconds. Find the period, in seconds, when the block is changed for one with [`"; a_number;
                words "`] times the mass." ] );
            ( Stiffness,
              [ words "A block on a spring moves up and down with a period of [`"; a_number;
                words "`] seconds. Find the period, in seconds, when the spring is changed for one that is [`"; a_number;
                words "`] times as stiff." ] ) ]
      in
      (match found with
      | Some (change, [ period; factor ]) ->
          let named = match change with Length -> "length" | Mass -> "mass" | Stiffness -> "stiffness" in
          note (k ^ ": changed, period, times") (String.concat " " [ named; period; factor ]);
          let before = number period and times = number factor in
          (* the period goes up with the length and the mass, and down with
             the stiffness; the root of the factor the other way, and the
             whole factor *)
          let turned_over, whole_factor =
            match change with
            | Length | Mass -> (before /. sqrt times, before *. times)
            | Stiffness -> (before *. sqrt times, before /. times)
          in
          { want = period_after change before times;
            shape = Rational;
            slips = [ ("ratio_inverted", turned_over, Rational); ("root_forgotten", whole_factor, Rational) ] }
      | _ -> failwith "the wording is not the expected one")
  | "spring_energy" -> (
      match
        read 2
          [ words "A spring of stiffness [`"; a_number; words "`] newtons per metre is stretched by [`"; a_number;
            words "`] centimetres. Find the energy stored in it, in joules." ]
      with
      | [ stiffness; centimetres ] ->
          note (k ^ ": stiffness, centimetres") (stiffness ^ " " ^ centimetres);
          let s = number stiffness and stretch = number centimetres /. 100.0 in
          let force so_far = s *. so_far in
          let energy = integral force 0.0 stretch in
          let no_square = force stretch /. 2.0 and no_half = 2.0 *. energy in
          if near no_square no_half then note (k ^ ": the half and the square left out come to the same") centimetres;
          { want = energy;
            shape = Rational;
            slips =
              [ ("square_forgotten", no_square, Rational); ("half_forgotten", no_half, Rational);
                ("centimetres_kept", integral force 0.0 (number centimetres), Rational) ] }
      | _ -> assert false)
  | "tension_lowest" | "tension_highest" -> (
      match
        read 7
          [ gravity_said; words "A stone of mass [`"; a_number; words "`] kilogram"; a_plural;
            words " is whirled on a string in a vertical circle of radius [`"; a_number; words "`] metre"; a_plural; words ". At the ";
            one_of [ "lowest"; "highest" ]; words " point of the circle its speed is [`"; a_number;
            words "`] metres per second. Find the tension in the string there, in newtons." ]
      with
      | [ gravity; mass; kilograms; radius; metres; point; speed ] ->
          if k <> "tension_" ^ point then failwith "the point is not that of the kind";
          plural_after mass kilograms "kilogram";
          plural_after radius metres "metre";
          let asked = String.concat " " [ mass; radius; speed ] in
          note (k ^ ": mass, radius, speed") asked;
          let highest = point = "highest" in
          let tension, wrong_sign, no_weight = tension_and_slips (gravity_of gravity) (number mass) (number radius) (number speed) highest in
          if not (tension > 1e-9) then failwith "the string is slack";
          (* at the lowest point the weight with the wrong sign is listed
             only where it leaves something positive *)
          let sign =
            if highest || wrong_sign > 1e-9 then [ ("weight_sign", wrong_sign, Rational) ]
            else begin
              note (k ^ ": nothing positive with the wrong sign") asked;
              []
            end
          in
          { want = tension; shape = Whole; slips = sign @ [ ("weight_forgotten", no_weight, Rational) ] }
      | _ -> assert false)
  | "speed_at_displacement" -> (
      match
        read 3 [ motion_said; words "Find its speed, in centimetres per second, when it is [`"; a_number; words "`] centimetres from the middle." ]
      with
      | [ size; rate; displacement ] ->
          note (k ^ ": amplitude, rate, displacement") (String.concat " " [ size; rate; displacement ]);
          (* the comment: two sides of a right-angled triangle with whole
             sides *)
          let longest = int_of_string size and side = int_of_string displacement in
          let other = (longest * longest) - (side * side) in
          let root = int_of_float (Float.round (sqrt (real (abs other)))) in
          if not (other > 0 && root * root = other) then failwith "the amplitude and the displacement are not sides of a triangle with whole sides";
          let a = number size and w = number rate and x = number displacement in
          { want = speed_at_place a w x;
            shape = Whole;
            slips =
              [ ("displacement_ignored", greatest_speed a w, Rational);
                ("difference_not_squared", w *. sqrt ((a -. x) *. (a -. x)), Rational) ] }
      | _ -> assert false)
  | "time_between" -> (
      match
        read 2
          [ words "A point moves to and fro along a line in simple harmonic motion with a period of [`"; a_number;
            words "`] seconds, between two ends that are equally far from the middle. Find the time, in seconds, that it takes to go ";
            one_of (List.map (fun (way, _, _) -> way) ways) ]
      with
      | [ period; way ] ->
          let index, (_, distance, taken) =
            match List.find_opt (fun (_, (said, _, _)) -> said = way) (List.mapi (fun i w -> (i + 1, w)) ways) with
            | Some found -> found
            | None -> assert false
          in
          note (k ^ ": period, way") (Printf.sprintf "%s %d" period index);
          (* the comment: the period is a multiple of 24 *)
          if int_of_string period mod 24 <> 0 then failwith "the period is not a multiple of 24";
          let time = number period in
          (* a steady speed of four amplitudes in a period *)
          { want = taken (moments_of_passing time); shape = Whole; slips = [ ("uniform_motion", distance /. (4.0 /. time), Rational) ] }
      | _ -> assert false)
  | _ -> failwith "an unknown kind"

(* ---- The working of this file, tried on what is known ---------------------- *)

let check_working () =
  let try_number what found wanted =
    if not (near found wanted) then fail (Printf.sprintf "the working: %s is %.12g, found %.12g" what wanted found)
  in
  let refused what work =
    match work () with exception Failure _ -> () | _ -> fail ("the working: " ^ what ^ " is not refused")
  in
  try_number "the pi of this file" pi 3.14159265358979;
  (* halving, differencing, integrating *)
  try_number "the root of 2 by halving" (halve (fun x -> x *. x < 2.0) 1.0 2.0 60) (sqrt 2.0);
  try_number "the slope of the sine at 0" (slope sin 0.0 ~size:1.0 1.0) 1.0;
  try_number "the slope of exp at 1" (slope exp 1.0 ~size:3.0 1.0) (exp 1.0);
  try_number "the second difference of x^3 at 2" (second (fun x -> x *. x *. x) 2.0 ~size:8.0 1.0) 12.0;
  try_number "the second difference of the cosine of 3t at 0" (second (fun t -> cos (3.0 *. t)) 0.0 ~size:1.0 (1.0 /. 3.0)) (-9.0);
  refused "a slope at a corner" (fun () -> slope Float.abs 0.001 ~size:1.0 1.0);
  refused "a slope with no step" (fun () -> slope sin 0.0 ~size:1.0 0.0);
  try_number "the integral of 3x from 0 to 2" (integral (fun x -> 3.0 *. x) 0.0 2.0) 6.0;
  try_number "the integral of the cosine over a quarter turn" (integral cos 0.0 (pi /. 2.0)) 1.0;
  refused "an integral that has not settled" (fun () -> integral (fun x -> 1.0 /. sqrt x) 1e-9 1.0);
  try_number "the greatest of the sine" (greatest (fun t -> Float.abs (sin t)) 8.0) 1.0;
  try_number "the greatest of t (3 - t)" (greatest (fun t -> Float.max 0.0 (t *. (3.0 -. t))) 8.0) 2.25;
  (* a point on a circle *)
  try_number "the first return on the unit circle at the rate 1" (time_of_return (at_rate 1.0 1.0) 0.5 1) (2.0 *. pi);
  try_number "the third return at the rate 2" (time_of_return (at_rate 1.0 2.0) 0.25 3) (3.0 *. pi);
  try_number "a turn of radius 3 at the speed 2" (turns_at_speed 3.0 2.0 1) (3.0 *. pi);
  try_number "the rate of 3 turns in 2 seconds" (rate_of_turning 3 2.0) (3.0 *. pi);
  try_number "the rate of 1 turn in 8 seconds" (rate_of_turning 1 8.0) (pi /. 4.0);
  try_number "the acceleration at 6 m/s on 4 metres" (pull_at_speed 4.0 6.0) 9.0;
  try_number "the acceleration at 3 rad/s on 5 metres" (pull_at_rate 5.0 3.0) 45.0;
  try_number "the speed of a point at 3 rad/s on 5 metres" (speed_of (at_rate 5.0 3.0) 5.0 (1.0 /. 3.0)) 15.0;
  refused "an acceleration that does not point at the centre" (fun () ->
      pull_to_centre (fun s -> on_circle 2.0 (s *. s)) 2.0 1.0);
  try_number "the speed on a bend of 40 metres with friction 1/4" (speed_on_bend 10.0 40.0 0.25) 10.0;
  try_number "the speed on a bend of 45 metres with friction 1/2 and gravity 9.8" (speed_on_bend 9.8 45.0 0.5) (sqrt 220.5);
  (* a body moved in steps *)
  try_number "the first rest of x'' = -x" (fst (time_at_rest (pulled_back 1.0) fine (1.0, 0.0) 1)) pi;
  try_number "where it rests" (snd (time_at_rest (pulled_back 1.0) fine (1.0, 0.0) 1)) (-1.0);
  try_number "three swings of x'' = -4x" (time_of_swings (pulled_back 4.0) fine (1.0, 0.0) 3) (3.0 *. pi);
  try_number "a swing of x'' = -100x" (time_of_swings (pulled_back 100.0) fine (0.05, 0.0) 1) (pi /. 5.0);
  try_number "the moment x'' = -x is half way in" (time_to_pass (pulled_back 1.0) fine (1.0, 0.0) 0.5) (pi /. 3.0);
  try_number "the moment x'' = -x is half way out on the other side" (time_to_pass (pulled_back 1.0) fine (1.0, 0.0) (-0.5)) (2.0 *. pi /. 3.0);
  refused "a body that never rests" (fun () -> time_at_rest (fun _ -> 1.0) 1.0 (0.0, 0.0) 1);
  refused "a body that starts below the place" (fun () -> time_to_pass (pulled_back 1.0) fine (1.0, 0.0) 2.0);
  try_number "the period of 2 kilograms on 8 newtons per metre" (period_on_spring 2.0 8.0) pi;
  try_number "the period of 9 kilograms on 1 newton per metre" (period_on_spring 9.0 1.0) (6.0 *. pi);
  try_number "two swings of a pendulum of 2.5 metres" (swings_of_pendulum 10.0 2.5 2) (2.0 *. pi);
  try_number "a swing of a pendulum of 1 metre with gravity 9.8" (swings_of_pendulum 9.8 1.0 1) (2.0 *. pi /. sqrt 9.8);
  try_number "the ratio with the period 2" (ratio_with_period 2.0) (pi *. pi);
  try_number "the ratio with the period 48" (ratio_with_period 48.0) (pi *. pi /. 576.0);
  try_number "the period 3 with 4 times the length" (period_after Length 3.0 4.0) 6.0;
  try_number "the period 3 with 9 times the mass" (period_after Mass 3.0 9.0) 9.0;
  try_number "the period 8 with 16 times the stiffness" (period_after Stiffness 8.0 16.0) 2.0;
  (let half, middle, far = moments_of_passing 12.0 in
   try_number "half way in with the period 12" half 2.0;
   try_number "the middle with the period 12" middle 3.0;
   try_number "half way out with the period 12" far 4.0);
  (* a stone on a string: a textbook exercise, 2 kilograms at 5 m/s on 1
     metre, and one with another gravity *)
  (let tension, wrong_sign, no_weight = tension_and_slips 10.0 2.0 1.0 5.0 false in
   try_number "the tension at the lowest point" tension 70.0;
   try_number "the tension there with the weight the wrong way" wrong_sign 30.0;
   try_number "the tension there without the weight" no_weight 50.0);
  (let tension, wrong_sign, no_weight = tension_and_slips 10.0 2.0 1.0 5.0 true in
   try_number "the tension at the highest point" tension 30.0;
   try_number "the tension there with the weight the wrong way" wrong_sign 70.0;
   try_number "the tension there without the weight" no_weight 50.0);
  (let tension, _, _ = tension_and_slips 9.8 3.0 2.0 6.0 true in
   try_number "the tension at the highest point with gravity 9.8" tension 24.6);
  (* a printed motion *)
  try_number "the greatest speed of 3 cos(4t)" (greatest_speed 3.0 4.0) 12.0;
  try_number "the greatest acceleration of 3 cos(4t)" (greatest_acceleration 3.0 4.0) 48.0;
  try_number "the speed of 5 cos(2t) at 3" (speed_at_place 5.0 2.0 3.0) 8.0;
  try_number "the speed of 2 cos(3t) at 1" (speed_at_place 2.0 3.0 1.0) (3.0 *. sqrt 3.0);
  refused "a speed at a displacement outside the motion" (fun () -> speed_at_place 5.0 2.0 6.0);
  (* how a formula is read *)
  let fraction n d = F.Constant (Rhema_number.make n d) in
  List.iter
    (fun (what, formula, wanted) -> if written_of formula <> wanted then fail ("the working: how " ^ what ^ " is read"))
    [ ("pi", F.Pi, Pi_times (Rhema_number.of_int 1));
      ("3/4 pi", F.Multiply (fraction 3 4, F.Pi), Pi_times (Rhema_number.make 3 4));
      ("12 pi", F.Multiply (fraction 12 1, F.Pi), Pi_times (Rhema_number.of_int 12));
      ("1 pi", F.Multiply (fraction 1 1, F.Pi), Other);
      ("-3/4 pi", F.Multiply (fraction (-3) 4, F.Pi), Other);
      ("-(pi)", F.Negate F.Pi, Other);
      ("pi 3", F.Multiply (F.Pi, fraction 3 1), Other);
      ("3 pi / 4", F.Divide (F.Multiply (fraction 3 1, F.Pi), fraction 4 1), Other);
      ("pi + pi", F.Add (F.Pi, F.Pi), Other);
      ("3/4", fraction 3 4, Other) ];
  (* how an answer is compared *)
  let plain_pi n d = { number = real n /. real d *. pi; plain = true; written = Pi_times (Rhema_number.make n d) } in
  let fraction n d = { number = real n /. real d; plain = false; written = Fraction (Rhema_number.make n d) } in
  List.iter
    (fun (what, got, value, shape, sound) ->
      if (objections got value shape = []) <> sound then fail ("the working: how " ^ what ^ " is compared"))
    [ ("a fraction", fraction 7 25, 0.28, Rational, true);
      ("a whole number for a fraction", fraction 7 1, 7.0, Rational, true);
      ("another fraction", fraction 7 25, 0.29, Rational, false);
      ("a plain fraction", { (fraction 7 25) with plain = true }, 0.28, Rational, false);
      ("a multiple of pi for a fraction", plain_pi 1 4, pi /. 4.0, Rational, false);
      ("a whole number", fraction 24 1, 24.0, Whole, true);
      ("a fraction for a whole number", fraction 7 2, 3.5, Whole, false);
      ("a plain whole number", { (fraction 24 1) with plain = true }, 24.0, Whole, false);
      ("a multiple of pi for a whole number", plain_pi 2 1, 2.0 *. pi, Whole, false);
      ("a multiple of pi", plain_pi 3 5, 0.6 *. pi, Times_pi, true);
      ("another multiple of pi", plain_pi 3 5, 0.7 *. pi, Times_pi, false);
      ("a multiple of pi that is not plain", { (plain_pi 3 5) with plain = false }, 0.6 *. pi, Times_pi, false);
      ("a fraction for a multiple of pi", fraction 7 25, 0.28, Times_pi, false);
      ("a multiple of pi worth less than 1000", plain_pi 318 1, 318.0 *. pi, Times_pi, true);
      ("a multiple of pi worth more than 1000", plain_pi 319 1, 319.0 *. pi, Times_pi, false) ];
  (* how a mistake is told from the right answer *)
  List.iter
    (fun (what, whole, right, slip, sound) ->
      if told_apart ~whole right slip <> sound then fail ("the working: whether " ^ what ^ " is told apart"))
    [ ("a fraction 2% away", false, 0.5, 0.51, true);
      ("a fraction half a percent away", false, 0.5, 0.5025, false);
      ("a fraction and itself", false, 0.5, 0.5, false);
      ("a whole number and one half a percent away", true, 7.0, 7.035, true);
      ("a whole number and one a thousandth away", true, 7.0, 7.007, false);
      ("a whole number and itself", true, 7.0, 7.0, false);
      ("a whole number above 1000 and the next", true, 2000.0, 2001.0, true) ];
  (* the plural *)
  refused "1 kilograms" (fun () -> plural_after "1" "s" "kilogram");
  refused "2 kilogram" (fun () -> plural_after "2" "" "kilogram");
  plural_after "1" "" "metre";
  plural_after "12" "s" "metre"

(* ---- The choices the grammar offers ---------------------------------------- *)

(* The seconds in which a wheel is said to turn. *)
let seconds_of_turning = [ 2; 3; 4; 5; 6; 10 ]

(* n turns in t seconds are not asked where t is n, nor where t is 5n/2. *)
let turning_asked turns time = turns <> time && 2 * time <> 5 * turns

let pairs firsts seconds keep =
  List.concat_map (fun a -> List.filter_map (fun b -> if keep a b then Some (Printf.sprintf "%d %d" a b) else None) seconds) firsts

let any _ _ = true

(* The bends: the radius p k^2 with the friction p / 10, for p of 1, 2, 4, 5
   and 8 and k from 1 to 6, where the radius is 5 metres at least and the
   speed p k is 40 at most. *)
let bends =
  let rec gcd a b = if b = 0 then a else gcd b (a mod b) in
  List.concat_map
    (fun p ->
      List.filter_map
        (fun k ->
          if p * k * k >= 5 && p * k <= 40 then
            let common = gcd p 10 in
            Some (Printf.sprintf "%d %d/%d" (p * k * k) (p / common) (10 / common))
          else None)
        (range 1 6))
    [ 1; 2; 4; 5; 8 ]

(* A stone: its mass, the radius 1, 2 or 4, and an even speed from 4 to
   12. *)
let stones keep =
  List.concat_map
    (fun mass ->
      List.concat_map
        (fun radius ->
          List.filter_map
            (fun half -> if keep radius (2 * half) then Some (Printf.sprintf "%d %d %d" mass radius (2 * half)) else None)
            (range 2 6))
        [ 1; 2; 4 ])
    (range 1 5)

(* The square of the speed over the radius is more than gravity. *)
let more_than_weight radius speed = speed * speed > 10 * radius

let offered =
  [ ("angular_speed: turns, seconds", pairs (range 2 30) seconds_of_turning turning_asked);
    ("acceleration_from_speed: radius, given", pairs (range 2 10) (range 2 20) ( <> ));
    ("acceleration_from_angular: radius, given", pairs (range 2 10) (range 2 9) ( <> ));
    ("turn_time: radius, speed", pairs (range 2 12) (range 2 12) ( <> ));
    ( "spring_period: mass, stiffness",
      (* the mass a^2 u and the stiffness b^2 u, for a from 1 to 4, b from 2
         to 10 and not a, and u from 1 to 5; some come twice *)
      List.sort_uniq compare
        (List.concat_map
           (fun a ->
             List.concat_map
               (fun b -> if a = b then [] else List.map (fun u -> Printf.sprintf "%d %d" (a * a * u) (b * b * u)) (range 1 5))
               (range 2 10))
           (range 1 4)) );
    ("pendulum_time: centimetres, swings", pairs (List.map (fun tenths -> 10 * tenths * tenths) (range 1 9)) (range 2 10) any);
    ("greatest_speed: amplitude, rate", pairs (range 2 12) (range 2 9) any);
    ("greatest_acceleration: amplitude, rate", pairs (range 2 12) (range 2 9) any);
    ("bend_speed: radius, friction", bends);
    ( "period_scaled: changed, period, times",
      List.concat_map
        (fun named -> List.map (fun rest -> named ^ " " ^ rest) (pairs (range 2 12) [ 4; 9; 16 ] any))
        [ "length"; "mass"; "stiffness" ] );
    ("spring_energy: stiffness, centimetres", pairs (List.map (fun n -> 100 * n) (range 1 8)) (List.map (fun n -> 10 * n) (range 1 9)) any);
    ("spring_energy: the half and the square left out come to the same", [ "50" ]);
    ("tension_lowest: mass, radius, speed", stones any);
    ("tension_lowest: nothing positive with the wrong sign", stones (fun radius speed -> not (more_than_weight radius speed)));
    ("tension_highest: mass, radius, speed", stones more_than_weight);
    ( "speed_at_displacement: amplitude, rate, displacement",
      List.concat_map
        (fun (short, long, longest) ->
          List.concat_map (fun rate -> List.map (fun side -> Printf.sprintf "%d %d %d" longest rate side) [ short; long ]) (range 2 6))
        [ (3, 4, 5); (5, 12, 13); (6, 8, 10); (8, 15, 17); (7, 24, 25); (9, 12, 15) ] );
    ("time_between: period, way", pairs (List.map (fun n -> 24 * n) (range 1 10)) (range 1 3) any) ]

(* The comment of the angular speed: where the seconds are 5n/2 the time of
   one turn is within one per cent of the angular speed, so those are not
   asked. Of all the turns and seconds of the form, those are the only
   ones. *)
let check_turns_left_out () =
  List.iter
    (fun turns ->
      List.iter
        (fun time ->
          if turns <> time then begin
            let one_turn = real time /. real turns in
            let too_near = not (told_apart ~whole:false (rate_of_turning turns (real time)) one_turn) in
            if too_near <> (2 * time = 5 * turns) then
              fail (Printf.sprintf "%d turns in %d seconds: whether the time of one turn is too near the angular speed" turns time)
          end)
        seconds_of_turning)
    (range 2 30);
  let asked = List.assoc "angular_speed: turns, seconds" offered in
  if List.mem "2 5" asked || List.mem "4 10" asked then
    fail "turns in 5n/2 seconds are among the choices"

let questions_at cost = match cost with 1 -> 10000 | 2 -> 22000 | _ -> 6000

let () =
  check_working ();
  check_turns_left_out ();
  let base = load_file "oscillations.rhm" in
  let prices =
    [ ("angular_speed", 1); ("acceleration_from_speed", 1); ("acceleration_from_angular", 1); ("turn_time", 1); ("spring_period", 2);
      ("pendulum_time", 2); ("greatest_speed", 2); ("greatest_acceleration", 2); ("bend_speed", 2); ("period_scaled", 2); ("spring_energy", 2);
      ("tension_lowest", 3); ("tension_highest", 3); ("speed_at_displacement", 3); ("time_between", 3) ]
  in
  (* the description of each mistake, word for word, in the order of the
     declarations *)
  let described =
    [ ("two_pi_forgotten", "leaves out the factor 2 pi");
      ("period_given", "gives the time of one turn");
      ("square_forgotten", "leaves out the square");
      ("multiplied_for_divided", "multiplies by the radius, where it is to be divided by");
      ("divided_for_multiplied", "divides by the radius, where it is to be multiplied by");
      ("ratio_inverted", "turns the ratio over");
      ("root_forgotten", "leaves out the square root");
      ("square_added", "squares the angular frequency, which gives the greatest acceleration");
      ("root_not_taken", "gives the square of the speed");
      ("half_forgotten", "leaves out the half");
      ("centimetres_kept", "leaves the stretch in centimetres");
      ("weight_sign", "takes the weight with the wrong sign");
      ("weight_forgotten", "leaves the weight out");
      ("displacement_ignored", "gives the greatest speed, whatever the displacement");
      ("difference_not_squared", "takes the displacement from the amplitude before squaring");
      ("uniform_motion", "takes the point to move at a steady speed between the two ends") ]
  in
  if List.length described <> 16 then fail "the header counts sixteen mistakes";
  let position name =
    let rec find index = function [] -> max_int | (other, _) :: rest -> if other = name then index else find (index + 1) rest in
    find 0 described
  in
  let seen = Hashtbl.create 16 and made = Hashtbl.create 32 in
  (* a budget below the lowest or above the highest is refused *)
  List.iter
    (fun cost ->
      match Rhema_check.with_initial base "cost" cost with
      | Error _ -> ()
      | Ok spec ->
          for seed = 0 to 19 do
            Random.init seed;
            match Rhema_engine.generate spec with
            | exception Rhema_engine.Generation_error _ -> ()
            | q -> fail (Printf.sprintf "budget %d gave a question: %s" cost q.Rhema_engine.prompt)
          done)
    [ -1; 0; 4; 5; 6; 9 ];
  (* the grammar as it is written, with the budget it sets itself, gives a
     question of price 2 *)
  for seed = 0 to 19 do
    Random.init seed;
    match Rhema_engine.generate base with
    | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "the grammar's own budget, seed %d: %s" seed m)
    | q ->
        if List.assoc_opt (kind q) prices <> Some 2 || Rhema_engine.consumption q.Rhema_engine.tree "cost" <> 2 then
          fail (Printf.sprintf "the grammar's own budget gave %s, not a question of price 2" (kind q))
  done;
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at cost - 1 do
      Random.init (seed + (100000 * cost));
      match Rhema_engine.generate spec with
      | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "cost %d seed %d: %s" cost seed m)
      | q -> (
          let k = kind q and p = q.Rhema_engine.prompt in
          let wrong what = fail (Printf.sprintf "%s: %s, for %S with the answer %s" k what p q.Rhema_engine.answer_text) in
          Hashtbl.replace seen k ();
          if List.assoc_opt k prices <> Some cost then fail (Printf.sprintf "%s at cost %d" k cost);
          if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
          match q.Rhema_engine.answers with
          | [ answer ] -> (
              match (given answer, expected q) with
              | exception Failure message -> wrong message
              | got, { want; shape; slips } ->
                  List.iter (fun objection -> wrong ("the answer " ^ objection)) (objections got want shape);
                  if not (want > 1e-9) then wrong "the answer found is not positive";
                  let whole = match got.written with Fraction n -> Rhema_number.is_integer n | _ -> false in
                  (* exactly the mistakes of the form, in the order of the
                     declarations *)
                  let listed = q.Rhema_engine.mistakes in
                  let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) listed in
                  let expected_names = List.map (fun (name, _, _) -> name) slips in
                  if names <> expected_names then
                    wrong
                      (Printf.sprintf "the mistakes listed are [%s], not [%s]" (String.concat ", " names)
                         (String.concat ", " expected_names));
                  if List.sort (fun a b -> compare (position a) (position b)) expected_names <> expected_names then
                    wrong "the mistakes are not in the order of the declarations";
                  List.iter
                    (fun (m : Rhema_engine.mistaken) ->
                      Hashtbl.replace made (m.mistake, k) ();
                      (* each mistake is described as itself, not as another *)
                      (match List.assoc_opt m.mistake described with
                      | Some said ->
                          if m.description <> said then fail (Printf.sprintf "%s is described as %S" m.mistake m.description)
                      | None -> fail ("an unknown mistake is listed: " ^ m.mistake));
                      match (m.mistaken_answers, List.find_opt (fun (name, _, _) -> name = m.mistake) slips) with
                      | Some [ value ], Some (_, slip, slip_shape) -> (
                          match given value with
                          | exception Failure message -> wrong (m.mistake ^ ": " ^ message)
                          | mistaken ->
                              List.iter (fun objection -> wrong (m.mistake ^ " " ^ objection)) (objections mistaken slip slip_shape);
                              (* nor may a marker with a tolerance of one part
                                 in a thousand take it for the right answer *)
                              if not (told_apart ~whole want slip) then
                                wrong (Printf.sprintf "%s gives %.12g, too near the answer %.12g" m.mistake slip want))
                      | _, None -> ()
                      | _, Some _ -> wrong (m.mistake ^ " does not give one answer"))
                    listed)
          | _ -> wrong "the question does not have one blank")
    done
  done;
  List.iter (fun (k, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) prices;
  Hashtbl.iter (fun k () -> if not (List.mem_assoc k prices) then fail ("a kind the header does not list: " ^ k)) seen;
  List.iter
    (fun (mistake, k) -> if not (Hashtbl.mem made (mistake, k)) then fail (Printf.sprintf "%s never listed on %s" mistake k))
    [ ("two_pi_forgotten", "angular_speed"); ("two_pi_forgotten", "turn_time"); ("two_pi_forgotten", "spring_period");
      ("period_given", "angular_speed"); ("square_forgotten", "acceleration_from_speed"); ("square_forgotten", "acceleration_from_angular");
      ("square_forgotten", "greatest_acceleration"); ("square_forgotten", "spring_energy"); ("multiplied_for_divided", "acceleration_from_speed");
      ("divided_for_multiplied", "acceleration_from_angular"); ("ratio_inverted", "turn_time"); ("ratio_inverted", "spring_period");
      ("ratio_inverted", "pendulum_time"); ("ratio_inverted", "period_scaled"); ("root_forgotten", "spring_period");
      ("root_forgotten", "pendulum_time"); ("root_forgotten", "period_scaled"); ("square_added", "greatest_speed");
      ("root_not_taken", "bend_speed"); ("half_forgotten", "spring_energy"); ("centimetres_kept", "spring_energy");
      ("weight_sign", "tension_lowest"); ("weight_sign", "tension_highest"); ("weight_forgotten", "tension_lowest");
      ("weight_forgotten", "tension_highest"); ("displacement_ignored", "speed_at_displacement");
      ("difference_not_squared", "speed_at_displacement"); ("uniform_motion", "time_between") ];
  List.iter
    (fun (mistake, _) ->
      if not (Hashtbl.fold (fun (name, _) () found -> found || name = mistake) made false) then fail (mistake ^ " is never listed"))
    described;
  (* every choice the grammar offers came up, and nothing else *)
  List.iter
    (fun (label, choices) ->
      List.iter (fun what -> if not (Hashtbl.mem noted (label, what)) then fail (label ^ ": never asked with " ^ what)) choices)
    offered;
  Hashtbl.iter
    (fun (label, what) () ->
      match List.assoc_opt label offered with
      | None -> fail (Printf.sprintf "%s, which is not expected of any question: asked with %s" label what)
      | Some choices -> if not (List.mem what choices) then fail (label ^ ": asked with " ^ what))
    noted;
  if !failures = 0 then print_endline "Rhema oscillations tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d oscillations test(s) failed." !failures);
    exit 1
  end
