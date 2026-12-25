(* Independent checks for bearings.rhm. Nothing here uses the grammar's
   formulas. The numbers are read back from the printed question, the sentence
   is written again from them and must be the very one printed, and the answer
   is found again on a plane, with x to the east and y to the north:

   - a leg is the way it leads, and legs are laid end to end;
   - a bearing is read off the way from one place to another, and an angle
     off the ways to two places, by their scalar product;
   - a turn turns the way that is sailed;
   - lengths and areas on a map are those of a square, drawn at its scale.

   A bearing has to be printed with three figures. Each mistake is found again
   by doing what its description says. The mistakes listed are those due and
   no other, each far enough from the answer for WeBWorK and no two of one
   value. *)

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

let has part text =
  let n = String.length part in
  let rec from i = i + n <= String.length text && (String.sub text i n = part || from (i + 1)) in
  from 0

let say = Printf.sprintf
let fl = float_of_int
let strange kind = failwith ("the numbers of a " ^ kind ^ " question are not as expected")

(* ---- Ways on the plane --------------------------------------------------------- *)

let degree = Float.pi /. 180.0
let leg far bearing = (far *. sin (bearing *. degree), far *. cos (bearing *. degree))
let along (x, y) (dx, dy) = (x +. dx, y +. dy)
let back (dx, dy) = (-.dx, -.dy)
let long (dx, dy) = hypot dx dy
let from (x, y) (x', y') = (x' -. x, y' -. y)

let bearing (dx, dy) =
  let b = atan2 dx dy /. degree in
  if b < -1e-9 then b +. 360.0 else b

let angle (ax, ay) (bx, by) = acos (Float.max (-1.0) (Float.min 1.0 (((ax *. bx) +. (ay *. by)) /. (hypot ax ay *. hypot bx by)))) /. degree

(* The way sailed, turned clockwise. *)
let turned by (dx, dy) =
  let c = cos (by *. degree) and s = sin (by *. degree) in
  ((dx *. c) +. (dy *. s), (dy *. c) -. (dx *. s))

let start = (0.0, 0.0)
let three b = within "bearing" 0 359 b; say "[`%03d^\\circ`]" b
let printed_already found list = if List.exists (fun n -> close found (fl n)) list then failwith "the answer is a number printed"
let scale_known n = if not (List.mem n [ 20000; 25000; 40000; 50000; 250000 ]) then failwith "a scale that is not expected"

let expected kind p =
  match (kind, numbers p) with
  | "bearing_back", [ b ] ->
      let there = leg 1.0 (fl b) in
      ( say "Bearings are measured clockwise from north. The bearing of [`B`] from [`A`] is %s. Find the bearing of [`A`] from [`B`], in degrees." (three b),
        bearing (from there start),
        [ ("taken_from_360", Some (bearing (let x, y = there in (-.x, y)))); ("taken_from_180", if b < 180 then Some (180.0 -. fl b) else None) ] )
  | "bearing_after_turn", [ b; by ] ->
      within "turn" 10 170 by;
      let to_right = has "to the right" p in
      let clockwise = if to_right then fl by else -.fl by in
      let found = bearing (turned clockwise (leg 1.0 (fl b))) in
      let sum = fl b +. clockwise in
      printed_already found [ by ];
      ( say "Bearings are measured clockwise from north. A ship sails on a bearing of %s and turns [`%d^\\circ`] to the %s. Find its new bearing, in degrees." (three b) by (if to_right then "right" else "left"),
        found,
        [ ("other_side", Some (bearing (turned (-.clockwise) (leg 1.0 (fl b))))); ("full_turn_kept", if sum > 0.0 && sum < 360.0 then None else Some sum) ] )
  | "distance_from_map", [ 1; many; apart ] ->
      scale_known many;
      within "length" 2 30 apart;
      ( say "A map has the scale [`1 : %d`]. Two villages are [`%d`] centimetres apart on the map. How many kilometres apart are they?" many apart,
        (* centimetres on the ground, then metres, then kilometres *)
        fl (apart * many) /. 100.0 /. 1000.0,
        [ ("centimetres_as_metres", Some (fl (apart * many) /. 1000.0)) ] )
  | "length_on_map", [ 1; many; apart ] ->
      scale_known many;
      let centimetres = fl apart *. 1000.0 *. 100.0 in
      let found = centimetres /. fl many in
      if found < 1.999 || found > 30.001 then failwith "a length out of range";
      ( say "A map has the scale [`1 : %d`]. Two villages are [`%d`] kilometres apart. How many centimetres apart are they on the map?" many apart,
        found,
        [ ("centimetres_as_metres", Some (fl apart *. 1000.0 /. fl many)) ] )
  | "angle_between", [ a; b; 180 ] ->
      let found = angle (leg 1.0 (fl a)) (leg 1.0 (fl b)) in
      if found < 9.999 || found > 170.001 then failwith "an angle out of range";
      printed_already found [ a; b ];
      ( say
          "Bearings are measured clockwise from north. From a tower [`T`] the bearing of a church [`A`] is %s and that of a windmill [`B`] is %s. Find the angle [`ATB`], in degrees. It is less than [`180^\\circ`]."
          (three a) (three b),
        found,
        [ ("long_way_round", Some (360.0 -. found)) ] )
  | ("way_north" | "way_east"), [ far; 0; 90; over; under ] ->
      let north = kind = "way_north" in
      if not (List.mem under [ 5; 13; 17; 25 ]) then failwith "a triangle that is not one of the four";
      within "flight" 1 12 (far / under);
      let part = fl over /. fl under in
      let east_way, north_way = leg (fl far) ((if north then asin part else acos part) /. degree) in
      let found, other = if north then (north_way, east_way) else (east_way, north_way) in
      ( say
          "Bearings are measured clockwise from north. An aircraft flies [`%d`] kilometres on a bearing [`\\theta`] between [`0^\\circ`] and [`90^\\circ`], with [`%s \\theta = \\frac{%d}{%d}`]. How many kilometres further %s is it then?"
          far
          (if north then "\\sin" else "\\cos")
          over under
          (if north then "north" else "east"),
        found,
        [ ("north_and_east", Some other) ] )
  | "two_legs", [ a; first; b; second ] ->
      let place = along (leg (fl a) (fl first)) (leg (fl b) (fl second)) in
      let found = long place in
      if not (close found (Float.round found)) then failwith "the distance is not whole";
      printed_already found [ a; b; first; second ];
      ( say "Bearings are measured clockwise from north. A ship sails [`%d`] kilometres on a bearing of %s and then [`%d`] kilometres on a bearing of %s. How many kilometres is it from where it started?" a (three first) b
          (three second),
        found,
        [ ("distances_added", Some (long (along (leg (fl a) (fl first)) (leg (fl b) (fl first))))); ("root_forgotten", Some (found *. found)) ] )
  | "area_from_map", [ 1; many; area ] ->
      scale_known many;
      within "area" 2 60 area;
      (* a square of that area, its side brought to the ground *)
      let kilometres centimetres = centimetres *. fl many /. 100.0 /. 1000.0 in
      let side = kilometres (sqrt (fl area)) in
      ( say "A map has the scale [`1 : %d`]. A lake covers [`%d`] square centimetres of the map. What is its area, in square kilometres?" many area,
        side *. side,
        [ ("scale_not_squared", Some (kilometres (fl area))) ] )
  | "angle_at_corner", [ first; second; 180 ] ->
      let b = leg 1.0 (fl first) in
      let c = along b (leg 1.0 (fl second)) in
      let found = angle (from b start) (from b c) in
      if found < 9.999 || found > 170.001 then failwith "an angle out of range";
      printed_already found [ first; second ];
      ( say
          "Bearings are measured clockwise from north. A path leads from [`A`] to [`B`] on a bearing of %s and from [`B`] on to [`C`] on a bearing of %s. Find the angle [`ABC`], in degrees. It is less than [`180^\\circ`]."
          (three first) (three second),
        found,
        [ ("turn_given", Some (angle (leg 1.0 (fl first)) (leg 1.0 (fl second)))); ("long_way_round", Some (360.0 -. found)) ] )
  | "way_home", [ a; first; a'; second ] when a = a' ->
      within "leg" 2 30 a;
      let corner = leg (fl a) (fl first) in
      let place = along corner (leg (fl a) (fl second)) in
      let found = bearing (from place start) in
      printed_already found [ a; first; second ];
      ( say
          "Bearings are measured clockwise from north. A ship sails [`%d`] kilometres on a bearing of %s and then another [`%d`] kilometres on a bearing of %s. On what bearing, in degrees, must it sail to go straight back to where it started?"
          a (three first) a (three second),
        found,
        [ ("way_out_given", Some (bearing place)); ("last_leg_reversed", Some (bearing (back (leg 1.0 (fl second))))) ] )
  | "two_ships", [ u; first; v; second; hours ] ->
      within "hours" 2 5 hours;
      let after t = from (leg (fl u *. t) (fl first)) (leg (fl v *. t) (fl second)) in
      let found = long (after (fl hours)) in
      if not (close found (Float.round found)) then failwith "the distance is not whole";
      printed_already found [ first; second; u; v; hours ];
      ( say
          "Bearings are measured clockwise from north. Two ships leave a port together. One sails at [`%d`] kilometres per hour on a bearing of %s, the other at [`%d`] kilometres per hour on a bearing of %s. How many kilometres apart are they after [`%d`] hours?"
          u (three first) v (three second) hours,
        found,
        [ ("distances_added", Some (fl ((u + v) * hours))); ("time_forgotten", Some (long (after 1.0))) ] )
  | _ -> strange kind

let declared =
  [ ("taken_from_360", "takes the bearing away from 360 degrees");
    ("taken_from_180", "takes the bearing away from 180 degrees, where it is to be added");
    ("other_side", "turns to the other side");
    ("full_turn_kept", "leaves the full turn in, or a bearing below 0");
    ("centimetres_as_metres", "takes 1000 centimetres for a kilometre, as if they were metres");
    ("long_way_round", "gives the angle the long way round");
    ("north_and_east", "gives the way north for the way east, or the other way round");
    ("distances_added", "adds the two distances, as if they lay on one line");
    ("root_forgotten", "does not take the root");
    ("scale_not_squared", "uses the scale of a length for an area");
    ("turn_given", "gives the turn, not the angle between the two legs");
    ("way_out_given", "gives the bearing from the start, not the one back to it");
    ("last_leg_reversed", "goes back along the last leg");
    ("time_forgotten", "leaves out the time") ]

(* Each kind, its price and the mistakes that bear on it. *)
let kinds =
  [ ("bearing_back", 1, [ "taken_from_360"; "taken_from_180" ]);
    ("bearing_after_turn", 1, [ "other_side"; "full_turn_kept" ]);
    ("distance_from_map", 1, [ "centimetres_as_metres" ]);
    ("length_on_map", 1, [ "centimetres_as_metres" ]);
    ("angle_between", 2, [ "long_way_round" ]);
    ("way_north", 2, [ "north_and_east" ]);
    ("way_east", 2, [ "north_and_east" ]);
    ("two_legs", 2, [ "distances_added"; "root_forgotten" ]);
    ("area_from_map", 2, [ "scale_not_squared" ]);
    ("angle_at_corner", 3, [ "turn_given"; "long_way_round" ]);
    ("way_home", 3, [ "way_out_given"; "last_leg_reversed" ]);
    ("two_ships", 3, [ "distances_added"; "time_forgotten" ]) ]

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
  known "due east" (close (bearing (3.0, 0.0)) 90.0 && close (bearing (-3.0, 0.0)) 270.0);
  known "a turn to the right" (close (bearing (turned 90.0 (leg 1.0 45.0))) 135.0);
  known "an angle" (close (angle (1.0, 0.0) (0.0, 2.0)) 90.0);
  known "three figures" (three 7 = "[`007^\\circ`]");
  let base = load_file "bearings.rhm" in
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
  if !failures = 0 then print_endline "Rhema bearings tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d bearings test(s) failed." !failures);
    exit 1
  end
