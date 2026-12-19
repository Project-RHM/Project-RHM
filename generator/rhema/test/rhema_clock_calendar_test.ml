(* Independent checks for clock_calendar.rhm. Nothing here uses the grammar's
   formulas. The numbers are read back from the printed question, the sentence
   is written again from them and must be the very one printed, and the answer
   is found again by letting time pass:

   - a stretch of time is walked a minute at a time on a clock that goes from
     23:59 to 00:00; the hands of a clock are moved on from 12:00 a minute at
     a time; a clock that is out gets its seconds hour by hour;
   - a date is found by walking a calendar of 365 days a day at a time, and
     the day of the week goes round with it; leap years are looked at one by
     one;
   - the times of a flight are both put on the clock of the first city.

   Each mistake is found again by doing what its description says. Besides
   the answers: the mistakes listed are those due and no other, described in
   the words declared, each far enough from the right answer for WeBWorK and no
   two of one value, which is also looked at on every combination of numbers
   of every form; each kind comes up at its price alone, each mistake at each
   kind it bears on, and each date of the year in some question; and a budget
   outside 1..3 gives no question.

   Angles and answers are counted in halves, so that all are whole. *)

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

(* Numbers that a form promises not to be asked with. *)
exception Turned_away

(* ---- Clocks ------------------------------------------------------------------ *)

type time = { hour : int; minute : int }

let next t =
  if t.minute < 59 then { t with minute = t.minute + 1 } else { hour = (if t.hour = 23 then 0 else t.hour + 1); minute = 0 }

(* What a working gives, kept so that it is done once for the same thing. *)
let remembered work =
  let known = Hashtbl.create 1024 in
  fun thing ->
    match Hashtbl.find_opt known thing with
    | Some found -> found
    | None ->
        let found = work thing in
        Hashtbl.add known thing found;
        found

(* The minutes until a clock that shows one time first shows another. *)
let walked =
  remembered (fun (from, until) ->
      let rec walk t passed = if t = until then passed else walk (next t) (passed + 1) in
      walk from 0)

let minutes_until from until = walked (from, until)

let later_the_same_day a b = minutes_until { hour = 0; minute = 0 } a < minutes_until { hour = 0; minute = 0 } b

(* The clock put forward (or, for a negative number, back) by whole hours. *)
let rec put_forward hours t =
  if hours = 0 then t
  else if hours > 0 then put_forward (hours - 1) { t with hour = (t.hour + 1) mod 24 }
  else put_forward (hours + 1) { t with hour = (t.hour + 23) mod 24 }

(* A time read as if an hour had 100 minutes. *)
let in_hundreds t = int_of_string (Printf.sprintf "%d%02d" t.hour t.minute)

(* The hour hand and the minute hand, in half degrees from 12, after so many
   minutes from 12:00. *)
let hands_after minutes = List.fold_left (fun (h, m) _ -> ((h + 1) mod 720, (m + 12) mod 720)) (0, 0) (range 1 minutes)

(* The two angles between hands, the smaller first. *)
let angles (h, m) =
  let one = (h - m + 720) mod 720 in
  (min one (720 - one), max one (720 - one))

(* ---- Calendars --------------------------------------------------------------- *)

let months =
  [ "January"; "February"; "March"; "April"; "May"; "June"; "July"; "August"; "September"; "October"; "November"; "December" ]

(* Thirty days hath September, April, June and November. *)
let length = function "September" | "April" | "June" | "November" -> 30 | "February" -> 28 | _ -> 31
let year_of_days = List.concat_map (fun month -> List.map (fun day -> (month, day)) (range 1 (length month))) months

let place_in thing list =
  let rec look n = function [] -> raise Turned_away | one :: rest -> if one = thing then n else look (n + 1) rest in
  look 0 list

let day_of_year = remembered (fun date -> place_in date year_of_days)

(* The days walked from one date to a later one. *)
let days_to first second =
  let passed = day_of_year second - day_of_year first in
  if fst first = fst second || passed <= 0 then raise Turned_away;
  passed

(* The same where every month has 30 days: each month between adds 30. *)
let days_to_by_thirties (m1, d1) (m2, d2) =
  let rec walk month days = if List.nth months month = m2 then days else walk (month + 1) (days + 30) in
  walk (place_in m1 months) 0 + d2 - d1

let week = [ "Monday"; "Tuesday"; "Wednesday"; "Thursday"; "Friday"; "Saturday"; "Sunday" ]

let rec weekday_after name days =
  if days = 0 then 1 + place_in name week
  else
    let following = match name with "Sunday" -> "Monday" | _ -> List.nth week (1 + place_in name week) in
    weekday_after following (days - 1)

let divides d y = y mod d = 0

(* ---- What each question comes to ------------------------------------------------ *)

(* The right answer and what each mistake makes of it, in halves; None where
   the grammar says that a mistake is not listed. *)

let same_day a b =
  if not (later_the_same_day a b) || minutes_until a b < 60 then raise Turned_away;
  (2 * minutes_until a b, [ ("hundred_minutes", Some (2 * (in_hundreds b - in_hundreds a))) ])

let turn minute_hand minutes =
  let each = List.fold_left (fun (h, m) _ -> (h + 1, m + 12)) (0, 0) (range 1 minutes) in
  let hour_hand, long_hand = each in
  if minute_hand then (long_hand, [ ("other_hand", Some hour_hand) ]) else (hour_hand, [ ("other_hand", Some long_hand) ])

let overnight a b =
  if a.hour < 18 || b.hour > 11 then raise Turned_away;
  let hundreds = 2400 - in_hundreds a + in_hundreds b and no_midnight = minutes_until b a in
  if hundreds = no_midnight then raise Turned_away;
  (2 * minutes_until a b, [ ("hundred_minutes", Some (2 * hundreds)); ("midnight_forgotten", Some (2 * no_midnight)) ])

let days_between first second =
  let passed = days_to first second and thirties = days_to_by_thirties first second in
  if passed = snd first || passed = snd second then raise Turned_away;
  ( 2 * passed,
    [ ("thirty_day_months", Some (2 * thirties)); ("both_ends_counted", if thirties = passed + 1 then None else Some (2 * (passed + 1))) ] )

let drift seconds days =
  let out hours_a_day = List.fold_left (fun sum _ -> sum + seconds) 0 (range 1 (hours_a_day * days)) in
  let in_minutes s = if s mod 30 = 0 then s / 30 else failwith "not a whole number of half minutes" in
  (in_minutes (out 24), [ ("twelve_hour_day", Some (in_minutes (out 12))); ("seconds_kept", Some (2 * out 24)) ])

let leap_years first last =
  let years = range first last in
  if not (List.exists (divides 100) years) then raise Turned_away;
  let count rule = 2 * List.length (List.filter rule years) in
  ( count (fun y -> if divides 100 y then divides 400 y else divides 4 y),
    [ ("every_fourth_year", Some (count (divides 4))); ("four_hundred_forgotten", Some (count (fun y -> divides 4 y && not (divides 100 y)))) ] )

let hands hour minute =
  let h, m = hands_after ((60 * (hour mod 12)) + minute) in
  let smaller, larger = angles (h, m) in
  if smaller = 0 || smaller = larger then failwith "the hands are in one line";
  let still, _ = angles (fst (hands_after (60 * (hour mod 12))), m) in
  (smaller, [ ("hour_hand_still", Some still); ("larger_angle_given", Some larger) ])

let flight leaving landing hours =
  if not (later_the_same_day leaving landing) then raise Turned_away;
  let by_first_clock = minutes_until leaving (put_forward (-hours) landing) in
  let by_the_clocks = minutes_until leaving landing in
  (* the wrong way round, the clocks' difference is put on once more *)
  let wrong_way = by_the_clocks + (60 * hours) in
  ( 2 * by_first_clock,
    [ ("zone_forgotten", Some (2 * by_the_clocks)); ("zone_reversed", if wrong_way > 0 then Some (2 * wrong_way) else None) ] )

let day_of_week name first second =
  let passed = days_to first second in
  if divides 7 passed then raise Turned_away;
  let thirties = weekday_after name (days_to_by_thirties first second) and early = weekday_after name (passed - 1) in
  ( 2 * weekday_after name passed,
    [ ("thirty_day_months", Some (2 * thirties)); ("first_day_counted", if thirties = early then None else Some (2 * early)) ] )

(* ---- Reading a question ------------------------------------------------------- *)

let shown t = Printf.sprintf "%02d:%02d" t.hour t.minute
let at hour minute = if hour > 23 || minute > 59 || minute mod 5 <> 0 then failwith "not a time in steps of 5 minutes" else { hour; minute }
let scan = Scanf.sscanf

(* The dates that questions name. *)
let dates_met = Hashtbl.create 400

(* The sentence written again from what was read, with what it comes to. *)
let expected kind p =
  let sentence, found =
    match kind with
    | "same_day" ->
        scan p "A train leaves at %2u:%2u and arrives at %2u:%2u" (fun a b c d ->
            let a = at a b and b = at c d in
            (Printf.sprintf "A train leaves at %s and arrives at %s on the same day. How many minutes does the journey take?" (shown a) (shown b), same_day a b))
    | "overnight" ->
        scan p "A ship leaves at %2u:%2u and arrives at %2u:%2u" (fun a b c d ->
            let a = at a b and b = at c d in
            (Printf.sprintf "A ship leaves at %s and arrives at %s on the next day. How many minutes does the voyage take?" (shown a) (shown b), overnight a b))
    | "minute_hand_turn" | "hour_hand_turn" ->
        scan p "Through how many degrees does the %s hand of a clock turn in [`%u`]" (fun hand n ->
            if n < 2 || n > 59 then failwith "minutes out of range";
            let minute_hand = kind = "minute_hand_turn" in
            if hand <> if minute_hand then "minute" else "hour" then failwith "the other hand is named";
            (Printf.sprintf "Through how many degrees does the %s hand of a clock turn in [`%d`] minutes?" hand n, turn minute_hand n))
    | "days_between" ->
        scan p "In a year that is not a leap year, how many days after %u %s is %u %[A-Za-z]" (fun d1 m1 d2 m2 ->
            ( Printf.sprintf "In a year that is not a leap year, how many days after %d %s is %d %s?" d1 m1 d2 m2,
              let found = days_between (m1, d1) (m2, d2) in
              List.iter (fun date -> Hashtbl.replace dates_met date ()) [ (m1, d1); (m2, d2) ];
              found ))
    | "clock_fast" | "clock_slow" ->
        scan p "A clock %s [`%u`] seconds every hour. It is set right and then left for [`%u`]" (fun _ seconds days ->
            let verb, way = if kind = "clock_fast" then ("gains", "fast") else ("loses", "slow") in
            if seconds < 5 || seconds > 55 || seconds mod 5 <> 0 || days < 2 || days > 9 then failwith "numbers out of range";
            ( Printf.sprintf "A clock %s [`%d`] seconds every hour. It is set right and then left for [`%d`] days. How many minutes %s is it then?" verb seconds days way,
              drift seconds days ))
    | "leap_years" ->
        scan p "How many leap years are there from %u to %u" (fun first last ->
            if first < 1801 || first > 2000 || last - first < 20 || last - first > 250 then failwith "years out of range";
            (Printf.sprintf "How many leap years are there from %d to %d, counting both of these years if they are leap years?" first last, leap_years first last))
    | "angle_between_hands" ->
        scan p "Find the smaller angle between the hour hand and the minute hand of a clock at %u:%2u" (fun hour minute ->
            if hour < 1 || hour > 12 || minute < 2 || minute > 58 || minute mod 2 <> 0 then failwith "a time out of range";
            (Printf.sprintf "Find the smaller angle between the hour hand and the minute hand of a clock at %d:%02d, in degrees." hour minute, hands hour minute))
    | "flight_to_later_clock" | "flight_to_earlier_clock" ->
        scan p
          "A plane leaves one city at %2u:%2u and lands in another at %2u:%2u on the same day, each time by the clocks of that city. The clocks of the second city are [`%u`]"
          (fun a b c d hours ->
            let a = at a b and b = at c d and ahead = kind = "flight_to_later_clock" in
            if hours < 1 || hours > 9 then failwith "a difference out of range";
            ( Printf.sprintf
                "A plane leaves one city at %s and lands in another at %s on the same day, each time by the clocks of that city. The clocks of the second city are [`%d`] hour%s %s those of the first. How many minutes does the flight take?"
                (shown a) (shown b) hours
                (if hours = 1 then "" else "s")
                (if ahead then "ahead of" else "behind"),
              let right, slips = flight a b (if ahead then hours else -hours) in
              if right < 240 || right > 1680 then failwith "a flight out of range";
              (right, slips) ))
    | "day_of_week" ->
        scan p "In a year that is not a leap year, %u %s is a %[A-Za-z]. Which day of the week is %u %s" (fun d1 m1 name d2 m2 ->
            ( Printf.sprintf
                "In a year that is not a leap year, %d %s is a %s. Which day of the week is %d %s of that year? Give its number, counting Monday as [`1`], Tuesday as [`2`], and so on up to Sunday as [`7`]."
                d1 m1 name d2 m2,
              let found = day_of_week name (m1, d1) (m2, d2) in
              List.iter (fun date -> Hashtbl.replace dates_met date ()) [ (m1, d1); (m2, d2) ];
              found ))
    | other -> failwith ("a kind this file does not know: " ^ other)
  in
  if sentence <> p then failwith "the wording is not the expected one";
  found

(* A mistake that comes to the right answer is not listed. *)
let due (right, slips) = List.filter_map (fun (name, slip) -> match slip with Some s when s <> right -> Some (name, s) | _ -> None) slips

(* Far enough apart for WeBWorK: a whole answer is graded to 0.2% below 1000
   and any other to 1%. *)
let told_apart right slip =
  let gap = float_of_int (abs (slip - right)) and size = float_of_int (abs right) in
  if right mod 2 = 0 then right >= 2000 || gap > 0.002 *. size else gap > 0.01 *. size

let sound where (right, slips) =
  if right <= 0 then fail (where ^ ": the answer is not positive");
  let listed = due (right, slips) in
  List.iter (fun (name, slip) -> if not (told_apart right slip) then fail (Printf.sprintf "%s: %s is too near the answer" where name)) listed;
  let values = List.map snd listed in
  if List.length (List.sort_uniq compare values) <> List.length values then fail (where ^ ": two mistakes give one value")

(* ---- Every combination of numbers ------------------------------------------------- *)

let asked = Hashtbl.create 16

let tried kind work =
  match work () with
  | exception Turned_away -> ()
  | found ->
      Hashtbl.replace asked kind (1 + Option.value ~default:0 (Hashtbl.find_opt asked kind));
      sound kind found

let sweep () =
  let times = List.concat_map (fun hour -> List.map (fun n -> { hour; minute = 5 * n }) (range 0 11)) (range 0 23) in
  List.iter
    (fun a ->
      List.iter (fun b -> tried "same_day" (fun () -> same_day a b); tried "overnight" (fun () -> overnight a b)) times;
      List.iter
        (fun hours ->
          if hours <> 0 then
            List.iter
              (fun n ->
                (* the landing by the second clock, refused where its date is another *)
                let here = minutes_until { hour = 0; minute = 0 } a + (5 * n) + (60 * hours) in
                if here >= 0 && here < 1440 then
                  let b = { hour = here / 60; minute = here mod 60 } in
                  tried (if hours > 0 then "flight_to_later_clock" else "flight_to_earlier_clock") (fun () ->
                      let right, slips = flight a b hours in
                      if right <> 10 * n then fail "a flight does not take the minutes it was made with";
                      (right, slips)))
              (range 24 168))
        (range (-9) 9))
    times;
  List.iter (fun n -> tried "minute_hand_turn" (fun () -> turn true n); tried "hour_hand_turn" (fun () -> turn false n)) (range 2 59);
  List.iter
    (fun first ->
      List.iter
        (fun second ->
          tried "days_between" (fun () -> days_between first second);
          tried "day_of_week" (fun () -> day_of_week "Monday" first second))
        year_of_days)
    year_of_days;
  List.iter (fun s -> List.iter (fun d -> tried "clock_fast" (fun () -> drift (5 * s) d)) (range 2 9)) (range 1 11);
  List.iter (fun first -> List.iter (fun more -> tried "leap_years" (fun () -> leap_years first (first + more))) (range 20 250)) (range 1801 2000);
  List.iter (fun hour -> List.iter (fun n -> tried "angle_between_hands" (fun () -> hands hour (2 * n))) (range 1 29)) (range 1 12)

(* ---- The questions generated -------------------------------------------------------- *)

let declared =
  [ ("hundred_minutes", "reckons with the times as if an hour had 100 minutes");
    ("other_hand", "gives the angle that the other hand turns through");
    ("midnight_forgotten", "takes the earlier time of day from the later one, leaving out midnight");
    ("thirty_day_months", "gives every month 30 days");
    ("both_ends_counted", "counts the first day as well as the last");
    ("twelve_hour_day", "counts a day as 12 hours");
    ("seconds_kept", "leaves the answer in seconds");
    ("every_fourth_year", "counts every fourth year as a leap year, the years that end in 00 too");
    ("four_hundred_forgotten", "leaves out the year 2000, though it divides by 400");
    ("hour_hand_still", "leaves the hour hand at the hour, as if it did not move with the minutes");
    ("larger_angle_given", "gives the larger of the two angles between the hands");
    ("zone_forgotten", "leaves out the difference between the clocks of the two cities");
    ("zone_reversed", "uses the difference between the clocks the wrong way round");
    ("first_day_counted", "counts the first date as one of the days that pass") ]

(* Each kind, its price and the mistakes that bear on it. *)
let kinds =
  [ ("same_day", 1, [ "hundred_minutes" ]);
    ("minute_hand_turn", 1, [ "other_hand" ]);
    ("hour_hand_turn", 1, [ "other_hand" ]);
    ("overnight", 2, [ "hundred_minutes"; "midnight_forgotten" ]);
    ("days_between", 2, [ "thirty_day_months"; "both_ends_counted" ]);
    ("clock_fast", 2, [ "twelve_hour_day"; "seconds_kept" ]);
    ("clock_slow", 2, [ "twelve_hour_day"; "seconds_kept" ]);
    ("leap_years", 2, [ "every_fourth_year"; "four_hundred_forgotten" ]);
    ("angle_between_hands", 3, [ "hour_hand_still"; "larger_angle_given" ]);
    ("flight_to_later_clock", 3, [ "zone_forgotten"; "zone_reversed" ]);
    ("flight_to_earlier_clock", 3, [ "zone_forgotten"; "zone_reversed" ]);
    ("day_of_week", 3, [ "thirty_day_months"; "first_day_counted" ]) ]

let halves = function
  | Rhema_engine.Num n ->
      let twice = 2.0 *. Rhema_number.to_float n in
      if Float.is_integer twice then int_of_float twice else failwith "an answer that is not a number of halves"
  | other -> failwith ("an answer of an unexpected type: " ^ Rhema_engine.describe_value other)

let questions_at_each_budget = 6000
let met = Hashtbl.create 64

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
      match (expected kind p, List.map halves q.answers) with
      | exception Turned_away -> wrong "a question that the grammar should turn away"
      | exception (Failure m | Scanf.Scan_failure m) -> wrong m
      | exception End_of_file -> wrong "the question ends too soon"
      | found, answers ->
          sound (Printf.sprintf "%s, %S" kind p) found;
          if answers <> [ fst found ] then wrong (Printf.sprintf "the answer is not %g" (float_of_int (fst found) /. 2.0));
          if List.map fst (snd found) <> bearing then wrong "the mistakes worked out are not those that bear on it";
          let listed =
            List.map
              (fun (m : Rhema_engine.mistaken) ->
                Hashtbl.replace met (kind, m.mistake) ();
                if List.assoc_opt m.mistake declared <> Some m.description then wrong (m.mistake ^ " is described in other words");
                match m.mistaken_answers with Some [ v ] -> (m.mistake, halves v) | _ -> (m.mistake, min_int))
              q.mistakes
          in
          if listed <> due found then
            wrong
              (Printf.sprintf "the mistakes listed are [%s], not [%s]"
                 (String.concat "; " (List.map (fun (n, v) -> Printf.sprintf "%s %d/2" n v) listed))
                 (String.concat "; " (List.map (fun (n, v) -> Printf.sprintf "%s %d/2" n v) (due found)))))

let () =
  (* the workings of this file, on cases known beforehand *)
  let known what condition = if not condition then fail ("this file's own working: " ^ what) in
  known "365 days" (List.length year_of_days = 365);
  known "Christmas to New Year's Eve" (days_to_by_thirties ("November", 30) ("December", 25) = 25 && days_to ("November", 30) ("December", 25) = 25);
  known "a quarter past three is 7.5 degrees" (angles (hands_after 195) = (15, 705));
  known "2000 is a leap year and 1900 is not" (fst (leap_years 1896 2004) = 2 * 27);
  known "a week on" (weekday_after "Sunday" 7 = 7 && weekday_after "Saturday" 2 = 1);
  sweep ();
  let base = load_file "clock_calendar.rhm" in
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
    (fun (kind, _, bearing) ->
      if not (Hashtbl.mem asked (if kind = "clock_slow" then "clock_fast" else kind)) then fail ("no combination asks " ^ kind);
      List.iter (fun m -> if not (Hashtbl.mem met (kind, m)) then fail (Printf.sprintf "never met: %s %s" kind m)) ("" :: bearing))
    kinds;
  List.iter (fun (m, d) -> if not (Hashtbl.mem dates_met (m, d)) then fail (Printf.sprintf "never named: %d %s" d m)) year_of_days;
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
  if !failures = 0 then print_endline "Rhema clock and calendar tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d clock and calendar test(s) failed." !failures);
    exit 1
  end
