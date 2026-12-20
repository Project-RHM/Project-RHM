(* Independent checks for moments.rhm. Nothing here uses the grammar's
   formulas. The numbers are read back from the printed question, the sentence
   is written again from them and must be the very one printed, and the answer
   is found again by putting weights on a line and letting them turn:

   - a force on a spanner is taken apart into its two directions, and its
     moment is the cross product with the way from the nut;
   - a heavy beam is cut into pieces of half a metre and a sheet into squares
     of a quarter of a square centimetre, each with its weight at its middle;
   - a load, a distance or a centre of mass is then searched for, by halving,
     as the one for which nothing turns;
   - the force of a support is the work done when that end alone is lifted.

   Each mistake is found again by doing what its description says. The
   mistakes listed are those due and no other, each far enough from the answer
   for WeBWorK and no two of one value. *)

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

let range first last = List.init (last - first + 1) (fun n -> first + n)
let total list = List.fold_left ( +. ) 0.0 list
let close a b = abs_float (a -. b) <= 1e-7 *. Float.max 1.0 (abs_float a)
let scan = Scanf.sscanf
let within what low high n = if n < low || n > high then failwith (Printf.sprintf "%s out of range: %d" what n)

(* ---- Weights on a line --------------------------------------------------------- *)

(* The place where a function that goes through 0 once does so. *)
let halving f low high =
  let up = f high > 0.0 in
  let rec go low high n =
    let middle = (low +. high) /. 2.0 in
    if n = 0 then middle else if f middle > 0.0 = up then go low middle (n - 1) else go middle high (n - 1)
  in
  go low high 100

(* How strongly weights, given with their places, turn about a point. *)
let turning point weights = total (List.map (fun (w, at) -> w *. (at -. point)) weights)
let centre weights = halving (fun point -> -.turning point weights) (-1000.0) 1000.0

(* A uniform beam from 0 to its length, in pieces of half a metre. *)
let beam weight long =
  let pieces = 2 * long in
  List.map (fun n -> (weight /. float_of_int pieces, (float_of_int n +. 0.5) /. 2.0)) (range 0 (pieces - 1))

(* The work done on the weights when one end is lifted by 1 and the other end
   stays where it is, which is the force of the support at the end lifted. *)
let lifted ~right long weights =
  total (List.map (fun (w, at) -> w *. (if right then at /. float_of_int long else 1.0 -. (at /. float_of_int long))) weights)

(* A rectangle that stands on the line from one place on, in squares with
   sides of half a centimetre. *)
let rectangle from wide high =
  List.concat_map (fun column -> List.map (fun _ -> (0.25, from +. ((float_of_int column +. 0.5) /. 2.0))) (range 1 (2 * high))) (range 0 ((2 * wide) - 1))

(* The moment of a force at an angle to a spanner that lies along the line. *)
let moment force far angle =
  let along = force *. cos angle and across = force *. sin angle in
  (far *. across) -. (0.0 *. along)

let metres = function 1 -> "metre" | _ -> "metres"
let fl = float_of_int

let expected kind p =
  match kind with
  | "moment" ->
      scan p "A force of [`%u`] newtons acts at right angles to a spanner, [`%u`]" (fun force far ->
          within "force" 10 80 force;
          within "distance" 12 45 far;
          let f = fl force and square = Float.pi /. 2.0 in
          ( Printf.sprintf "A force of [`%d`] newtons acts at right angles to a spanner, [`%d`] centimetres from the nut. Find the moment of the force about the nut, in newton metres." force far,
            moment f (fl far /. 100.0) square,
            [ ("centimetres_kept", Some (moment f (fl far) square)); ("force_divided", Some (f /. (fl far /. 100.0))) ] ))
  | "balance_distance" ->
      scan p "A light plank rests on a pivot at its middle. A load of [`%u`] kilograms stands on it [`%u`] centimetres to the left of the pivot. How many centimetres to the right of the pivot must a load of [`%u`]"
        (fun first left second ->
          within "distance" 20 120 left;
          within "load" 2 60 first;
          within "load" 2 60 second;
          let place one two = halving (fun d -> turning 0.0 [ (fl one, -.fl left); (fl two, d) ]) 0.0 100000.0 in
          let found = place first second in
          if close found (fl left) then failwith "the answer is the distance printed";
          ( Printf.sprintf
              "A light plank rests on a pivot at its middle. A load of [`%d`] kilograms stands on it [`%d`] centimetres to the left of the pivot. How many centimetres to the right of the pivot must a load of [`%d`] kilograms stand to keep the plank level?"
              first left second,
            found,
            [ ("ratio_inverted", Some (place second first)) ] ))
  | "balance_mass" ->
      scan p "A light plank rests on a pivot at its middle. A load of [`%u`] kilograms stands on it [`%u`] centimetres to the left of the pivot. What load, in kilograms, keeps the plank level when it stands [`%u`]"
        (fun first left right ->
          within "distance" 20 120 left;
          within "distance" 20 120 right;
          let load left right = halving (fun m -> turning 0.0 [ (fl first, -.fl left); (m, fl right) ]) 0.0 100000.0 in
          let found = load left right in
          if close found (fl first) then failwith "the answer is the load printed";
          ( Printf.sprintf
              "A light plank rests on a pivot at its middle. A load of [`%d`] kilograms stands on it [`%d`] centimetres to the left of the pivot. What load, in kilograms, keeps the plank level when it stands [`%d`] centimetres to the right of the pivot?"
              first left right,
            found,
            [ ("ratio_inverted", Some (load right left)) ] ))
  | "two_loads" ->
      scan p
        "A light plank rests on a pivot at its middle. A load of [`%u`] kilograms stands on it [`%u`] centimetres to the left of the pivot, and a load of [`%u`] kilograms [`%u`] centimetres to the left. How many centimetres to the right of the pivot must a load of [`%u`]"
        (fun m a n b third ->
          List.iter (within "load" 2 9) [ m; n ];
          List.iter (within "distance" 20 120) [ a; b ];
          within "load" 2 20 third;
          let place loads = halving (fun d -> turning 0.0 ((fl third, d) :: loads)) 0.0 100000.0 in
          let found = place [ (fl m, -.fl a); (fl n, -.fl b) ] in
          if found > 150.0000001 || close found (fl a) || close found (fl b) then failwith "a distance that is not asked for";
          let between = -.centre [ (1.0, fl a); (1.0, fl b) ] in
          ( Printf.sprintf
              "A light plank rests on a pivot at its middle. A load of [`%d`] kilograms stands on it [`%d`] centimetres to the left of the pivot, and a load of [`%d`] kilograms [`%d`] centimetres to the left. How many centimetres to the right of the pivot must a load of [`%d`] kilograms stand to keep the plank level?"
              m a n b third,
            found,
            [ ("second_load_forgotten", Some (place [ (fl m, -.fl a) ])); ("halfway_taken", Some (place [ (fl m, between); (fl n, between) ])) ] ))
  | "light_beam_left" | "light_beam_right" ->
      scan p "A light beam [`%u`] metres long rests on a support at each end. A load that weighs [`%u`] newtons stands on it [`%u`]" (fun long load x ->
          within "length" 3 12 long;
          within "place" 1 (long - 1) x;
          if 2 * x = long then failwith "the load stands in the middle";
          let right = kind = "light_beam_right" and load_there = [ (fl load, fl x) ] in
          ( Printf.sprintf
              "A light beam [`%d`] metres long rests on a support at each end. A load that weighs [`%d`] newtons stands on it [`%d`] %s from the left end. Find the force, in newtons, with which the support at the %s end holds the beam up."
              long load x (metres x)
              (if right then "right" else "left"),
            lifted ~right long load_there,
            [ ("other_support", Some (lifted ~right:(not right) long load_there)); ("load_halved", Some (lifted ~right long [ (fl load, fl long /. 2.0) ])) ] ))
  | "moment_at_angle" ->
      scan p "A force of [`%u`] newtons acts on a spanner [`%u`] centimetres from the nut. The angle [`\\theta`] between the force and the spanner is acute, with [`\\sin \\theta = \\frac{%u}{%u}`]"
        (fun force far over under ->
          within "distance" 10 45 far;
          let sine = fl over /. fl under in
          let f = fl force and d = fl far /. 100.0 and angle = asin sine in
          let found = moment f d angle in
          if close found sine then failwith "the answer is the sine printed";
          if not (List.mem under [ 5; 13; 17; 25 ]) then failwith "a triangle that is not one of the four";
          ( Printf.sprintf
              "A force of [`%d`] newtons acts on a spanner [`%d`] centimetres from the nut. The angle [`\\theta`] between the force and the spanner is acute, with [`\\sin \\theta = \\frac{%d}{%d}`]. Find the moment of the force about the nut, in newton metres."
              force far over under,
            found,
            [ ("sine_forgotten", Some (moment f d (Float.pi /. 2.0)));
              ("cosine_used", Some (moment f d ((Float.pi /. 2.0) -. angle)));
              ("centimetres_kept", Some (moment f (fl far) angle)) ] ))
  | "centre_of_two" ->
      scan p "A load of [`%u`] kilograms is at the point [`x = %d`] of a line and a load of [`%u`] kilograms at [`x = %d`]" (fun m a n b ->
          List.iter (within "load" 2 12) [ m; n ];
          List.iter (within "place" (-9) 15) [ a; b ];
          if a >= b then failwith "the places are not in order";
          ( Printf.sprintf "A load of [`%d`] kilograms is at the point [`x = %d`] of a line and a load of [`%d`] kilograms at [`x = %d`]. Find the value of [`x`] at their centre of mass." m a n b,
            centre [ (fl m, fl a); (fl n, fl b) ],
            [ ("middle_taken", Some (centre [ (1.0, fl a); (1.0, fl b) ]));
              ("ratio_inverted", Some (centre [ (fl n, fl a); (fl m, fl b) ]));
              ("total_not_divided", Some (turning 0.0 [ (fl m, fl a); (fl n, fl b) ])) ] ))
  | "heavy_beam_left" | "heavy_beam_right" ->
      scan p "A uniform beam is [`%u`] metres long, weighs [`%u`] newtons and rests on a support at each end. A load that weighs [`%u`] newtons stands on it [`%u`]" (fun long weight load x ->
          within "length" 3 12 long;
          within "weight" 40 400 weight;
          within "place" 1 (long - 1) x;
          if 2 * x = long then failwith "the load stands in the middle";
          let right = kind = "heavy_beam_right" and load_there = (fl load, fl x) in
          let all = load_there :: beam (fl weight) long in
          let found = lifted ~right long all in
          if close found (fl weight) || close found (fl load) then failwith "the answer is a weight printed";
          let this_end = if right then fl long else 0.0 in
          ( Printf.sprintf
              "A uniform beam is [`%d`] metres long, weighs [`%d`] newtons and rests on a support at each end. A load that weighs [`%d`] newtons stands on it [`%d`] %s from the left end. Find the force, in newtons, with which the support at the %s end holds the beam up."
              long weight load x (metres x)
              (if right then "right" else "left"),
            found,
            [ ("beam_weight_forgotten", Some (lifted ~right long [ load_there ]));
              ("whole_beam_weight", Some (lifted ~right long [ load_there; (fl weight, this_end) ]));
              ("other_support", Some (lifted ~right:(not right) long all)) ] ))
  | "heavy_beam_on_pivot" ->
      scan p "A uniform beam is [`%u`] metres long and has a mass of [`%u`] kilograms. It rests on a pivot [`%u`]" (fun long mass pivot ->
          within "length" 4 16 long;
          within "mass" 4 60 mass;
          if 2 * pivot >= long then failwith "the pivot is not left of the middle";
          let load others point = halving (fun m -> -.turning point ((m, 0.0) :: others)) 0.0 100000.0 in
          let found = load (beam (fl mass) long) (fl pivot) in
          if close found (fl mass) then failwith "the answer is the mass printed";
          if not (close found (Float.round found)) then failwith "the load is not whole";
          ( Printf.sprintf
              "A uniform beam is [`%d`] metres long and has a mass of [`%d`] kilograms. It rests on a pivot [`%d`] %s from its left end. What load, in kilograms, must stand at the left end to keep the beam level?"
              long mass pivot (metres pivot),
            found,
            [ ("weight_at_end", Some (load [ (fl mass, fl long) ] (fl pivot)));
              (* its middle as far from the pivot as it is from the end *)
              ("middle_from_end", Some (load [ (fl mass, fl pivot +. (fl long /. 2.0)) ] (fl pivot))) ] ))
  | "centre_of_rectangles" ->
      scan p
        "A uniform flat sheet is made of two rectangles that stand side by side on one line. The left one is [`%u`] centimetres wide and [`%u`] centimetres high, and the right one, which touches it, is [`%u`] centimetres wide and [`%u`]"
        (fun a g b h ->
          List.iter (within "side" 2 12) [ a; g; b; h ];
          if g = h then failwith "the heights are the same";
          let found = centre (rectangle 0.0 a g @ rectangle (fl a) b h) in
          if List.exists (fun side -> close found (fl side)) [ a; g; b; h ] then failwith "the answer is a side printed";
          ( Printf.sprintf
              "A uniform flat sheet is made of two rectangles that stand side by side on one line. The left one is [`%d`] centimetres wide and [`%d`] centimetres high, and the right one, which touches it, is [`%d`] centimetres wide and [`%d`] centimetres high. How many centimetres from the left edge of the sheet is its centre of mass?"
              a g b h,
            found,
            [ ("middle_taken", Some (centre (rectangle 0.0 (a + b) 1))); ("measured_from_join", Some (centre (rectangle 0.0 a g @ rectangle 0.0 b h))) ] ))
  | other -> failwith ("a kind this file does not know: " ^ other)

let declared =
  [ ("centimetres_kept", "uses the centimetres as they are, without changing them to metres");
    ("force_divided", "divides the force by the distance, where it is to be multiplied");
    ("ratio_inverted", "turns the ratio of the two loads or distances over");
    ("second_load_forgotten", "leaves out the second load");
    ("halfway_taken", "puts both loads halfway between the places where they stand");
    ("other_support", "gives the force of the other support");
    ("load_halved", "shares the load equally between the two supports");
    ("sine_forgotten", "leaves out the sine, as if the force were at right angles");
    ("cosine_used", "uses the cosine of the angle, where the sine is needed");
    ("middle_taken", "takes the point in the middle");
    ("total_not_divided", "does not divide by the whole mass");
    ("beam_weight_forgotten", "leaves out the weight of the beam");
    ("whole_beam_weight", "puts the whole weight of the beam on the one support");
    ("weight_at_end", "puts the weight of the beam at its far end");
    ("middle_from_end", "measures the middle of the beam from its end, not from the pivot");
    ("measured_from_join", "measures the middle of the second rectangle from the join, not from the left edge") ]

(* Each kind, its price and the mistakes that bear on it. *)
let kinds =
  [ ("moment", 1, [ "centimetres_kept"; "force_divided" ]);
    ("balance_distance", 1, [ "ratio_inverted" ]);
    ("balance_mass", 1, [ "ratio_inverted" ]);
    ("two_loads", 2, [ "second_load_forgotten"; "halfway_taken" ]);
    ("light_beam_left", 2, [ "other_support"; "load_halved" ]);
    ("light_beam_right", 2, [ "other_support"; "load_halved" ]);
    ("moment_at_angle", 2, [ "sine_forgotten"; "cosine_used"; "centimetres_kept" ]);
    ("centre_of_two", 2, [ "middle_taken"; "ratio_inverted"; "total_not_divided" ]);
    ("heavy_beam_left", 3, [ "beam_weight_forgotten"; "whole_beam_weight"; "other_support" ]);
    ("heavy_beam_right", 3, [ "beam_weight_forgotten"; "whole_beam_weight"; "other_support" ]);
    ("heavy_beam_on_pivot", 3, [ "weight_at_end"; "middle_from_end" ]);
    ("centre_of_rectangles", 3, [ "middle_taken"; "measured_from_join" ]) ]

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
      | exception (Failure m | Scanf.Scan_failure m) -> wrong m
      | exception End_of_file -> wrong "the question ends too soon"
      | (sentence, right, slips), answers ->
          if sentence <> p then wrong (Printf.sprintf "the wording is not %S" sentence);
          (match answers with [ a ] when close a right -> () | _ -> wrong (Printf.sprintf "the answer is not %g" right));
          if right = 0.0 then wrong "the answer is 0";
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
  known "a beam has its weight at its middle" (close (centre (beam 7.0 5)) 2.5);
  known "each support holds half a beam" (close (lifted ~right:true 5 (beam 7.0 5)) 3.5 && close (lifted ~right:false 5 (beam 7.0 5)) 3.5);
  known "a square and a square twice as high" (close (centre (rectangle 0.0 2 2 @ rectangle 2.0 2 4)) (7.0 /. 3.0));
  known "1 at 0 and 3 at 4" (close (centre [ (1.0, 0.0); (3.0, 4.0) ]) 3.0);
  let base = load_file "moments.rhm" in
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
  if !failures = 0 then print_endline "Rhema moments tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d moments test(s) failed." !failures);
    exit 1
  end
