(* Independent checks for scheduling.rhm. Nothing here uses the grammar's
   formulas. The numbers are read back from the printed question, the sentence
   is written again from them and must be the very one printed, and the answer
   is found again by doing the jobs:

   - a processor is watched one millisecond after the other, with the jobs
     that have come and are not done standing in a line;
   - the shortest job first is the best of all the orders;
   - tasks that come again and again are counted up to the time at which both
     come together again;
   - every day of a project the tasks that can be started are started, and
     every minute a machine that is free takes the next job.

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

(* ---- One processor ------------------------------------------------------------- *)

(* Jobs given with the time at which they come and the time they need, done
   in that order: when each of them starts and ends, one step at a time. *)
let done_in_order jobs =
  let rec wait now come = if now < come then wait (now + 1) come else now in
  let rec run now left = if left = 0 then now else run (now + 1) (left - 1) in
  let rec go now = function
    | [] -> []
    | (come, need) :: rest ->
        let start = wait now come in
        let stop = run start need in
        (come, start, stop) :: go stop rest
  in
  go 0 jobs

let mean list = total (List.map fl list) /. fl (List.length list)
let waits jobs = List.map (fun (come, start, _) -> start - come) (done_in_order jobs)
let times_there jobs = List.map (fun (come, _, stop) -> stop - come) (done_in_order jobs)
let at_once = List.map (fun need -> (0, need))

let rec orders = function
  | [] -> [ [] ]
  | list -> List.concat (List.mapi (fun i x -> List.map (fun rest -> x :: rest) (orders (List.filteri (fun j _ -> j <> i) list))) list)

(* Jobs with names that take turns: the time at which each one ends. *)
let in_turns turn jobs =
  let rec go now ended = function
    | [] -> ended
    | (name, need) :: rest ->
        let rec run now left used = if left = 0 || used = turn then (now, left) else run (now + 1) (left - 1) (used + 1) in
        let now, left = run now need 0 in
        if left = 0 then go now ((name, now) :: ended) rest else go now ended (rest @ [ (name, left) ])
  in
  go 0 [] jobs

(* ---- Several at the same time -------------------------------------------------- *)

(* The days that tasks need, each with those that must be done before it. *)
let project tasks =
  let rec last now ended = if List.for_all (fun (_, t) -> t <= now) ended then now else last (now + 1) ended in
  let rec go now ended =
    let ready = List.filter (fun (name, _, before) -> (not (List.mem_assoc name ended)) && List.for_all (fun b -> match List.assoc_opt b ended with Some t -> t <= now | None -> false) before) tasks in
    let ended = List.map (fun (name, need, _) -> (name, now + need)) ready @ ended in
    if List.length ended = List.length tasks then last now ended else go (now + 1) ended
  in
  go 0 []

(* Two machines, minute by minute: the one that is free takes the next job. *)
let two_machines jobs =
  let rec go now one two jobs =
    match jobs with
    | need :: rest when one <= now -> go now (now + need) two rest
    | need :: rest when two <= now -> go now one (now + need) rest
    | [] when one <= now && two <= now -> now
    | _ -> go (now + 1) one two jobs
  in
  go 0 0 0 jobs

let printed_already found list = if List.exists (fun n -> close found (fl n)) list then failwith "the answer is a number printed"

let expected kind p =
  match (kind, numbers p) with
  | "mean_wait_in_order", [ a; b; c ] ->
      let needs = [ a; b; c ] in
      List.iter (within "time" 2 40) needs;
      let found = mean (waits (at_once needs)) in
      printed_already found needs;
      ( say
          "Three jobs come to a processor at the same time. They need [`%d`], [`%d`] and [`%d`] milliseconds, and they are done one after the other in this order. Find the mean time that a job waits before it is started, in milliseconds."
          a b c,
        found,
        [ ("run_time_counted", Some (mean (times_there (at_once needs)))); ("total_not_divided", Some (total (List.map fl (waits (at_once needs))))) ] )
  | "share_of_use", [ turn; switch ] ->
      within "turn" 4 60 turn;
      within "switch" 1 12 switch;
      (* one turn and the switch after it, a millisecond at a time *)
      let round = List.map (fun n -> n <= turn) (range 1 (turn + switch)) in
      let share test list = 100.0 *. fl (List.length (List.filter test list)) /. fl (List.length list) in
      ( say
          "A processor is shared by many jobs. Each one in its turn runs for [`%d`] milliseconds, and after each turn the switch to the next job takes [`%d`] millisecond%s. For what percentage of the time does the processor run jobs?"
          turn switch
          (if switch = 1 then "" else "s"),
        share Fun.id round,
        [ ("switch_share", Some (share not round)); ("switch_inside", Some (share (fun n -> n > switch) (range 1 turn))) ] )
  | "load_of_tasks", [ one; every; two; each ] ->
      List.iter (within "period" 20 100) [ every; each ];
      List.iter (within "time" 2 20) [ one; two ];
      (* up to the time at which both come together again *)
      let rec again n = if n mod every = 0 && n mod each = 0 then n else again (n + every) in
      let whole = again every in
      let busy = (one * List.length (List.filter (fun n -> n mod every = 0) (range 1 whole))) + (two * List.length (List.filter (fun n -> n mod each = 0) (range 1 whole))) in
      let found = 100.0 *. fl busy /. fl whole in
      if found > 100.0000001 then failwith "more work than time";
      printed_already found [ every; each ];
      ( say
          "A processor has two tasks that come again and again. One needs [`%d`] milliseconds in every [`%d`] milliseconds, and the other [`%d`] milliseconds in every [`%d`] milliseconds. For what percentage of the time is the processor busy?"
          one every two each,
        found,
        [ ("sums_divided", Some (100.0 *. fl (one + two) /. fl (every + each)));
          ("shares_averaged", Some (((100.0 *. fl one /. fl every) +. (100.0 *. fl two /. fl each)) /. 2.0)) ] )
  | "mean_wait_shortest_first", [ a; b; c; d ] ->
      let needs = [ a; b; c; d ] in
      List.iter (within "time" 2 30) needs;
      let best f = List.fold_left (fun low order -> Float.min low (mean (f (at_once order)))) infinity (orders needs) in
      let found = best waits in
      printed_already found needs;
      ( say
          "Four jobs come to a processor at the same time. They need [`%d`], [`%d`], [`%d`] and [`%d`] milliseconds, and the shortest is always done first. Find the mean time that a job waits before it is started, in milliseconds."
          a b c d,
        found,
        [ ("order_kept", Some (mean (waits (at_once needs)))); ("run_time_counted", Some (best times_there)) ] )
  | "mean_wait_arriving", [ 0; second; third; a; b; c ] ->
      if not (0 < second && second < third) then failwith "the jobs do not come one after the other";
      List.iter (within "time" 2 30) [ a; b; c ];
      let jobs = [ (0, a); (second, b); (third, c) ] in
      let found = mean (waits jobs) in
      printed_already found [ second; third; a; b; c ];
      ( say
          "Three jobs come to a processor at the times [`0`], [`%d`] and [`%d`], in milliseconds. They need [`%d`], [`%d`] and [`%d`] milliseconds, and they are done in the order in which they come. Find the mean time that a job waits before it is started, in milliseconds."
          second third a b c,
        found,
        [ ("arrivals_forgotten", Some (mean (waits (at_once [ a; b; c ])))); ("run_time_counted", Some (mean (times_there jobs))) ] )
  | "time_on_processors", [ whole; percent; n ] ->
      within "time" 20 600 whole;
      within "share" 50 95 percent;
      within "processors" 2 16 n;
      (* the program in a hundred pieces, those that can be shared going round *)
      let piece = fl whole /. 100.0 in
      let on_each pieces = piece *. fl pieces /. fl n in
      let found = total (List.map (fun k -> if k <= percent then piece /. fl n else piece) (range 1 100)) in
      printed_already found [ n; percent; whole ];
      ( say
          "A program takes [`%d`] seconds on one processor. A part of it, [`%d`] per cent of this time, can be shared equally among several processors, and the rest must be done by one alone. How many seconds does it take on [`%d`] processors?"
          whole percent n,
        found,
        [ ("serial_part_shared", Some (on_each 100)); ("serial_part_left_out", Some (on_each percent)) ] )
  | "end_in_turns", [ 0; a; b; c; turn ] ->
      let needs = [ a; b; c ] in
      List.iter (within "time" 1 16) needs;
      within "turn" 2 5 turn;
      let name = List.find (fun n -> has (say "does job [`%s`] end?" n) p) [ "A"; "B"; "C" ] in
      let jobs = List.combine [ "A"; "B"; "C" ] needs in
      let found = List.assoc name (in_turns turn jobs) in
      printed_already (fl found) needs;
      ( say
          "The jobs [`A`], [`B`] and [`C`] come to a processor at time [`0`], and need [`%d`], [`%d`] and [`%d`] millisecond%s. They take turns in the order [`A`], [`B`], [`C`], and again from [`A`]. In a turn a job runs for [`%d`] milliseconds, or less if it ends sooner, and then the next job that is not done runs at once. At what time, in milliseconds, does job [`%s`] end?"
          a b c
          (if c = 1 then "" else "s")
          turn name,
        fl found,
        [ ("run_to_end", Some (fl (List.assoc name (in_turns 1000 jobs)))); ("wait_given", Some (fl (found - List.assoc name jobs))) ] )
  | "time_of_project", [ a; b; c; d; e ] ->
      let needs = [ a; b; c; d; e ] in
      List.iter (within "time" 2 20) needs;
      let found = project [ ("A", a, []); ("B", b, []); ("C", c, [ "A" ]); ("D", d, [ "A"; "B" ]); ("E", e, [ "C"; "D" ]) ] in
      printed_already (fl found) needs;
      let ways = List.map (List.fold_left ( + ) 0) [ [ a; c; e ]; [ a; d; e ]; [ b; d; e ] ] in
      ( say
          "A project has five tasks. [`A`] takes [`%d`] days, [`B`] [`%d`], [`C`] [`%d`], [`D`] [`%d`] and [`E`] [`%d`] days. [`C`] can start when [`A`] is done, [`D`] when [`A`] and [`B`] are done, and [`E`] when [`C`] and [`D`] are done. Any number of tasks can be done at the same time. What is the least number of days for the whole project?"
          a b c d e,
        fl found,
        [ ("tasks_added", Some (total (List.map fl needs))); ("shortest_way", Some (fl (List.hd (List.sort compare ways)))) ] )
  | "end_on_two_machines", [ 0; a; b; c; d; e ] ->
      let needs = [ a; b; c; d; e ] in
      List.iter (within "time" 2 20) needs;
      let found = two_machines needs in
      printed_already (fl found) needs;
      let of_one odd = total (List.map fl (List.filteri (fun i _ -> (i mod 2 = 1) = odd) needs)) in
      ( say
          "Two machines are free at time [`0`]. Five jobs that need [`%d`], [`%d`], [`%d`], [`%d`] and [`%d`] minutes are started in this order, each one on the machine that is free first. After how many minutes are all the jobs done?"
          a b c d e,
        fl found,
        [ ("given_out_in_turn", Some (Float.max (of_one false) (of_one true))); ("work_halved", Some (total (List.map fl needs) /. 2.0)) ] )
  | _ -> strange kind

let declared =
  [ ("run_time_counted", "counts the time that the jobs run, not only the time that they wait");
    ("total_not_divided", "gives the total, and does not divide it by the number of jobs");
    ("switch_share", "gives the share of the time that the switches take");
    ("switch_inside", "takes the switch out of the turn, where it comes on top of it");
    ("sums_divided", "adds the times and the periods first, and then divides");
    ("shares_averaged", "takes the mean of the two shares, where they are to be added");
    ("order_kept", "does the jobs in the order in which they are given");
    ("arrivals_forgotten", "works as if all the jobs came at time 0");
    ("serial_part_shared", "shares out the whole program, the part too that one processor must do");
    ("serial_part_left_out", "leaves out the part that one processor must do");
    ("run_to_end", "lets every job run to its end once it is started");
    ("wait_given", "gives the time that the job waits, not the time at which it ends");
    ("tasks_added", "adds up all the tasks, as if none could be done beside another");
    ("shortest_way", "takes the shortest way through the tasks, not the longest");
    ("given_out_in_turn", "gives the jobs to the two machines in turn");
    ("work_halved", "shares the work equally, as if a job could be split") ]

(* Each kind, its price and the mistakes that bear on it. *)
let kinds =
  [ ("mean_wait_in_order", 1, [ "run_time_counted"; "total_not_divided" ]);
    ("share_of_use", 1, [ "switch_share"; "switch_inside" ]);
    ("load_of_tasks", 1, [ "sums_divided"; "shares_averaged" ]);
    ("mean_wait_shortest_first", 2, [ "order_kept"; "run_time_counted" ]);
    ("mean_wait_arriving", 2, [ "arrivals_forgotten"; "run_time_counted" ]);
    ("time_on_processors", 2, [ "serial_part_shared"; "serial_part_left_out" ]);
    ("end_in_turns", 3, [ "run_to_end"; "wait_given" ]);
    ("time_of_project", 3, [ "tasks_added"; "shortest_way" ]);
    ("end_on_two_machines", 3, [ "given_out_in_turn"; "work_halved" ]) ]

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
  known "a job that comes late" (done_in_order [ (0, 2); (5, 1) ] = [ (0, 0, 2); (5, 5, 6) ]);
  known "turns" (List.sort compare (in_turns 2 [ ("A", 3); ("B", 2) ]) = [ ("A", 5); ("B", 4) ]);
  known "the orders of three" (List.length (orders [ 1; 2; 3 ]) = 6);
  known "two machines" (two_machines [ 3; 1; 1; 4 ] = 6);
  known "a project" (project [ ("A", 2, []); ("B", 3, []); ("C", 1, [ "A"; "B" ]) ] = 4);
  let base = load_file "scheduling.rhm" in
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
  if !failures = 0 then print_endline "Rhema scheduling tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d scheduling test(s) failed." !failures);
    exit 1
  end
