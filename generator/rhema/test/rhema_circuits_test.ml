(* Independent checks for circuits.rhm. Nothing here uses the grammar's
   formulas, and in particular not the rules for resistors in series and in
   parallel. Every question is matched against the whole sentence of its
   form, each number in the sentence is read from its place, the sentence is
   written out again from the numbers read (with "ohm" after a 1 and "ohms"
   after any other number) and must be the prompt, and the answer is found
   again by solving the circuit that the sentence describes. A circuit is a
   list of branches between nodes, each a resistance in series with an emf
   (either of which may be nothing); the unknowns are the potential of every
   node but the earth and the current in every branch; the equations are
   Ohm's law for every branch and Kirchhoff's current law at every node; and
   they are solved by elimination in exact fractions. What is found is put
   back into the equations, the current law is checked at the earth, and the
   power that the sources give must be the heat of the resistances. The
   engine's answer must be the very fraction found. Form by form:

   - ohm_voltage: the printed current is fed through the resistor, and the
     voltage across it is read. The mistake divided_for_multiplied gives the
     resistance over the current.
   - ohm_current: a battery of the printed voltage is put across the
     resistor, and the current is read. The mistake multiplied_for_divided
     gives the product of the two printed numbers, and ratio_inverted the
     resistance over the voltage.
   - ohm_resistance: the equation "the current times R is the voltage" is
     solved for R, and a battery of the printed voltage across a resistor of
     that many ohms must drive the printed current. The mistakes are those
     of the current, with the current over the voltage for the ratio turned
     over. In all three the current and the resistance are whole numbers and
     different ones, so that the answer is never a number of the question.
   - series_resistance, parallel_resistance: the two resistors are joined as
     the sentence says, a current of 1 ampere and then of 4 is fed through
     the two, and the voltage across them over the current is their joint
     resistance; a battery of 12 volts across them must then drive 12 volts'
     worth of current. The mistake rules_exchanged solves the circuit with
     the two joined the other way, and reciprocal_left adds the two
     reciprocals and leaves the sum as it is. The two resistances are
     different.
   - resistor_power: one kind with three wordings. With a voltage and a
     current, the resistor that takes this current under this voltage is
     found from one equation and the current is fed through it; with a
     voltage and a resistance, a battery is put across the resistor; with a
     current and a resistance, the current is fed through. The answer is the
     voltage lost over the resistor times the current through it. The
     mistake divided_for_multiplied (first wording) gives the voltage over
     the current; square_forgotten gives what the formula leaves without its
     square, which is the current of the solved circuit (second wording) or
     the voltage across the resistor (third). Each question lists one of the
     two. The two printed numbers are different.
   - voltage_share: a battery across the two resistors in a chain; the
     voltage across the resistor that the sentence names (the second, always)
     is read. The mistake other_resistor reads the voltage across the other
     one. The mistake sum_not_used gives the battery's voltage times the
     named resistance over the other one alone; it is listed exactly where
     the named resistor is the smaller of the two, which is where it gives
     less than the battery has (elsewhere it gives more, and nobody enters
     that). The two resistances are different, so the sentence names one
     resistor.
   - current_share: the printed current is fed into the two resistors side
     by side; the current in the named one (the first, always) is read. The
     mistake own_resistance_used solves "the two currents are to each other
     as the resistances, and add up to the whole", and equal_split "the two
     currents are equal, and add up to the whole".
   - mixed_resistance, mixed_current: the pair side by side between two
     nodes and the third resistor from there to the top; a test current for
     the resistance, the printed battery for the current. The mistake
     all_series solves the three in one chain. The promise: the pair is one
     of the six whose joint resistance is whole, named either way round.
   - battery_current, terminal_voltage: one branch with the emf and the
     internal resistance, one with the resistor; the current, and the
     potential between the terminals. The mistake internal_ignored solves
     the circuit with a battery without resistance, and drop_given gives the
     internal resistance times the current. Where the resistor is of the
     internal resistance the voltage lost inside IS the terminal voltage,
     and the mistake must not be listed there.
   - capacitance_series, capacitance_parallel: a charge is put on the top
     node; the unknowns are the potentials and the charge of each capacitor;
     the equations are "the charge is the capacitance times the voltage" for
     each and the balance of charge at each node (so two in a chain carry
     the same charge, and two side by side have the same voltage). The
     capacitance is the charge over the potential of the top, the same for
     two charges. The mistake resistor_rule solves the same circuit with
     resistors of those sizes.
   - energy_cost: the energy in joules (watts times hours times 3600
     seconds) over the joules of a kilowatt-hour (1000 watts for 3600
     seconds), times the price. The mistake watts_not_changed takes the
     printed number of watts for kilowatts.
   - shared_current, shared_voltage: four nodes (N, P and the positive
     terminals) and five branches. The promises: each battery gives a whole
     number of amperes, 1 to 4, so that neither is charged by the other. The
     mistake one_loop solves one loop of both batteries and the three
     resistors, and branches_separate solves the circuit twice, each time
     with one battery and its resistor taken away, and adds the two currents
     in the shared resistor (and the two voltages across it). The loop comes
     to the right answer in one question in 24, and is not listed there.
   - load_power: the circuit of the battery form, and the heat of the
     resistor. The promises: the emf is a multiple of R + r, and the current
     is whole (2 to 4), so that the answer is never the printed resistance
     of the resistor (it is the printed emf in the two questions of 81 with
     2 amperes and a resistor of the internal resistance). The mistake
     internal_ignored solves the circuit with a battery without resistance,
     and total_power adds the heat inside the battery.
   - bridge_balance: R1 and R2 are put across a battery (of 12 volts, and of
     5), which gives the potential of the point between them; for the meter
     to show nothing the point between R3 and R4 is at the same potential,
     so R3 carries the rest of the battery's voltage over R3 in amperes, all
     of which goes on through R4; R4 is the potential over that current.
     Then the whole bridge is built, with a meter of 1 ohm and of 9, and the
     current in the meter must be exactly nothing, while with one ohm more
     in R4 it is not. The mistake ratio_inverted gives R3 times R1 over R2,
     and opposite_product solves R3 x = R1 R2. The promises: R1 is neither
     R2 nor R3 (the answer would be R3 or R2), and the three resistances are
     a m, b m and a n for some a, b of 1 to 5 and m, n of 1 to 6.
   - branch_power: the circuit of the mixed form with the printed battery;
     the heat of the resistor that the sentence names (the first of the
     pair, always). The promises: the resistor in series is of neither
     resistance of the pair, so the sentence names one resistor; the battery
     gives a whole number of amperes, 1 to 4. The mistake whole_current_used
     feeds the battery's whole current through the named resistor alone, and
     battery_voltage_used puts the battery across it alone.

   Every answer is a positive whole number or fraction: whole in the forms
   of Ohm's law, the resistance in series, the mixed resistance, the
   capacitance in parallel, the two batteries, the load and the bridge; of
   both sorts in the others; a whole number or a half for the cost. No unit
   is in the plural after a 1.

   Besides the answers: the mistakes that bear on a question are listed, in
   the order of their declarations, each with the value found here,
   described in the words of the header's list, and far enough from the
   right answer for WeBWorK's grading (one part in a thousand) not to take
   it for right: more than 1% away, or, where the right answer is a whole
   number, which the engine has graded more tightly, a different number
   more than 0.2% away below 1000; a mistake that comes to the right answer
   is left out, and so is sum_not_used where it gives more than the battery
   has, and no other; each of the twenty-one mistakes is listed on some
   question of each kind it bears on. Each kind appears at its price alone
   and spends its budget; a budget outside 1..3 gives no question; the
   budget the grammar sets itself is the middle price; and the numbers each
   form is asked with are exactly those the grammar offers, none missing
   and none more. The ranges and the descriptions are the only things taken
   from the grammar. The weights are not looked at.

   The working of this file is itself tried first: the fractions, the
   solver, the reading of a sentence, and the circuits against textbook
   exercises whose answers are known. *)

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

(* ---- Exact fractions -------------------------------------------------------- *)

(* A fraction in lowest terms with a positive denominator. *)
type fraction = { top : int; bottom : int }

let rec gcd a b = if b = 0 then abs a else gcd b (a mod b)

let fraction n d =
  if d = 0 then failwith "a fraction over 0";
  let g = gcd n d * if d < 0 then -1 else 1 in
  { top = n / g; bottom = d / g }

let of_int n = fraction n 1
let nothing = of_int 0
let one = of_int 1
let plus a b = fraction ((a.top * b.bottom) + (b.top * a.bottom)) (a.bottom * b.bottom)
let minus a b = fraction ((a.top * b.bottom) - (b.top * a.bottom)) (a.bottom * b.bottom)
let times a b = fraction (a.top * b.top) (a.bottom * b.bottom)
let over a b = fraction (a.top * b.bottom) (a.bottom * b.top)
let positive a = a.top > 0
let is_whole a = a.bottom = 1
let worth a = float_of_int a.top /. float_of_int a.bottom
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom
let sum = List.fold_left plus nothing

(* The whole number that a fraction is. *)
let whole_of what a = if is_whole a then a.top else failwith (Printf.sprintf "%s is %s, not a whole number" what (show a))

(* ---- Linear equations -------------------------------------------------------- *)

(* What an equation makes of values for its unknowns: its left side. An
   equation is the coefficients of the unknowns, in their order, and its
   right side. *)
let left_side coefficients values = List.fold_left2 (fun total c v -> plus total (times c v)) nothing coefficients values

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
      if other <> column && rows.(other).(column).top <> 0 then begin
        let factor = over rows.(other).(column) row.(column) in
        rows.(other) <- Array.mapi (fun i entry -> minus entry (times factor row.(i))) rows.(other)
      end
    done
  done;
  let found = List.init n (fun i -> over rows.(i).(n) rows.(i).(i)) in
  List.iter (fun (coefficients, right) -> if left_side coefficients found <> right then failwith "what was found does not solve the equations") equations;
  found

(* The one unknown of one equation, c x = right. *)
let unknown_of ~times_it:c ~is:right = match solve [ ([ c ], right) ] with [ x ] -> x | _ -> failwith "one unknown was expected"

(* ---- Circuits of batteries and resistors ------------------------------------- *)

(* A branch joins two nodes: a resistance in series with an emf that drives
   the current from its tail to its head. A resistor has no emf, and a
   battery without internal resistance no resistance. The current of a
   branch is counted from its tail to its head. Node 0 is the earth, whose
   potential is nothing. *)
type branch = { tail : int; head : int; ohms : fraction; emf : fraction }

let resistor_of tail head ohms = { tail; head; ohms; emf = nothing }
let resistor tail head ohms = resistor_of tail head (of_int ohms)
let battery ?(inner = 0) ~minus ~plus:positive_terminal volts = { tail = minus; head = positive_terminal; ohms = of_int inner; emf = of_int volts }

(* A circuit at rest: the potential of each node and the current of each
   branch. *)
type state = { potential : fraction array; current : fraction array }

(* The state of a circuit of so many nodes, with currents fed into some of
   its nodes from outside (what is fed in leaves at the earth). The unknowns
   are the potentials of the nodes 1, 2, ... and then the currents of the
   branches. Ohm's law for a branch: from the tail to the head the potential
   rises by the emf and falls by the resistance times the current,
   V(head) - V(tail) + R i = E. Kirchhoff's law at a node: the currents that
   leave it less those that arrive are what is fed in. *)
let settle ?(fed = []) nodes branches =
  let count = List.length branches in
  let unknowns = nodes - 1 + count in
  List.iter
    (fun b -> if b.tail < 0 || b.tail >= nodes || b.head < 0 || b.head >= nodes || b.tail = b.head then failwith "a branch that does not join two nodes of the circuit")
    branches;
  List.iter (fun (node, _) -> if node < 1 || node >= nodes then failwith "a current fed into a node that the circuit does not have") fed;
  let fed_at node = sum (List.filter_map (fun (at, amperes) -> if at = node then Some amperes else None) fed) in
  let laws_of_ohm =
    List.mapi
      (fun k b ->
        let row = Array.make unknowns nothing in
        if b.head > 0 then row.(b.head - 1) <- one;
        if b.tail > 0 then row.(b.tail - 1) <- fraction (-1) 1;
        row.(nodes - 1 + k) <- b.ohms;
        (Array.to_list row, b.emf))
      branches
  in
  let leaving node =
    let row = Array.make unknowns nothing in
    List.iteri
      (fun k b ->
        if b.tail = node then row.(nodes - 1 + k) <- one;
        if b.head = node then row.(nodes - 1 + k) <- fraction (-1) 1)
      branches;
    Array.to_list row
  in
  let laws_of_kirchhoff = List.init (nodes - 1) (fun n -> (leaving (n + 1), fed_at (n + 1))) in
  let found = Array.of_list (solve (laws_of_ohm @ laws_of_kirchhoff)) in
  let potential = Array.init nodes (fun node -> if node = 0 then nothing else found.(node - 1)) in
  let current = Array.init count (fun k -> found.(nodes - 1 + k)) in
  (* what is fed in leaves at the earth *)
  let at_the_earth = sum (List.mapi (fun k b -> if b.head = 0 then current.(k) else if b.tail = 0 then minus nothing current.(k) else nothing) branches) in
  if at_the_earth <> sum (List.map snd fed) then failwith "the currents at the earth do not balance";
  (* the power of the batteries and of what is fed in is the heat of the resistances *)
  let given = plus (sum (List.mapi (fun k b -> times b.emf current.(k)) branches)) (sum (List.map (fun (node, amperes) -> times amperes potential.(node)) fed)) in
  let heated = sum (List.mapi (fun k b -> times b.ohms (times current.(k) current.(k))) branches) in
  if given <> heated then failwith "the power given is not the heat";
  { potential; current }

(* The voltage between two nodes, the current of a branch, and the heat that
   the resistance of a branch gives off each second: the voltage lost over
   it times the current through it. *)
let across state high low = minus state.potential.(high) state.potential.(low)
let through state k = state.current.(k)

let heat branches state k =
  let lost = times (List.nth branches k).ohms state.current.(k) in
  times lost state.current.(k)

(* The resistance of a net of resistors between a node and the earth: a
   current of 1 ampere, and of 4, is fed in at the node, and the potential
   there over the current is the resistance; a battery of 12 volts between
   the two must then drive 12 volts' worth of current. *)
let resistance_between nodes branches ~top =
  let with_current amperes = over (settle ~fed:[ (top, of_int amperes) ] nodes branches).potential.(top) (of_int amperes) in
  let resistance = with_current 1 in
  if with_current 4 <> resistance then failwith "the resistance depends on the current";
  let driven = through (settle nodes (battery ~minus:0 ~plus:top 12 :: branches)) 0 in
  if times resistance driven <> of_int 12 then failwith "a battery does not see the same resistance";
  resistance

(* Two things between a top node and the earth, in a chain (through a node
   between them) or side by side: the number of nodes, the two branches, and
   the top. *)
type joined = Chain | Side_by_side

let two joined make first second =
  match joined with Chain -> (3, [ make 2 1 first; make 1 0 second ], 2) | Side_by_side -> (2, [ make 1 0 first; make 1 0 second ], 1)

let other_way = function Chain -> Side_by_side | Side_by_side -> Chain

let resistance_of_two joined first second =
  let nodes, branches, top = two joined resistor first second in
  resistance_between nodes branches ~top

(* Two resistors side by side between node 1 and the earth and a third from
   the top, node 2, to node 1; and the three in one chain. *)
let pair_and_one ~first ~second ~alone = (3, [ resistor 2 1 alone; resistor 1 0 first; resistor 1 0 second ], 2)
let three_in_a_chain ~first ~second ~alone = (4, [ resistor 3 2 alone; resistor 2 1 first; resistor 1 0 second ], 3)

(* A battery with an internal resistance joined to a resistor: the branches
   (the battery is branch 0, the resistor branch 1) and their state. *)
let battery_and_load ~emf ~inner ~load =
  let branches = [ battery ~inner ~minus:0 ~plus:1 emf; resistor 1 0 load ] in
  (branches, settle 2 branches)

(* Two batteries with their negative terminals at N (the earth), each joined
   to P (node 1) through a resistor of its own, and a resistor from P to N:
   the currents of the two batteries, the current in the shared resistor and
   the voltage between P and N. *)
let two_batteries ~first:(e, a) ~second:(f, b) ~shared =
  let state = settle 4 [ battery ~minus:0 ~plus:2 e; battery ~minus:0 ~plus:3 f; resistor 2 1 a; resistor 3 1 b; resistor 1 0 shared ] in
  (through state 2, through state 3, through state 4, across state 1 0)

(* The same parts in one loop: the current in the shared resistor and the
   voltage across it. *)
let one_loop ~first:(e, a) ~second:(f, b) ~shared =
  let state = settle 5 [ battery ~minus:0 ~plus:1 e; resistor 1 2 a; battery ~minus:2 ~plus:3 f; resistor 3 4 b; resistor 4 0 shared ] in
  (through state 4, across state 4 0)

(* One battery, its resistor and the shared one, the other branch not being
   there: the current in the shared resistor and the voltage across it. *)
let one_branch (e, a) ~shared =
  let state = settle 3 [ battery ~minus:0 ~plus:2 e; resistor 2 1 a; resistor 1 0 shared ] in
  (through state 2, across state 1 0)

(* The fourth resistor of a bridge whose meter shows no current. R1 and R2
   across a battery give the potential of the point between them; the point
   between R3 and R4 is to be at the same potential, so R3 carries the rest
   of the battery's voltage over R3, all of which goes on through R4. *)
let fourth_of_bridge ~r1 ~r2 ~r3 =
  let with_battery volts =
    let left = settle 3 [ battery ~minus:0 ~plus:2 volts; resistor 2 1 r1; resistor 1 0 r2 ] in
    let level = across left 1 0 in
    let through_r3 = over (minus (of_int volts) level) (of_int r3) in
    over level through_r3
  in
  let fourth = with_battery 12 in
  if with_battery 5 <> fourth then failwith "the fourth resistor depends on the battery";
  fourth

(* The current in the meter of a bridge: node 3 is the positive terminal,
   node 1 lies between R1 and R2 and node 2 between R3 and R4. *)
let meter_current ?(volts = 12) ~meter (r1, r2, r3, r4) =
  let state =
    settle 4
      [ battery ~minus:0 ~plus:3 volts; resistor 3 1 r1; resistor_of 1 0 r2; resistor 3 2 r3; resistor_of 2 0 r4; resistor 1 2 meter ]
  in
  through state 5

(* ---- Capacitors ---------------------------------------------------------------- *)

(* A capacitor between two nodes. *)
type capacitor = { above : int; below : int; farads : fraction }

let capacitor above below farads = { above; below; farads = of_int farads }

(* The capacitance of a net of capacitors between a node and the earth. A
   charge is put on the node. The unknowns are the potentials of the nodes
   and the charge of each capacitor (so much on its upper plate and as much
   less on its lower one); the equations are q = C (V(above) - V(below)) for
   each capacitor, and at each node the charges of the plates joined there
   add up to what was put on it. The capacitance is the charge over the
   potential of the node, and is to be the same for two charges. *)
let capacitance_between nodes capacitors ~top =
  let count = List.length capacitors in
  let unknowns = nodes - 1 + count in
  let with_charge coulombs =
    let laws_of_capacitors =
      List.mapi
        (fun k c ->
          let row = Array.make unknowns nothing in
          row.(nodes - 1 + k) <- one;
          if c.above > 0 then row.(c.above - 1) <- minus nothing c.farads;
          if c.below > 0 then row.(c.below - 1) <- c.farads;
          (Array.to_list row, nothing))
        capacitors
    in
    let balance node =
      let row = Array.make unknowns nothing in
      List.iteri
        (fun k c ->
          if c.above = node then row.(nodes - 1 + k) <- one;
          if c.below = node then row.(nodes - 1 + k) <- fraction (-1) 1)
        capacitors;
      (Array.to_list row, if node = top then of_int coulombs else nothing)
    in
    let found = solve (laws_of_capacitors @ List.init (nodes - 1) (fun n -> balance (n + 1))) in
    over (of_int coulombs) (List.nth found (top - 1))
  in
  let capacitance = with_charge 1 in
  if with_charge 6 <> capacitance then failwith "the capacitance depends on the charge";
  capacitance

let capacitance_of_two joined first second =
  let nodes, capacitors, top = two joined capacitor first second in
  capacitance_between nodes capacitors ~top

(* ---- Energy --------------------------------------------------------------------- *)

let seconds_in_an_hour = 3600

(* A kilowatt-hour is a thousand watts for an hour, in joules. *)
let joules_in_a_kilowatt_hour = 1000 * seconds_in_an_hour

(* What the energy of so many watts for so many hours costs, at a price for
   each kilowatt-hour. *)
let cost_of ~watts ~hours ~price =
  let joules = watts * hours * seconds_in_an_hour in
  times (of_int price) (fraction joules joules_in_a_kilowatt_hour)

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when n >= 0 && string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

(* A sentence is written here with # where a number stands and with ohm(s)
   where the unit of the number before it stands, which is "ohm" after a 1
   and "ohms" after any other number. *)
let unit_mark = Str.regexp_string "ohm(s)"

(* The sentence with its numbers in their places. *)
let written sentence numbers =
  let rec go pieces numbers before =
    match (pieces, numbers) with
    | [ last ], [] -> [ unit_after before last ]
    | piece :: pieces, n :: numbers -> unit_after before piece :: string_of_int n :: go pieces numbers (Some n)
    | _ -> failwith "the sentence does not have that many numbers"
  and unit_after before piece =
    match before with
    | Some n -> Str.global_replace unit_mark (if n = 1 then "ohm" else "ohms") piece
    | None -> piece
  in
  String.concat "" (go (String.split_on_char '#' sentence) numbers None)

(* The numbers of a prompt that is the sentence from end to end: it is
   matched with either unit, and must then be the sentence written out with
   the numbers read. *)
let read sentence prompt =
  let pieces = String.split_on_char '#' sentence in
  let pattern =
    String.concat "\\([0-9]+\\)" (List.map (fun piece -> String.concat "ohms?" (List.map Str.quote (Str.split_delim unit_mark piece))) pieces)
  in
  if Str.string_match (Str.regexp pattern) prompt 0 && Str.match_end () = String.length prompt then begin
    let numbers = List.init (List.length pieces - 1) (fun n -> integer (Str.matched_group (n + 1) prompt)) in
    if written sentence numbers <> prompt then failwith "a unit is in the plural after 1, or in the singular after another number";
    numbers
  end
  else failwith "the wording is not the expected one"

(* Whether a text has a 1 before a unit that is in the plural. *)
let one_before_a_unit =
  let pattern = Str.regexp (Str.quote "[`1`] " ^ "\\(ohms\\|volts\\|amperes\\|watts\\|microfarads\\|hours\\|cents\\)") in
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

let ohm_voltage_sentence = "A current of [`#`] amperes flows through a resistor of [`#`] ohms. Find the voltage across the resistor, in volts."
let ohm_current_sentence = "A voltage of [`#`] volts is put across a resistor of [`#`] ohms. Find the current through the resistor, in amperes."
let ohm_resistance_sentence = "A voltage of [`#`] volts across a resistor drives a current of [`#`] amperes through it. Find the resistance, in ohms."

(* The current and the resistance of a question on Ohm's law, which are to
   be different numbers. *)
let note_ohm k ~amperes ~ohms =
  if amperes = ohms then failwith "the current and the resistance are the same number";
  note_number (k ^ ": current") amperes;
  note_number (k ^ ": resistance") ohms

let examine_ohm k prompt =
  match k with
  | "ohm_voltage" -> (
      match read ohm_voltage_sentence prompt with
      | [ amperes; ohms ] ->
          note_ohm k ~amperes ~ohms;
          let state = settle ~fed:[ (1, of_int amperes) ] 2 [ resistor 1 0 ohms ] in
          (across state 1 0, [ ("divided_for_multiplied", fraction ohms amperes) ])
      | _ -> failwith "two fields were expected")
  | "ohm_current" -> (
      match read ohm_current_sentence prompt with
      | [ volts; ohms ] ->
          let state = settle 2 [ battery ~minus:0 ~plus:1 volts; resistor 1 0 ohms ] in
          let right = through state 1 in
          note_ohm k ~amperes:(whole_of "the current" right) ~ohms;
          (right, [ ("multiplied_for_divided", of_int (volts * ohms)); ("ratio_inverted", fraction ohms volts) ])
      | _ -> failwith "two fields were expected")
  | _ -> (
      match read ohm_resistance_sentence prompt with
      | [ volts; amperes ] ->
          let right = unknown_of ~times_it:(of_int amperes) ~is:(of_int volts) in
          note_ohm k ~amperes ~ohms:(whole_of "the resistance" right);
          let state = settle 2 [ battery ~minus:0 ~plus:1 volts; resistor_of 1 0 right ] in
          if through state 1 <> of_int amperes then failwith "the resistance found does not take the printed current";
          (right, [ ("multiplied_for_divided", of_int (volts * amperes)); ("ratio_inverted", fraction amperes volts) ])
      | _ -> failwith "two fields were expected")

let pair_sentence joined =
  "Resistors of [`#`] ohms and [`#`] ohms are joined in "
  ^ (match joined with Chain -> "series" | Side_by_side -> "parallel")
  ^ ". Find the resistance of the two together, in ohms."

let examine_pair k prompt =
  let joined = if k = "series_resistance" then Chain else Side_by_side in
  match read (pair_sentence joined) prompt with
  | [ first; second ] ->
      if first = second then failwith "the two resistances are equal";
      note_number (k ^ ": first resistance") first;
      note_number (k ^ ": second resistance") second;
      let right = resistance_of_two joined first second in
      let exchanged = ("rules_exchanged", resistance_of_two (other_way joined) first second) in
      (* the reciprocals added, and the sum left as it is *)
      (right, if joined = Chain then [ exchanged ] else [ exchanged; ("reciprocal_left", plus (fraction 1 first) (fraction 1 second)) ])
  | _ -> failwith "two fields were expected"

let power_asked = " Find the power that the resistor turns into heat, in watts."

let power_sentences =
  [ ("voltage and current", "A voltage of [`#`] volts across a resistor drives a current of [`#`] amperes through it." ^ power_asked);
    ("voltage and resistance", "A voltage of [`#`] volts is put across a resistor of [`#`] ohms." ^ power_asked);
    ("current and resistance", "A current of [`#`] amperes flows through a resistor of [`#`] ohms." ^ power_asked) ]

let examine_power prompt =
  let wording, numbers =
    match List.filter_map (fun (wording, sentence) -> match read sentence prompt with numbers -> Some (wording, numbers) | exception Failure _ -> None) power_sentences with
    | [ found ] -> found
    | _ -> failwith "the wording is not one of the three expected"
  in
  match numbers with
  | [ x; y ] -> (
      if x = y then failwith "the two numbers are equal";
      note "resistor_power: wording" wording;
      note_number (Printf.sprintf "resistor_power: first number with a %s" wording) x;
      note_number (Printf.sprintf "resistor_power: second number with a %s" wording) y;
      match wording with
      | "voltage and current" ->
          (* the resistor that takes this current under this voltage *)
          let ohms = unknown_of ~times_it:(of_int y) ~is:(of_int x) in
          let branches = [ resistor_of 1 0 ohms ] in
          let state = settle ~fed:[ (1, of_int y) ] 2 branches in
          if across state 1 0 <> of_int x then failwith "the resistor does not have the printed voltage";
          (heat branches state 0, [ ("divided_for_multiplied", fraction x y) ])
      | "voltage and resistance" ->
          let branches = [ battery ~minus:0 ~plus:1 x; resistor 1 0 y ] in
          let state = settle 2 branches in
          (* without the square, V / R is left: the current *)
          (heat branches state 1, [ ("square_forgotten", through state 1) ])
      | _ ->
          let branches = [ resistor 1 0 y ] in
          let state = settle ~fed:[ (1, of_int x) ] 2 branches in
          (* without the square, I R is left: the voltage *)
          (heat branches state 0, [ ("square_forgotten", across state 1 0) ]))
  | _ -> failwith "two fields were expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

let voltage_share_sentence =
  "Resistors of [`#`] ohms and [`#`] ohms are joined in series across a battery of [`#`] volts. Find the voltage across the resistor of [`#`] ohms, in volts."

(* Which of two different resistors a sentence names. *)
let named_of ~first ~second named =
  if first = second then failwith "the two resistances are equal, and the sentence names neither";
  if named = first then `First else if named = second then `Second else failwith "the resistor asked for is not one of the two"

let examine_voltage_share prompt =
  match read voltage_share_sentence prompt with
  | [ first; second; volts; named ] ->
      let which = named_of ~first ~second named in
      note "voltage_share: the resistor asked for is" (if which = `First then "the first" else "the second");
      note_number "voltage_share: first resistance" first;
      note_number "voltage_share: second resistance" second;
      note_number "voltage_share: battery" volts;
      let state = settle 3 [ battery ~minus:0 ~plus:2 volts; resistor 2 1 first; resistor 1 0 second ] in
      let of_first = across state 2 1 and of_second = across state 1 0 in
      let right, of_other, other = if which = `First then (of_first, of_second, second) else (of_second, of_first, first) in
      (* the battery's voltage times the named resistance over the other one
         alone: less than the battery has where the named resistor is the
         smaller, and more where it is the larger *)
      let over_one = fraction (volts * named) other in
      let short_of_battery = positive (minus (of_int volts) over_one) in
      if short_of_battery <> (named < other) then failwith "dividing by the other resistance alone is not on the expected side of the battery's voltage";
      note "voltage_share: dividing by the other resistance alone gives" (if short_of_battery then "less than the battery has" else "more than the battery has");
      (* where it gives more it is not a mistake that is looked for, which is
         said here as the engine says it: by the right answer *)
      (right, [ ("other_resistor", of_other); ("sum_not_used", if short_of_battery then over_one else right) ])
  | _ -> failwith "four fields were expected"

let current_share_sentence =
  "A current of [`#`] amperes divides between resistors of [`#`] ohms and [`#`] ohms that are joined in parallel. Find the current through the resistor of [`#`] ohms, in amperes."

(* The first of two currents that are to each other as two numbers and add
   up to a whole. *)
let shared_as (mine, yours) ~whole =
  match solve [ ([ of_int yours; of_int (-mine) ], nothing); ([ one; one ], of_int whole) ] with
  | [ first; _ ] -> first
  | _ -> failwith "two unknowns were expected"

let examine_current_share prompt =
  match read current_share_sentence prompt with
  | [ total; first; second; named ] ->
      let which = named_of ~first ~second named in
      note "current_share: the resistor asked for is" (if which = `First then "the first" else "the second");
      note_number "current_share: current" total;
      note_number "current_share: first resistance" first;
      note_number "current_share: second resistance" second;
      let state = settle ~fed:[ (1, of_int total) ] 2 [ resistor 1 0 first; resistor 1 0 second ] in
      let right = through state (if which = `First then 0 else 1) in
      let other = if which = `First then second else first in
      (right, [ ("own_resistance_used", shared_as (named, other) ~whole:total); ("equal_split", shared_as (1, 1) ~whole:total) ])
  | _ -> failwith "four fields were expected"

let pair_and_one_words = "Resistors of [`#`] ohms and [`#`] ohms are joined in parallel, and the pair is joined in series with a resistor of [`#`] ohm(s)"
let mixed_resistance_sentence = pair_and_one_words ^ ". Find the resistance of the three together, in ohms."
let mixed_current_sentence = pair_and_one_words ^ " across a battery of [`#`] volts. Find the current that the battery gives, in amperes."

(* A pair of resistors as it is named, whose resistance side by side is to
   be whole. *)
let describe_pair first second =
  ignore (whole_of "the resistance of the pair" (resistance_of_two Side_by_side first second));
  Printf.sprintf "%d and %d" first second

let examine_mixed k prompt =
  let found first second alone =
    note (k ^ ": pair") (describe_pair first second);
    note_number (k ^ ": resistor in series") alone;
    (pair_and_one ~first ~second ~alone, three_in_a_chain ~first ~second ~alone)
  in
  if k = "mixed_resistance" then
    match read mixed_resistance_sentence prompt with
    | [ first; second; alone ] ->
        let (nodes, branches, top), (chain_nodes, chain, chain_top) = found first second alone in
        (resistance_between nodes branches ~top, [ ("all_series", resistance_between chain_nodes chain ~top:chain_top) ])
    | _ -> failwith "three fields were expected"
  else
    match read mixed_current_sentence prompt with
    | [ first; second; alone; volts ] ->
        note_number (k ^ ": battery") volts;
        let (nodes, branches, top), (chain_nodes, chain, chain_top) = found first second alone in
        let given nodes branches top = through (settle nodes (battery ~minus:0 ~plus:top volts :: branches)) 0 in
        (given nodes branches top, [ ("all_series", given chain_nodes chain chain_top) ])
    | _ -> failwith "four fields were expected"

let battery_words = "A battery has an emf of [`#`] volts and an internal resistance of [`#`] ohm(s). It is joined to a resistor of [`#`] ohms. Find "
let battery_current_sentence = battery_words ^ "the current, in amperes."
let terminal_voltage_sentence = battery_words ^ "the voltage across the terminals of the battery, in volts."

let examine_battery k prompt =
  match read (if k = "battery_current" then battery_current_sentence else terminal_voltage_sentence) prompt with
  | [ emf; inner; load ] ->
      note_number (k ^ ": emf") emf;
      note_number (k ^ ": internal resistance") inner;
      note_number (k ^ ": resistor") load;
      let _, state = battery_and_load ~emf ~inner ~load in
      (* the same with a battery that has no resistance *)
      let _, ideal = battery_and_load ~emf ~inner:0 ~load in
      if k = "battery_current" then (through state 0, [ ("internal_ignored", through ideal 0) ])
      else begin
        let right = across state 1 0 in
        (* what is lost inside: the internal resistance times the current *)
        let lost = times (of_int inner) (through state 0) in
        if plus right lost <> of_int emf then failwith "the terminal voltage and what is lost inside are not the emf";
        note "terminal_voltage: the voltage lost inside is" (if lost = right then "the terminal voltage" else "another number");
        (right, [ ("internal_ignored", across ideal 1 0); ("drop_given", lost) ])
      end
  | _ -> failwith "three fields were expected"

let capacitors_sentence joined =
  "Capacitors of [`#`] microfarads and [`#`] microfarads are joined in "
  ^ (match joined with Chain -> "series" | Side_by_side -> "parallel")
  ^ ". Find the capacitance of the two together, in microfarads."

let examine_capacitors k prompt =
  let joined = if k = "capacitance_series" then Chain else Side_by_side in
  match read (capacitors_sentence joined) prompt with
  | [ first; second ] ->
      if first = second then failwith "the two capacitances are equal";
      note_number (k ^ ": first capacitance") first;
      note_number (k ^ ": second capacitance") second;
      (* resistors of these sizes joined the same way *)
      (capacitance_of_two joined first second, [ ("resistor_rule", resistance_of_two joined first second) ])
  | _ -> failwith "two fields were expected"

let cost_sentence =
  "A heater of [`#`] watts runs for [`#`] hours. A kilowatt-hour of energy costs [`#`] cents. Find the cost of the energy that the heater uses, in cents."

let examine_cost prompt =
  match read cost_sentence prompt with
  | [ watts; hours; price ] ->
      if watts mod 100 <> 0 then failwith "the power is not a whole number of hundreds of watts";
      if price mod 5 <> 0 then failwith "the price is not a multiple of 5 cents";
      note_number "energy_cost: hundreds of watts" (watts / 100);
      note_number "energy_cost: hours" hours;
      note_number "energy_cost: price over 5" (price / 5);
      let right = cost_of ~watts ~hours ~price in
      if right.bottom > 2 then failwith "the cost is neither a whole number of cents nor a half";
      (* the printed number of watts taken for kilowatts *)
      (right, [ ("watts_not_changed", cost_of ~watts:(1000 * watts) ~hours ~price) ])
  | _ -> failwith "three fields were expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

let two_batteries_sentence k =
  "Two batteries, of emf [`#`] volts and [`#`] volts, have their negative terminals joined at a point [`N`]. The positive terminal of the first is joined to a point [`P`] through a resistor of [`#`] ohm(s), and that of the second is joined to [`P`] through a resistor of [`#`] ohm(s). A resistor of [`#`] ohms joins [`P`] and [`N`]. The batteries have no internal resistance. Find the "
  ^ if k = "shared_current" then "current through the resistor that joins [`P`] and [`N`], in amperes." else "voltage between [`P`] and [`N`], in volts."

let examine_two_batteries k prompt =
  match read (two_batteries_sentence k) prompt with
  | [ e; f; a; b; shared ] ->
      let from_first, from_second, current, voltage = two_batteries ~first:(e, a) ~second:(f, b) ~shared in
      if not (positive from_first && positive from_second) then failwith "one of the batteries gives no current, or is charged by the other";
      note_number (k ^ ": current of the first battery") (whole_of "the current of the first battery" from_first);
      note_number (k ^ ": current of the second battery") (whole_of "the current of the second battery" from_second);
      note_number (k ^ ": resistor of the first battery") a;
      note_number (k ^ ": resistor of the second battery") b;
      note_number (k ^ ": shared resistor") shared;
      let loop_current, loop_voltage = one_loop ~first:(e, a) ~second:(f, b) ~shared in
      let first_current, first_voltage = one_branch (e, a) ~shared and second_current, second_voltage = one_branch (f, b) ~shared in
      let right, as_one_loop, apart =
        if k = "shared_current" then (current, loop_current, plus first_current second_current)
        else (voltage, loop_voltage, plus first_voltage second_voltage)
      in
      note (k ^ ": as one loop the circuit gives") (if as_one_loop = right then "the right answer" else "another number");
      (right, [ ("one_loop", as_one_loop); ("branches_separate", apart) ])
  | _ -> failwith "five fields were expected"

let load_sentence = battery_words ^ "the power that this resistor turns into heat, in watts."

let examine_load prompt =
  match read load_sentence prompt with
  | [ emf; inner; load ] ->
      if emf mod (load + inner) <> 0 then failwith "the emf is not a multiple of the two resistances together";
      let branches, state = battery_and_load ~emf ~inner ~load in
      if heat branches state 1 = of_int load then failwith "the answer is the printed resistance of the resistor";
      note_number "load_power: current" (whole_of "the current" (through state 0));
      note_number "load_power: internal resistance" inner;
      note_number "load_power: resistor" load;
      (* the same with a battery that has no resistance *)
      let ideal_branches, ideal = battery_and_load ~emf ~inner:0 ~load in
      ( heat branches state 1,
        [ ("internal_ignored", heat ideal_branches ideal 1); ("total_power", plus (heat branches state 0) (heat branches state 1)) ] )
  | _ -> failwith "three fields were expected"

let bridge_sentence =
  "Resistors [`R_1`] and [`R_2`] are joined in series across a battery, and so are [`R_3`] and [`R_4`], with [`R_1`] and [`R_3`] at the positive terminal. A meter that joins the point between [`R_1`] and [`R_2`] to the point between [`R_3`] and [`R_4`] shows no current. [`R_1 = #`], [`R_2 = #`] and [`R_3 = #`] ohms. Find [`R_4`], in ohms."

let ints first last = List.init (last - first + 1) (fun n -> first + n)

(* The bridges that the grammar offers: the resistances a m, b m and a n
   for different a and b of 1 to 5 and different m and n of 1 to 6. *)
let bridges_offered =
  List.concat_map
    (fun a ->
      List.concat_map
        (fun b -> List.concat_map (fun m -> List.filter_map (fun n -> if a <> b && m <> n then Some (a * m, b * m, a * n) else None) (ints 1 6)) (ints 1 6))
        (ints 1 5))
    (ints 1 5)

let examine_bridge prompt =
  match read bridge_sentence prompt with
  | [ r1; r2; r3 ] ->
      if r1 = r2 then failwith "the first two resistances are equal, and the answer is the third";
      if r1 = r3 then failwith "the first and the third resistances are equal, and the answer is the second";
      if not (List.mem (r1, r2, r3) bridges_offered) then failwith "a bridge that the grammar does not offer";
      note_number "bridge_balance: first resistance" r1;
      note_number "bridge_balance: second resistance" r2;
      note_number "bridge_balance: third resistance" r3;
      note "bridge_balance: first resistance over the second" (show (fraction r1 r2));
      note "bridge_balance: first resistance over the third" (show (fraction r1 r3));
      let right = fourth_of_bridge ~r1 ~r2 ~r3 in
      note "bridge_balance: fourth resistance" (show right);
      List.iter
        (fun meter ->
          if meter_current ~meter (r1, of_int r2, r3, right) <> nothing then failwith "the meter of the bridge shows a current";
          if meter_current ~meter (r1, of_int r2, r3, plus right one) = nothing then failwith "the meter shows no current whatever the fourth resistance is")
        [ 1; 9 ];
      ( right,
        [ ("ratio_inverted", times (of_int r3) (fraction r1 r2)); ("opposite_product", unknown_of ~times_it:(of_int r3) ~is:(of_int (r1 * r2))) ] )
  | _ -> failwith "three fields were expected"

let branch_sentence =
  pair_and_one_words ^ " across a battery of [`#`] volts. Find the power that the resistor of [`#`] ohms turns into heat, in watts."

let examine_branch prompt =
  match read branch_sentence prompt with
  | [ first; second; alone; volts; named ] ->
      if alone = first || alone = second then failwith "the resistor in series is of the same resistance as one of the pair";
      let which = named_of ~first ~second named in
      note "branch_power: the resistor asked for is" (if which = `First then "the first" else "the second");
      note "branch_power: pair" (describe_pair first second);
      note_number "branch_power: resistor in series" alone;
      let nodes, branches, top = pair_and_one ~first ~second ~alone in
      (* the battery is branch 0, the resistor in series 1, the pair 2 and 3 *)
      let branches = battery ~minus:0 ~plus:top volts :: branches in
      let state = settle nodes branches in
      let flow = through state 0 in
      note_number "branch_power: current of the battery" (whole_of "the current of the battery" flow);
      let right = heat branches state (if which = `First then 2 else 3) in
      (* the named resistor alone, with the whole current fed through it, and
         with the battery across it *)
      let fed_whole = [ resistor 1 0 named ] in
      let under_battery = [ battery ~minus:0 ~plus:1 volts; resistor 1 0 named ] in
      ( right,
        [ ("whole_current_used", heat fed_whole (settle ~fed:[ (1, flow) ] 2 fed_whole) 0);
          ("battery_voltage_used", heat under_battery (settle 2 under_battery) 1) ] )
  | _ -> failwith "five fields were expected"

(* The right answer of a question and what each mistake that bears on it
   makes of it, found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match kind q with
  | ("ohm_voltage" | "ohm_current" | "ohm_resistance") as k -> examine_ohm k prompt
  | ("series_resistance" | "parallel_resistance") as k -> examine_pair k prompt
  | "resistor_power" -> examine_power prompt
  | "voltage_share" -> examine_voltage_share prompt
  | "current_share" -> examine_current_share prompt
  | ("mixed_resistance" | "mixed_current") as k -> examine_mixed k prompt
  | ("battery_current" | "terminal_voltage") as k -> examine_battery k prompt
  | ("capacitance_series" | "capacitance_parallel") as k -> examine_capacitors k prompt
  | "energy_cost" -> examine_cost prompt
  | ("shared_current" | "shared_voltage") as k -> examine_two_batteries k prompt
  | "load_power" -> examine_load prompt
  | "bridge_balance" -> examine_bridge prompt
  | "branch_power" -> examine_branch prompt
  | k -> failwith ("unknown kind " ^ k)

(* ---- The engine's answer ------------------------------------------------------ *)

(* The fraction that a value is: every answer of this grammar is a number. *)
let reading = function
  | Rhema_engine.Num n -> fraction n.Rhema_number.numerator n.Rhema_number.denominator
  | other -> failwith ("an answer of an unexpected type: " ^ Rhema_engine.describe_value other)

(* ---- The working of this file, tried on examples --------------------------- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  List.iter
    (fun text -> expect ("this number should be refused: " ^ text) (refused (fun () -> integer text)))
    [ "01"; ""; "+3"; "-3"; "3 "; "3.0"; "x" ];
  expect "a number is read" (integer "36" = 36 && integer "0" = 0);
  expect "sameness" (same 0.0 1e-12 && same 2.4 (12.0 /. 5.0) && (not (same 100.0 100.001)) && not (same 0.0 0.001));
  (* fractions *)
  expect "fractions are in lowest terms" (fraction 6 (-4) = { top = -3; bottom = 2 } && fraction 0 5 = { top = 0; bottom = 1 });
  expect "a fraction over 0 is refused" (refused (fun () -> fraction 1 0));
  expect "the arithmetic of fractions"
    (plus (fraction 1 2) (fraction 1 3) = fraction 5 6
    && minus (fraction 1 2) (fraction 1 3) = fraction 1 6
    && times (fraction 2 3) (fraction 3 4) = fraction 1 2
    && over (fraction 2 3) (fraction 4 9) = fraction 3 2
    && sum [ fraction 1 2; fraction 1 3; fraction 1 6 ] = one
    && positive (fraction 1 9)
    && (not (positive nothing))
    && (not (positive (fraction (-1) 9)))
    && is_whole (fraction 8 4)
    && (not (is_whole (fraction 8 3)))
    && worth (fraction 7 4) = 1.75
    && show (fraction 6 4) = "3/2"
    && show (fraction 6 3) = "2");
  expect "whole numbers are told from others" (whole_of "it" (fraction 8 4) = 2 && refused (fun () -> whole_of "it" (fraction 8 3)));
  (* the solver *)
  expect "x + y = 3 and x - y = 1" (solve [ ([ one; one ], of_int 3); ([ one; of_int (-1) ], one) ] = [ of_int 2; one ]);
  expect "equations that are to be exchanged" (solve [ ([ nothing; of_int 2 ], of_int 3); ([ of_int 4; one ], nothing) ] = [ fraction (-3) 8; fraction 3 2 ]);
  expect "three equations"
    (solve
       [ ([ of_int 2; one; of_int (-1) ], of_int 8); ([ of_int (-3); of_int (-1); of_int 2 ], of_int (-11));
         ([ of_int (-2); one; of_int 2 ], of_int (-3)) ]
    = [ of_int 2; of_int 3; of_int (-1) ]);
  expect "equations that say the same are refused" (refused (fun () -> solve [ ([ one; one ], one); ([ of_int 2; of_int 2 ], of_int 2) ]));
  expect "too few coefficients are refused" (refused (fun () -> solve [ ([ one ], one); ([ one; one ], one) ]));
  expect "a left side" (left_side [ of_int 2; of_int 3 ] [ fraction 1 2; one ] = of_int 4);
  expect "one unknown" (unknown_of ~times_it:(of_int 4) ~is:(of_int 6) = fraction 3 2);
  (* reading *)
  expect "a sentence is written" (written "a [`#`] b [`#`] ohm(s) c" [ 3; 1 ] = "a [`3`] b [`1`] ohm c" && written "[`#`] ohm(s)." [ 12 ] = "[`12`] ohms.");
  expect "a sentence is read" (read "a [`#`] b [`#`] ohm(s) c" "a [`3`] b [`1`] ohm c" = [ 3; 1 ] && read "a [`#`] b [`#`] ohm(s) c" "a [`1`] b [`21`] ohms c" = [ 1; 21 ]);
  List.iter
    (fun prompt -> expect ("this sentence should be refused: " ^ prompt) (refused (fun () -> read "a [`#`] b [`#`] ohm(s) c" prompt)))
    [ "a [`3`] b [`1`] ohms c"; "a [`3`] b [`2`] ohm c"; "a [`3`] b [`2`] ohms c."; "a [`3`] b [`02`] ohms c"; "a [`3`] b [`x`] ohms c"; " a [`3`] b [`2`] ohms c" ];
  expect "too few numbers are refused" (refused (fun () -> written "a # b #" [ 1 ]) && refused (fun () -> written "a #" [ 1; 2 ]));
  expect "a 1 before a unit in the plural is seen"
    (one_before_a_unit "a resistor of [`1`] ohms." && one_before_a_unit "of [`1`] volts" && one_before_a_unit "[`1`] microfarads and"
    && (not (one_before_a_unit "a resistor of [`1`] ohm."))
    && (not (one_before_a_unit "of [`11`] ohms and [`21`] volts"))
    && not (one_before_a_unit "[`R_1 = 1`], [`R_2 = 1`] and [`R_3 = 1`] ohms"));
  (* circuits of a textbook *)
  (let state = settle 2 [ battery ~minus:0 ~plus:1 12; resistor 1 0 4 ] in
   expect "12 volts across 4 ohms" (through state 1 = of_int 3 && through state 0 = of_int 3 && across state 1 0 = of_int 12));
  (let branches = [ resistor 1 0 5 ] in
   let state = settle ~fed:[ (1, of_int 2) ] 2 branches in
   expect "2 amperes through 5 ohms" (across state 1 0 = of_int 10 && heat branches state 0 = of_int 20));
  (let branches = [ battery ~minus:0 ~plus:2 10; resistor 2 1 2; resistor 1 0 3 ] in
   let state = settle 3 branches in
   expect "10 volts across 2 and 3 ohms in a chain"
     (through state 1 = of_int 2 && across state 2 1 = of_int 4 && across state 1 0 = of_int 6 && heat branches state 2 = of_int 12));
  (let state = settle ~fed:[ (1, of_int 3) ] 2 [ resistor 1 0 3; resistor 1 0 6 ] in
   expect "3 amperes into 3 and 6 ohms side by side" (through state 0 = of_int 2 && through state 1 = one && across state 1 0 = of_int 6));
  expect "a current that is drawn the other way" (through (settle 2 [ battery ~minus:0 ~plus:1 12; resistor 0 1 4 ]) 1 = of_int (-3));
  expect "resistances together"
    (resistance_of_two Chain 3 6 = of_int 9
    && resistance_of_two Side_by_side 3 6 = of_int 2
    && resistance_of_two Side_by_side 2 3 = fraction 6 5
    && other_way Chain = Side_by_side
    && other_way Side_by_side = Chain);
  (let nodes, branches, top = pair_and_one ~first:4 ~second:12 ~alone:5 in
   let chain_nodes, chain, chain_top = three_in_a_chain ~first:4 ~second:12 ~alone:5 in
   expect "4 and 12 side by side and 5 more" (resistance_between nodes branches ~top = of_int 8 && resistance_between chain_nodes chain ~top:chain_top = of_int 21));
  (let branches, state = battery_and_load ~emf:12 ~inner:1 ~load:5 in
   expect "a battery of 12 volts and 1 ohm on 5 ohms"
     (through state 0 = of_int 2 && across state 1 0 = of_int 10 && heat branches state 1 = of_int 20 && heat branches state 0 = of_int 4));
  expect "batteries of 12 and 22 volts through 2 and 3 ohms on 2 ohms"
    (two_batteries ~first:(12, 2) ~second:(22, 3) ~shared:2 = (one, of_int 4, of_int 5, of_int 10));
  expect "a battery that is charged by the other" (let first, _, _, _ = two_batteries ~first:(2, 1) ~second:(20, 1) ~shared:2 in not (positive first));
  expect "the same in one loop" (one_loop ~first:(12, 2) ~second:(22, 3) ~shared:2 = (fraction 34 7, fraction 68 7));
  expect "one of the two alone" (one_branch (12, 2) ~shared:2 = (of_int 3, of_int 6) && one_branch (22, 3) ~shared:2 = (fraction 22 5, fraction 44 5));
  expect "a bridge of 10, 25 and 4 ohms" (fourth_of_bridge ~r1:10 ~r2:25 ~r3:4 = of_int 10 && fourth_of_bridge ~r1:2 ~r2:3 ~r3:5 = fraction 15 2);
  expect "a bridge in balance, and out of it"
    (meter_current ~meter:1 (10, of_int 25, 4, of_int 10) = nothing
    && meter_current ~volts:7 ~meter:9 (10, of_int 25, 4, of_int 10) = nothing
    && positive (meter_current ~meter:1 (10, of_int 25, 4, of_int 4))
    && meter_current ~meter:1 (10, of_int 25, 4, fraction 8 5) <> nothing
    && meter_current ~meter:1 (10, of_int 25, 4, fraction 125 2) <> nothing);
  expect "a node that nothing holds is refused" (refused (fun () -> settle 3 [ battery ~minus:0 ~plus:1 12; resistor 1 0 4 ]));
  expect "two batteries without resistance side by side are refused" (refused (fun () -> settle 2 [ battery ~minus:0 ~plus:1 12; battery ~minus:0 ~plus:1 9 ]));
  expect "a branch from a node to itself is refused" (refused (fun () -> settle 2 [ resistor 1 1 4; resistor 1 0 4 ]));
  expect "a current fed into the earth is refused" (refused (fun () -> settle ~fed:[ (0, one) ] 2 [ resistor 1 0 4 ]));
  (* capacitors *)
  expect "capacitances together"
    (capacitance_of_two Chain 3 6 = of_int 2
    && capacitance_of_two Side_by_side 3 6 = of_int 9
    && capacitance_of_two Chain 2 3 = fraction 6 5
    && capacitance_between 4 [ capacitor 3 2 6; capacitor 2 1 6; capacitor 1 0 6 ] ~top:3 = of_int 2);
  (* energy *)
  expect "2000 watts for 3 hours at 20 cents" (cost_of ~watts:2000 ~hours:3 ~price:20 = of_int 120 && cost_of ~watts:1700 ~hours:9 ~price:35 = fraction 1071 2);
  (* shares *)
  expect "currents that are as 1 to 2" (shared_as (1, 2) ~whole:6 = of_int 2 && shared_as (2, 1) ~whole:6 = of_int 4 && shared_as (1, 1) ~whole:5 = fraction 5 2);
  expect "the resistor that is named"
    (named_of ~first:3 ~second:5 3 = `First
    && named_of ~first:3 ~second:5 5 = `Second
    && refused (fun () -> named_of ~first:3 ~second:5 4)
    && refused (fun () -> named_of ~first:3 ~second:3 3));
  expect "a pair is described" (describe_pair 3 6 = "3 and 6" && refused (fun () -> describe_pair 3 5));
  expect "the bridges offered" (List.length bridges_offered = 5 * 4 * 6 * 5 && List.mem (10, 25, 4) bridges_offered && not (List.mem (2, 2, 3) bridges_offered));
  (* what WeBWorK tells apart *)
  expect "1% away is not enough" (not (told_apart ~whole:false 100.0 101.0));
  expect "more than 1% away is" (told_apart ~whole:false 100.0 101.1 && told_apart ~whole:false 12.5 (-12.5));
  expect "a whole answer and another number" (told_apart ~whole:true 100.0 100.5 && told_apart ~whole:true 0.0 3.0);
  expect "a whole answer and a number too near" (not (told_apart ~whole:true 100.0 100.1));
  expect "a whole answer and itself" ((not (told_apart ~whole:true 2000.0 2000.0)) && not (told_apart ~whole:true 0.0 0.0));
  expect "a large whole answer and another number" (told_apart ~whole:true 2000.0 2001.0);
  (* answers as they are written *)
  expect "numbers are read"
    (reading (Rhema_engine.Num (Rhema_number.make 6 2)) = of_int 3 && reading (Rhema_engine.Num (Rhema_number.make 7 2)) = fraction 7 2);
  List.iter
    (fun (name, value) -> expect (name ^ " is refused") (refused (fun () -> reading value)))
    [ ("a text", Rhema_engine.Text "3"); ("a plain number", Rhema_engine.Plain (Rhema_engine.Num (Rhema_number.of_int 3))) ]

(* ---- The questions ----------------------------------------------------------- *)

(* How many questions are generated at each budget. *)
let questions_at (_ : int) = 8000
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ("divided_for_multiplied", "divides one quantity by the other, where they are to be multiplied");
    ("multiplied_for_divided", "multiplies the two quantities, where one is to be divided by the other"); ("ratio_inverted", "turns the ratio over");
    ("rules_exchanged", "uses the rule for resistors in series on resistors in parallel, or the other way round");
    ("reciprocal_left", "adds the reciprocals and does not turn the sum over"); ("square_forgotten", "leaves out the square");
    ("other_resistor", "gives the share of the other resistor");
    ("sum_not_used", "divides by the other resistance alone, where the sum of the two belongs");
    ("own_resistance_used", "shares the current in proportion to each resistor's own resistance"); ("equal_split", "shares the current equally");
    ("all_series", "adds all the resistances, as if every resistor were in series");
    ("internal_ignored", "leaves out the internal resistance of the battery"); ("drop_given", "gives the voltage that is lost inside the battery");
    ("resistor_rule", "uses the rule that holds for resistors, which is the other way round for capacitors");
    ("watts_not_changed", "does not change watts into kilowatts");
    ("one_loop", "treats the circuit as one loop with both batteries and all three resistors in series");
    ("branches_separate", "lets each battery drive a current through its own resistor and the shared one, as if the other branch were not there");
    ("total_power", "gives the power of the whole circuit, the internal resistance included");
    ("opposite_product", "equates the products of neighbouring resistors");
    ("whole_current_used", "lets the whole current of the battery flow through the one branch");
    ("battery_voltage_used", "puts the whole voltage of the battery across the one branch") ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* The kinds, their prices, the mistakes that bear on them, how many of
   these bear on each question, and the type of their answers (a whole
   number, or a number that is whole in some questions and a fraction in
   others). Every answer is positive. *)
type shape = Whole | Whole_or_fraction

let kinds =
  [ ("ohm_voltage", 1, [ "divided_for_multiplied" ], 1, Whole); ("ohm_current", 1, [ "multiplied_for_divided"; "ratio_inverted" ], 2, Whole);
    ("ohm_resistance", 1, [ "multiplied_for_divided"; "ratio_inverted" ], 2, Whole); ("series_resistance", 1, [ "rules_exchanged" ], 1, Whole);
    ("parallel_resistance", 1, [ "rules_exchanged"; "reciprocal_left" ], 2, Whole_or_fraction);
    (* one of the two on each question, by its wording *)
    ("resistor_power", 1, [ "divided_for_multiplied"; "square_forgotten" ], 1, Whole_or_fraction);
    ("voltage_share", 2, [ "other_resistor"; "sum_not_used" ], 2, Whole_or_fraction);
    ("current_share", 2, [ "own_resistance_used"; "equal_split" ], 2, Whole_or_fraction); ("mixed_resistance", 2, [ "all_series" ], 1, Whole);
    ("mixed_current", 2, [ "all_series" ], 1, Whole_or_fraction); ("battery_current", 2, [ "internal_ignored" ], 1, Whole_or_fraction);
    ("terminal_voltage", 2, [ "internal_ignored"; "drop_given" ], 2, Whole_or_fraction);
    ("capacitance_series", 2, [ "resistor_rule" ], 1, Whole_or_fraction); ("capacitance_parallel", 2, [ "resistor_rule" ], 1, Whole);
    ("energy_cost", 2, [ "watts_not_changed" ], 1, Whole_or_fraction); ("shared_current", 3, [ "one_loop"; "branches_separate" ], 2, Whole);
    ("shared_voltage", 3, [ "one_loop"; "branches_separate" ], 2, Whole); ("load_power", 3, [ "internal_ignored"; "total_power" ], 2, Whole);
    ("bridge_balance", 3, [ "ratio_inverted"; "opposite_product" ], 2, Whole);
    ("branch_power", 3, [ "whole_current_used"; "battery_voltage_used" ], 2, Whole_or_fraction) ]

let lookup k = List.find_opt (fun (name, _, _, _, _) -> name = k) kinds

(* The members of a list that are in another, in the order of the first. *)
let those_of all some = List.filter (fun name -> List.mem name some) all

(* The mistakes that some question of a kind has listed. *)
let listed : (string * string, unit) Hashtbl.t = Hashtbl.create 64

let examine k p (q : Rhema_engine.question) =
  let bearing, each, shape = match lookup k with Some (_, _, bearing, each, shape) -> (bearing, each, shape) | None -> ([], 0, Whole) in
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
              let worked = List.map fst slips in
              if List.length worked <> each || those_of bearing worked <> worked then
                fail (Printf.sprintf "%s: the mistakes worked out are not those that bear on it" k);
              (* a mistake that comes to the right answer is not one here *)
              let slips = List.filter (fun (_, slip) -> slip <> want) slips in
              List.iter
                (fun (name, slip) ->
                  if not (told_apart ~whole:(is_whole want) (worth want) (worth slip)) then
                    fail (Printf.sprintf "%s: %s, worked out %s, is too near the answer %s, for %S" k name (show slip) (show want) p))
                slips;
              let due = List.map fst slips in
              let made = q.Rhema_engine.mistakes in
              let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) made in
              List.iter (fun name -> Hashtbl.replace listed (k, name) ()) names;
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
                          if not (positive given) then fail (Printf.sprintf "%s: %s gives %s, which is not positive, for %S" k m.mistake (show given) p);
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
    (fun (k, _, bearing, _, _) -> if those_of declared_order bearing <> bearing then fail (k ^ ": its mistakes are not in the order of the header"))
    kinds;
  let base = load_file "circuits.rhm" in
  let seen = Hashtbl.create 32 and generated = Hashtbl.create 4 in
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
          | Some (_, price, _, _, _) -> if price <> cost then fail (Printf.sprintf "%s at cost %d" k cost) else examine k p q)
    done
  done;
  for cost = 1 to 3 do
    let count = Option.value ~default:0 (Hashtbl.find_opt generated cost) in
    if count < questions_at cost / 2 then fail (Printf.sprintf "only %d questions at cost %d" count cost)
  done;
  List.iter (fun (k, _, _, _, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) kinds;
  (* each mistake is listed on some question of each kind it bears on *)
  List.iter
    (fun (k, _, bearing, _, _) ->
      List.iter (fun name -> if not (Hashtbl.mem listed (k, name)) then fail (Printf.sprintf "%s: no question lists the mistake %s" k name)) bearing)
    kinds;
  List.iter
    (fun name -> if not (List.exists (fun (_, _, bearing, _, _) -> List.mem name bearing) kinds) then fail ("a mistake that bears on no kind: " ^ name))
    declared_order;
  (* Every choice the grammar offers is taken at least once, and no other. *)
  let range first last = List.map string_of_int (ints first last) in
  let numbers = List.map string_of_int in
  let distinct values = List.sort_uniq compare values in
  let ohm k = [ (k ^ ": current", range 2 12); (k ^ ": resistance", range 2 20) ] in
  let pair k what = [ (Printf.sprintf "%s: first %s" k what, range 2 30); (Printf.sprintf "%s: second %s" k what, range 2 30) ] in
  let power wording =
    [ (Printf.sprintf "resistor_power: first number with a %s" wording, range 2 12);
      (Printf.sprintf "resistor_power: second number with a %s" wording, range 2 12) ]
  in
  (* the pairs whose resistance side by side is whole, either way round *)
  let pairs =
    List.concat_map
      (fun (small, large) -> [ Printf.sprintf "%d and %d" small large; Printf.sprintf "%d and %d" large small ])
      [ (3, 6); (4, 12); (6, 12); (10, 15); (12, 24); (20, 30) ]
  in
  let mixed k = [ (k ^ ": pair", pairs); (k ^ ": resistor in series", range 1 10) ] in
  let with_battery k = [ (k ^ ": emf", numbers [ 6; 9; 12; 24 ]); (k ^ ": internal resistance", range 1 2); (k ^ ": resistor", range 2 22) ] in
  let two_batteries k =
    [ (k ^ ": current of the first battery", range 1 4); (k ^ ": current of the second battery", range 1 4);
      (k ^ ": resistor of the first battery", range 1 6); (k ^ ": resistor of the second battery", range 1 6); (k ^ ": shared resistor", range 2 8);
      (k ^ ": as one loop the circuit gives", [ "the right answer"; "another number" ]) ]
  in
  let of_bridges part = distinct (List.map part bridges_offered) in
  let sorts =
    List.filter_map
      (fun (k, _, _, _, shape) -> if shape = Whole_or_fraction then Some (k ^ ": the answer is", [ "a whole number"; "a fraction" ]) else None)
      kinds
  in
  let choices =
    ohm "ohm_voltage" @ ohm "ohm_current" @ ohm "ohm_resistance" @ pair "series_resistance" "resistance" @ pair "parallel_resistance" "resistance"
    @ [ ("resistor_power: wording", List.map fst power_sentences) ]
    @ List.concat_map (fun (wording, _) -> power wording) power_sentences
    @ [ ("voltage_share: the resistor asked for is", [ "the second" ]); ("voltage_share: first resistance", range 2 12);
        ("voltage_share: second resistance", range 2 12); ("voltage_share: battery", numbers [ 6; 9; 12; 24 ]);
        ("voltage_share: dividing by the other resistance alone gives", [ "less than the battery has"; "more than the battery has" ]);
        ("current_share: the resistor asked for is", [ "the first" ]); ("current_share: current", range 2 12);
        ("current_share: first resistance", range 2 12); ("current_share: second resistance", range 2 12) ]
    @ mixed "mixed_resistance" @ mixed "mixed_current"
    @ [ ("mixed_current: battery", numbers [ 6; 12; 24; 36 ]) ]
    @ with_battery "battery_current" @ with_battery "terminal_voltage"
    @ [ ("terminal_voltage: the voltage lost inside is", [ "the terminal voltage"; "another number" ]) ]
    @ pair "capacitance_series" "capacitance" @ pair "capacitance_parallel" "capacitance"
    @ [ ("energy_cost: hundreds of watts", range 2 30); ("energy_cost: hours", range 2 10); ("energy_cost: price over 5", range 2 8) ]
    @ two_batteries "shared_current" @ two_batteries "shared_voltage"
    @ [ ("load_power: current", range 2 4); ("load_power: internal resistance", range 1 3); ("load_power: resistor", range 2 10);
        ("bridge_balance: first resistance", numbers (of_bridges (fun (r1, _, _) -> r1)));
        ("bridge_balance: second resistance", numbers (of_bridges (fun (_, r2, _) -> r2)));
        ("bridge_balance: third resistance", numbers (of_bridges (fun (_, _, r3) -> r3)));
        ("bridge_balance: first resistance over the second", List.map show (of_bridges (fun (r1, r2, _) -> fraction r1 r2)));
        ("bridge_balance: first resistance over the third", List.map show (of_bridges (fun (r1, _, r3) -> fraction r1 r3)));
        ("bridge_balance: fourth resistance", List.map show (of_bridges (fun (r1, r2, r3) -> fraction (r2 * r3) r1)));
        ("branch_power: the resistor asked for is", [ "the first" ]); ("branch_power: pair", pairs); ("branch_power: resistor in series", range 1 10);
        ("branch_power: current of the battery", range 1 4) ]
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
  if !failures = 0 then print_endline "Rhema circuits tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d circuits test(s) failed." !failures);
    exit 1
  end
