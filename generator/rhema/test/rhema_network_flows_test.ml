(* Independent checks for network_flows.rhm. Nothing here uses the grammar's
   formulas: not its list of cuts, of which it takes the least, and not its
   sums and differences of the days of a project. Every question is matched
   against the whole sentence of its form, and what it is about is read back
   from it: the arcs of a network and their capacities from the table (an
   arc XY leads from X to Y, as the sentence says), the nodes on each side of
   a cut from the sentence that names them, a path from its arrows, and the
   activities of a project with their days and with what each comes after
   from the three rows of its table. The network and the precedence graph are
   built from what was read, never taken for granted, and the answer is found
   again by running an algorithm on them. Form by form:

   junction           what flows in flows out: the litres of the other pipe
                      are counted up from 0 until the junction keeps nothing.
                      The promise: something is left for the other pipe.
   path_bottleneck    the path is built as a network of its own and the
                      greatest flow in it is found as below; it is also found
                      by sending 1, 2, 3, ... until an arc is full. The
                      promise: the capacities are not all the same.
   cut_capacity       the nodes of each side are read from the sentence; the
                      capacities of the arcs whose tail is on the side of the
                      source and whose head is on the side of the sink are
                      added. The two sides must share out the nodes of the
                      network, and no arc may lead back.
   cut_with_backward  the same; here one arc must lead back, and it is not
                      counted.
   max_flow_small,    the greatest flow by the algorithm of Edmonds and Karp:
   max_flow           a shortest path along which something is left is
                      looked for breadth first in the network of what is
                      left, as much as its narrowest step allows is sent
                      along it (which opens the way back), and this is done
                      until the sink cannot be reached. The flow that comes
                      out must be a flow (no arc over its capacity, every
                      inner node in balance), its value must be the least
                      capacity of all the cuts, each found by putting every
                      set of inner nodes on the side of the source in turn,
                      and the nodes that can still be reached at the end must
                      make such a least cut.
   augmenting_path    the capacities and the flow are read from the table,
                      and the flow must be a flow. The path is read from its
                      arrows: each step goes along an arc of the network or
                      against one, and the one it goes against must be the
                      arc the sentence names. Along an arc there is room for
                      what the flow leaves of its capacity, against an arc
                      for what it carries; the gain is the least room of the
                      path. Sent along the path, it must leave a flow that is
                      larger by as much, one unit more must not, and the
                      larger flow must not be above the greatest flow of the
                      network.
   project_length     a forward pass over the activities in an order in
                      which each comes after those it waits for: an activity
                      starts when the last of those before it is finished.
                      The length is the latest finish; it must also be the
                      days of the longest chain of activities, all chains
                      being written out.
   earliest_start     the start of the activity in that forward pass.
   latest_start       a backward pass: an activity must finish by the
                      earliest latest start of those that follow it, or by
                      the end of the project. It must agree with a search:
                      the activity is held back day by day, the forward pass
                      is run again, and the last day that leaves the length
                      of the project as it was is taken.
   total_float        the latest start less the earliest start. The promise:
                      the activity is on no longest chain, so that its float
                      is not 0.

   The promises of the grammar's comments are pinned. The small network has
   the arcs SA, SB, AB, AT and BT and the larger one SA, SB, AC, AD, BD, CT
   and DT. SA and BT are the wide arcs (5 to 14) and SB, AT (2 to 9) and AB
   (1 to 7) the narrow ones, and the arc from A to B often carries flow: in
   more than half of the questions on the small network the greatest flow
   cannot be reached without it. Each of the four cuts of the small network
   is somewhere the one least cut. In the larger network nine of the sixteen
   cuts can be the least, each is somewhere the one least cut, and the seven
   others are nowhere a least cut, not even one of several. The project has
   the six activities A to F: C and D come after A, E after B and C, and F
   after D and E. The flow that is to be made larger sends 3 to 9 along
   S A B T, 0 to 4 along S A T and 0 to 4 along S B T, and it can always be
   made larger along the path S B A T.

   The mistakes are found again from what their descriptions say, with the
   same tools:

   all_added                the litres of all three pipes added.
   largest_taken            the largest capacity of the path.
   capacities_added         the capacities of the path added.
   inside_counted           the cut with the arcs that have both ends on the
                            side of the source added to it.
   backward_counted         the cut with the arc that leads back added.
   backward_subtracted      the cut less that arc. Something must be left:
                            SA and BT together are always wider than AB.
   end_cuts_only            the smaller of the arcs that leave the source and
                            the arcs that enter the sink, each lot added.
   cross_arc_ignored        the greatest flow of the network without the arc
                            AB, found by the same algorithm.
   arcs_shared_twice        every path from the source to the sink is written
                            out, and the narrowest capacities of all of them
                            are added.
   backward_as_forward      the least room of the path where the arc it goes
                            against is given the room of an arc it goes
                            along.
   capacity_not_reduced     the least room of the path where an arc it goes
                            along has room for its whole capacity.
   durations_added          the days of all the activities added.
   earlier_taken            the forward pass in which an activity starts when
                            the first of those before it is finished: the
                            start of the activity, or the finish of the last
                            activity of the project.
   finish_given             the earliest start and the days of the activity.
   free_float_given         the earliest start of the activity that follows
                            less the earliest finish of this one.
   duration_not_taken       the latest finish less the earliest start.
   next_duration_forgotten  the latest finish of the activity that follows,
                            from the backward pass, less the earliest finish
                            of this one: E follows B and C, and F follows D.
   earliest_given           the earliest start.
   latest_finish_given      the latest finish.

   A mistake that comes to the right answer is not one there: it must be
   absent exactly there. That happens for end_cuts_only (the least cut is
   round the source or the sink), cross_arc_ignored (the arc from A to B is
   not needed), arcs_shared_twice, both mistakes of the path that goes
   against an arc, earlier_taken (the activities before finish together),
   free_float_given (the free float is the total float: always for D, as the
   comment says, and for B and C where E cannot be delayed) and
   earliest_given (the activity is on a longest chain). Every other mistake
   is listed on every question of its form.

   Every answer is a whole number, positive but for the latest start of B,
   which is 0 where B is on a longest chain. The engine writes a whole number
   so that WeBWorK takes no other whole number for it; so a mistaken answer
   need only be another number and, below 1000, more than 0.2% away.

   For every question: there is one blank, the context is Numeric, the
   prompt is the text of the question. Every kind must come up at its price
   and at no other, the budget must be spent, the grammar's own budget must
   give a question of price 2, and a budget outside 1 to 3 must give no
   question. What each form is asked with is pinned: every choice must come
   up, and nothing else. The ranges and the descriptions are the only things
   taken from the grammar. The weights of the forms are not pinned.

   The working of this file is itself tried first, on networks and projects
   whose answers are known. *)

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

let whole = function
  | Rhema_engine.Num n when Rhema_number.is_integer n -> Some n.Rhema_number.numerator
  | _ -> None

let ints first last = List.init (max 0 (last - first + 1)) (fun n -> first + n)
let sum = List.fold_left ( + ) 0

let least = function
  | [] -> failwith "the least of nothing"
  | first :: rest -> List.fold_left min first rest

let greatest = function
  | [] -> failwith "the greatest of nothing"
  | first :: rest -> List.fold_left max first rest

let rec last = function
  | [] -> failwith "the last of nothing"
  | [ only ] -> only
  | _ :: rest -> last rest

let rec no_two_alike = function [] -> true | first :: rest -> (not (List.mem first rest)) && no_two_alike rest

(* ---- Networks ---------------------------------------------------------------- *)

(* An arc leads from its tail to its head. A network has a source, a sink,
   inner nodes and arcs between them: no arc from a node to itself, and no
   two arcs between the same two nodes, in either direction. *)
type arc = { tail : string; head : string; capacity : int }
type network = { source : string; sink : string; inner : string list; arcs : arc list }

let arc_name a = a.tail ^ a.head
let nodes_of network = (network.source :: network.inner) @ [ network.sink ]

let network ~source ~sink ~inner arcs =
  let net = { source; sink; inner; arcs } in
  let nodes = nodes_of net in
  if not (no_two_alike nodes) then failwith "a node is named twice";
  List.iter
    (fun a ->
      if not (List.mem a.tail nodes && List.mem a.head nodes) then failwith ("the arc " ^ arc_name a ^ " leaves the network");
      if a.tail = a.head then failwith ("the arc " ^ arc_name a ^ " leads nowhere");
      if a.capacity < 0 then failwith ("the arc " ^ arc_name a ^ " has a capacity below 0"))
    arcs;
  if not (no_two_alike (List.map (fun a -> List.sort compare [ a.tail; a.head ]) arcs)) then
    failwith "two arcs join the same two nodes";
  List.iter
    (fun node -> if not (List.exists (fun a -> a.tail = node || a.head = node) arcs) then failwith ("no arc at the node " ^ node))
    nodes;
  net

let arc_between network tail head = List.find_opt (fun a -> a.tail = tail && a.head = head) network.arcs

(* A flow gives each arc of the network what it carries. Its value is what
   leaves the source and does not come back; the flow must be within the
   capacities, every inner node must send on what it receives, and what
   reaches the sink must be the value. *)
let value_of_flow network flow =
  if List.map fst flow <> network.arcs then failwith "the flow is not given on the arcs of the network";
  List.iter
    (fun (a, carried) ->
      if carried < 0 then failwith ("the flow in " ^ arc_name a ^ " is below 0");
      if carried > a.capacity then failwith ("the flow in " ^ arc_name a ^ " is above its capacity"))
    flow;
  let into node = sum (List.filter_map (fun (a, carried) -> if a.head = node then Some carried else None) flow) in
  let out_of node = sum (List.filter_map (fun (a, carried) -> if a.tail = node then Some carried else None) flow) in
  List.iter (fun node -> if into node <> out_of node then failwith ("the flow is not in balance at " ^ node)) network.inner;
  let value = out_of network.source - into network.source in
  if into network.sink - out_of network.sink <> value then failwith "what leaves the source does not reach the sink";
  value

(* The capacity of the cut that has the given nodes on the side of the
   source: the capacities of the arcs that lead from that side to the other. *)
let cut_capacity network side =
  sum (List.filter_map (fun a -> if List.mem a.tail side && not (List.mem a.head side) then Some a.capacity else None) network.arcs)

(* Every set that can be made of the things of a list, each in the order of
   the list. *)
let subsets list = List.fold_right (fun x rest -> rest @ List.map (fun set -> x :: set) rest) list [ [] ]

(* Every cut of a network, as the nodes on the side of the source, with its
   capacity. *)
let every_cut network =
  List.map
    (fun inner ->
      let side = network.source :: inner in
      (side, cut_capacity network side))
    (subsets network.inner)

(* The greatest flow by the algorithm of Edmonds and Karp. `left` holds what
   can still be sent from one node to the next: what the flow leaves of an
   arc's capacity, and, the other way, what the arc carries. The result is
   the value, the flow in each arc, and the nodes that can still be reached
   from the source when no more can be sent. *)
let edmonds_karp network =
  let nodes = Array.of_list (nodes_of network) in
  let n = Array.length nodes in
  let index name =
    let rec find i = if i = n then failwith ("no node " ^ name) else if nodes.(i) = name then i else find (i + 1) in
    find 0
  in
  let left = Array.make_matrix n n 0 in
  List.iter (fun a -> left.(index a.tail).(index a.head) <- a.capacity) network.arcs;
  let s = index network.source and t = index network.sink in
  (* breadth first from the source: for each node reached, the node it was
     reached from *)
  let reach () =
    let from = Array.make n (-1) in
    let queue = Queue.create () in
    from.(s) <- s;
    Queue.add s queue;
    while not (Queue.is_empty queue) do
      let u = Queue.pop queue in
      for v = 0 to n - 1 do
        if from.(v) < 0 && left.(u).(v) > 0 then begin
          from.(v) <- u;
          Queue.add v queue
        end
      done
    done;
    from
  in
  let rec send sent =
    let from = reach () in
    if from.(t) < 0 then (sent, from)
    else begin
      let rec narrowest v so_far = if v = s then so_far else narrowest from.(v) (min so_far left.(from.(v)).(v)) in
      let gain = narrowest t max_int in
      let rec push v =
        if v <> s then begin
          let u = from.(v) in
          left.(u).(v) <- left.(u).(v) - gain;
          left.(v).(u) <- left.(v).(u) + gain;
          push u
        end
      in
      push t;
      send (sent + gain)
    end
  in
  let value, from = send 0 in
  let flow = List.map (fun a -> (a, a.capacity - left.(index a.tail).(index a.head))) network.arcs in
  let reached = List.filter (fun name -> from.(index name) >= 0) (nodes_of network) in
  (value, flow, reached)

(* The greatest flow of a network, with every check on it: what the algorithm
   gives is a flow of that value, the value is the least capacity of a cut,
   every cut being tried, and the nodes still reached at the end make a cut
   of that capacity. The least cuts are given too, each as the nodes on the
   side of the source. *)
let greatest_flow network =
  let value, flow, reached = edmonds_karp network in
  if value_of_flow network flow <> value then failwith "the flow found does not have the value found";
  let cuts = every_cut network in
  let least_capacity = least (List.map snd cuts) in
  if least_capacity <> value then
    failwith (Printf.sprintf "the greatest flow found, %d, is not the least capacity of a cut, %d" value least_capacity);
  if not (List.mem network.source reached) || List.mem network.sink reached then failwith "the nodes still reached do not make a cut";
  if cut_capacity network reached <> value then failwith "the nodes still reached do not make a least cut";
  (value, List.filter_map (fun (side, capacity) -> if capacity = least_capacity then Some side else None) cuts)

(* Every path from the source to the sink that follows the arcs and comes to
   no node twice, as the arcs it follows. *)
let every_path network =
  let rec from node been =
    if node = network.sink then [ [] ]
    else
      List.concat_map
        (fun a -> if a.tail = node && not (List.mem a.head been) then List.map (fun rest -> a :: rest) (from a.head (a.head :: been)) else [])
        network.arcs
  in
  from network.source [ network.source ]

(* A step of a path through the nodes of a network: along an arc, or against
   one. *)
type step = Along of arc | Against of arc

let steps_of network path =
  let rec steps = function
    | from :: (onto :: _ as rest) ->
        let step =
          match (arc_between network from onto, arc_between network onto from) with
          | Some a, _ -> Along a
          | None, Some a -> Against a
          | None, None -> failwith (Printf.sprintf "no arc joins %s and %s" from onto)
        in
        step :: steps rest
    | _ -> []
  in
  if List.length path < 2 then failwith "a path of fewer than two nodes";
  if not (no_two_alike path) then failwith "the path comes to a node twice";
  if List.hd path <> network.source || last path <> network.sink then failwith "the path does not lead from the source to the sink";
  steps path

(* What a flow lets a step still take: along an arc what is left of its
   capacity, against an arc what it carries. *)
let room flow = function Along a -> a.capacity - List.assoc a flow | Against a -> List.assoc a flow

(* The flow with an amount more sent along the steps of a path. *)
let sent_along steps amount flow =
  List.map
    (fun (a, carried) ->
      if List.mem (Along a) steps then (a, carried + amount) else if List.mem (Against a) steps then (a, carried - amount) else (a, carried))
    flow

(* ---- Projects ---------------------------------------------------------------- *)

(* An activity takes some days and can start when those it comes after are
   finished. *)
type activity = { name : string; days : int; after : string list }

let activity project name =
  match List.find_opt (fun act -> act.name = name) project with Some act -> act | None -> failwith ("no activity " ^ name)

let followers project name = List.filter (fun act -> List.mem name act.after) project

(* The activities in an order in which each stands after all those it waits
   for: those that wait for nothing still unplaced are placed, again and
   again. *)
let in_order project =
  if not (no_two_alike (List.map (fun act -> act.name) project)) then failwith "an activity is named twice";
  List.iter (fun act -> List.iter (fun before -> ignore (activity project before)) act.after) project;
  let rec place placed waiting =
    if waiting = [] then List.rev placed
    else
      match List.partition (fun act -> List.for_all (fun before -> List.exists (fun p -> p.name = before) placed) act.after) waiting with
      | [], _ -> failwith "the activities wait for each other in a circle"
      | ready, rest -> place (List.rev_append ready placed) rest
  in
  place [] project

(* When an activity that waits for several starts: when the last of them is
   finished, or, for the student who gets it wrong, when the first is. *)
type rule = Last_before | First_before

(* The forward pass: the start of each activity. One activity can be held
   back: it does not start before the given day. *)
let starts ?(rule = Last_before) ?held project =
  List.fold_left
    (fun found act ->
      let finishes = List.map (fun before -> List.assoc before found + (activity project before).days) act.after in
      let start = match (finishes, rule) with [], _ -> 0 | _, Last_before -> greatest finishes | _, First_before -> least finishes in
      let start = match held with Some (name, day) when name = act.name -> max start day | _ -> start in
      (act.name, start) :: found)
    [] (in_order project)

(* The day on which the last activity of a forward pass is finished. *)
let length_of project found = greatest (List.map (fun act -> List.assoc act.name found + act.days) project)

(* The backward pass: the day by which each activity must be finished for the
   project to take no longer than the given length. *)
let latest_finishes project ~length =
  List.fold_left
    (fun found act ->
      let finish = match followers project act.name with [] -> length | next -> least (List.map (fun f -> List.assoc f.name found - f.days) next) in
      (act.name, finish) :: found)
    []
    (List.rev (in_order project))

(* Every chain of activities from one that waits for nothing to one that
   nothing follows, each following the one before it. *)
let every_chain project =
  let rec from act =
    match followers project act.name with [] -> [ [ act ] ] | next -> List.concat_map (fun f -> List.map (fun rest -> act :: rest) (from f)) next
  in
  ignore (in_order project);
  List.concat_map from (List.filter (fun act -> act.after = []) project)

let days_of chain = sum (List.map (fun act -> act.days) chain)

(* The times of a project. Every one is found in two ways that must agree:
   the length by the forward pass and as the longest chain, the latest start
   of each activity by the backward pass and by holding the activity back day
   by day until the project takes longer, and the activities without float as
   those of the longest chains. *)
type timing = {
  length : int;
  start : string -> int;  (* the earliest start *)
  finish : string -> int;  (* the earliest finish *)
  late_start : string -> int;
  late_finish : string -> int;
  on_longest_chain : string -> bool;
}

let timing project =
  let found = starts project in
  let length = length_of project found in
  let chains = every_chain project in
  let longest = greatest (List.map days_of chains) in
  if longest <> length then failwith (Printf.sprintf "the forward pass gives %d days, the longest chain %d" length longest);
  let late = latest_finishes project ~length in
  let start name = List.assoc name found in
  let finish name = start name + (activity project name).days in
  let late_finish name = List.assoc name late in
  let late_start name = late_finish name - (activity project name).days in
  let on_longest_chain name = List.exists (fun chain -> days_of chain = longest && List.exists (fun act -> act.name = name) chain) chains in
  List.iter
    (fun act ->
      (* held back to a day, does the project still take its length? *)
      let in_time day = length_of project (starts ~held:(act.name, day) project) = length in
      let rec last_day day = if day > length then failwith "an activity that can start after the end" else if in_time (day + 1) then last_day (day + 1) else day in
      if not (in_time (start act.name)) then failwith "holding an activity to its own start changes the project";
      let searched = last_day (start act.name) in
      if searched <> late_start act.name then
        failwith (Printf.sprintf "the backward pass lets %s start on day %d, the search on day %d" act.name (late_start act.name) searched);
      if on_longest_chain act.name <> (late_start act.name = start act.name) then
        failwith (Printf.sprintf "the float of %s and the longest chains disagree" act.name))
    project;
  { length; start; finish; late_start; late_finish; on_longest_chain }

(* The one activity that nothing follows. *)
let last_activity project =
  match List.filter (fun act -> followers project act.name = []) project with
  | [ only ] -> only
  | _ -> failwith "the project does not end with one activity"

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

(* The name of a node or of an activity: one capital letter. *)
let letter text = if String.length text = 1 && text.[0] >= 'A' && text.[0] <= 'Z' then text else failwith ("not a name: " ^ text)

let words = Str.quote

(* The groups of a sentence that is matched from end to end. *)
let read count pattern prompt =
  if Str.string_match (Str.regexp pattern) prompt 0 && Str.match_end () = String.length prompt then
    List.init count (fun n -> Str.matched_group (n + 1) prompt)
  else failwith "the wording is not the expected one"

let a_number = "\\([0-9]+\\)"
let a_letter = "\\([A-Z]\\)"
let anything = "\\(.*\\)"
let split_at separator text = Str.split_delim (Str.regexp_string separator) text

let begins_with prefix text =
  String.length text >= String.length prefix && String.sub text 0 (String.length prefix) = prefix

let ends_with suffix text =
  String.length text >= String.length suffix
  && String.sub text (String.length text - String.length suffix) (String.length suffix) = suffix

(* A list as the sentences write one: [`a`], or [`a`] and [`b`], or [`a`],
   [`b`] and [`c`], and so on. *)
let written items =
  match List.rev_map (fun item -> "[`" ^ item ^ "`]") items with
  | [] -> failwith "a list of nothing"
  | [ only ] -> only
  | final :: before -> String.concat ", " (List.rev before) ^ " and " ^ final

let items text =
  let pieces =
    match List.rev (split_at ", " text) with
    | [] -> failwith "a list of nothing"
    | final :: before -> List.rev before @ split_at " and " final
  in
  let inside piece =
    if String.length piece > 4 && begins_with "[`" piece && ends_with "`]" piece then String.sub piece 2 (String.length piece - 4)
    else failwith ("not a list: " ^ text)
  in
  let found = List.map inside pieces in
  let plain item = Str.string_match (Str.regexp "[A-Za-z0-9]+$") item 0 in
  if written found <> text || not (List.for_all plain found) then failwith ("not a list: " ^ text);
  found

(* The nodes of a path, written with arrows between them. *)
let nodes_along text = List.map letter (split_at " \\to " text)

(* A table of the prompt: its columns and what stands between its first and
   its last line. *)
let a_table = words "\\begin{array}{c|" ^ "\\(c+\\)" ^ words "} " ^ anything ^ words " \\end{array}"

(* The rows of a table, each as its label and its cells. There are as many
   cells in each row as the table has columns after the first, the label is
   upright text, and the one rule of the table stands under its first row. *)
let rows_of ~columns body =
  List.mapi
    (fun n row ->
      let ruled = begins_with "\\hline " row in
      if ruled <> (n = 1) then failwith "the rule of the table is not under its first row, and there alone";
      let row = if ruled then String.sub row 7 (String.length row - 7) else row in
      match split_at " & " row with
      | label :: cells ->
          if List.length cells <> String.length columns then failwith "a row does not have as many cells as the table has columns";
          if not (begins_with "\\text{" label && ends_with "}" label) then failwith ("not a label: " ^ label);
          (String.sub label 6 (String.length label - 7), cells)
      | [] -> failwith "a row of nothing")
    (split_at " \\\\ " body)

(* The network of a table: a row of arcs, each named by its tail and its
   head, and a row of capacities. A row of numbers that may follow is given
   as it stands. *)
let network_of ~source ~sink ~inner ~columns ~body labels =
  let rows = rows_of ~columns body in
  if List.map fst rows <> labels then failwith "the rows of the table are not the expected ones";
  match rows with
  | (_, names) :: (_, capacities) :: more ->
      let arcs =
        List.map2
          (fun name capacity ->
            if String.length name <> 2 then failwith ("not an arc: " ^ name);
            { tail = letter (String.sub name 0 1); head = letter (String.sub name 1 1); capacity = integer capacity })
          names capacities
      in
      (network ~source:(letter source) ~sink:(letter sink) ~inner:(List.map letter (items inner)) arcs, List.map (fun (_, cells) -> List.map integer cells) more)
  | _ -> failwith "a table of fewer than two rows"

(* The project of a table: a row of activities, a row of days, and a row of
   what each comes after, which is a dash for nothing or names with commas
   between them. *)
let project_of ~columns ~body =
  match rows_of ~columns body with
  | [ ("activity", names); ("days", days); ("comes after", waits) ] ->
      let project =
        List.map2
          (fun (name, days) wait -> { name = letter name; days = integer days; after = (if wait = "-" then [] else List.map letter (split_at ", " wait)) })
          (List.combine names days) waits
      in
      List.iter (fun act -> if not (no_two_alike act.after) then failwith "an activity waits for another twice") project;
      ignore (in_order project);
      project
  | _ -> failwith "the rows of the table are not the expected ones"

(* A number as the sentences write it in words. *)
let number_word word =
  match List.assoc_opt word [ ("two", 2); ("three", 3); ("four", 4); ("five", 5); ("six", 6); ("seven", 7); ("eight", 8) ] with
  | Some n -> n
  | None -> failwith ("not a number in words: " ^ word)

(* What was generated besides the kinds: each choice the grammar offers. *)
let noted : (string, string list) Hashtbl.t = Hashtbl.create 64

let note topic choice =
  let so_far = Option.value ~default:[] (Hashtbl.find_opt noted topic) in
  if not (List.mem choice so_far) then Hashtbl.replace noted topic (choice :: so_far)

let note_number topic n = note topic (string_of_int n)

(* How often something holds among the questions of a form. *)
let counted : (string, int) Hashtbl.t = Hashtbl.create 8
let count topic = Hashtbl.replace counted topic (1 + Option.value ~default:0 (Hashtbl.find_opt counted topic))
let count_of topic = Option.value ~default:0 (Hashtbl.find_opt counted topic)

(* Whether WeBWorK tells a mistaken answer from a right one that is a whole
   number: the engine writes a whole number so that no other whole number
   passes for it, with a relative tolerance below 1000; so the mistake is
   another number and, below 1000, more than 0.2% away. *)
let told_apart right slip =
  slip <> right && (abs right >= 1000 || float_of_int (abs (slip - right)) > 0.002 *. float_of_int (abs right))

(* ---- Price 1 ---------------------------------------------------------------- *)

let junction_sentence =
  words "At a junction of a network of pipes, two pipes bring in [`" ^ a_number ^ words "`] and [`" ^ a_number
  ^ words "`] litres of water a second, and two other pipes carry all of it away. One of these carries [`"
  ^ a_number
  ^ words "`] litres a second. How many litres a second does the other carry?"

let examine_junction prompt =
  match read 3 junction_sentence prompt with
  | [ first; second; away ] ->
      let first = integer first and second = integer second and away = integer away in
      note_number "junction: first pipe in" first;
      note_number "junction: second pipe in" second;
      note_number "junction: pipe out" away;
      (* the junction keeps nothing: the litres of the other pipe are counted
         up until what is carried away is what is brought in *)
      let brought = first + second in
      let rec other litres =
        if away + litres > brought then failwith "one pipe alone carries away more than is brought in"
        else if away + litres = brought then litres
        else other (litres + 1)
      in
      let right = other 0 in
      if right < 1 then failwith "nothing is left for the other pipe";
      note "junction: the other pipe carries" (if right = 1 then "1 litre" else "more");
      (right, [ ("all_added", sum [ first; second; away ]) ])
  | _ -> failwith "three fields were expected"

let path_sentence =
  words "Along the path [`" ^ anything ^ words "`] of a network the " ^ "\\([a-z]+\\)"
  ^ words " arcs have, in this order, the capacities "
  ^ anything
  ^ words ". What is the most that can be sent from [`"
  ^ a_letter ^ words "`] to [`" ^ a_letter
  ^ words "`] along this path?"

(* The network that is one path through the given nodes, with the given
   capacities in the order of the path. *)
let path_network nodes capacities =
  let rec arcs nodes capacities =
    match (nodes, capacities) with
    | tail :: (head :: _ as rest), capacity :: others -> { tail; head; capacity } :: arcs rest others
    | [ _ ], [] -> []
    | _ -> failwith "a path has one arc fewer than it has nodes"
  in
  match nodes with
  | source :: (_ :: _ as rest) -> network ~source ~sink:(last rest) ~inner:(List.filter (fun node -> node <> last rest) rest) (arcs nodes capacities)
  | _ -> failwith "a path of fewer than two nodes"

let examine_path prompt =
  match read 5 path_sentence prompt with
  | [ path; arcs; capacities; source; sink ] ->
      let path = nodes_along path and capacities = List.map integer (items capacities) in
      if path <> [ "S"; "A"; "B"; "C"; "T" ] then failwith "the path is not the one of the grammar";
      if number_word arcs <> List.length capacities then failwith "the number of arcs is not the number of capacities";
      let net = path_network path capacities in
      if net.source <> source || net.sink <> sink then failwith "the path does not lead from the node to the node of the question";
      (match every_path net with [ _ ] -> () | _ -> failwith "a path that is not one path");
      let right, _ = greatest_flow net in
      (* 1, 2, 3, ... are sent until an arc is full *)
      let rec most amount = if List.for_all (fun capacity -> capacity > amount) capacities then most (amount + 1) else amount in
      if most 0 <> right then failwith "the path carries another amount when it is filled unit by unit";
      let widest = List.hd (List.sort (fun a b -> compare b a) capacities) in
      if List.for_all (fun capacity -> capacity = widest) capacities then failwith "the capacities are all the same";
      List.iteri (fun n capacity -> note_number (Printf.sprintf "path_bottleneck: capacity %d" (n + 1)) capacity) capacities;
      note_number "path_bottleneck: widest less narrowest" (widest - right);
      (right, [ ("largest_taken", widest); ("capacities_added", sum capacities) ])
  | _ -> failwith "five fields were expected"

(* The first sentences of a question on a network, as far as its table and
   the remark on how an arc is named. *)
let network_opening shown =
  words "A network leads from the source [`" ^ a_letter ^ words "`] to the sink [`" ^ a_letter ^ words "`] through " ^ anything
  ^ words (". " ^ shown ^ " are [`")
  ^ a_table
  ^ words "`], where the arc [`XY`] leads from [`X`] to [`Y`]. "

let capacities_shown = "Its arcs and their capacities"
let flow_shown = "Its arcs, their capacities and a flow in it"

(* The two networks of the grammar, as its header describes them. *)
let small_arcs = [ "SA"; "SB"; "AB"; "AT"; "BT" ]
let large_arcs = [ "SA"; "SB"; "AC"; "AD"; "BD"; "CT"; "DT" ]

let must_be_small net =
  if net.source <> "S" || net.sink <> "T" || net.inner <> [ "A"; "B" ] || List.map arc_name net.arcs <> small_arcs then
    failwith "the network is not the small one of the grammar"

let must_be_large net =
  if net.source <> "S" || net.sink <> "T" || net.inner <> [ "A"; "B"; "C"; "D" ] || List.map arc_name net.arcs <> large_arcs then
    failwith "the network is not the larger one of the grammar"

let note_capacities topic net = List.iter (fun a -> note_number (Printf.sprintf "%s: capacity of %s" topic (arc_name a)) a.capacity) net.arcs
let side_name side = String.concat " " side

let cut_sentence =
  words "Find the capacity of the cut that has " ^ anything ^ words " on the side of the source and " ^ anything ^ words " on the side of the sink."

let examine_cut k prompt =
  match read 7 (network_opening capacities_shown ^ cut_sentence) prompt with
  | [ source; sink; inner; columns; body; near; far ] ->
      let net, more = network_of ~source ~sink ~inner ~columns ~body [ "arc"; "capacity" ] in
      if more <> [] then failwith "a row too many";
      must_be_small net;
      note_capacities "small network" net;
      let near = List.map letter (items near) in
      (* a node that is alone on its side is said to be *)
      let alone = ends_with " alone" far in
      let far = List.map letter (items (if alone then String.sub far 0 (String.length far - 6) else far)) in
      if alone <> (List.length far = 1) then failwith "a side of one node is said to be alone, and no other";
      if List.sort compare (near @ far) <> List.sort compare (nodes_of net) then failwith "the two sides do not share out the nodes of the network";
      if not (List.mem net.source near && List.mem net.sink far) then failwith "the source or the sink is on the wrong side";
      note (k ^ ": sides") (side_name near ^ " | " ^ side_name far);
      let right = cut_capacity net near in
      if not (List.mem_assoc (List.sort compare near) (List.map (fun (side, capacity) -> (List.sort compare side, capacity)) (every_cut net))) then
        failwith "the cut is not among the cuts of the network";
      if right < 1 then failwith "a cut without capacity";
      let both_in side a = List.mem a.tail side && List.mem a.head side in
      let inside = List.filter (both_in near) net.arcs in
      let back = List.filter (fun a -> List.mem a.tail far && List.mem a.head near) net.arcs in
      let capacities arcs = sum (List.map (fun a -> a.capacity) arcs) in
      if k = "cut_capacity" then begin
        if back <> [] then failwith "an arc leads back from the side of the sink";
        if inside = [] then failwith "no arc stays on the side of the source";
        (right, [ ("inside_counted", right + capacities inside) ])
      end
      else begin
        (match back with [ _ ] -> () | _ -> failwith "one arc is to lead back from the side of the sink");
        (* the arcs that lead across are always wider than the one that leads
           back *)
        let taken_away = right - capacities back in
        if taken_away < 1 then failwith "nothing is left of the cut when the arc that leads back is taken away";
        (right, [ ("backward_counted", right + capacities back); ("backward_subtracted", taken_away) ])
      end
  | _ -> failwith "seven fields were expected"

(* ---- Price 2 and 3: the greatest flow ------------------------------------------ *)

let flow_sentence = words "Find the greatest flow from [`" ^ a_letter ^ words "`] to [`" ^ a_letter ^ words "`]."

let examine_flow k prompt =
  match read 7 (network_opening capacities_shown ^ flow_sentence) prompt with
  | [ source; sink; inner; columns; body; from; onto ] ->
      let net, more = network_of ~source ~sink ~inner ~columns ~body [ "arc"; "capacity" ] in
      if more <> [] then failwith "a row too many";
      if from <> net.source || onto <> net.sink then failwith "the flow is not asked from the source to the sink";
      let right, least_cuts = greatest_flow net in
      List.iter (fun side -> note (k ^ ": a least cut has on the side of the source") (side_name side)) least_cuts;
      (match least_cuts with [ side ] -> note (k ^ ": the one least cut has on the side of the source") (side_name side) | _ -> ());
      (* the student looks at the arcs that leave the source and at those
         that enter the sink *)
      let capacities chosen = sum (List.filter_map (fun a -> if chosen a then Some a.capacity else None) net.arcs) in
      let round_the_ends = min (capacities (fun a -> a.tail = net.source)) (capacities (fun a -> a.head = net.sink)) in
      if k = "max_flow_small" then begin
        must_be_small net;
        note_capacities "small network" net;
        (* the student never sends anything from A to B: the network without
           that arc has the two outer paths alone *)
        let without = network ~source:net.source ~sink:net.sink ~inner:net.inner (List.filter (fun a -> arc_name a <> "AB") net.arcs) in
        if List.length without.arcs <> List.length net.arcs - 1 then failwith "no arc from A to B";
        if List.length (every_path without) <> 2 then failwith "there are not two outer paths";
        let outer, _ = greatest_flow without in
        if outer > right then failwith "the network carries more without an arc";
        count "max_flow_small";
        if outer < right then count "max_flow_small: the arc from A to B is needed";
        (right, [ ("end_cuts_only", round_the_ends); ("cross_arc_ignored", outer) ])
      end
      else begin
        must_be_large net;
        note_capacities "larger network" net;
        (* the student fills each path as if it were alone *)
        let paths = every_path net in
        if List.length paths <> 3 then failwith "there are not three paths";
        let alone = sum (List.map (fun path -> least (List.map (fun a -> a.capacity) path)) paths) in
        if alone < right then failwith "the paths alone carry less than the network";
        (right, [ ("end_cuts_only", round_the_ends); ("arcs_shared_twice", alone) ])
      end
  | _ -> failwith "seven fields were expected"

(* ---- Price 3: a flow made larger -------------------------------------------- *)

let larger_sentence =
  words "The flow is to be made larger along the path [`" ^ anything ^ words "`], which goes against the arc [`" ^ "\\([A-Z][A-Z]\\)"
  ^ words "`]. By how much can it be made larger along this path?"

let examine_larger prompt =
  match read 7 (network_opening flow_shown ^ larger_sentence) prompt with
  | [ source; sink; inner; columns; body; path; against ] -> (
      match network_of ~source ~sink ~inner ~columns ~body [ "arc"; "capacity"; "flow" ] with
      | net, [ carried ] ->
          must_be_small net;
          let flow = List.combine net.arcs carried in
          let value = value_of_flow net flow in
          let path = nodes_along path in
          if path <> [ "S"; "B"; "A"; "T" ] then failwith "the path is not the one of the grammar";
          let steps = steps_of net path in
          (match List.filter_map (function Against a -> Some (arc_name a) | Along _ -> None) steps with
           | [ name ] when name = against -> ()
           | _ -> failwith "the path does not go against the arc named, and that one alone");
          (* the least room of the path *)
          let right = least (List.map (room flow) steps) in
          if right < 1 then failwith "the flow cannot be made larger along the path";
          (* that much more gives a flow, larger by as much; one unit more
             gives none *)
          if value_of_flow net (sent_along steps right flow) <> value + right then failwith "the flow is not larger by the gain";
          (match value_of_flow net (sent_along steps (right + 1) flow) with
           | _ -> failwith "the flow can be made larger by more"
           | exception Failure _ -> ());
          let most, _ = greatest_flow net in
          if value + right > most then failwith "the larger flow is above the greatest flow";
          List.iter
            (fun (a, carried) ->
              note_number ("augmenting_path: flow in " ^ arc_name a) carried;
              note_number ("augmenting_path: left of " ^ arc_name a) (a.capacity - carried))
            flow;
          note "augmenting_path: the least room is that of"
            (String.concat " " (List.filter_map (fun step -> if room flow step = right then Some (match step with Along a | Against a -> arc_name a) else None) steps));
          (* the student gives the arc the path goes against the room of an
             arc it goes along *)
          let all_along = least (List.map (fun step -> match step with Along a | Against a -> a.capacity - List.assoc a flow) steps) in
          (* the student gives an arc the path goes along its whole capacity *)
          let whole_capacities = least (List.map (fun step -> match step with Along a -> a.capacity | Against a -> List.assoc a flow) steps) in
          (right, [ ("backward_as_forward", all_along); ("capacity_not_reduced", whole_capacities) ])
      | _ -> failwith "one row of flow was expected")
  | _ -> failwith "seven fields were expected"

(* ---- Price 2 and 3: the project ------------------------------------------------ *)

let project_opening =
  words "A project has " ^ "\\([a-z]+\\)"
  ^ words " activities. The days that each takes, and the activities that must be finished before it can start, are [`"
  ^ a_table ^ words "`]. "

(* The project of a question, which is the one the header describes. *)
let read_project ~activities ~columns ~body =
  let project = project_of ~columns ~body in
  if number_word activities <> List.length project then failwith "the number of activities is not the one said";
  if List.map (fun act -> (act.name, act.after)) project
     <> [ ("A", []); ("B", []); ("C", [ "A" ]); ("D", [ "A" ]); ("E", [ "B"; "C" ]); ("F", [ "D"; "E" ]) ]
  then failwith "the project is not the one of the grammar";
  List.iter (fun act -> note_number ("project: days of " ^ act.name) act.days) project;
  project

let length_sentence = words "Find the least number of days in which the whole project can be finished."

let examine_length prompt =
  match read 3 (project_opening ^ length_sentence) prompt with
  | [ activities; columns; body ] ->
      let project = read_project ~activities ~columns ~body in
      let times = timing project in
      (* the student lets an activity start when the first of those before it
         is finished; the project ends with its last activity *)
      let final = last_activity project in
      let hasty = List.assoc final.name (starts ~rule:First_before project) + final.days in
      if times.finish final.name <> times.length then failwith "the project does not end with its last activity";
      (times.length, [ ("durations_added", days_of project); ("earlier_taken", hasty) ])
  | _ -> failwith "three fields were expected"

let earliest_sentence =
  words "Find the earliest time, in days from the start of the project, at which activity [`" ^ a_letter ^ words "`] can start."

let examine_earliest prompt =
  match read 4 (project_opening ^ earliest_sentence) prompt with
  | [ activities; columns; body; asked ] ->
      let project = read_project ~activities ~columns ~body in
      let times = timing project in
      let act = activity project asked in
      note "earliest_start: activity" asked;
      if List.length act.after < 2 then failwith "the activity does not wait for two others";
      let hasty = List.assoc asked (starts ~rule:First_before project) in
      (times.start asked, [ ("earlier_taken", hasty); ("finish_given", times.start asked + act.days) ])
  | _ -> failwith "four fields were expected"

let float_sentence =
  words "Find the total float of activity [`" ^ a_letter
  ^ words "`], in days: the longest that it can be delayed without delaying the whole project."

let examine_float prompt =
  match read 4 (project_opening ^ float_sentence) prompt with
  | [ activities; columns; body; asked ] ->
      let project = read_project ~activities ~columns ~body in
      let times = timing project in
      let right = times.late_start asked - times.start asked in
      if times.on_longest_chain asked then failwith "the activity is on a longest chain";
      if right < 1 then failwith "the activity has no float";
      note "total_float: activity" asked;
      note (Printf.sprintf "total_float: the float of %s is" asked) (if right = 1 then "1 day" else "more");
      let next = followers project asked in
      if next = [] then failwith "nothing follows the activity";
      (* the delay that leaves what follows at its earliest start *)
      let free = least (List.map (fun f -> times.start f.name) next) - times.finish asked in
      if free < 0 || free > right then failwith "a free float below 0 or above the total float";
      note (Printf.sprintf "total_float: the free float of %s is" asked) (if free = right then "the total float" else if free = 0 then "0" else "less");
      (* the student measures to the latest finish of what follows, where
         its latest start belongs: E follows B and C, and F follows D *)
      let too_far = least (List.map (fun f -> times.late_finish f.name) next) - times.finish asked in
      ( right,
        [ ("free_float_given", free); ("duration_not_taken", times.late_finish asked - times.start asked);
          ("next_duration_forgotten", too_far) ] )
  | _ -> failwith "four fields were expected"

let latest_sentence =
  words "Find the latest time, in days from the start of the project, at which activity [`" ^ a_letter
  ^ words "`] can start without delaying the whole project."

let examine_latest prompt =
  match read 4 (project_opening ^ latest_sentence) prompt with
  | [ activities; columns; body; asked ] ->
      let project = read_project ~activities ~columns ~body in
      let times = timing project in
      let right = times.late_start asked in
      note "latest_start: activity" asked;
      note (Printf.sprintf "latest_start: %s is" asked) (if times.on_longest_chain asked then "on a longest chain" else "on none");
      note (Printf.sprintf "latest_start: the latest start of %s is" asked) (if right = 0 then "0" else "later");
      (right, [ ("earliest_given", times.start asked); ("latest_finish_given", times.late_finish asked) ])
  | _ -> failwith "four fields were expected"

(* The right answer of a question and what each mistake that bears on its
   form makes of it, found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match kind q with
  | "junction" -> examine_junction prompt
  | "path_bottleneck" -> examine_path prompt
  | ("cut_capacity" | "cut_with_backward") as k -> examine_cut k prompt
  | ("max_flow_small" | "max_flow") as k -> examine_flow k prompt
  | "augmenting_path" -> examine_larger prompt
  | "project_length" -> examine_length prompt
  | "earliest_start" -> examine_earliest prompt
  | "total_float" -> examine_float prompt
  | "latest_start" -> examine_latest prompt
  | k -> failwith ("unknown kind " ^ k)

(* ---- The working of this file, tried on examples --------------------------- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true | exception Invalid_argument _ -> true in
  (* reading *)
  List.iter
    (fun text -> expect ("this number should be refused: " ^ text) (refused (fun () -> integer text)))
    [ "01"; ""; "+3"; "3 "; "3.0"; "x"; "-" ];
  expect "a number is read" (integer "36" = 36 && integer "0" = 0);
  expect "a name is read" (letter "S" = "S" && refused (fun () -> letter "s") && refused (fun () -> letter "SA") && refused (fun () -> letter ""));
  expect "lists are read"
    (items "[`S`]" = [ "S" ]
    && items "[`S`] and [`A`]" = [ "S"; "A" ]
    && items "[`S`], [`A`] and [`B`]" = [ "S"; "A"; "B" ]
    && items "[`2`], [`12`], [`12`] and [`18`]" = [ "2"; "12"; "12"; "18" ]);
  List.iter
    (fun text -> expect ("this list should be refused: " ^ text) (refused (fun () -> items text)))
    [ ""; "S"; "[`S`], [`A`]"; "[`S`] and [`A`] and [`B`]"; "[`S`] and [`A`], [`B`]"; "[`S`],[`A`] and [`B`]"; "[``]"; "[`S`] alone" ];
  expect "a path is read" (nodes_along "S \\to B \\to A \\to T" = [ "S"; "B"; "A"; "T" ] && refused (fun () -> nodes_along "S \\to  T"));
  expect "numbers in words" (number_word "four" = 4 && number_word "six" = 6 && refused (fun () -> number_word "4"));
  let small_body = "\\text{arc} & SA & SB & AB & AT & BT \\\\ \\hline \\text{capacity} & 5 & 2 & 7 & 6 & 13" in
  expect "a table is read"
    (rows_of ~columns:"ccccc" small_body = [ ("arc", small_arcs); ("capacity", [ "5"; "2"; "7"; "6"; "13" ]) ]);
  expect "a table with a column too few is refused" (refused (fun () -> rows_of ~columns:"cccc" small_body));
  expect "a table without its rule is refused"
    (refused (fun () -> rows_of ~columns:"cc" "\\text{arc} & SA & SB \\\\ \\text{capacity} & 5 & 2"));
  expect "a table with a second rule is refused"
    (refused (fun () -> rows_of ~columns:"c" "\\text{arc} & SA \\\\ \\hline \\text{capacity} & 5 \\\\ \\hline \\text{flow} & 2"));
  expect "a label that is not upright is refused" (refused (fun () -> rows_of ~columns:"c" "arc & SA \\\\ \\hline \\text{capacity} & 5"));
  let read_small body = network_of ~source:"S" ~sink:"T" ~inner:"[`A`] and [`B`]" ~columns:"ccccc" ~body [ "arc"; "capacity" ] in
  let small, _ = read_small small_body in
  expect "a network is read"
    (small.arcs
     = [ { tail = "S"; head = "A"; capacity = 5 }; { tail = "S"; head = "B"; capacity = 2 }; { tail = "A"; head = "B"; capacity = 7 };
         { tail = "A"; head = "T"; capacity = 6 }; { tail = "B"; head = "T"; capacity = 13 } ]
    && nodes_of small = [ "S"; "A"; "B"; "T" ]);
  expect "a network with other rows is refused"
    (refused (fun () -> network_of ~source:"S" ~sink:"T" ~inner:"[`A`] and [`B`]" ~columns:"ccccc" ~body:small_body [ "arc"; "flow" ]));
  expect "an arc to a node that is not there is refused"
    (refused (fun () -> read_small "\\text{arc} & SA & SB & AB & AT & BC \\\\ \\hline \\text{capacity} & 5 & 2 & 7 & 6 & 13"));
  expect "two arcs between two nodes are refused"
    (refused (fun () -> read_small "\\text{arc} & SA & SB & AB & BA & BT \\\\ \\hline \\text{capacity} & 5 & 2 & 7 & 6 & 13"));
  expect "a node without an arc is refused"
    (refused (fun () -> read_small "\\text{arc} & SA & SB & SB & AT & AT \\\\ \\hline \\text{capacity} & 5 & 2 & 7 & 6 & 13")
    && refused (fun () -> network ~source:"S" ~sink:"T" ~inner:[ "A"; "B" ] [ { tail = "S"; head = "A"; capacity = 1 }; { tail = "A"; head = "T"; capacity = 1 } ]));
  (* cuts *)
  expect "the cuts of the small network"
    (cut_capacity small [ "S" ] = 7 && cut_capacity small [ "S"; "A" ] = 15 && cut_capacity small [ "S"; "B" ] = 18
    && cut_capacity small [ "S"; "A"; "B" ] = 19);
  expect "every cut is tried"
    (List.sort compare (every_cut small) = List.sort compare [ ([ "S" ], 7); ([ "S"; "A" ], 15); ([ "S"; "B" ], 18); ([ "S"; "A"; "B" ], 19) ]);
  expect "the sets of three things" (List.length (subsets [ 1; 2; 3 ]) = 8 && List.mem [ 1; 3 ] (subsets [ 1; 2; 3 ]) && subsets [] = [ [] ]);
  (* flows *)
  expect "the greatest flow of the small network is 7, with one least cut" (greatest_flow small = (7, [ [ "S" ] ]));
  let net arcs inner =
    network ~source:"S" ~sink:"T" ~inner
      (List.map (fun (name, capacity) -> { tail = String.sub name 0 1; head = String.sub name 1 1; capacity }) arcs)
  in
  (* the network of a textbook, whose greatest flow is 23 *)
  let textbook =
    net [ ("SA", 16); ("SB", 13); ("AC", 12); ("BA", 4); ("BD", 14); ("CB", 9); ("CT", 20); ("DC", 7); ("DT", 4) ] [ "A"; "B"; "C"; "D" ]
  in
  expect "the greatest flow of a textbook network is 23" (fst (greatest_flow textbook) = 23);
  expect "its least cut" (snd (greatest_flow textbook) = [ [ "S"; "A"; "B"; "D" ] ]);
  (* a network in which the first path found must be partly undone *)
  let crossed = net [ ("SA", 1); ("SB", 1); ("AB", 1); ("AT", 1); ("BT", 1) ] [ "A"; "B" ] in
  expect "a flow of 2 through a network of arcs of 1" (fst (greatest_flow crossed) = 2);
  let detour = net [ ("SA", 3); ("AB", 5); ("BT", 2); ("SC", 2); ("CB", 4); ("AT", 1) ] [ "A"; "B"; "C" ] in
  expect "a flow of 3 where a cut of three arcs is the least" (greatest_flow detour = (3, [ [ "S"; "A"; "B"; "C" ] ]));
  expect "a network that leads nowhere carries nothing" (fst (greatest_flow (net [ ("SA", 4); ("TA", 3) ] [ "A" ])) = 0);
  expect "the paths of the small network"
    (List.map (List.map arc_name) (every_path small) = [ [ "SA"; "AB"; "BT" ]; [ "SA"; "AT" ]; [ "SB"; "BT" ] ]);
  expect "the paths of the textbook network" (List.length (every_path textbook) = 5);
  expect "a path as a network" (fst (greatest_flow (path_network [ "S"; "A"; "B"; "T" ] [ 4; 2; 9 ])) = 2);
  expect "a path with a capacity too few is refused" (refused (fun () -> path_network [ "S"; "A"; "B"; "T" ] [ 4; 2 ]));
  (* a flow, and what a path can add to it *)
  let flow_in carried = List.combine small.arcs carried in
  let given = flow_in [ 5; 1; 3; 2; 4 ] in
  expect "the value of a flow" (value_of_flow small given = 6);
  List.iter
    (fun (name, carried) -> expect (name ^ " is refused") (refused (fun () -> value_of_flow small (flow_in carried))))
    [ ("a flow above a capacity", [ 6; 1; 3; 3; 4 ]); ("a flow below 0", [ 5; -1; 3; 2; 2 ]); ("a flow that A keeps", [ 5; 1; 3; 1; 4 ]);
      ("a flow that B makes", [ 5; 1; 3; 2; 5 ]) ];
  expect "a flow on other arcs is refused" (refused (fun () -> value_of_flow small (List.tl given)));
  let against = steps_of small [ "S"; "B"; "A"; "T" ] in
  expect "the steps of a path that goes against an arc"
    (List.map (function Along a -> "along " ^ arc_name a | Against a -> "against " ^ arc_name a) against = [ "along SB"; "against AB"; "along AT" ]);
  expect "the room of each step" (List.map (room given) against = [ 1; 3; 4 ]);
  expect "a flow made larger along it" (List.map snd (sent_along against 1 given) = [ 5; 2; 2; 3; 4 ] && value_of_flow small (sent_along against 1 given) = 7);
  expect "a flow made larger by too much" (refused (fun () -> value_of_flow small (sent_along against 2 given)));
  expect "a path that leaves the arcs is refused" (refused (fun () -> steps_of small [ "S"; "T" ]));
  expect "a path that turns back is refused" (refused (fun () -> steps_of small [ "S"; "A"; "B"; "A"; "T" ]));
  expect "a path that stops short is refused" (refused (fun () -> steps_of small [ "S"; "A"; "B" ]));
  (* projects *)
  let project_body = "\\text{activity} & A & B & C & D & E & F \\\\ \\hline \\text{days} & 3 & 6 & 4 & 2 & 3 & 4 \\\\ \\text{comes after} & - & - & A & A & B, C & D, E" in
  let project = project_of ~columns:"cccccc" ~body:project_body in
  expect "a project is read"
    (List.map (fun act -> (act.name, act.days, act.after)) project
    = [ ("A", 3, []); ("B", 6, []); ("C", 4, [ "A" ]); ("D", 2, [ "A" ]); ("E", 3, [ "B"; "C" ]); ("F", 4, [ "D"; "E" ]) ]);
  expect "a project with other rows is refused"
    (refused (fun () -> project_of ~columns:"cc" ~body:"\\text{activity} & A & B \\\\ \\hline \\text{days} & 3 & 6"));
  expect "an activity after one that is not there is refused"
    (refused (fun () -> project_of ~columns:"cc" ~body:"\\text{activity} & A & B \\\\ \\hline \\text{days} & 3 & 6 \\\\ \\text{comes after} & - & C"));
  expect "activities in a circle are refused"
    (refused (fun () -> project_of ~columns:"cc" ~body:"\\text{activity} & A & B \\\\ \\hline \\text{days} & 3 & 6 \\\\ \\text{comes after} & B & A"));
  let times = timing project in
  let names = List.map (fun act -> act.name) project in
  expect "the length of a project" (times.length = 14);
  expect "its earliest starts" (List.map times.start names = [ 0; 0; 3; 3; 7; 10 ]);
  expect "its earliest finishes" (List.map times.finish names = [ 3; 6; 7; 5; 10; 14 ]);
  expect "its latest starts" (List.map times.late_start names = [ 0; 1; 3; 8; 7; 10 ]);
  expect "its latest finishes" (List.map times.late_finish names = [ 3; 7; 7; 10; 10; 14 ]);
  expect "its longest chain" (List.filter times.on_longest_chain names = [ "A"; "C"; "E"; "F" ]);
  expect "its chains" (List.map (List.map (fun act -> act.name)) (every_chain project) = [ [ "A"; "C"; "E"; "F" ]; [ "A"; "D"; "F" ]; [ "B"; "E"; "F" ] ]);
  expect "its starts when the first before is waited for" (List.map (fun name -> List.assoc name (starts ~rule:First_before project)) names = [ 0; 0; 3; 3; 6; 5 ]);
  expect "an activity held back" (length_of project (starts ~held:("D", 8) project) = 14 && length_of project (starts ~held:("D", 9) project) = 15);
  expect "its last activity" ((last_activity project).name = "F");
  (* a project of another shape, in another order: two ends, and an activity
     written before the one it waits for *)
  let other =
    [ { name = "R"; days = 4; after = [ "P" ] }; { name = "P"; days = 2; after = [] }; { name = "Q"; days = 3; after = [ "P" ] };
      { name = "U"; days = 1; after = [ "Q"; "R" ] }; { name = "V"; days = 2; after = [ "Q" ] } ]
  in
  let times = timing other in
  expect "another project" (times.length = 7 && List.map times.start [ "P"; "Q"; "R"; "U"; "V" ] = [ 0; 2; 2; 6; 5 ]);
  expect "its latest starts" (List.map times.late_start [ "P"; "Q"; "R"; "U"; "V" ] = [ 0; 2; 2; 6; 5 ]);
  expect "a project with two ends has no last activity" (refused (fun () -> last_activity other));
  let lone = [ { name = "A"; days = 5; after = [] }; { name = "B"; days = 2; after = [] } ] in
  expect "two activities side by side" ((timing lone).length = 5 && (timing lone).late_start "B" = 3);
  (* what WeBWorK tells apart *)
  expect "a whole answer and itself" (not (told_apart 2000 2000) && not (told_apart 0 0));
  expect "a whole answer and another number" (told_apart 2000 2001 && told_apart 16 15 && told_apart 0 3 && told_apart 3 0);
  expect "a whole answer and a neighbour too near" (not (told_apart 512 511))

(* ---- The questions ----------------------------------------------------------- *)

let questions_at_each_budget = 20000

(* A number added to every seed, to try other questions. *)
let seed_offset = 0

(* What each mistake's description says, word for word, in the order in which
   the grammar declares them. *)
let said =
  [ ("all_added", "adds what flows out to what flows in"); ("largest_taken", "takes the largest capacity on the path");
    ("capacities_added", "adds the capacities along the path");
    ("inside_counted", "also counts the arcs that stay on the side of the source");
    ("backward_counted", "also counts the arc that leads back from the side of the sink");
    ("backward_subtracted", "takes away the arc that leads back from the side of the sink");
    ("end_cuts_only", "looks only at the arcs that leave the source and at those that enter the sink");
    ("cross_arc_ignored", "sends flow along the two outer paths alone, and never along the arc from A to B");
    ("durations_added", "adds the days of all the activities");
    ("earlier_taken", "lets an activity start when the first of those before it is finished, not the last");
    ("finish_given", "gives the earliest finish, not the start");
    ("arcs_shared_twice", "sends along each path all that the path alone could carry, though the paths share arcs");
    ("backward_as_forward", "treats the arc that the path goes against as one more arc to fill");
    ("capacity_not_reduced", "uses the whole capacities, not what the flow leaves of them");
    ("free_float_given", "gives the free float: the delay that leaves the next activity at its earliest start");
    ("duration_not_taken", "does not take the days of the activity itself off");
    ("next_duration_forgotten", "measures to the latest finish of the activity that follows, not to its latest start");
    ("earliest_given", "gives the earliest start"); ("latest_finish_given", "gives the latest finish") ]

let declared_order = List.map fst said

(* What becomes of a mistake on the questions of a form: it is listed, or it
   is left out because it comes to the right answer. *)
let listed = "listed"
let right_answer = "the right answer"

(* The kinds, their prices, and the mistakes that bear on them, each with
   what becomes of it somewhere among the questions of the kind. *)
let kinds =
  [ ("junction", 1, [ ("all_added", [ listed ]) ]);
    ("path_bottleneck", 1, [ ("largest_taken", [ listed ]); ("capacities_added", [ listed ]) ]);
    ("cut_capacity", 1, [ ("inside_counted", [ listed ]) ]);
    ("cut_with_backward", 2, [ ("backward_counted", [ listed ]); ("backward_subtracted", [ listed ]) ]);
    ("max_flow_small", 2, [ ("end_cuts_only", [ listed; right_answer ]); ("cross_arc_ignored", [ listed; right_answer ]) ]);
    ("project_length", 2, [ ("durations_added", [ listed ]); ("earlier_taken", [ listed; right_answer ]) ]);
    ("earliest_start", 2, [ ("earlier_taken", [ listed; right_answer ]); ("finish_given", [ listed ]) ]);
    ("max_flow", 3, [ ("end_cuts_only", [ listed; right_answer ]); ("arcs_shared_twice", [ listed; right_answer ]) ]);
    ("augmenting_path", 3, [ ("backward_as_forward", [ listed; right_answer ]); ("capacity_not_reduced", [ listed; right_answer ]) ]);
    ( "total_float",
      3,
      [ ("free_float_given", [ listed; right_answer ]); ("duration_not_taken", [ listed ]); ("next_duration_forgotten", [ listed ]) ] );
    ("latest_start", 3, [ ("earliest_given", [ listed; right_answer ]); ("latest_finish_given", [ listed ]) ]) ]

let lookup k = List.find_opt (fun (name, _, _) -> name = k) kinds

let examine k p (q : Rhema_engine.question) =
  let bearing = match lookup k with Some (_, _, bearing) -> List.map fst bearing | None -> [] in
  if q.Rhema_engine.context <> "Numeric" then fail (Printf.sprintf "%s in context %s" k q.Rhema_engine.context);
  match (whole q.Rhema_engine.answer, q.Rhema_engine.answers) with
  | None, _ | _, ([] | _ :: _ :: _) -> fail (Printf.sprintf "%s: one whole number was expected as the answer of %S" k p)
  | Some got, [ only ] -> (
      if whole only <> Some got then fail (Printf.sprintf "%s: the answer is not the one blank's, for %S" k p);
      if got < 0 || (got = 0 && k <> "latest_start") then fail (Printf.sprintf "%s: the answer %d is not a positive number, for %S" k got p);
      match expected q with
      | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
      | exception e -> fail (Printf.sprintf "%s: %s, for %S" k (Printexc.to_string e) p)
      | want, slips ->
          if got <> want then fail (Printf.sprintf "%s: answer %d, worked out %d, for %S" k got want p);
          if List.map fst slips <> bearing then fail (Printf.sprintf "%s: the mistakes worked out are not those that bear on it" k);
          List.iter
            (fun (name, slip) ->
              note (Printf.sprintf "%s: %s" k name)
                (if slip = want then right_answer else listed))
            slips;
          (* a mistake that comes to the right answer is not one here *)
          let slips = List.filter (fun (_, slip) -> slip <> want) slips in
          List.iter
            (fun (name, slip) ->
              if slip < 0 then fail (Printf.sprintf "%s: %s, worked out %d, is below 0, for %S" k name slip p);
              if not (told_apart want slip) then fail (Printf.sprintf "%s: %s, worked out %d, is too near the answer %d, for %S" k name slip want p))
            slips;
          let due = List.map fst slips in
          let given = q.Rhema_engine.mistakes in
          let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) given in
          if names <> due then
            fail (Printf.sprintf "%s: the mistakes listed are [%s], not [%s], for %S" k (String.concat ", " names) (String.concat ", " due) p);
          List.iter
            (fun (m : Rhema_engine.mistaken) ->
              (match List.assoc_opt m.mistake said with
               | Some text -> if m.description <> text then fail (Printf.sprintf "%s is described as %S, not %S" m.mistake m.description text)
               | None -> fail ("a mistake the header does not name: " ^ m.mistake));
              match m.mistaken_answers with
              | Some [ value ] -> (
                  match whole value with
                  | None -> fail (Printf.sprintf "%s: %s does not give a whole number, for %S" k m.mistake p)
                  | Some wrong -> (
                      if not (told_apart got wrong) then fail (Printf.sprintf "%s: %s gives %d, too near the answer %d, for %S" k m.mistake wrong got p);
                      match List.assoc_opt m.mistake slips with
                      | Some slip when wrong <> slip -> fail (Printf.sprintf "%s: %s gives %d, worked out %d, for %S" k m.mistake wrong slip p)
                      | _ -> ()))
              | _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
            given)

let () =
  trials ();
  if List.length said <> 19 then fail "the header speaks of nineteen mistakes";
  (* the mistakes that bear on a kind are in the order of their declarations,
     and every mistake bears on some kind *)
  List.iter
    (fun (k, _, bearing) ->
      let bearing = List.map fst bearing in
      if List.filter (fun name -> List.mem name bearing) declared_order <> bearing then fail (k ^ ": its mistakes are not in the order of the header"))
    kinds;
  List.iter
    (fun name -> if not (List.exists (fun (_, _, bearing) -> List.mem_assoc name bearing) kinds) then fail (name ^ " bears on no kind"))
    declared_order;
  let base = load_file "network_flows.rhm" in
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
          (match Rhema_engine.attribute q.Rhema_engine.tree "text" with
           | Rhema_engine.Text t when t = p -> ()
           | _ -> fail (Printf.sprintf "%s: the prompt is not the text of the question, for %S" k p));
          match lookup k with
          | None -> fail ("a kind the header does not list: " ^ k)
          | Some (_, price, _) -> if price <> cost then fail (Printf.sprintf "%s at cost %d" k cost) else examine k p q)
    done
  done;
  for cost = 1 to 3 do
    let count = Option.value ~default:0 (Hashtbl.find_opt generated cost) in
    if count < questions_at_each_budget then fail (Printf.sprintf "only %d questions at cost %d" count cost)
  done;
  List.iter (fun (k, _, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) kinds;
  (* The arc from A to B often carries flow: more often than not, the
     greatest flow of the small network cannot be reached without it. *)
  if 2 * count_of "max_flow_small: the arc from A to B is needed" <= count_of "max_flow_small" then
    fail
      (Printf.sprintf "the arc from A to B is needed in %d of %d questions on the small network, not in most"
         (count_of "max_flow_small: the arc from A to B is needed")
         (count_of "max_flow_small"));
  (* Every choice the grammar offers is taken at least once, and no other. *)
  let numbers first last = List.map string_of_int (ints first last) in
  let each names what = List.map (fun (name, choices) -> (what name, choices)) names in
  let activities = [ "A"; "B"; "C"; "D"; "E"; "F" ] in
  (* the cuts of the larger network that can be the least, as the grammar's
     comment says: not those with C on the side of the source without A, or
     with D there without B. Nothing here rests on that reasoning: every cut
     of every question is tried, and these nine are the ones that come out
     least *)
  let can_be_least = [ "S"; "S A"; "S B"; "S A B"; "S A C"; "S B D"; "S A B C"; "S A B D"; "S A B C D" ] in
  let small_cuts = [ "S"; "S A"; "S B"; "S A B" ] in
  let choices =
    [ ("junction: first pipe in", numbers 2 15); ("junction: second pipe in", numbers 2 15); ("junction: pipe out", numbers 2 15);
      ("junction: the other pipe carries", [ "1 litre"; "more" ]); ("path_bottleneck: widest less narrowest", numbers 1 18);
      ("cut_capacity: sides", [ "S A | B T"; "S A B | T" ]); ("cut_with_backward: sides", [ "S B | A T" ]);
      ("max_flow_small: a least cut has on the side of the source", small_cuts);
      ("max_flow_small: the one least cut has on the side of the source", small_cuts);
      ("max_flow: a least cut has on the side of the source", can_be_least);
      ("max_flow: the one least cut has on the side of the source", can_be_least);
      ("augmenting_path: the least room is that of", [ "SB"; "AB"; "AT"; "SB AB"; "SB AT"; "AB AT"; "SB AB AT" ]);
      ("earliest_start: activity", [ "E"; "F" ]); ("total_float: activity", [ "B"; "C"; "D" ]); ("latest_start: activity", [ "B"; "C"; "D"; "E" ]);
      ("total_float: the free float of B is", [ "the total float"; "less"; "0" ]);
      ("total_float: the free float of C is", [ "the total float"; "less"; "0" ]); ("total_float: the free float of D is", [ "the total float" ]);
      ("latest_start: the latest start of B is", [ "0"; "later" ]) ]
    @ each [ ("1", numbers 2 20); ("2", numbers 2 20); ("3", numbers 2 20); ("4", numbers 2 20) ] (fun n -> "path_bottleneck: capacity " ^ n)
    @ each
        [ ("SA", numbers 5 14); ("SB", numbers 2 9); ("AB", numbers 1 7); ("AT", numbers 2 9); ("BT", numbers 5 14) ]
        (fun name -> "small network: capacity of " ^ name)
    @ each (List.map (fun name -> (name, numbers 2 15)) large_arcs) (fun name -> "larger network: capacity of " ^ name)
    @ each
        [ ("SA", numbers 3 13); ("SB", numbers 0 4); ("AB", numbers 3 9); ("AT", numbers 0 4); ("BT", numbers 3 13) ]
        (fun name -> "augmenting_path: flow in " ^ name)
    @ each
        [ ("SA", numbers 0 3); ("SB", numbers 1 7); ("AB", numbers 0 6); ("AT", numbers 1 7); ("BT", numbers 0 3) ]
        (fun name -> "augmenting_path: left of " ^ name)
    @ each (List.map (fun name -> (name, numbers 1 9)) activities) (fun name -> "project: days of " ^ name)
    @ each (List.map (fun name -> (name, [ "1 day"; "more" ])) [ "B"; "C"; "D" ]) (fun name -> Printf.sprintf "total_float: the float of %s is" name)
    @ each
        (List.map (fun name -> (name, [ "on a longest chain"; "on none" ])) [ "B"; "C"; "D"; "E" ])
        (fun name -> Printf.sprintf "latest_start: %s is" name)
    @ each (List.map (fun name -> (name, [ "later" ])) [ "C"; "D"; "E" ]) (fun name -> Printf.sprintf "latest_start: the latest start of %s is" name)
    @ List.concat_map (fun (k, _, bearing) -> List.map (fun (name, becomes) -> (Printf.sprintf "%s: %s" k name, becomes)) bearing) kinds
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
  for seed = 0 to 199 do
    Random.init (seed + seed_offset);
    match Rhema_engine.generate base with
    | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "the grammar's own budget, seed %d: %s" seed m)
    | q -> (
        match lookup (kind q) with
        | Some (_, 2, _) when Rhema_engine.consumption q.Rhema_engine.tree "cost" = 2 -> ()
        | _ -> fail (Printf.sprintf "the grammar's own budget gave %s, not a question of price 2" (kind q)))
  done;
  (* A budget that no form is priced at gives no question. *)
  List.iter
    (fun cost ->
      match Rhema_check.with_initial base "cost" cost with
      | Error _ -> ()
      | Ok spec ->
          for seed = 0 to 19 do
            Random.init (seed + seed_offset);
            match Rhema_engine.generate spec with
            | exception Rhema_engine.Generation_error _ -> ()
            | q -> fail (Printf.sprintf "budget %d gave a question: %s" cost q.Rhema_engine.prompt)
          done)
    [ -1; 0; 4; 5; 6; 9 ];
  if !failures = 0 then print_endline "Rhema network_flows tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d network_flows test(s) failed." !failures);
    exit 1
  end
