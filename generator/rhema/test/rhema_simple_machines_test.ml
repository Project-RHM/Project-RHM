(* Independent checks for simple_machines.rhm. Nothing here uses the
   grammar's formulas. The numbers are read back from the printed question,
   the sentence is written again from them and must be the very one printed,
   and the answer is found again from the work that is done:

   - gears that touch move the same number of teeth past the place where they
     touch, and gears on one shaft turn together;
   - a tackle, a winch and a ramp are moved a little way; a force is searched
     for, by halving, as the one that puts in the work that comes out, with
     what is lost on the way.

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

let range first last = List.init (last - first + 1) (fun n -> first + n)
let total list = List.fold_left ( +. ) 0.0 list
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

(* ---- Work ---------------------------------------------------------------------- *)

(* The force that does so much work on a way. *)
let force_for work way =
  let rec go low high n =
    let middle = (low +. high) /. 2.0 in
    if n = 0 then middle else if middle *. way > work then go low middle (n - 1) else go middle high (n - 1)
  in
  go 0.0 1e9 200

(* How far a gear turns when one that it touches turns so far. *)
let driven turned own other = turned *. fl own /. fl other

let around = 2.0 *. Float.pi
let metres = function 1 -> "metre" | _ -> "metres"
let printed_already found list = if List.exists (fun n -> close found (fl n)) list then failwith "the answer is a number printed"
let per_cent part whole = 100.0 *. part /. whole

let expected kind p =
  match (kind, numbers p) with
  | "speed_of_gear", [ a; turns; b ] ->
      List.iter (within "teeth" 10 60) [ a; b ];
      within "turns" 30 600 turns;
      let found = driven (fl turns) a b in
      printed_already found [ a; b; turns ];
      ( say "A gear with [`%d`] teeth turns [`%d`] times a minute and drives a gear with [`%d`] teeth. How many times a minute does the second gear turn?" a turns b,
        found,
        [ ("ratio_inverted", Some (driven (fl turns) b a)) ] )
  | "force_of_tackle", [ ropes; load ] ->
      within "ropes" 2 6 ropes;
      within "load" 100 900 load;
      (* the load goes up by 1, and every part of the rope gets shorter by 1 *)
      let found = force_for (fl load) (fl ropes) in
      printed_already found [ ropes; load ];
      ( say
          "The load of a tackle hangs on [`%d`] parts of one rope, which all pull alike. There is no friction. With what force, in newtons, must the end of the rope be pulled to hold a load that weighs [`%d`] newtons?"
          ropes load,
        found,
        [ ("ropes_multiplied", Some (fl (load * ropes))) ] )
  | "rope_of_tackle", [ ropes; up ] ->
      within "ropes" 2 6 ropes;
      within "height" 2 15 up;
      let found = total (List.map (fun _ -> fl up) (range 1 ropes)) in
      ( say
          "The load of a tackle hangs on [`%d`] parts of one rope, which all pull alike. There is no friction. How many metres of rope must be pulled in to lift the load by [`%d`] %s?"
          ropes up (metres up),
        found,
        [ ("ropes_divided", Some (fl up /. fl ropes)) ] )
  | "force_on_crank", [ load; drum; crank ] ->
      within "load" 100 900 load;
      within "drum" 4 15 drum;
      within "crank" 20 60 crank;
      (* one turn *)
      let found = force_for (fl load *. around *. fl drum) (around *. fl crank) in
      printed_already found [ load; drum; crank ];
      ( say
          "A rope that carries a load of [`%d`] newtons is wound on a drum with a radius of [`%d`] centimetres. The drum is turned by a crank [`%d`] centimetres long. There is no friction. With what force, in newtons, must the end of the crank be pushed to hold the load?"
          load drum crank,
        found,
        [ ("ratio_inverted", Some (force_for (fl load *. around *. fl crank) (around *. fl drum))) ] )
  | "efficiency", [ used; of_use ] ->
      within "work" 100 1800 used;
      let found = per_cent (fl of_use) (fl used) in
      if found < 24.9 || found > 95.1 then failwith "a strange efficiency";
      printed_already found [ used; of_use ];
      ( say "To lift a load a machine is given [`%d`] joules of work, and the load gains [`%d`] joules of energy. Find the efficiency of the machine, as a percentage." used of_use,
        found,
        [ ("lost_share", Some (per_cent (fl (used - of_use)) (fl used))); ("ratio_inverted", Some (per_cent (fl used) (fl of_use))) ] )
  | "speed_of_gear_train", [ a; turns; b; c; d ] ->
      List.iter (within "small gear" 10 24) [ a; c ];
      List.iter (within "large gear" 30 60) [ b; d ];
      let second = driven (fl turns) a b in
      let found = driven second c d in
      printed_already found [ a; b; c; d; turns ];
      ( say
          "A gear with [`%d`] teeth turns [`%d`] times a minute and drives a gear with [`%d`] teeth. On the shaft of the second gear sits a third one with [`%d`] teeth, which drives a fourth one with [`%d`] teeth. How many times a minute does the fourth gear turn?"
          a turns b c d,
        found,
        [ ("second_pair_forgotten", Some second); ("ratio_inverted", Some (driven (driven (fl turns) b a) d c)) ] )
  | "force_of_worn_tackle", [ ropes; percent; load ] ->
      within "ropes" 2 6 ropes;
      within "efficiency" 55 95 percent;
      within "load" 100 900 load;
      let kept = fl percent /. 100.0 in
      (* only a part of the work put in lifts the load *)
      let found = force_for (fl load) (fl ropes *. kept) in
      printed_already found [ ropes; percent; load ];
      ( say
          "The load of a tackle hangs on [`%d`] parts of one rope. The tackle has an efficiency of [`%d`] per cent. With what force, in newtons, must the end of the rope be pulled to lift a load that weighs [`%d`] newtons?"
          ropes percent load,
        found,
        [ ("efficiency_forgotten", Some (force_for (fl load) (fl ropes))); ("efficiency_multiplied", Some (force_for (fl load *. kept) (fl ropes))) ] )
  | "efficiency_of_ramp", [ load; far; up; pull ] ->
      within "load" 100 800 load;
      within "length" 3 12 far;
      within "height" 1 (far / 2) up;
      let found = per_cent (fl (load * up)) (fl (pull * far)) in
      if found < 39.9 || found > 95.1 then failwith "a strange efficiency";
      ( say
          "A box that weighs [`%d`] newtons is pulled up a ramp [`%d`] metres long to a height of [`%d`] %s. The pull along the ramp is [`%d`] newtons. Find the efficiency of the ramp, as a percentage."
          load far up (metres up) pull,
        found,
        [ ("lost_share", Some (per_cent (fl ((pull * far) - (load * up))) (fl (pull * far)))); ("forces_compared", Some (per_cent (fl load) (fl pull))) ] )
  | "crank_of_geared_winch", [ load; drum; large; small; crank ] ->
      within "load" 200 2000 load;
      within "drum" 4 15 drum;
      within "crank" 20 60 crank;
      within "small gear" 10 24 small;
      within "large gear" 30 72 large;
      (* one turn of the crank, and as much of the drum as the gears make it *)
      let push drum_turns = force_for (fl load *. drum_turns *. around *. fl drum) (around *. fl crank) in
      let found = push (driven 1.0 small large) in
      printed_already found [ load; drum; large; small; crank ];
      ( say
          "A rope that carries a load of [`%d`] newtons is wound on a drum with a radius of [`%d`] centimetres. On the shaft of the drum sits a gear with [`%d`] teeth, which is driven by a gear with [`%d`] teeth on the shaft of a crank [`%d`] centimetres long. There is no friction. With what force, in newtons, must the end of the crank be pushed to hold the load?"
          load drum large small crank,
        found,
        [ ("gears_forgotten", Some (push 1.0)); ("gears_wrong_way", Some (push (driven 1.0 large small))) ] )
  | "friction_on_ramp", [ far; base; load; pull ] ->
      if not (List.mem far [ 5; 13; 17; 25 ]) then failwith "a triangle that is not one of the four";
      let height = sqrt (fl ((far * far) - (base * base))) in
      if not (close height (Float.round height)) then failwith "the height is not whole";
      (* the work of the pull that does not lift the box, over the whole ramp *)
      let lost lift = ((fl pull *. fl far) -. (fl load *. lift)) /. fl far in
      let found = lost height in
      if found < 9.9 || found > 300.1 then failwith "a strange friction";
      printed_already found [ far; base; load; pull ];
      let mistaken = lost (fl base) in
      ( say
          "A ramp is [`%d`] metres long, and its base is [`%d`] metres long on level ground. A box that weighs [`%d`] newtons is pulled up the ramp at a steady speed by a force of [`%d`] newtons along it. Find the force of friction on the box, in newtons."
          far base load pull,
        found,
        [ ("friction_added", Some (lost (-.height))); ("base_for_height", if mistaken > 1e-6 then Some mistaken else None) ] )
  | "time_to_lift", [ power; one; two; mass; up; 10 ] ->
      within "power" 100 2000 power;
      List.iter (within "efficiency" 50 95) [ one; two ];
      within "mass" 20 400 mass;
      within "height" 3 30 up;
      let work = 10.0 *. fl mass *. fl up in
      (* what comes out of the winch in a second *)
      let time work shares = work /. List.fold_left (fun power share -> power *. share /. 100.0) (fl power) shares in
      let found = time work [ fl one; fl two ] in
      printed_already found [ mass; up; one; two; power ];
      ( say
          "A motor that takes [`%d`] watts has an efficiency of [`%d`] per cent. It drives a winch with an efficiency of [`%d`] per cent, which lifts a load of [`%d`] kilograms by [`%d`] metres. How many seconds does this take? Take [`10`] metres per second squared for the strength of gravity."
          power one two mass up,
        found,
        [ ("efficiencies_averaged", Some (time work [ (fl one +. fl two) /. 2.0 ]));
          ("second_efficiency_forgotten", Some (time work [ fl one ]));
          ("mass_for_weight", Some (time (fl mass *. fl up) [ fl one; fl two ])) ] )
  | _ -> strange kind

let declared =
  [ ("ratio_inverted", "turns the ratio over");
    ("ropes_multiplied", "multiplies by the number of ropes, where it is to be divided");
    ("ropes_divided", "divides by the number of ropes, where it is to be multiplied");
    ("lost_share", "gives the share of the work that is lost");
    ("forces_compared", "compares the two forces, and leaves out how far they act");
    ("efficiency_forgotten", "leaves out the efficiency");
    ("efficiency_multiplied", "multiplies by the efficiency, where it is to be divided");
    ("second_pair_forgotten", "leaves out the second pair of gears");
    ("gears_forgotten", "leaves out the gears");
    ("gears_wrong_way", "lets the gears make the work harder, not easier");
    ("friction_added", "adds the pull of the weight, where it is to be taken away");
    ("base_for_height", "takes the base of the ramp for its height");
    ("efficiencies_averaged", "takes the mean of the two efficiencies, where they are to be multiplied");
    ("second_efficiency_forgotten", "leaves out the second efficiency");
    ("mass_for_weight", "takes the mass for the weight") ]

(* Each kind, its price and the mistakes that bear on it. *)
let kinds =
  [ ("speed_of_gear", 1, [ "ratio_inverted" ]);
    ("force_of_tackle", 1, [ "ropes_multiplied" ]);
    ("rope_of_tackle", 1, [ "ropes_divided" ]);
    ("force_on_crank", 1, [ "ratio_inverted" ]);
    ("efficiency", 1, [ "lost_share"; "ratio_inverted" ]);
    ("speed_of_gear_train", 2, [ "second_pair_forgotten"; "ratio_inverted" ]);
    ("force_of_worn_tackle", 2, [ "efficiency_forgotten"; "efficiency_multiplied" ]);
    ("efficiency_of_ramp", 2, [ "lost_share"; "forces_compared" ]);
    ("crank_of_geared_winch", 3, [ "gears_forgotten"; "gears_wrong_way" ]);
    ("friction_on_ramp", 3, [ "friction_added"; "base_for_height" ]);
    ("time_to_lift", 3, [ "efficiencies_averaged"; "second_efficiency_forgotten"; "mass_for_weight" ]) ]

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
  known "a force" (close (force_for 12.0 3.0) 4.0);
  known "a small gear that drives a large one" (close (driven 10.0 12 24) 5.0);
  let base = load_file "simple_machines.rhm" in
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
  if !failures = 0 then print_endline "Rhema simple-machine tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d simple-machine test(s) failed." !failures);
    exit 1
  end
