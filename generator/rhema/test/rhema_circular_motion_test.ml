(* Independent checks for circular_motion.rhm. Nothing here uses the
   grammar's formulas. The numbers are read back from the printed question,
   the sentence is written again from them and must be the very one printed,
   and the answer is found again from the motion itself:

   - a thing on a circle is put where it is a moment before and a moment
     after, and its speed and its acceleration are read off the places;
   - the strength of gravitation is the slope of its potential, which falls
     with the distance and not with its square;
   - a speed that a force allows, the speed of a moon and the point where two
     pulls are equal are searched for by halving, and a period is the way
     round a circle at the speed found.

   Each mistake is found again by doing what its description says. The
   mistakes listed are those due and no other, each far enough from the
   answer for WeBWorK and no two of one value. *)

let failures = ref 0

let fail message =
  incr failures;
  if !failures <= 40 then prerr_endline ("FAIL: " ^ message)

let load_file filename =
  match Rhema_load.parse_file filename with
  | Ok spec -> spec
  | Error errors ->
      List.iter (fun error -> fail (Rhema_load.string_of_failure error)) errors;
      exit 1

let with_initial spec name value =
  match Rhema_check.with_initial spec name value with Ok s -> s | Error m -> fail m; spec

let close a b = abs_float (a -. b) <= 1e-7 *. Float.max 1.0 (abs_float a)
let within what low high n = if n < low || n > high then failwith (Printf.sprintf "%s out of range: %d" what n)

(* ---- Reading the question ------------------------------------------------------ *)

(* Every whole number printed, in the order of the sentence. A minus sign or
   a point is not part of one. *)
let numbers text =
  let found = ref [] and current = ref "" in
  let close_one () = if !current <> "" then found := int_of_string !current :: !found; current := "" in
  String.iter (fun c -> if c >= '0' && c <= '9' then current := !current ^ String.make 1 c else close_one ()) text;
  close_one ();
  List.rev !found

let say = Printf.sprintf
let fl = float_of_int
let strange kind = failwith ("the numbers of a " ^ kind ^ " question are not as expected")

(* ---- Moving on a circle -------------------------------------------------------- *)

(* The place where a function that grows goes through 0. *)
let halving f low high =
  let rec go low high n =
    let middle = (low +. high) /. 2.0 in
    if n = 0 then middle else if f middle > 0.0 then go low middle (n - 1) else go middle high (n - 1)
  in
  go low high 200

(* The angle gone through between two of the places looked at. *)
let step = 3e-4

let speed_on_circle radius turning =
  let x a = radius *. cos a and y a = radius *. sin a in
  hypot (x step -. x (-.step)) (y step -. y (-.step)) /. (2.0 *. step /. turning)

(* How fast the velocity of a thing changes that goes round at a speed. Five
   places are looked at: where the road hardly pushes, its push is a small
   difference of two large forces, and three places are not exact enough. *)
let acceleration speed radius =
  let a = 3e-3 in
  let moment = a *. radius /. speed in
  let bent f = ((16.0 *. (f a +. f (-.a))) -. (f (2.0 *. a) +. f (-2.0 *. a)) -. (30.0 *. f 0.0)) *. radius /. (12.0 *. moment *. moment) in
  hypot (bent cos) (bent sin)

(* ---- Gravitation --------------------------------------------------------------- *)

let pull mass distance =
  let potential r = -.mass /. r and h = distance *. 1e-4 in
  (potential (distance +. h) -. potential (distance -. h)) /. (2.0 *. h)

(* A pull that falls with the distance itself. *)
let slow_pull mass distance = mass /. distance

(* The time that a moon takes to go round, up to the unit. *)
let period pull distance =
  let speed = halving (fun v -> acceleration v distance -. pull 1.0 distance) 1e-9 1e3 in
  2.0 *. Float.pi *. distance /. speed

let plural = function 1 -> "" | _ -> "s"

let expected kind p =
  match (kind, numbers p) with
  | "wheel_speed", [ turning; far ] ->
      within "turning" 2 30 turning;
      within "distance" 5 60 far;
      ( say "A wheel turns at [`%d`] radians per second. Find the speed, in metres per second, of a point [`%d`] centimetres from its centre." turning far,
        speed_on_circle (fl far /. 100.0) (fl turning),
        [ ("centimetres_kept", Some (speed_on_circle (fl far) (fl turning))) ] )
  | "acceleration", [ radius; speed ] ->
      within "radius" 20 200 radius;
      within "speed" 4 30 speed;
      let found = acceleration (fl speed) (fl radius) in
      if close found (fl radius) || radius = speed then failwith "a number is printed twice over";
      ( say "A car goes round a bend of radius [`%d`] metres at a steady [`%d`] metres per second. Find its acceleration, in metres per second squared." radius speed,
        found,
        [ ("speed_not_squared", Some (fl speed /. fl radius)); ("half_taken", Some (0.5 *. found)) ] )
  | "force_further_away", [ force; times ] ->
      within "distance" 2 6 times;
      let mass = halving (fun m -> pull m 1.0 -. fl force) 0.0 1e6 in
      let found = pull mass (fl times) in
      if close found (fl times) then failwith "the answer is the number printed";
      if not (close found (Float.round found)) then failwith "the force is not whole";
      ( say
          "Two bodies attract each other by gravitation with a force of [`%d`] newtons. With what force, in newtons, do they attract each other when the distance between their centres is [`%d`] times as large?"
          force times,
        found,
        [ ("distance_not_squared", Some (slow_pull (fl force) (fl times))); ("force_grows", Some (pull mass (1.0 /. fl times))) ] )
  | "force_on_bend", [ mass; radius; speed ] ->
      within "mass" 800 2000 mass;
      within "radius" 20 150 radius;
      within "speed" 4 25 speed;
      let quick = acceleration (fl speed) (fl radius) in
      let found = fl mass *. quick in
      if close found (fl mass) || radius = speed then failwith "a number is printed twice over";
      ( say "A car of [`%d`] kilograms goes round a level bend of radius [`%d`] metres at a steady [`%d`] metres per second. Find the force, in newtons, that keeps it on the bend." mass radius speed,
        found,
        [ ("speed_not_squared", Some (fl mass *. fl speed /. fl radius)); ("half_taken", Some (0.5 *. found)); ("mass_forgotten", Some quick) ] )
  | "greatest_speed", [ mass; long; force ] ->
      within "mass" 1 6 mass;
      within "length" 2 5 long;
      let found = halving (fun v -> (fl mass *. acceleration v (fl long)) -. fl force) 1e-6 1e4 in
      if not (close found (Float.round found)) then failwith "the speed is not whole";
      if List.exists (fun n -> close found (fl n)) [ mass; long; force ] then failwith "the answer is a number printed";
      ( say
          "A ball of [`%d`] kilogram%s goes round on smooth level ice at the end of a string [`%d`] metres long. The string breaks when it is pulled with more than [`%d`] newtons. Find the greatest speed of the ball, in metres per second."
          mass (plural mass) long force,
        found,
        [ ("root_forgotten", Some (found *. found));
          (* the speed for which mass times square times radius is the force *)
          ("radius_divided", Some (halving (fun v -> (fl mass *. v *. v *. fl long) -. fl force) 0.0 1e4)) ] )
  | "gravity_on_planet", [ heavier; wider; 10 ] ->
      within "mass" 2 60 heavier;
      within "radius" 2 6 wider;
      let earth = 10.0 /. pull 1.0 1.0 in
      let found = pull (earth *. fl heavier) (fl wider) in
      if found < 1.0 -. 1e-6 || found > 40.0 +. 1e-6 then failwith "a strange planet";
      if List.exists (fun n -> close found (fl n)) [ heavier; wider; 10 ] then failwith "the answer is a number printed";
      ( say
          "A planet has [`%d`] times the mass of the Earth and [`%d`] times its radius. The strength of gravity on the ground of the Earth is [`10`] metres per second squared. What is it on the ground of the planet, in metres per second squared?"
          heavier wider,
        found,
        [ ("distance_not_squared", Some (slow_pull (10.0 *. fl heavier) (fl wider))); ("radius_forgotten", Some (pull (earth *. fl heavier) 1.0)) ] )
  | "gravity_above_ground", [ radius; ground; height ] ->
      within "radius" 2000 9000 radius;
      within "height" 1000 12000 height;
      within "gravity" 4 25 ground;
      if radius = height then failwith "the height is the radius";
      let compared law at = fl ground *. law 1.0 at /. law 1.0 (fl radius) in
      ( say
          "A planet has a radius of [`%d`] kilometres, and the strength of gravity on its ground is [`%d`] metres per second squared. What is it [`%d`] kilometres above the ground, in metres per second squared?"
          radius ground height,
        compared pull (fl (radius + height)),
        [ ("distance_not_squared", Some (compared slow_pull (fl (radius + height)))); ("height_for_distance", Some (compared pull (fl height))) ] )
  | ("string_at_bottom" | "string_at_top"), [ mass; long; speed; 10 ] ->
      within "mass" 1 6 mass;
      within "length" 1 5 long;
      within "speed" 3 15 speed;
      let top = kind = "string_at_top" in
      (* towards the centre the string pulls and, at the top, the weight *)
      let string_with weight = halving (fun t -> ((t +. weight) /. fl mass) -. acceleration (fl speed) (fl long)) (-1e6) 1e6 in
      let weight = if top then 10.0 *. fl mass else -10.0 *. fl mass in
      let found = string_with weight in
      if string_with (10.0 *. fl mass) <= 1e-6 then failwith "the string is slack at the top";
      if List.exists (fun n -> close found (fl n)) [ mass; long; speed; 10 ] then failwith "the answer is a number printed";
      ( say
          "A ball of [`%d`] kilogram%s goes round in an upright circle at the end of a string [`%d`] metre%s long. At the %s point its speed is [`%d`] metres per second. With what force, in newtons, does the string pull the ball there? Take [`10`] metres per second squared for the strength of gravity."
          mass (plural mass) long (plural long)
          (if top then "highest" else "lowest")
          speed,
        found,
        [ ("weight_forgotten", Some (string_with 0.0)); ("weight_wrong_way", Some (string_with (-.weight))) ] )
  | "top_of_hill", [ mass; radius; speed; 10 ] ->
      within "mass" 800 2000 mass;
      within "radius" 20 150 radius;
      within "speed" 4 25 speed;
      (* the centre is below: the weight pulls towards it, the road away *)
      let needed = fl mass *. acceleration (fl speed) (fl radius) and weight = 10.0 *. fl mass in
      let found = halving (fun push -> needed -. (weight -. push)) (-1e6) 1e6 in
      if found <= 0.0 then failwith "the car leaves the road";
      if close found (fl mass) then failwith "the answer is the mass printed";
      ( say
          "A car of [`%d`] kilograms drives over the top of a hill, where the road is part of an upright circle of radius [`%d`] metres, at [`%d`] metres per second. With what force, in newtons, does the road push the car up there? Take [`10`] metres per second squared for the strength of gravity."
          mass radius speed,
        found,
        [ ("weight_forgotten", Some needed); ("weight_wrong_way", Some (halving (fun push -> push -. weight -. needed) (-1e6) 1e6)) ] )
  | "period_of_moon", [ near; far; days ] ->
      within "distance" 10 400 near;
      within "period" 2 30 days;
      let times = fl far /. fl near in
      let found = fl days *. period pull times /. period pull 1.0 in
      if not (close found (Float.round found)) then failwith "the period is not whole";
      ( say
          "Two moons go round a planet in circles, one [`%d`] thousand kilometres from its centre and the other [`%d`] thousand kilometres. The nearer one takes [`%d`] days to go round once. How many days does the other one take?"
          near far days,
        found,
        [ ("period_with_distance", Some (fl days *. times)) ] )
  | "equal_pulls", [ first; second; apart ] ->
      let place law = halving (fun x -> law (fl second) (fl apart -. x) -. law (fl first) x) (1e-3 *. fl apart) (0.999 *. fl apart) in
      let found = place pull in
      if first = second then failwith "the bodies are alike";
      if close found (fl first) || close found (fl second) then failwith "the answer is a number printed";
      ( say
          "Two bodies with masses in the ratio [`%d : %d`] are [`%d`] thousand kilometres apart. A small stone between them, on the line that joins their centres, is pulled equally strongly by both. How many thousand kilometres is it from the first body?"
          first second apart,
        found,
        [ ("distance_not_squared", Some (place slow_pull)); ("other_body", Some (fl apart -. found)) ] )
  | _ -> strange kind

let declared =
  [ ("centimetres_kept", "uses the centimetres as they are, without changing them to metres");
    ("speed_not_squared", "leaves the speed as it is, where its square is needed");
    ("half_taken", "takes half of it, as if it were a kinetic energy");
    ("mass_forgotten", "leaves out the mass, and gives the acceleration");
    ("force_grows", "lets the force grow with the distance, where it falls");
    ("distance_not_squared", "lets gravitation fall with the distance, not with its square");
    ("radius_forgotten", "leaves out the radius of the planet");
    ("root_forgotten", "gives the square of the speed");
    ("radius_divided", "divides by the radius, where it is to be multiplied");
    ("height_for_distance", "measures from the ground, not from the centre of the planet");
    ("weight_forgotten", "leaves out the weight");
    ("weight_wrong_way", "counts the weight the wrong way");
    ("period_with_distance", "takes the period to grow in proportion to the distance");
    ("other_body", "gives the distance from the other body") ]

(* Each kind, its price and the mistakes that bear on it. *)
let kinds =
  [ ("wheel_speed", 1, [ "centimetres_kept" ]);
    ("acceleration", 1, [ "speed_not_squared"; "half_taken" ]);
    ("force_further_away", 1, [ "distance_not_squared"; "force_grows" ]);
    ("force_on_bend", 2, [ "speed_not_squared"; "half_taken"; "mass_forgotten" ]);
    ("greatest_speed", 2, [ "root_forgotten"; "radius_divided" ]);
    ("gravity_on_planet", 2, [ "distance_not_squared"; "radius_forgotten" ]);
    ("gravity_above_ground", 2, [ "distance_not_squared"; "height_for_distance" ]);
    ("string_at_bottom", 3, [ "weight_forgotten"; "weight_wrong_way" ]);
    ("string_at_top", 3, [ "weight_forgotten"; "weight_wrong_way" ]);
    ("top_of_hill", 3, [ "weight_forgotten"; "weight_wrong_way" ]);
    ("period_of_moon", 3, [ "period_with_distance" ]);
    ("equal_pulls", 3, [ "distance_not_squared"; "other_body" ]) ]

(* ---- The questions generated -------------------------------------------------- *)

let number = function
  | Rhema_engine.Num n -> Rhema_number.to_float n
  | other -> failwith ("an answer of an unexpected type: " ^ Rhema_engine.describe_value other)

(* A mistake that the grammar says is not listed is not due. *)
let due slips = List.filter_map (fun (name, slip) -> match slip with Some s -> Some (name, s) | None -> None) slips

(* Far enough apart for WeBWorK: a whole answer is graded to 0.2% below 1000
   and any other to 1%. *)
let told_apart right slip =
  let gap = abs_float (slip -. right) and size = abs_float right in
  if close right (Float.round right) then size >= 1000.0 || gap > 0.002 *. size else gap > 0.01 *. size

let questions_at_each_budget = 6000
let met = Hashtbl.create 64

let show list = String.concat "; " (List.map (fun (n, v) -> Printf.sprintf "%s %g" n v) list)
let in_order list = List.sort compare (List.map fst list)

let examine cost (q : Rhema_engine.question) =
  let p = q.prompt in
  let kind = match Rhema_engine.attribute q.tree "kind" with Rhema_engine.Text t -> t | _ -> "?" in
  let wrong message = fail (Printf.sprintf "%s: %s, for %S" kind message p) in
  Hashtbl.replace met (kind, "") ();
  if Rhema_engine.consumption q.tree "cost" <> cost then wrong "the budget is not spent";
  match List.find_opt (fun (k, _, _) -> k = kind) kinds with
  | None -> wrong "an unknown kind"
  | Some (_, price, bearing) -> (
      if price <> cost then wrong (Printf.sprintf "asked at cost %d" cost);
      match (expected kind p, List.map number q.answers) with
      | exception Failure m -> wrong m
      | (sentence, right, slips), answers ->
          if sentence <> p then wrong (Printf.sprintf "the wording is not %S" sentence);
          (match answers with [ a ] when close a right -> () | _ -> wrong (Printf.sprintf "the answer is not %g" right));
          if abs_float right < 1e-6 then wrong "the answer is 0";
          if in_order slips <> List.sort compare bearing then wrong "the mistakes worked out are not those that bear on it";
          List.iter (fun (name, slip) -> if slip <> None && close (Option.get slip) right then wrong (name ^ " gives the right answer")) slips;
          let due = due slips in
          List.iter (fun (name, slip) -> if not (told_apart right slip) then wrong (name ^ " is too near the answer")) due;
          List.iteri (fun i (_, a) -> List.iteri (fun j (_, b) -> if i < j && close a b then wrong "two mistakes give one value") due) due;
          let listed =
            List.map
              (fun (m : Rhema_engine.mistaken) ->
                Hashtbl.replace met (kind, m.mistake) ();
                if List.assoc_opt m.mistake declared <> Some m.description then wrong (m.mistake ^ " is described in other words");
                match m.mistaken_answers with Some [ v ] -> (m.mistake, number v) | _ -> (m.mistake, nan))
              q.mistakes
          in
          let same = in_order listed = in_order due && List.for_all (fun (n, v) -> close v (List.assoc n due)) listed in
          if not same then wrong (Printf.sprintf "the mistakes listed are [%s], not [%s]" (show listed) (show due)))

let () =
  (* the workings of this file, on cases known beforehand *)
  let known what condition = if not condition then fail ("this file's own working: " ^ what) in
  known "the speed of a point" (close (speed_on_circle 2.0 3.0) 6.0);
  known "an acceleration" (close (acceleration 6.0 9.0) 4.0);
  known "gravitation at twice the distance" (close (pull 12.0 2.0) 3.0);
  known "a year of Jupiter, at 5.2 times the distance of the Earth" (abs_float ((period pull 5.2 /. period pull 1.0) -. 11.86) < 0.01);
  known "the numbers of a sentence" (numbers "10.4.0.0/16 and 007" = [ 10; 4; 0; 0; 16; 7 ]);
  let base = load_file "circular_motion.rhm" in
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at_each_budget - 1 do
      Random.init (seed + (100000 * cost));
      match Rhema_engine.generate spec with
      | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "cost %d seed %d: %s" cost seed m)
      | q -> examine cost q
    done
  done;
  List.iter
    (fun (kind, _, bearing) -> List.iter (fun m -> if not (Hashtbl.mem met (kind, m)) then fail (Printf.sprintf "never met: %s %s" kind m)) ("" :: bearing))
    kinds;
  (* the budget the grammar sets itself is the middle price, and a budget that
     no form has gives no question *)
  for seed = 0 to 19 do
    Random.init seed;
    (match Rhema_engine.generate base with
     | exception Rhema_engine.Generation_error m -> fail ("the grammar's own budget: " ^ m)
     | q -> if Rhema_engine.consumption q.tree "cost" <> 2 then fail "the grammar's own budget is not 2");
    List.iter
      (fun cost ->
        match Rhema_engine.generate (with_initial base "cost" cost) with
        | exception Rhema_engine.Generation_error _ -> ()
        | q -> fail (Printf.sprintf "budget %d gave a question: %s" cost q.prompt))
      [ 0; 4; 5 ]
  done;
  if !failures = 0 then print_endline "Rhema circular-motion tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d circular-motion test(s) failed." !failures);
    exit 1
  end
