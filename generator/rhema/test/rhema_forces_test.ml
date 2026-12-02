(* Independent checks for forces.rhm. Nothing here uses the grammar's
   formulas. Every question is matched against the whole sentence of its
   form, each number in the sentence is read from a group, and the answer is
   found again from what was read by writing down what Newton's second law
   and the balance of moments say of each body, as linear equations in the
   unknowns (an acceleration, a tension, a reaction, a friction, a place),
   and solving the equations by elimination in exact fractions. The solver
   puts what it finds back into the equations it was given. The engine's
   answer must be the very fraction found. Form by form:

   - net_acceleration: one equation, m a = forward - back. The promise: the
     forward force is the larger by a whole number of times the mass. The
     mistake forces_added solves m a = forward + back.
   - load_raised, load_lowered: one equation with the upward direction
     positive, T - m g = m a, in which a is the printed acceleration where
     the load is raised and its opposite where it is lowered. The mistake
     weight_forgotten gives the mass times the printed acceleration; with
     gravity 10 a load lowered at 5 has just that tension, and the mistake
     must not be listed there. The mistake acceleration_sign solves the
     equation with the acceleration turned round.
   - resultant: the first force is laid along one axis and the second along
     the other, the two are added as vectors, and the length of the sum is
     taken by a float square root, which must be a whole number whose square
     is the sum of the squares. The mistake forces_added adds the two sizes.
   - held_on_slope, slope_reaction: the base of the slope comes from its rise
     and its length by Pythagoras (a float square root that must be a whole
     number), and with it the sine and the cosine. The block is at rest under
     its weight, the force up the slope and the reaction across it; the
     balance is written along the HORIZONTAL and the VERTICAL (the grammar
     resolves along and across the slope), which gives two equations in the
     force and the reaction. The promise: both are whole numbers of newtons.
     The mistake sides_exchanged solves the same equations for the slope
     whose sine and cosine are exchanged; whole_weight gives m g.
   - rough_floor: three equations in the acceleration, the reaction and the
     friction: the reaction carries the weight, the friction is mu times the
     reaction, and the pull less the friction is m a. The promises: the
     friction is a whole number of newtons, and the box moves. The mistake
     friction_forgotten puts "the friction is 0" in place of the second
     equation.
   - table_acceleration, table_tension: two equations in the acceleration
     and the tension, one for each block: m1 a = T on the table and
     m2 a = m2 g - T for the block that hangs. The mistake one_mass_moved, on
     the acceleration, solves them with no mass for the block that hangs, so
     that its whole weight moves the block on the table alone;
     tension_is_weight, on the tension, gives the weight of the block that
     hangs. Each of the two bears on one question and leaves the other as it
     is, so each question lists one.
   - balanced_plank: two equations in the reaction of the pivot and the
     place of the second load: the forces balance, and so do the moments
     about the place of the FIRST load (the grammar takes them about the
     pivot); the moments about the place of the second load must then
     balance too. The promise: the two loads are different, so that the
     answer is not the printed distance. The mistake ratio_inverted solves
     the plank with the two loads exchanged.
   - pulley_acceleration, pulley_tension: two equations, m1 a = m1 g - T for
     the heavier block and m2 a = T - m2 g for the lighter. The promises: the
     block named first is the heavier, so it is the one that falls, and it
     falls more slowly than a free stone. The mistake one_mass_moved solves
     the equations with no mass for the lighter block, so that the difference
     of the weights moves the heavier alone; tension_is_weight gives the
     weight of the heavier.
   - rough_slope: three equations in the acceleration, the reaction and the
     friction, written along the horizontal and the vertical for a block that
     speeds up down the slope, with the law of friction as the third. No mass
     is printed: the equations are solved for a mass of 1 and of 7 kilograms,
     which must give the same acceleration. What is found is then put into
     the balance along and across the slope: the reaction is m g cos, and
     m g sin less the friction is m a. The promise: the block slides, the
     pull of its weight down the slope being more than the friction. The
     mistake friction_forgotten puts "the friction is 0" in place of the law
     of friction, and reaction_is_weight "the friction is mu m g". The latter
     is listed only where it leaves a positive acceleration: nobody enters an
     acceleration of nothing or less for a block that is said to slide.
   - upward_pull: three equations in the acceleration, the reaction and the
     friction: the reaction and the upward part of the pull carry the weight,
     the friction is mu times the reaction, and the forward part of the pull
     less the friction is m a. The printed sine and cosine must be those of
     one angle (their squares add up to 1). The promises: the box stays on
     the floor (the reaction is positive) and speeds up; two draws in five
     are turned away for that (counted here over all the grammar offers).
     The mistakes are those of the rough slope, and reaction_is_weight is
     again listed only where it leaves a positive acceleration.
   - beam_support: two equations in the forces on the two supports: the
     moments about B balance (the grammar takes them about A), and the forces
     balance; the moments about the place of the load must then balance too.
     The promises: the load stands between the supports and not in their
     middle, where each support simply carries half of everything; the load
     is a multiple of ten times the length and the weight of the beam of 20.
     The mistake beam_weight_forgotten solves a beam without weight, and
     ends_exchanged a beam with the load as far from B as it is from A, which
     is never the right answer, the load not being in the middle.

   Every answer is a positive whole number or fraction. The forces of the
   cable, the resultant, the smooth slope and the beam, and the accelerations
   of the box between two forces and on the rough floor, are whole numbers;
   every other form gives answers of both sorts. No number that stands before
   a unit is 1, so that no unit is in the plural after a 1.

   Besides the answers: the mistakes a form declares are listed on each of
   its questions, in the order of their declarations, each with the value
   found here, described in the words of the header's list, and far enough
   from the right answer for WeBWorK's grading (one part in a thousand) not
   to take it for right: more than 1% away, or, where the right answer is a
   whole number, which the engine has graded more tightly, a different number
   more than 0.2% away below 1000; a mistake that comes to the right answer
   is left out, and so is reaction_is_weight where the acceleration it gives
   is not positive, and no other; each of the twelve mistakes is listed on
   some question. Each kind appears at its price alone and spends its budget; a
   budget outside 1..3 gives no question; the budget the grammar sets itself
   is the middle price; and the numbers each form is asked with are exactly
   those the grammar offers, none missing and none more; for the block on the
   rough slope and the box pulled upward, every question that the promises
   allow comes up, and no other. The ranges and the descriptions are the only
   things taken from the grammar. The weights are not looked at.

   The working of this file is itself tried first: the fractions, the
   solver, and each set of equations against a textbook exercise whose
   answer is known. *)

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

(* ---- Exact fractions -------------------------------------------------------- *)

(* A fraction in lowest terms with a positive denominator. *)
type fraction = { top : int; bottom : int }

let fraction n d =
  if d = 0 then failwith "a fraction over 0";
  let rec gcd a b = if b = 0 then abs a else gcd b (a mod b) in
  let g = gcd n d * if d < 0 then -1 else 1 in
  { top = n / g; bottom = d / g }

let of_int n = fraction n 1
let nothing = of_int 0
let one = of_int 1
let plus a b = fraction ((a.top * b.bottom) + (b.top * a.bottom)) (a.bottom * b.bottom)
let minus a b = fraction ((a.top * b.bottom) - (b.top * a.bottom)) (a.bottom * b.bottom)
let times a b = fraction (a.top * b.top) (a.bottom * b.bottom)
let over a b = fraction (a.top * b.bottom) (a.bottom * b.top)
let opposite a = { a with top = -a.top }
let more a b = a.top * b.bottom > b.top * a.bottom
let positive a = a.top > 0
let is_whole a = a.bottom = 1
let worth a = float_of_int a.top /. float_of_int a.bottom
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom

(* ---- Linear equations -------------------------------------------------------- *)

(* What an equation makes of values for its unknowns: its left side. An
   equation is the coefficients of the unknowns, in their order, and its
   right side. *)
let left_side coefficients values = List.fold_left2 (fun sum c v -> plus sum (times c v)) nothing coefficients values

(* The unknowns of as many equations, by elimination: for each unknown in
   turn an equation in which it still stands is taken, and the unknown is
   taken out of every other equation with it. What is found is put back into
   the equations as they were given. *)
let solve equations =
  let n = List.length equations in
  let rows =
    Array.of_list
      (List.map
         (fun (coefficients, right) ->
           if List.length coefficients <> n then failwith "as many equations as unknowns are needed";
           Array.of_list (coefficients @ [ right ]))
         equations)
  in
  for column = 0 to n - 1 do
    let pivot = ref column in
    while !pivot < n && rows.(!pivot).(column).top = 0 do
      incr pivot
    done;
    if !pivot = n then failwith "the equations do not settle the unknowns";
    let row = rows.(!pivot) in
    rows.(!pivot) <- rows.(column);
    rows.(column) <- row;
    for other = 0 to n - 1 do
      if other <> column then begin
        let factor = over rows.(other).(column) row.(column) in
        rows.(other) <- Array.mapi (fun i entry -> minus entry (times factor row.(i))) rows.(other)
      end
    done
  done;
  let found = List.init n (fun i -> over rows.(i).(n) rows.(i).(i)) in
  List.iter (fun (coefficients, right) -> if left_side coefficients found <> right then failwith "what was found does not solve the equations") equations;
  found

(* ---- The bodies of the questions --------------------------------------------- *)

(* The acceleration that a net force gives a mass: m a = F. *)
let acceleration_under ~mass ~force =
  match solve [ ([ of_int mass ], of_int force) ] with [ a ] -> a | _ -> failwith "one unknown was expected"

(* The tension in a cable that holds a load which has an upward acceleration
   (a negative one where it speeds up downward): T - m g = m a. *)
let tension ~mass ~gravity ~upward =
  match solve [ ([ one ], of_int ((mass * gravity) + (mass * upward))) ] with [ t ] -> t | _ -> failwith "one unknown was expected"

(* The length of the sum of two vectors, where it is a whole number. *)
let length_of_sum (x1, y1) (x2, y2) =
  let x = x1 + x2 and y = y1 + y2 in
  let squares = (x * x) + (y * y) in
  match whole (sqrt (float_of_int squares)) with
  | Some length when length * length = squares -> length
  | _ -> failwith "the length of the resultant is not a whole number"

(* The sine and the cosine of a slope that rises `rise` for a length `along`
   it: its base comes from the two by Pythagoras, and is to be a whole
   number. *)
let slope ~rise ~along =
  if rise <= 0 || along <= rise then failwith "a slope that does not rise for less than its length";
  match whole (sqrt (float_of_int ((along * along) - (rise * rise)))) with
  | Some base when (base * base) + (rise * rise) = along * along -> (fraction rise along, fraction base along)
  | _ -> failwith "the base of the slope is not a whole number"

(* A block at rest on a smooth slope under its weight, a force up the slope
   and the reaction across it: the force and the reaction. The slope rises
   to the right, so the force up it points along (cos, sin) and the reaction
   along (-sin, cos); the first equation is the balance along the
   horizontal, the second along the vertical. *)
let held ~weight (sine, cosine) =
  match solve [ ([ cosine; opposite sine ], nothing); ([ sine; cosine ], weight) ] with
  | [ force; reaction ] -> (force, reaction)
  | _ -> failwith "two unknowns were expected"

(* How a student works with friction: rightly, or with one of the mistakes. *)
type working = Rightly | Friction_forgotten | Reaction_is_weight

(* The law of friction as an equation in the acceleration, the reaction and
   the friction: the friction is mu times the reaction; or it is nothing; or
   it is mu times the whole weight. *)
let law_of_friction working ~friction ~weight =
  match working with
  | Rightly -> ([ nothing; opposite friction; one ], nothing)
  | Friction_forgotten -> ([ nothing; nothing; one ], nothing)
  | Reaction_is_weight -> ([ nothing; nothing; one ], times friction weight)

(* A box on a rough level floor pulled by a force that points upward at an
   angle with the given sine and cosine (0 and 1 for a level pull): its
   acceleration, the reaction of the floor and the friction. The first
   equation is the balance along the vertical, the last the law of motion
   along the floor. *)
let pulled_on_floor ?(working = Rightly) ~mass ~gravity ~pull ~friction (sine, cosine) =
  let weight = of_int (mass * gravity) and pull = of_int pull in
  match
    solve
      [ ([ nothing; one; nothing ], minus weight (times pull sine)); law_of_friction working ~friction ~weight;
        ([ of_int mass; nothing; one ], times pull cosine) ]
  with
  | [ acceleration; reaction; rubbing ] -> (acceleration, reaction, rubbing)
  | _ -> failwith "three unknowns were expected"

(* A block that speeds up down a rough slope: its acceleration, the reaction
   of the slope and the friction. The slope falls to the right, so the block
   speeds up along (cos, -sin), the reaction points along (sin, cos) and the
   friction along (-cos, sin); the first equation is the law of motion along
   the horizontal, the second along the vertical. Worked rightly, what is
   found must also balance along and across the slope. *)
let down_a_slope ?(working = Rightly) ~mass ~gravity ~friction (sine, cosine) =
  let m = of_int mass and weight = of_int (mass * gravity) in
  match
    solve
      [ ([ times m cosine; opposite sine; cosine ], nothing); ([ times m sine; cosine; sine ], weight);
        law_of_friction working ~friction ~weight ]
  with
  | [ acceleration; reaction; rubbing ] ->
      if working = Rightly then begin
        if reaction <> times weight cosine then failwith "the forces across the slope do not balance";
        if minus (times weight sine) rubbing <> times m acceleration then failwith "the forces along the slope do not give the acceleration"
      end;
      (acceleration, reaction, rubbing)
  | _ -> failwith "three unknowns were expected"

(* Two blocks joined by a string: one that falls, with its mass and its
   weight, and one that follows it, with its mass and the force that holds it
   back (its weight where it hangs, nothing on a smooth table). Their
   acceleration and the tension: m1 a = W1 - T and m2 a = T - H. *)
let on_a_string ~falls:(mass1, weight1) ~follows:(mass2, held_back) =
  match solve [ ([ of_int mass1; one ], of_int weight1); ([ of_int mass2; opposite one ], of_int (-held_back)) ] with
  | [ acceleration; pull ] -> (acceleration, pull)
  | _ -> failwith "two unknowns were expected"

(* A light plank on a pivot with a load `first` at `arm` on one side: how far
   on the other side a load `second` balances it. The pivot is at 0, the
   first load at -arm and the second at x; the unknowns are the reaction R
   of the pivot and x, with the loads as their weights in units of the
   weight of a kilogram. The first equation is the balance of the forces,
   the second that of the moments about the place of the first load,
   R arm - second (arm + x) = 0; the moments about the place of the second
   load, R x - first (arm + x), must then be nothing too. *)
let balance ~first ~arm ~second =
  match solve [ ([ one; nothing ], of_int (first + second)); ([ of_int arm; of_int (-second) ], of_int (second * arm)) ] with
  | [ reaction; place ] ->
      if minus (times reaction place) (times (of_int first) (plus (of_int arm) place)) <> nothing then
        failwith "the moments about the second load do not balance";
      place
  | _ -> failwith "two unknowns were expected"

(* A uniform beam of a length and a weight on a support at each end, A at 0
   and B at its length, with a load at a place: the forces on A and on B.
   The first equation is the balance of the moments about B, the second that
   of the forces; the moments about the place of the load must then balance
   too. *)
let supports ~length ~own ~load ~place =
  let middle = fraction length 2 in
  match
    solve
      [ ([ of_int length; nothing ], plus (times (of_int own) middle) (of_int (load * (length - place))));
        ([ one; one ], of_int (own + load)) ]
  with
  | [ at_a; at_b ] ->
      let about_the_load =
        plus (minus (times at_b (of_int (length - place))) (times at_a (of_int place))) (times (of_int own) (minus (of_int place) middle))
      in
      if about_the_load <> nothing then failwith "the moments about the load do not balance";
      (at_a, at_b)
  | _ -> failwith "two unknowns were expected"

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

let words = Str.quote

(* The numbers of a sentence that is matched from end to end, all of whose
   groups are numbers. *)
let numbers count pattern prompt =
  if Str.string_match (Str.regexp pattern) prompt 0 && Str.match_end () = String.length prompt then
    List.init count (fun n -> integer (Str.matched_group (n + 1) prompt))
  else failwith "the wording is not the expected one"

let a_number = "\\([0-9]+\\)"

(* A fraction as LaTeX writes it: two groups. *)
let a_fraction = words "\\frac{" ^ a_number ^ words "}{" ^ a_number ^ words "}"

(* A fraction between 0 and 1 read from its two groups, which is to be
   written in lowest terms. *)
let proper n d =
  if d <= 0 then failwith "a fraction over nothing";
  let f = fraction n d in
  if f.top <> n || f.bottom <> d then failwith "a fraction that is not in lowest terms";
  if n <= 0 || n >= d then failwith "a fraction that is not between 0 and 1";
  f

(* The sentence on gravity that the forms with a weight begin with: one
   group. *)
let on_gravity = words "Take the acceleration of gravity to be [`" ^ a_number ^ words "`] metres per second squared. "

(* Whether a text has a 1 before a unit, which is then in the plural. *)
let one_before_a_unit =
  let pattern = Str.regexp (words "[`1`] " ^ "\\(metres\\|kilograms\\|newtons\\)") in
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

let net_sentence =
  words "A box of mass [`" ^ a_number ^ words "`] kilograms on a smooth floor is pushed forward with a force of [`" ^ a_number
  ^ words "`] newtons, while a force of [`" ^ a_number
  ^ words "`] newtons pushes it back. Find its acceleration, in metres per second squared."

let examine_net prompt =
  match numbers 3 net_sentence prompt with
  | [ mass; forward; back ] ->
      if forward <= back then failwith "the forward force is not the larger";
      let right = acceleration_under ~mass ~force:(forward - back) in
      note_number "net_acceleration: mass" mass;
      note_number "net_acceleration: force that pushes back" back;
      note "net_acceleration: acceleration" (show right);
      (right, [ ("forces_added", acceleration_under ~mass ~force:(forward + back)) ])
  | _ -> failwith "three fields were expected"

let cable_sentence k =
  on_gravity ^ words "A load of mass [`" ^ a_number ^ words "`] kilograms hangs from a cable and "
  ^ words (if k = "load_raised" then "is raised with an upward acceleration of [`" else "is lowered with a downward acceleration of [`")
  ^ a_number
  ^ words "`] metres per second squared. Find the tension in the cable, in newtons."

let examine_cable k prompt =
  match numbers 3 (cable_sentence k) prompt with
  | [ gravity; mass; a ] ->
      note_number (k ^ ": gravity") gravity;
      note_number (k ^ ": mass") mass;
      note_number (k ^ ": acceleration") a;
      let upward = if k = "load_raised" then a else -a in
      let right = tension ~mass ~gravity ~upward in
      (* the mass times the acceleration alone *)
      let alone = of_int (mass * a) in
      if k = "load_lowered" then note "load_lowered: the mass times the acceleration is" (if alone = right then "the tension" else "another number");
      (right, [ ("weight_forgotten", alone); ("acceleration_sign", tension ~mass ~gravity ~upward:(-upward)) ])
  | _ -> failwith "three fields were expected"

let resultant_sentence =
  words "Two forces of [`" ^ a_number ^ words "`] newtons and [`" ^ a_number
  ^ words "`] newtons act on a particle at right angles to each other. Find the size of their resultant, in newtons."

let examine_resultant prompt =
  match numbers 2 resultant_sentence prompt with
  | [ first; second ] ->
      let rec gcd a b = if b = 0 then a else gcd b (a mod b) in
      let scale = gcd first second in
      note "resultant: triangle" (Printf.sprintf "%d, %d" (min first second / scale) (max first second / scale));
      note_number "resultant: scale" scale;
      note "resultant: the larger force is named" (if first > second then "first" else if first < second then "second" else "with its equal");
      (* the first force along one axis, the second along the other *)
      (of_int (length_of_sum (first, 0) (0, second)), [ ("forces_added", of_int (first + second)) ])
  | _ -> failwith "two fields were expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

let slope_sentence k =
  on_gravity ^ words "A smooth slope rises [`" ^ a_number ^ words "`] metres for every [`" ^ a_number
  ^ words "`] metres along it. A block of mass [`" ^ a_number
  ^ words "`] kilograms is held at rest on it by a force that acts up the slope. Find "
  ^ words (if k = "held_on_slope" then "that force" else "the reaction of the slope on the block")
  ^ words ", in newtons."

let examine_slope k prompt =
  match numbers 4 (slope_sentence k) prompt with
  | [ gravity; rise; along; mass ] ->
      note_number (k ^ ": gravity") gravity;
      note (k ^ ": slope") (Printf.sprintf "%d in %d" rise along);
      note_number (Printf.sprintf "%s: mass on a slope of length %d" k along) mass;
      let sine, cosine = slope ~rise ~along in
      let weight = of_int (mass * gravity) in
      let force, reaction = held ~weight (sine, cosine) in
      if not (is_whole force && is_whole reaction) then failwith "the force and the reaction are not both whole numbers";
      (* the slope whose rise is the base of this one and whose base is its rise *)
      let force_exchanged, reaction_exchanged = held ~weight (cosine, sine) in
      if k = "held_on_slope" then (force, [ ("sides_exchanged", force_exchanged); ("whole_weight", weight) ])
      else (reaction, [ ("sides_exchanged", reaction_exchanged); ("whole_weight", weight) ])
  | _ -> failwith "four fields were expected"

let rough_sentence =
  on_gravity ^ words "A box of mass [`" ^ a_number ^ words "`] kilograms is pulled along a rough floor by a horizontal force of [`" ^ a_number
  ^ words "`] newtons. The coefficient of friction between the box and the floor is [`" ^ a_fraction
  ^ words "`]. Find the acceleration of the box, in metres per second squared."

(* The sine and the cosine of a pull along the floor. *)
let level = (nothing, one)

let examine_rough prompt =
  match numbers 5 rough_sentence prompt with
  | [ gravity; mass; pull; n; d ] ->
      let friction = proper n d in
      let right, _, rubbing = pulled_on_floor ~mass ~gravity ~pull ~friction level in
      if not (is_whole rubbing) then failwith "the friction is not a whole number of newtons";
      if not (more (of_int pull) rubbing) then failwith "the pull does not move the box";
      note_number "rough_floor: gravity" gravity;
      note_number "rough_floor: mass" mass;
      note "rough_floor: coefficient of friction" (show friction);
      note "rough_floor: acceleration" (show right);
      let forgetful, _, _ = pulled_on_floor ~working:Friction_forgotten ~mass ~gravity ~pull ~friction level in
      (right, [ ("friction_forgotten", forgetful) ])
  | _ -> failwith "five fields were expected"

(* How the two questions on two blocks end. *)
let asked_of_blocks k =
  if String.ends_with ~suffix:"_acceleration" k then "their acceleration, in metres per second squared."
  else "the tension in the string, in newtons."

let table_sentence k =
  on_gravity ^ words "A block of mass [`" ^ a_number
  ^ words "`] kilograms lies on a smooth table. A light string from it passes over a smooth pulley at the edge of the table to a block of mass [`"
  ^ a_number
  ^ words ("`] kilograms that hangs freely. The blocks are let go. Find " ^ asked_of_blocks k)

let examine_table k prompt =
  match numbers 3 (table_sentence k) prompt with
  | [ gravity; on_table; hanging ] ->
      note_number (k ^ ": gravity") gravity;
      note_number (k ^ ": mass on the table") on_table;
      note_number (k ^ ": mass that hangs") hanging;
      let weight = hanging * gravity in
      let acceleration, pull = on_a_string ~falls:(hanging, weight) ~follows:(on_table, 0) in
      if not (more (of_int gravity) acceleration) then failwith "the block falls as fast as a free one";
      if k = "table_acceleration" then
        (* the weight moves the block on the table alone *)
        (acceleration, [ ("one_mass_moved", fst (on_a_string ~falls:(0, weight) ~follows:(on_table, 0))) ])
      else (pull, [ ("tension_is_weight", of_int weight) ])
  | _ -> failwith "three fields were expected"

let plank_sentence =
  words "A light plank is balanced on a pivot at its middle. A load of [`" ^ a_number ^ words "`] kilograms stands on it [`" ^ a_number
  ^ words "`] metres from the pivot. How many metres from the pivot, on the other side, must a load of [`" ^ a_number
  ^ words "`] kilograms stand for the plank to stay balanced?"

let examine_plank prompt =
  match numbers 3 plank_sentence prompt with
  | [ first; arm; second ] ->
      if first = second then failwith "the two loads are equal, and the answer is the printed distance";
      note_number "balanced_plank: first load" first;
      note_number "balanced_plank: distance" arm;
      note_number "balanced_plank: second load" second;
      note "balanced_plank: the heavier load is" (if first > second then "the first" else "the second");
      (balance ~first ~arm ~second, [ ("ratio_inverted", balance ~first:second ~arm ~second:first) ])
  | _ -> failwith "three fields were expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

let pulley_sentence k =
  on_gravity ^ words "Blocks of mass [`" ^ a_number ^ words "`] kilograms and [`" ^ a_number
  ^ words ("`] kilograms hang from the two ends of a light string that passes over a smooth pulley. The blocks are let go. Find " ^ asked_of_blocks k)

let examine_pulley k prompt =
  match numbers 3 (pulley_sentence k) prompt with
  | [ gravity; heavy; light ] ->
      if heavy <= light then failwith "the block named first is not the heavier";
      note_number (k ^ ": gravity") gravity;
      note_number (k ^ ": lighter mass") light;
      note_number (k ^ ": difference of the masses") (heavy - light);
      let acceleration, pull = on_a_string ~falls:(heavy, heavy * gravity) ~follows:(light, light * gravity) in
      if not (positive acceleration && more (of_int gravity) acceleration) then failwith "the heavier block does not fall, or falls as fast as a free one";
      if k = "pulley_acceleration" then
        (* the difference of the weights moves the heavier block alone *)
        (acceleration, [ ("one_mass_moved", fst (on_a_string ~falls:(heavy, heavy * gravity) ~follows:(0, light * gravity))) ])
      else (pull, [ ("tension_is_weight", of_int (heavy * gravity)) ])
  | _ -> failwith "three fields were expected"

let sliding_sentence =
  on_gravity ^ words "A block slides down a rough slope that rises [`" ^ a_number ^ words "`] metres for every [`" ^ a_number
  ^ words "`] metres along it. The coefficient of friction between the block and the slope is [`" ^ a_fraction
  ^ words "`]. Find the acceleration of the block, in metres per second squared."

(* A block on a rough slope: its acceleration down it, which is to be the
   same for two masses, and whether it slides at all (at rest the friction
   can be mu times the reaction at most, and the pull of the weight down the
   slope is to be more). *)
let sliding ?working ~gravity ~friction incline =
  let acceleration, reaction, _ = down_a_slope ?working ~mass:1 ~gravity ~friction incline in
  let again, _, _ = down_a_slope ?working ~mass:7 ~gravity ~friction incline in
  if again <> acceleration then failwith "the acceleration depends on the mass";
  (acceleration, more (times (of_int gravity) (fst incline)) (times friction reaction))

(* What an acceleration is: the mistake reaction_is_weight is listed only
   where it leaves a positive one. *)
let sign_of a = if positive a then "positive" else if a = nothing then "nothing" else "negative"

let describe_sliding rise along friction = Printf.sprintf "%d in %d with %s" rise along (show friction)

let examine_sliding prompt =
  match numbers 5 sliding_sentence prompt with
  | [ gravity; rise; along; n; d ] ->
      let friction = proper n d in
      let incline = slope ~rise ~along in
      let right, slides = sliding ~gravity ~friction incline in
      if not slides then failwith "the block does not slide";
      note_number "rough_slope: gravity" gravity;
      note "rough_slope: slope and friction" (describe_sliding rise along friction);
      let with_the_weight = fst (sliding ~working:Reaction_is_weight ~gravity ~friction incline) in
      note "rough_slope: with the weight for the reaction the acceleration is" (sign_of with_the_weight);
      ( right,
        [ ("friction_forgotten", fst (sliding ~working:Friction_forgotten ~gravity ~friction incline)); ("reaction_is_weight", with_the_weight) ] )
  | _ -> failwith "five fields were expected"

let upward_sentence =
  on_gravity ^ words "A box of mass [`" ^ a_number ^ words "`] kilograms on a rough floor is pulled by a force of [`" ^ a_number
  ^ words "`] newtons that points upward at an angle to the floor whose sine is [`" ^ a_fraction ^ words "`] and whose cosine is [`"
  ^ a_fraction
  ^ words "`]. The coefficient of friction between the box and the floor is [`"
  ^ a_fraction
  ^ words "`]. Find the acceleration of the box, in metres per second squared."

(* Whether a box pulled upward stays on the floor and speeds up, and its
   acceleration then. *)
let pulled_upward ~mass ~gravity ~pull ~friction angle =
  let acceleration, reaction, _ = pulled_on_floor ~mass ~gravity ~pull ~friction angle in
  if not (positive reaction) then Error "the box does not stay on the floor"
  else if not (positive acceleration) then Error "the box does not speed up"
  else Ok acceleration

let describe_upward mass pull friction sine = Printf.sprintf "%d kilograms, %d newtons, friction %s, sine %s" mass pull (show friction) (show sine)

let examine_upward prompt =
  match numbers 9 upward_sentence prompt with
  | [ gravity; mass; pull; sn; sd; cn; cd; n; d ] -> (
      let sine = proper sn sd and cosine = proper cn cd and friction = proper n d in
      if plus (times sine sine) (times cosine cosine) <> one then failwith "the sine and the cosine are not those of one angle";
      match pulled_upward ~mass ~gravity ~pull ~friction (sine, cosine) with
      | Error m -> failwith m
      | Ok right ->
          note_number "upward_pull: gravity" gravity;
          note_number "upward_pull: mass" mass;
          note_number "upward_pull: force" pull;
          note "upward_pull: coefficient of friction" (show friction);
          note "upward_pull: sine" (show sine);
          note "upward_pull: question" (describe_upward mass pull friction sine);
          let slip working =
            let a, _, _ = pulled_on_floor ~working ~mass ~gravity ~pull ~friction (sine, cosine) in
            a
          in
          note "upward_pull: with the weight for the reaction the acceleration is" (sign_of (slip Reaction_is_weight));
          (right, [ ("friction_forgotten", slip Friction_forgotten); ("reaction_is_weight", slip Reaction_is_weight) ]))
  | _ -> failwith "nine fields were expected"

let beam_sentence =
  words "A uniform beam [`" ^ a_number ^ words "`] metres long, of weight [`" ^ a_number
  ^ words "`] newtons, rests level on a support at each of its ends, [`A`] and [`B`]. A load of [`" ^ a_number
  ^ words "`] newtons stands on it [`" ^ a_number
  ^ words "`] metres from [`A`]. Find the force on the support at [`B`], in newtons."

let examine_beam prompt =
  match numbers 4 beam_sentence prompt with
  | [ length; own; load; place ] ->
      if place <= 0 || place >= length then failwith "the load does not stand between the supports";
      if 2 * place = length then failwith "the load stands in the middle of the beam";
      if load mod (10 * length) <> 0 then failwith "the load is not a multiple of ten times the length";
      if own mod 20 <> 0 then failwith "the weight of the beam is not a multiple of 20";
      note_number "beam_support: length" length;
      note_number (Printf.sprintf "beam_support: distance on a beam of %d metres" length) place;
      note_number "beam_support: load over ten times the length" (load / (10 * length));
      note_number "beam_support: weight of the beam over 20" (own / 20);
      note "beam_support: the load stands" (if 2 * place < length then "nearer A" else "nearer B");
      let _, right = supports ~length ~own ~load ~place in
      ( right,
        [ ("beam_weight_forgotten", snd (supports ~length ~own:0 ~load ~place));
          (* the load as far from B as it is from A *)
          ("ends_exchanged", snd (supports ~length ~own ~load ~place:(length - place))) ] )
  | _ -> failwith "four fields were expected"

(* The right answer of a question and what each mistake that bears on its
   form makes of it, found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match kind q with
  | "net_acceleration" -> examine_net prompt
  | ("load_raised" | "load_lowered") as k -> examine_cable k prompt
  | "resultant" -> examine_resultant prompt
  | ("held_on_slope" | "slope_reaction") as k -> examine_slope k prompt
  | "rough_floor" -> examine_rough prompt
  | ("table_acceleration" | "table_tension") as k -> examine_table k prompt
  | "balanced_plank" -> examine_plank prompt
  | ("pulley_acceleration" | "pulley_tension") as k -> examine_pulley k prompt
  | "rough_slope" -> examine_sliding prompt
  | "upward_pull" -> examine_upward prompt
  | "beam_support" -> examine_beam prompt
  | k -> failwith ("unknown kind " ^ k)

(* ---- The engine's answer ------------------------------------------------------ *)

(* The fraction that a value is: every answer of this grammar is a number. *)
let reading = function
  | Rhema_engine.Num n -> fraction n.Rhema_number.numerator n.Rhema_number.denominator
  | other -> failwith ("an answer of an unexpected type: " ^ Rhema_engine.describe_value other)

(* ---- What the grammar offers --------------------------------------------------- *)

let ints first last = List.init (last - first + 1) (fun n -> first + n)

(* The slopes: the two short sides of each triangle either way, and its
   long side. *)
let slopes = List.concat_map (fun (short, long, along) -> [ (short, along); (long, along) ]) [ (3, 4, 5); (5, 12, 13); (8, 15, 17); (7, 24, 25) ]

let coefficients = [ fraction 1 5; fraction 1 4; fraction 2 5; fraction 1 2; fraction 3 5; fraction 3 4 ]

(* The blocks on a rough slope that slide, of all that the grammar can draw. *)
let sliding_offered =
  List.concat_map
    (fun (rise, along) ->
      List.filter_map
        (fun friction -> if snd (sliding ~gravity:10 ~friction (slope ~rise ~along)) then Some (describe_sliding rise along friction) else None)
        coefficients)
    slopes

(* The boxes pulled upward that stay on the floor and speed up, of all that
   the grammar can draw, and how many it can draw. *)
let upward_offered, upward_drawn =
  let all =
    List.concat_map
      (fun mass ->
        List.concat_map
          (fun fifth ->
            List.concat_map
              (fun friction ->
                List.map
                  (fun (sine, cosine) ->
                    match pulled_upward ~mass ~gravity:10 ~pull:(5 * fifth) ~friction (sine, cosine) with
                    | Ok _ -> Some (describe_upward mass (5 * fifth) friction sine)
                    | Error _ -> None)
                  [ (fraction 3 5, fraction 4 5); (fraction 4 5, fraction 3 5) ])
              [ fraction 1 5; fraction 1 4; fraction 2 5; fraction 1 2 ])
          (ints 2 10))
      (ints 2 10)
  in
  (List.filter_map (fun sound -> sound) all, List.length all)

(* ---- The working of this file, tried on examples --------------------------- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  List.iter
    (fun text -> expect ("this number should be refused: " ^ text) (refused (fun () -> integer text)))
    [ "01"; ""; "+3"; "3 "; "3.0"; "x" ];
  expect "a number is read" (integer "36" = 36 && integer "0" = 0);
  expect "a 1 before a unit is seen"
    (one_before_a_unit "of mass [`1`] kilograms on" && one_before_a_unit "a force of [`1`] newtons" && one_before_a_unit "[`1`] metres from"
    && (not (one_before_a_unit "of mass [`11`] kilograms and [`21`] newtons"))
    && not (one_before_a_unit "is [`\\frac{1}{2}`]. Find"));
  expect "whole numbers are told from others" (whole 3.0 = Some 3 && whole 2.5 = None && whole (-4.0) = Some (-4) && whole 0.999 = None);
  expect "sameness" (same 0.0 1e-12 && same 2.4 (12.0 /. 5.0) && (not (same 100.0 100.001)) && not (same 0.0 0.001));
  (* fractions *)
  expect "fractions are in lowest terms" (fraction 6 (-4) = { top = -3; bottom = 2 } && fraction 0 5 = { top = 0; bottom = 1 });
  expect "a fraction over 0 is refused" (refused (fun () -> fraction 1 0));
  expect "the arithmetic of fractions"
    (plus (fraction 1 2) (fraction 1 3) = fraction 5 6
    && minus (fraction 1 2) (fraction 1 3) = fraction 1 6
    && times (fraction 2 3) (fraction 3 4) = fraction 1 2
    && over (fraction 2 3) (fraction 4 9) = fraction 3 2
    && opposite (fraction 2 3) = fraction (-2) 3
    && more (fraction 2 3) (fraction 3 5)
    && (not (more (fraction 1 2) (fraction 2 4)))
    && positive (fraction 1 9)
    && (not (positive nothing))
    && (not (positive (fraction (-1) 9)))
    && is_whole (fraction 8 4)
    && (not (is_whole (fraction 8 3)))
    && worth (fraction 7 4) = 1.75
    && show (fraction 6 4) = "3/2"
    && show (fraction 6 3) = "2");
  expect "proper fractions are read" (proper 3 4 = fraction 3 4);
  List.iter
    (fun (n, d) -> expect (Printf.sprintf "the fraction %d/%d should be refused" n d) (refused (fun () -> proper n d)))
    [ (2, 4); (5, 4); (4, 4); (0, 3); (1, 0); (3, 1) ];
  (* the solver *)
  expect "x + y = 3 and x - y = 1" (solve [ ([ one; one ], of_int 3); ([ one; opposite one ], one) ] = [ of_int 2; one ]);
  expect "equations that are to be exchanged" (solve [ ([ nothing; of_int 2 ], of_int 3); ([ of_int 4; one ], nothing) ] = [ fraction (-3) 8; fraction 3 2 ]);
  expect "three equations"
    (solve
       [ ([ of_int 2; one; opposite one ], of_int 8); ([ of_int (-3); opposite one; of_int 2 ], of_int (-11));
         ([ of_int (-2); one; of_int 2 ], of_int (-3)) ]
    = [ of_int 2; of_int 3; opposite one ]);
  expect "equations that say the same are refused" (refused (fun () -> solve [ ([ one; one ], one); ([ of_int 2; of_int 2 ], of_int 2) ]));
  expect "too few coefficients are refused" (refused (fun () -> solve [ ([ one ], one); ([ one; one ], one) ]));
  expect "a left side" (left_side [ of_int 2; of_int 3 ] [ fraction 1 2; one ] = of_int 4);
  (* textbook exercises with known answers *)
  expect "20 newtons on 4 kilograms" (acceleration_under ~mass:4 ~force:20 = of_int 5 && acceleration_under ~mass:3 ~force:10 = fraction 10 3);
  expect "a lift of 50 kilograms going up at 2 and down at 2"
    (tension ~mass:50 ~gravity:10 ~upward:2 = of_int 600 && tension ~mass:50 ~gravity:10 ~upward:(-2) = of_int 400);
  expect "a load in free fall pulls on nothing" (tension ~mass:7 ~gravity:10 ~upward:(-10) = nothing);
  expect "forces of 3 and 4 at right angles" (length_of_sum (3, 0) (0, 4) = 5 && length_of_sum (6, 0) (-6, 8) = 8);
  expect "forces of 1 and 1 at right angles are refused" (refused (fun () -> length_of_sum (1, 0) (0, 1)));
  expect "a slope of 3 in 5" (slope ~rise:3 ~along:5 = (fraction 3 5, fraction 4 5) && slope ~rise:24 ~along:25 = (fraction 24 25, fraction 7 25));
  List.iter
    (fun (rise, along) -> expect (Printf.sprintf "a slope of %d in %d should be refused" rise along) (refused (fun () -> slope ~rise ~along)))
    [ (2, 5); (5, 5); (0, 5); (6, 5) ];
  expect "50 newtons held on a slope of 3 in 5: 30 and 40" (held ~weight:(of_int 50) (slope ~rise:3 ~along:5) = (of_int 30, of_int 40));
  expect "4 kilograms pulled with 20 on a floor with friction 1/4"
    (pulled_on_floor ~mass:4 ~gravity:10 ~pull:20 ~friction:(fraction 1 4) level = (fraction 5 2, of_int 40, of_int 10));
  expect "the same without friction"
    (pulled_on_floor ~working:Friction_forgotten ~mass:4 ~gravity:10 ~pull:20 ~friction:(fraction 1 4) level = (of_int 5, of_int 40, nothing));
  expect "5 kilograms pulled with 25 at the sine 3/5, friction 2/5"
    (pulled_on_floor ~mass:5 ~gravity:10 ~pull:25 ~friction:(fraction 2 5) (fraction 3 5, fraction 4 5) = (fraction 6 5, of_int 35, of_int 14));
  expect "the same with the whole weight for the reaction"
    (pulled_on_floor ~working:Reaction_is_weight ~mass:5 ~gravity:10 ~pull:25 ~friction:(fraction 2 5) (fraction 3 5, fraction 4 5)
    = (nothing, of_int 35, of_int 20));
  expect "a box that is lifted off the floor"
    (pulled_upward ~mass:2 ~gravity:10 ~pull:30 ~friction:(fraction 1 2) (fraction 4 5, fraction 3 5) = Error "the box does not stay on the floor");
  expect "a box that stays where it is"
    (pulled_upward ~mass:5 ~gravity:10 ~pull:25 ~friction:(fraction 1 2) (fraction 4 5, fraction 3 5) = Error "the box does not speed up");
  expect "a box that speeds up" (pulled_upward ~mass:5 ~gravity:10 ~pull:25 ~friction:(fraction 2 5) (fraction 3 5, fraction 4 5) = Ok (fraction 6 5));
  expect "a block of 2 kilograms down a slope of 3 in 5 with friction 1/2"
    (down_a_slope ~mass:2 ~gravity:10 ~friction:(fraction 1 2) (slope ~rise:3 ~along:5) = (of_int 2, of_int 16, of_int 8));
  expect "the same without friction, and with the whole weight for the reaction"
    (down_a_slope ~working:Friction_forgotten ~mass:2 ~gravity:10 ~friction:(fraction 1 2) (slope ~rise:3 ~along:5) = (of_int 6, of_int 16, nothing)
    && down_a_slope ~working:Reaction_is_weight ~mass:2 ~gravity:10 ~friction:(fraction 1 2) (slope ~rise:3 ~along:5) = (one, of_int 16, of_int 10));
  expect "a block slides on 3 in 5 with friction 1/2, not with 3/4 or more"
    (sliding ~gravity:10 ~friction:(fraction 1 2) (slope ~rise:3 ~along:5) = (of_int 2, true)
    && sliding ~gravity:10 ~friction:(fraction 3 4) (slope ~rise:3 ~along:5) = (nothing, false)
    && not (snd (sliding ~gravity:10 ~friction:(fraction 4 5) (slope ~rise:3 ~along:5))));
  expect "3 and 2 kilograms over a pulley: 2 and 24" (on_a_string ~falls:(3, 30) ~follows:(2, 20) = (of_int 2, of_int 24));
  expect "3 kilograms on a table and 2 that hang: 4 and 12" (on_a_string ~falls:(2, 20) ~follows:(3, 0) = (of_int 4, of_int 12));
  expect "a block that is not counted" (on_a_string ~falls:(0, 20) ~follows:(3, 0) = (fraction 20 3, of_int 20));
  expect "6 kilograms at 2 metres are balanced by 4 at 3" (balance ~first:6 ~arm:2 ~second:4 = of_int 3 && balance ~first:4 ~arm:2 ~second:6 = fraction 4 3);
  expect "a beam of 4 metres and 100 newtons with 200 at 1 metre from A" (supports ~length:4 ~own:100 ~load:200 ~place:1 = (of_int 200, of_int 100));
  expect "the signs of accelerations" (sign_of one = "positive" && sign_of nothing = "nothing" && sign_of (fraction (-1) 4) = "negative");
  expect "a beam of 5 metres without weight with 30 at 2 metres from A" (supports ~length:5 ~own:0 ~load:30 ~place:2 = (of_int 18, of_int 12));
  (* what the grammar offers *)
  expect "eight slopes and six coefficients" (List.length slopes = 8 && List.length coefficients = 6);
  expect "the blocks that slide are many, and not all" (List.length sliding_offered > 30 && List.length sliding_offered < 48);
  expect "the boxes that the grammar can draw" (upward_drawn = 9 * 9 * 4 * 2);
  (* what WeBWorK tells apart *)
  expect "1% away is not enough" (not (told_apart ~whole:false 100.0 101.0));
  expect "more than 1% away is" (told_apart ~whole:false 100.0 101.1 && told_apart ~whole:false 12.5 (-12.5));
  expect "a whole answer and another number" (told_apart ~whole:true 100.0 100.5 && told_apart ~whole:true 0.0 3.0);
  expect "a whole answer and a number too near" (not (told_apart ~whole:true 100.0 100.1));
  expect "a whole answer and itself" (not (told_apart ~whole:true 2000.0 2000.0) && not (told_apart ~whole:true 0.0 0.0));
  expect "a large whole answer and another number" (told_apart ~whole:true 2000.0 2001.0);
  (* answers as they are written *)
  expect "numbers are read"
    (reading (Rhema_engine.Num (Rhema_number.make 6 2)) = of_int 3 && reading (Rhema_engine.Num (Rhema_number.make 7 2)) = fraction 7 2);
  List.iter
    (fun (name, value) -> expect (name ^ " is refused") (refused (fun () -> reading value)))
    [ ("a text", Rhema_engine.Text "3"); ("a plain number", Rhema_engine.Plain (Rhema_engine.Num (Rhema_number.of_int 3))) ]

(* ---- The questions ----------------------------------------------------------- *)

(* How many questions are generated at each budget. The dearest budget gets
   more, so that every one of the some 380 boxes pulled upward that the
   promises allow comes up, a form that one question in four there is of. *)
let questions_at cost = if cost = 3 then 30000 else 6000
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ("forces_added", "adds the sizes of the forces as they stand");
    ("weight_forgotten", "leaves the weight out, and gives the mass times the acceleration alone");
    ("acceleration_sign", "takes the acceleration with the wrong sign, adding where it is to be taken away or the other way round");
    ("sides_exchanged", "takes the base of the slope where its rise belongs, or the other way round");
    ("whole_weight", "gives the whole weight, as if the slope were not there"); ("friction_forgotten", "leaves the friction out");
    ("one_mass_moved", "divides the force by the mass of one block alone, where both blocks move");
    ("tension_is_weight", "takes the tension to be the weight of the block that falls"); ("ratio_inverted", "turns the ratio of the two masses over");
    ("reaction_is_weight", "takes the reaction of the surface to be the whole weight");
    ("beam_weight_forgotten", "leaves out the weight of the beam itself"); ("ends_exchanged", "takes the distance from the other end of the beam") ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* The kinds, their prices, the mistakes that bear on them, and the type of
   their answers (a whole number, or a number that is whole in some
   questions and a fraction in others). Every answer is positive. *)
type shape = Whole | Whole_or_fraction

let kinds =
  [ ("net_acceleration", 1, [ "forces_added" ], Whole); ("load_raised", 1, [ "weight_forgotten"; "acceleration_sign" ], Whole);
    ("load_lowered", 1, [ "weight_forgotten"; "acceleration_sign" ], Whole); ("resultant", 1, [ "forces_added" ], Whole);
    ("held_on_slope", 2, [ "sides_exchanged"; "whole_weight" ], Whole); ("slope_reaction", 2, [ "sides_exchanged"; "whole_weight" ], Whole);
    ("rough_floor", 2, [ "friction_forgotten" ], Whole); ("table_acceleration", 2, [ "one_mass_moved" ], Whole_or_fraction);
    ("table_tension", 2, [ "tension_is_weight" ], Whole_or_fraction); ("balanced_plank", 2, [ "ratio_inverted" ], Whole_or_fraction);
    ("pulley_acceleration", 3, [ "one_mass_moved" ], Whole_or_fraction); ("pulley_tension", 3, [ "tension_is_weight" ], Whole_or_fraction);
    ("rough_slope", 3, [ "friction_forgotten"; "reaction_is_weight" ], Whole_or_fraction);
    ("upward_pull", 3, [ "friction_forgotten"; "reaction_is_weight" ], Whole_or_fraction);
    ("beam_support", 3, [ "beam_weight_forgotten"; "ends_exchanged" ], Whole) ]

let lookup k = List.find_opt (fun (name, _, _, _) -> name = k) kinds

(* The mistakes that some question has listed. *)
let listed : (string, unit) Hashtbl.t = Hashtbl.create 16

let examine k p (q : Rhema_engine.question) =
  let bearing, shape = match lookup k with Some (_, _, bearing, shape) -> (bearing, shape) | None -> ([], Whole) in
  match q.Rhema_engine.answers with
  | [] | _ :: _ :: _ -> fail (Printf.sprintf "%s: one answer was expected for %S" k p)
  | [ answer ] -> (
      match reading answer with
      | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
      | got -> (
          if q.Rhema_engine.answer <> answer then fail (Printf.sprintf "%s: the first answer is not the answer, for %S" k p);
          (match shape with
           | Whole -> if not (is_whole got) then fail (Printf.sprintf "%s: the answer %s is not a whole number, for %S" k (show got) p)
           | Whole_or_fraction -> note (k ^ ": the answer is") (if is_whole got then "a whole number" else "a fraction"));
          if not (positive got) then fail (Printf.sprintf "%s: the answer %s is not a positive number, for %S" k (show got) p);
          match expected q with
          | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
          | want, slips ->
              if got <> want then fail (Printf.sprintf "%s: answer %s, worked out %s, for %S" k (show got) (show want) p);
              if List.map fst slips <> bearing then fail (Printf.sprintf "%s: the mistakes worked out are not those that bear on it" k);
              (* a mistake that comes to the right answer is not one here; nor
                 is an acceleration that is not positive, which is all that
                 taking the reaction to be the weight leaves of some
                 questions, and which nobody enters for a block that is said
                 to slide or a box that is said to speed up *)
              let slips = List.filter (fun (name, slip) -> slip <> want && (name <> "reaction_is_weight" || positive slip)) slips in
              List.iter
                (fun (name, slip) ->
                  if not (told_apart ~whole:(is_whole want) (worth want) (worth slip)) then
                    fail (Printf.sprintf "%s: %s, worked out %s, is too near the answer %s, for %S" k name (show slip) (show want) p))
                slips;
              let due = List.map fst slips in
              let made = q.Rhema_engine.mistakes in
              let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) made in
              List.iter (fun name -> Hashtbl.replace listed name ()) names;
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
                      | given -> (
                          if not (told_apart ~whole:(is_whole got) (worth got) (worth given)) then
                            fail (Printf.sprintf "%s: %s gives %s, too near the answer %s, for %S" k m.mistake (show given) (show got) p);
                          match List.assoc_opt m.mistake slips with
                          | Some slip when given <> slip ->
                              fail (Printf.sprintf "%s: %s gives %s, worked out %s, for %S" k m.mistake (show given) (show slip) p)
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
  (* two draws in five of the box pulled upward are turned away *)
  (let kept = List.length upward_offered in
   if abs ((5 * (upward_drawn - kept)) - (2 * upward_drawn)) * 20 > upward_drawn * 5 then
     fail (Printf.sprintf "%d of the %d boxes pulled upward are turned away, which is not two in five" (upward_drawn - kept) upward_drawn));
  let base = load_file "forces.rhm" in
  let seen = Hashtbl.create 16 and generated = Hashtbl.create 4 in
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at cost - 1 do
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
    if count < questions_at cost / 2 then fail (Printf.sprintf "only %d questions at cost %d" count cost)
  done;
  List.iter (fun (k, _, _, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) kinds;
  List.iter (fun name -> if not (Hashtbl.mem listed name) then fail ("a mistake that no question lists: " ^ name)) declared_order;
  (* Every choice the grammar offers is taken at least once, and no other. *)
  let range first last = List.map string_of_int (ints first last) in
  let multiples factor first last = List.map (fun n -> string_of_int (factor * n)) (ints first last) in
  let gravity k = (k ^ ": gravity", [ "10" ]) in
  let signs = [ "positive"; "nothing"; "negative" ] in
  let cable k = [ gravity k; (k ^ ": mass", range 2 20); (k ^ ": acceleration", range 2 5) ] in
  let smooth k =
    [ gravity k; (k ^ ": slope", List.map (fun (rise, along) -> Printf.sprintf "%d in %d" rise along) slopes);
      (k ^ ": mass on a slope of length 5", range 2 7); (k ^ ": mass on a slope of length 13", multiples 13 2 7);
      (k ^ ": mass on a slope of length 17", multiples 17 2 7); (k ^ ": mass on a slope of length 25", multiples 5 2 7) ]
  in
  let table k = [ gravity k; (k ^ ": mass on the table", range 2 9); (k ^ ": mass that hangs", range 2 9) ] in
  let pulley k = [ gravity k; (k ^ ": lighter mass", range 2 9); (k ^ ": difference of the masses", range 1 7) ] in
  let sorts =
    List.filter_map
      (fun (k, _, _, shape) -> if shape = Whole_or_fraction then Some (k ^ ": the answer is", [ "a whole number"; "a fraction" ]) else None)
      kinds
  in
  let choices =
    [ ("net_acceleration: mass", range 2 12); ("net_acceleration: force that pushes back", range 2 20);
      ("net_acceleration: acceleration", range 2 6) ]
    @ cable "load_raised" @ cable "load_lowered"
    @ [ ("load_lowered: the mass times the acceleration is", [ "the tension"; "another number" ]);
        ("resultant: triangle", [ "3, 4"; "5, 12"; "8, 15"; "7, 24"; "20, 21"; "9, 40" ]); ("resultant: scale", range 1 6);
        ("resultant: the larger force is named", [ "first"; "second" ]) ]
    @ smooth "held_on_slope" @ smooth "slope_reaction"
    @ [ gravity "rough_floor"; ("rough_floor: mass", multiples 2 1 6); ("rough_floor: coefficient of friction", List.map show coefficients);
        ("rough_floor: acceleration", range 1 5) ]
    @ table "table_acceleration" @ table "table_tension"
    @ [ ("balanced_plank: first load", range 2 12); ("balanced_plank: distance", range 2 6); ("balanced_plank: second load", range 2 12);
        ("balanced_plank: the heavier load is", [ "the first"; "the second" ]) ]
    @ pulley "pulley_acceleration" @ pulley "pulley_tension"
    @ [ gravity "rough_slope"; ("rough_slope: slope and friction", sliding_offered);
        ("rough_slope: with the weight for the reaction the acceleration is", signs); gravity "upward_pull"; ("upward_pull: mass", range 2 10);
        ("upward_pull: force", multiples 5 2 10); ("upward_pull: coefficient of friction", [ "1/5"; "1/4"; "2/5"; "1/2" ]);
        ("upward_pull: sine", [ "3/5"; "4/5" ]); ("upward_pull: question", upward_offered);
        ("upward_pull: with the weight for the reaction the acceleration is", signs); ("beam_support: length", range 5 10) ]
    (* the whole metres from 2 to 2 short of the length, but for the middle *)
    @ List.map
        (fun length ->
          ( Printf.sprintf "beam_support: distance on a beam of %d metres" length,
            List.map string_of_int (List.filter (fun place -> 2 * place <> length) (ints 2 (length - 2))) ))
        (ints 5 10)
    @ [ ("beam_support: load over ten times the length", range 1 6); ("beam_support: weight of the beam over 20", range 1 10);
        ("beam_support: the load stands", [ "nearer A"; "nearer B" ]) ]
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
  if !failures = 0 then print_endline "Rhema forces tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d forces test(s) failed." !failures);
    exit 1
  end
