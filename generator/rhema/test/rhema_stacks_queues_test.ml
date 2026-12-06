(* Independent checks for stacks_queues.rhm. Every question is matched against
   the whole sentence of its form, the operations, the expression, the sizes
   or the table are read back from it as they are printed, and the answer is
   found again by really running the container that the sentence describes,
   never with the table of the five orders, the bracketed values, the
   remainders or the chain of maxima that the grammar uses:

   stack_top, queue_front
                    the list of operations is read item by item (a number put
                    in, or a removal) and carried out on a real stack, or a
                    real queue, which is empty at first; the answer is the
                    number then on top, or at the front. A removal from an
                    empty container, and a container that is empty at the
                    end, are refused.
   postfix_three, postfix_four
                    the expression is read token by token (numbers, +, - and
                    \times, a \; between two of them) and worked with a
                    stack: a number is put on it, an operator takes the two
                    numbers on top off it, the upper one being the second
                    operand, and puts the result back. One number must be
                    left at the end, which is the answer.
   front_slot, free_slot
                    the ring is an array of that many slots. The items the
                    queue holds are laid into it one by one from the slot of
                    the front on, each in the slot after the one before, the
                    slot after the last being slot 0. Then the items that
                    leave are taken out of the slot of the front one by one,
                    the front stepping on each time, and the new items are
                    laid in behind the last. No remainder is taken: a place
                    only ever steps on by one slot. The answer is where the
                    front then is, or where the next item would be laid. An
                    item laid into a slot that is taken, a queue left with no
                    item by the removals, a front slot that does not hold the
                    item that is next in the order of arrival, and a ring
                    with no free slot for the next item are refused.
   postfix_unknown  the expression is read as above; every whole number from
                    -100 to 100 is tried for x, the expression being worked
                    with the stack each time, and exactly one must give the
                    printed value: that one is the answer.
   waiting_time, leaving_time
                    the table is read back from its array, row by row and
                    cell by cell, and the clerk is run minute by minute: at
                    each minute the customer whose service is done leaves,
                    those who arrive join a real queue, a clerk who is free
                    begins with the customer at the front of it, and a minute
                    of service goes by. The answer is read off the minutes
                    written down for the customer named: the minute the
                    service begins less the minute of arrival, or the minute
                    of leaving.

   At start-up the working is tried: on examples worked by hand, and on the
   examples of the grammar's comments. The stack and the queue are run on
   every one of the 254 lists of up to seven operations, beside a second
   model that keeps the numbers in a list in their order of arrival and takes
   away the last one or the first one: both give the same number, and refuse
   the same lists. The five orders of the comment give a, b, d, b, d on a
   stack and d, d, c, c, c in a queue. Every postfix expression that the two
   forms can print (9216 with three numbers, 331776 with four) is worked with
   the stack and, a second way, by building its tree and working that from
   the leaves up: both must agree; the trees of the five shapes are the
   bracketed expressions of the comments. Every ring that the grammar offers
   (686 choices of sizes, each with every front slot) is run without being
   refused. The clerk's minutes are checked on a few thousand tables for what
   makes them the right ones: nobody is served before arriving, each service
   lasts its own time, the customers are served one at a time in the order of
   arrival, and the clerk never sits idle while somebody waits.

   The mistakes are found again by doing what their descriptions say.
   other_container carries the same operations out on the other container.
   last_put looks through the list for the last number put in.
   operands_reversed works the expression with the stack again, but at each
   subtraction takes the lower number from the number on top; where there is
   an unknown, every whole x is tried again in that working and the one that
   gives the printed value is the mistaken answer. left_to_right takes the
   numbers in the order they stand and the operators in the order they stand
   and applies each operator to the result so far and the next number.
   infix_order reads the expression with its operators between its operands
   in the order they stand, works the products first and then the sums and
   differences, in exact fractions, and solves for x: the reading is worked
   for x = 0 and x = 1, the line through the two gives x, and x is put back
   into the reading, which must give the printed value. no_wrap runs the ring
   on a row of slots that goes on past the last slot. front_moved_back steps
   the front back by one slot for each item that leaves, from slot 0 to the
   last slot. removals_subtracted steps the place of the next item back by
   one slot for each item that leaves. idle_time_ignored and services_added
   run the clerk with every customer standing ready at the first arrival, so
   that there is never a break: the first reads the wait off that run, from
   the customer's real arrival, and has nothing to enter where that is no
   wait at all; the second reads the minute of leaving off it.
   own_service_added counts the wait up to the minute of leaving. no_waiting
   runs a clerk who has the customer named alone. A mistake is listed exactly
   where it has a value to enter that is not the right answer, in the order
   of the declarations, described word for word as the grammar declares it.
   Which mistakes bear on which form is pinned, and for each of them whether
   it is listed on every question of the form (other_container,
   removals_subtracted, infix_order, own_service_added, no_waiting) or left
   out on some: last_put where the last number is the answer,
   operands_reversed where no subtraction changes the value, left_to_right
   where the operators already stand in that order or the value is the same,
   no_wrap where the count stays inside the ring, front_moved_back where
   both ways round meet (as many removals as half the slots),
   idle_time_ignored where the clerk had no break or where the mistaken wait
   is not above 0, services_added where the clerk had no break. Each of
   these cases must come up, and no other.

   The promises of the comments are pinned: the four numbers of a list of
   operations are all different, and the operations come in one of the five
   orders of the comment; an expression with three numbers has one of two
   shapes, one with four numbers one of three, one with an unknown one of
   three (a x + c \times, a x - c \times, x a - c \times), the unknown is not
   the number beside it, and the printed value is the value of the
   expression; the queue in a ring is never over-full (there is a free slot
   for the next item, at the start and at the end) and its items are not all
   removed; the customer asked about is the third or the fourth and has to
   wait, the first customer arrives at minute 0 and the others one after
   another; twelve mistakes are declared.

   Every right answer is a whole number, and the engine writes a whole number
   so that WeBWorK takes no other whole number for it; so a mistaken answer
   need only be another number and, below 1000, more than 0.2% away. This is
   checked on every question, and beyond the questions generated: at start-up
   for every postfix expression with three and with four numbers, for every
   expression with an unknown (1344) and for every ring, with the mistakes
   worked as above; in the other forms every answer, right or mistaken, lies
   between 0 and 99 (which is checked for each question), where any two
   different whole numbers are told apart (which is tried for every pair).
   The only mistaken answers that are not whole are those of infix_order,
   which is a fraction in some questions and a whole number in others.

   For every question: there is one blank, the context is Numeric, the answer
   is one whole number, the prompt is the text of the question. Every kind
   must come up at its price and at no other, the budget must be spent, the
   grammar's own budget must give a question of price 2, and a budget outside
   1 to 3 must give no question.

   What each form is asked with is pinned: every choice must come up, and
   nothing else. Each of the four numbers of a list of operations is 10 to
   99, at each place, for a stack and for a queue, in each of the five
   orders. The numbers of an expression are 2 to 9 at each place, every pair
   of numbers at every two places; every choice of operators comes up in
   every shape (18 with three numbers, 81 with four). A ring has 6 to 12
   slots with the front at any of them, and holds 2 to 9 items, of which 1 to
   5 leave and to which 1 to 5 are added: every one of the 686 choices that
   leave a free slot at the start and at the end and do not remove every item
   must come up (in one of the two questions or the other, the question being
   drawn apart from them), and for each of the two questions every front slot
   and every slot as the answer for every size, every number of items held
   for every size, and every pair of items that leave and items that join. An unknown is 2 to 9 beside a number of 2 to 9 that is not
   the same, in each of the three shapes, with a multiplier of 2 to 9. The
   second customer arrives at minute 1 to 6 and each of the next two 1 to 6
   minutes after the one before; each service takes 2 to 9 minutes; all of
   these come up for the third and for the fourth customer, in both
   questions, and so does every wait of 1 to 8 minutes; every pair of choices
   for every two of the seven comes up for the third and for the fourth
   customer (none is drawn from another), in one question or the other. The
   weights of the forms are not pinned. *)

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

let range first last = List.init (max 0 (last - first + 1)) (fun i -> first + i)
let size = List.length
let all_different list = size (List.sort_uniq compare list) = size list

(* A piece of work is done once for each thing it is asked of, and kept. *)
let remembered work =
  let known = Hashtbl.create 64 in
  fun key ->
    match Hashtbl.find_opt known key with
    | Some result -> result
    | None ->
        let result = work key in
        Hashtbl.replace known key result;
        result

(* ---- Exact fractions ---- *)

(* A fraction in lowest terms with a positive denominator. *)
type fraction = { top : int; bottom : int }

let rec common_divisor a b = if b = 0 then abs a else common_divisor b (a mod b)

let fraction n d =
  if d = 0 then failwith "a fraction over 0";
  let g = common_divisor n d in
  if d < 0 then { top = -n / g; bottom = -d / g } else { top = n / g; bottom = d / g }

let of_int n = { top = n; bottom = 1 }
let plus a b = fraction ((a.top * b.bottom) + (b.top * a.bottom)) (a.bottom * b.bottom)
let minus a b = fraction ((a.top * b.bottom) - (b.top * a.bottom)) (a.bottom * b.bottom)
let times a b = fraction (a.top * b.top) (a.bottom * b.bottom)
let over a b = fraction (a.top * b.bottom) (a.bottom * b.top)
let is_whole a = a.bottom = 1
let magnitude a = { a with top = abs a.top }
let less a b = a.top * b.bottom < b.top * a.bottom
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom

(* Whether WeBWorK tells a mistaken answer from a right answer that is a
   whole number: the engine writes such an answer so that no other whole
   number passes for it, with a relative tolerance below 1000; so the mistake
   is another number and, below 1000, more than 0.2% away. *)
let told_apart right slip =
  slip <> right
  && ((not (less (magnitude right) (of_int 1000))) || less (times (fraction 2 1000) (magnitude right)) (magnitude (minus slip right)))

(* ---- Reading a question ---- *)

(* The pattern of a prompt is the whole sentence, with a group wherever a
   number or a list stands. A number is written without a leading zero; only
   the value of an expression has a sign. *)
let words = Str.quote
let a_number = "\\([1-9][0-9]*\\)"
let a_count = "\\(0\\|[1-9][0-9]*\\)"
let a_signed = "\\(0\\|-?[1-9][0-9]*\\)"
let anything = "\\(.*\\)"

(* The pattern of each form is made into a machine once. *)
let machine = remembered Str.regexp

let groups_of count pattern text =
  if Str.string_match (machine pattern) text 0 && Str.match_end () = String.length text then
    List.init count (fun n -> Str.matched_group (n + 1) text)
  else failwith "the wording is not the expected one"

let split_at separator text = Str.split_delim (Str.regexp_string separator) text

(* A number as it is printed, with nothing beside it. *)
let positive_number text = match groups_of 1 a_number text with [ n ] -> int_of_string n | _ -> failwith "a number was expected"
let whole_number text = match groups_of 1 a_count text with [ n ] -> int_of_string n | _ -> failwith "a number was expected"

(* ---- Stacks and queues ---- *)

type operation = Put of int | Take

(* The operations of a list as they are printed: a number put in, with the
   word of the container, or a removal. *)
let operations_of ~put ~take text =
  let a_put = words (put ^ " [`") ^ a_number ^ words "`]" in
  List.map
    (fun item -> if item = take then Take else match groups_of 1 a_put item with [ n ] -> Put (int_of_string n) | _ -> failwith "an operation was expected")
    (split_at ", " text)

(* The operations carried out on a stack that is empty at first: the number
   on top at the end. *)
let top_of_stack operations =
  let stack = Stack.create () in
  List.iter
    (function
      | Put number -> Stack.push number stack
      | Take -> if Stack.is_empty stack then failwith "a number is taken off an empty stack" else ignore (Stack.pop stack))
    operations;
  if Stack.is_empty stack then failwith "the stack is empty at the end" else Stack.top stack

(* The same on a queue: the number at the front at the end. *)
let front_of_queue operations =
  let queue = Queue.create () in
  List.iter
    (function
      | Put number -> Queue.add number queue
      | Take -> if Queue.is_empty queue then failwith "a number is taken out of an empty queue" else ignore (Queue.take queue))
    operations;
  if Queue.is_empty queue then failwith "the queue is empty at the end" else Queue.peek queue

(* A second model of both, for the trials: the numbers that are in are kept
   in a list in their order of arrival, and a removal takes away the last of
   them, or the first. *)
let by_the_list ~newest_first operations =
  let facing list = if newest_first then List.rev list else list in
  let left =
    List.fold_left
      (fun left operation ->
        match operation with
        | Put number -> left @ [ number ]
        | Take -> ( match facing left with [] -> failwith "nothing to take away" | _ :: rest -> facing rest))
      [] operations
  in
  match facing left with [] -> failwith "nothing is left" | first :: _ -> first

(* The numbers put in, in their order, and the last of them. *)
let put_in operations = List.filter_map (function Put number -> Some number | Take -> None) operations
let last_put operations = match List.rev (put_in operations) with last :: _ -> last | [] -> failwith "no number was put in"

(* The order of the operations, as the grammar's comment writes it. *)
let order_of operations = String.concat " " (List.map (function Put _ -> "in" | Take -> "out") operations)

(* The five orders of the comment. *)
let five_orders = [ "in in in out out in out"; "in out in in in out out"; "in in out in out in"; "in in in in out out"; "in in out out in in" ]

(* ---- Postfix expressions ---- *)

type token = Number of int | Unknown | Plus | Minus | Times

(* The tokens of an expression as it is printed, a \; between two of them. *)
let tokens_of text =
  List.map
    (function "+" -> Plus | "-" -> Minus | "\\times" -> Times | "x" -> Unknown | number -> Number (positive_number number))
    (split_at " \\; " text)

(* An operator applied to the lower and the upper of the two numbers it takes
   off the stack; `turned` takes the lower from the upper at a subtraction. *)
let apply ?(turned = false) operator lower upper =
  match operator with
  | Plus -> lower + upper
  | Times -> lower * upper
  | Minus -> if turned then upper - lower else lower - upper
  | Number _ | Unknown -> failwith "not an operator"

(* An expression worked with a stack, x standing for the unknown if there is
   one. *)
let value_of ?(turned = false) ?x tokens =
  let stack = Stack.create () in
  let taken () = if Stack.is_empty stack then failwith "an operator without its two numbers" else Stack.pop stack in
  List.iter
    (fun token ->
      match token with
      | Number number -> Stack.push number stack
      | Unknown -> ( match x with Some number -> Stack.push number stack | None -> failwith "an unknown in the expression")
      | Plus | Minus | Times ->
          let upper = taken () in
          let lower = taken () in
          Stack.push (apply ~turned token lower upper) stack)
    tokens;
  let result = taken () in
  if not (Stack.is_empty stack) then failwith "numbers are left on the stack";
  result

(* The tree of an expression without an unknown, for the trials: a number is
   a leaf, an operator joins the two trees before it. *)
type tree = Leaf of int | Joined of token * tree * tree

let tree_of tokens =
  let grown =
    List.fold_left
      (fun grown token ->
        match (token, grown) with
        | Number number, _ -> Leaf number :: grown
        | Unknown, _ -> failwith "an unknown in the expression"
        | (Plus | Minus | Times), upper :: lower :: rest -> Joined (token, lower, upper) :: rest
        | (Plus | Minus | Times), _ -> failwith "an operator without its two numbers")
      [] tokens
  in
  match grown with [ tree ] -> tree | _ -> failwith "numbers are left over"

let rec worth = function Leaf number -> number | Joined (operator, left, right) -> apply operator (worth left) (worth right)

(* The operands and the operators of an expression, each in the order they
   stand. *)
let is_operator = function Plus | Minus | Times -> true | Number _ | Unknown -> false
let operators_of tokens = List.filter is_operator tokens
let operands_of tokens = List.filter (fun token -> not (is_operator token)) tokens
let numbers_of tokens = List.filter_map (function Number number -> Some number | _ -> None) tokens

(* The operators applied one after another to the numbers from the left,
   whatever their places. *)
let from_the_left tokens =
  match operands_of tokens with
  | Number first :: others when size others = size (operators_of tokens) ->
      List.fold_left2
        (fun so_far operator next -> match next with Number number -> apply operator so_far number | _ -> failwith "an unknown in the expression")
        first (operators_of tokens) others
  | _ -> failwith "the operators do not fit between the numbers"

(* The expression read as if its operators stood between its operands, in the
   order they stand, the multiplication first: the products are gathered,
   each with the sign in front of it, and then added up. In exact fractions,
   x standing for the unknown. *)
let read_as_infix ~x tokens =
  let operand = function Number number -> of_int number | _ -> x in
  match operands_of tokens with
  | first :: others when size others = size (operators_of tokens) ->
      let products =
        List.fold_left2
          (fun products operator next ->
            match (operator, products) with
            | Times, (sign, product) :: before -> (sign, times product (operand next)) :: before
            | Plus, _ -> (1, operand next) :: products
            | Minus, _ -> (-1, operand next) :: products
            | _ -> failwith "not an operator")
          [ (1, operand first) ]
          (operators_of tokens) others
      in
      List.fold_left (fun sum (sign, product) -> if sign > 0 then plus sum product else minus sum product) (of_int 0) products
  | _ -> failwith "the operators do not fit between the numbers"

(* The x for which that reading has a value: the reading is a line in x, so
   two of its values give x, which is put back into it. *)
let solved_as_infix tokens value =
  let at x = read_as_infix ~x tokens in
  let rise = minus (at (of_int 1)) (at (of_int 0)) in
  if rise = of_int 0 then failwith "the reading does not depend on x";
  if minus (at (of_int 2)) (at (of_int 1)) <> rise then failwith "the reading is not a line in x";
  let x = over (minus (of_int value) (at (of_int 0))) rise in
  if at x <> of_int value then failwith "the x found does not give the value";
  x

(* The one whole number from -100 to 100 that fits. *)
let the_one_x fits =
  match List.filter fits (range (-100) 100) with
  | [ x ] -> x
  | [] -> failwith "no whole x gives the value"
  | _ -> failwith "more than one x gives the value"

(* How an expression is written, a number shown as n. *)
let shape_of tokens =
  String.concat " " (List.map (function Number _ -> "n" | Unknown -> "x" | Plus -> "+" | Minus -> "-" | Times -> "*") tokens)

(* ---- A queue in a ring ---- *)

(* How the ring is run: soundly, or with one of the mistakes. *)
type running = Sound | Never_round | Front_backwards | Next_taken_back

(* The queue is laid into the ring item by item from the slot of the front
   on; then items leave at the front and new items are laid in behind the
   last. A place steps on by one slot, and after the last slot comes slot 0
   (unless the row is taken to go on); stepping back, the last slot comes
   before slot 0. The items are numbered in their order of arrival. Gives
   the slot of the front and the slot for the next item. *)
let ring_run how ~slots ~front ~held ~leave ~join =
  if slots < 1 || front < 0 || front >= slots || held < 0 || leave < 0 || join < 0 then failwith "not a ring";
  let on slot = if how = Never_round || slot < slots - 1 then slot + 1 else 0 in
  let back slot = if slot = 0 then slots - 1 else slot - 1 in
  let row = Array.make (slots + held + join + 1) 0 in
  let first = ref front and next = ref front and arrived = ref 0 and gone = ref 0 in
  let lay () =
    if how = Sound && row.(!next) <> 0 then failwith "an item is laid into a slot that is taken: the ring is over-full";
    incr arrived;
    row.(!next) <- !arrived;
    next := on !next
  in
  let take () =
    if !gone >= !arrived then failwith "an item leaves an empty queue";
    incr gone;
    match how with
    | Sound | Never_round ->
        if how = Sound && row.(!first) <> !gone then failwith "the slot of the front does not hold the item that leaves";
        row.(!first) <- 0;
        first := on !first
    | Front_backwards -> first := back !first
    | Next_taken_back ->
        first := on !first;
        next := back !next
  in
  for _ = 1 to held do lay () done;
  for _ = 1 to leave do take () done;
  if how = Sound && !gone >= !arrived then failwith "every item is removed";
  for _ = 1 to join do lay () done;
  if how = Sound then begin
    if row.(!first) <> !gone + 1 then failwith "the slot of the front does not hold the item at the front";
    if row.(!next) <> 0 then failwith "there is no free slot for the next item"
  end;
  (!first, !next)

(* The choices of sizes that the grammar offers: the slots, the items held,
   those that leave and those that join. There is a free slot at the start
   and at the end, and the items are not all removed. *)
let rings_offered =
  List.concat_map
    (fun slots ->
      List.concat_map
        (fun held ->
          List.concat_map
            (fun leave ->
              List.filter_map (fun join -> if held < slots && leave < held && held - leave + join < slots then Some (slots, held, leave, join) else None) (range 1 5))
            (range 1 5))
        (range 2 9))
    (range 6 12)

(* The right answer of each of the two questions on a ring and the answers of
   the mistakes that bear on it. *)
let of_ring k ~slots ~front ~held ~leave ~join =
  let run how = ring_run how ~slots ~front ~held ~leave ~join in
  match k with
  | "front_slot" -> (fst (run Sound), [ ("no_wrap", fst (run Never_round)); ("front_moved_back", fst (run Front_backwards)) ])
  | "free_slot" -> (snd (run Sound), [ ("no_wrap", snd (run Never_round)); ("removals_subtracted", snd (run Next_taken_back)) ])
  | k -> failwith ("not a question on a ring: " ^ k)

(* ---- A queue with one clerk ---- *)

type customer = { arrives : int; service : int }
type served = { begins : int; leaves : int }

(* One clerk, minute by minute: the customer whose service is done leaves,
   those who arrive join the queue in the order of the table, a clerk who is
   free begins with the customer at the front, and a minute of service goes
   by. The minutes at which each service begins and ends. *)
let served_by_one_clerk customers =
  let people = Array.of_list customers in
  let count = Array.length people in
  Array.iter (fun c -> if c.service < 1 || c.arrives < 0 then failwith "a customer without a time") people;
  let waiting = Queue.create () and times = Array.make count { begins = -1; leaves = -1 } in
  let at_the_desk = ref None and gone = ref 0 and minute = ref 0 in
  while !gone < count do
    if !minute > 1000 then failwith "the clerk does not come to an end";
    (match !at_the_desk with
     | Some (who, 0) ->
         times.(who) <- { (times.(who)) with leaves = !minute };
         at_the_desk := None;
         incr gone
     | _ -> ());
    Array.iteri (fun who c -> if c.arrives = !minute then Queue.add who waiting) people;
    if !at_the_desk = None && not (Queue.is_empty waiting) then begin
      let who = Queue.take waiting in
      times.(who) <- { (times.(who)) with begins = !minute };
      at_the_desk := Some (who, people.(who).service)
    end;
    (match !at_the_desk with Some (who, left) -> at_the_desk := Some (who, left - 1) | None -> ());
    incr minute
  done;
  Array.to_list times

(* A clerk who is busy from the first arrival on without a break: every
   customer stands ready then. *)
let served_without_a_break customers =
  match customers with
  | [] -> []
  | first :: _ -> served_by_one_clerk (List.map (fun c -> { c with arrives = first.arrives }) customers)

(* What a mistake comes to: a number, or nothing that a student would enter. *)
type verdict = Gives of fraction | Nothing_to_enter

let gives number = Gives (of_int number)

(* The right answer of each of the two questions on a clerk, for the customer
   named (counted from 1), and the answers of the mistakes that bear on it. *)
let of_clerk k customers named =
  if named < 1 || named > size customers then failwith "no such customer";
  let pick list = List.nth list (named - 1) in
  let own = pick customers and real = pick (served_by_one_clerk customers) and unbroken = pick (served_without_a_break customers) in
  match k with
  | "waiting_time" ->
      let mistaken_wait = unbroken.begins - own.arrives in
      ( real.begins - own.arrives,
        [ ("idle_time_ignored", if mistaken_wait > 0 then gives mistaken_wait else Nothing_to_enter); ("own_service_added", gives (real.leaves - own.arrives)) ] )
  | "leaving_time" ->
      let alone = match served_by_one_clerk [ own ] with [ only ] -> only | _ -> failwith "one customer was expected" in
      (real.leaves, [ ("no_waiting", gives alone.leaves); ("services_added", gives unbroken.leaves) ])
  | k -> failwith ("not a question on a clerk: " ^ k)

(* The rows of an array from its body: whether a rule stands above the row,
   its label and its cells, which are numbers. *)
let rows_of body =
  List.map
    (fun row ->
      let rule = "\\hline " in
      let ruled = String.length row >= String.length rule && String.sub row 0 (String.length rule) = rule in
      let row = if ruled then String.sub row (String.length rule) (String.length row - String.length rule) else row in
      match split_at " & " row with label :: cells -> (ruled, label, List.map whole_number cells) | [] -> failwith "an empty row")
    (split_at " \\\\ " body)

(* What the table of a clerk is drawn from, with the choices of each: the
   minute at which the second customer arrives, how much later the third and
   the fourth arrive, and the four times of service. *)
let clerk_draws = [ "second at"; "third later by"; "fourth later by"; "service 1 of"; "service 2 of"; "service 3 of"; "service 4 of" ]
let clerk_choices = [ range 1 6; range 1 6; range 1 6; range 2 9; range 2 9; range 2 9; range 2 9 ]

(* The waits of the customer asked about that are pinned: each of 1 to 8
   minutes must come up (longer waits are too rare to be asked for). *)
let longest_wait_pinned = 8

(* ---- What each form was asked with ---- *)

(* What is noted for a kind by itself, and for the two questions on a ring or
   on a clerk together: which of the two is asked is drawn apart from the
   rest. *)
let either_ring = "front_slot or free_slot"
let either_clerk = "waiting_time or leaving_time"

let asked : (string * string, unit) Hashtbl.t = Hashtbl.create 8192
let note label what = Hashtbl.replace asked (label, what) ()

(* What became of each mistake of each kind: it was listed, it came to the
   right answer, or it had nothing to enter. *)
let fates : (string * string * string, unit) Hashtbl.t = Hashtbl.create 64

(* ---- The answer of each form, found again ---- *)

let postfix_text = "In postfix notation an operator stands after the two numbers it works on. "

(* The numbers of an expression: each at its place, and every two together. *)
let note_numbers k numbers =
  List.iteri
    (fun i first ->
      note k (Printf.sprintf "number %d is %d" (i + 1) first);
      List.iteri (fun j second -> if j > i then note k (Printf.sprintf "numbers %d and %d are %d and %d" (i + 1) (j + 1) first second)) numbers)
    numbers

(* The right answer of a question and what the mistakes its form is open to
   come to, in the order of their declarations, all found again from the
   prompt. *)
let expected (q : Rhema_engine.question) =
  let p = q.Rhema_engine.prompt in
  let k = kind q in
  match k with
  | "stack_top" | "queue_front" -> (
      let stack = k = "stack_top" in
      let container, put, take, place =
        if stack then ("stack", "push", "pop", "on top of the stack") else ("queue", "enqueue", "dequeue", "at the front of the queue")
      in
      match
        groups_of 1
          (words ("A " ^ container ^ " is empty at first. Then these operations are carried out in order: ")
          ^ anything
          ^ words (". Which number is " ^ place ^ " at the end?"))
          p
      with
      | [ listed ] ->
          let operations = operations_of ~put ~take listed in
          let numbers = put_in operations in
          if size numbers <> 4 then failwith "four numbers were expected";
          if not (all_different numbers) then failwith "the four numbers are not all different";
          List.iteri (fun i number -> note k (Printf.sprintf "number %d is %d" (i + 1) number)) numbers;
          note k ("order " ^ order_of operations);
          let on_top = top_of_stack operations and at_the_front = front_of_queue operations in
          let right, other = if stack then (on_top, at_the_front) else (at_the_front, on_top) in
          (right, [ ("other_container", gives other); ("last_put", gives (last_put operations)) ])
      | _ -> failwith "a list of operations was expected")
  | "postfix_three" | "postfix_four" -> (
      match groups_of 1 (words (postfix_text ^ "Find the value of the postfix expression [`") ^ anything ^ words "`].") p with
      | [ written ] ->
          let tokens = tokens_of written in
          note k ("written " ^ shape_of tokens);
          note_numbers k (numbers_of tokens);
          ( value_of tokens,
            [ ("operands_reversed", gives (value_of ~turned:true tokens)); ("left_to_right", gives (from_the_left tokens)) ] )
      | _ -> failwith "an expression was expected")
  | "postfix_unknown" -> (
      match
        groups_of 2 (words (postfix_text ^ "The postfix expression [`") ^ anything ^ words "`] has the value [`" ^ a_signed ^ words "`]. Find [`x`].") p
      with
      | [ written; value ] -> (
          let tokens = tokens_of written and value = int_of_string value in
          let shape = shape_of tokens in
          let right = the_one_x (fun x -> value_of ~x tokens = value) in
          let turned = the_one_x (fun x -> value_of ~turned:true ~x tokens = value) in
          match numbers_of tokens with
          | [ beside; multiplier ] ->
              note k ("written " ^ shape);
              note k (Printf.sprintf "written %s: number %d, unknown %d" shape beside right);
              note k (Printf.sprintf "written %s: multiplier %d" shape multiplier);
              note k (Printf.sprintf "number %d, multiplier %d" beside multiplier);
              note k (Printf.sprintf "unknown %d, multiplier %d" right multiplier);
              (right, [ ("operands_reversed", gives turned); ("infix_order", Gives (solved_as_infix tokens value)) ])
          | _ -> failwith "two numbers were expected in the expression")
      | _ -> failwith "an expression and its value were expected")
  | "front_slot" | "free_slot" -> (
      match
        groups_of 8
          (words "A queue is kept in an array of [`" ^ a_number ^ words "`] slots, numbered from [`0`] to [`" ^ a_number
          ^ words "`], that is used as a ring: after the last slot comes slot [`0`] again. The item at the front is in slot [`"
          ^ a_count ^ words "`], and the queue holds [`" ^ a_number ^ words "`] items. Then [`" ^ a_number
          ^ "`\\] \\(item leaves\\|items leave\\) the queue and \\[`" ^ a_number ^ "`\\] new \\(item joins\\|items join\\) it\\. "
          ^ words (if k = "front_slot" then "In which slot is the item at the front now?" else "In which slot will the next new item be put?"))
          p
      with
      | [ slots; last; front; held; leave; leaving; join; joining ] ->
          let slots = int_of_string slots and front = int_of_string front and held = int_of_string held in
          let leave = int_of_string leave and join = int_of_string join in
          if int_of_string last <> slots - 1 then failwith "the last slot is not the one before the number of slots";
          if (leaving = "item leaves") <> (leave = 1) || (joining = "item joins") <> (join = 1) then failwith "one item and several are not told apart";
          if front >= slots then failwith "the front is not in a slot of the ring";
          note k (Printf.sprintf "%d slots, front in %d" slots front);
          note k (Printf.sprintf "%d slots, %d held" slots held);
          note k (Printf.sprintf "%d leave, %d join" leave join);
          note either_ring (Printf.sprintf "%d slots, %d held, %d leave, %d join" slots held leave join);
          let right, slips = of_ring k ~slots ~front ~held ~leave ~join in
          note k (Printf.sprintf "%d slots, answer %d" slots right);
          (right, List.map (fun (name, slip) -> (name, gives slip)) slips)
      | _ -> failwith "a ring was expected")
  | "waiting_time" | "leaving_time" -> (
      match
        groups_of 2
          (words
             "One clerk serves four customers in the order in which they arrive, each as soon as the one before has left: \
              [`\\begin{array}{c|cccc} "
          ^ anything ^ words " \\end{array}`]. "
          ^
          if k = "waiting_time" then words "How many minutes does customer [`" ^ a_number ^ words "`] wait before the clerk begins to serve them?"
          else words "At which minute does customer [`" ^ a_number ^ words "`] leave, the service done?")
          p
      with
      | [ body; named ] -> (
          let named = int_of_string named in
          match rows_of body with
          | [ (false, "\\text{customer}", [ 1; 2; 3; 4 ]);
              (true, "\\text{arrives at minute}", [ first; second; third; fourth ]);
              (false, "\\text{minutes of service}", ([ _; _; _; _ ] as services)) ] ->
              if first <> 0 then failwith "the first customer does not arrive at minute 0";
              if named <> 3 && named <> 4 then failwith "the customer asked about is not the third or the fourth";
              let label = Printf.sprintf "customer %d: " named in
              (* what the table is drawn from, each by itself and every two
                 together *)
              let drawn = List.combine clerk_draws ([ second; third - second; fourth - third ] @ services) in
              List.iteri
                (fun i (what, value) ->
                  note k (Printf.sprintf "%s%s %d" label what value);
                  List.iteri (fun j (other, more) -> if j > i then note either_clerk (Printf.sprintf "%s%s %d, %s %d" label what value other more)) drawn)
                drawn;
              let customers = List.map2 (fun arrives service -> { arrives; service }) [ first; second; third; fourth ] services in
              (* the customer asked about has to wait *)
              let own = List.nth customers (named - 1) and real = List.nth (served_by_one_clerk customers) (named - 1) in
              let wait = real.begins - own.arrives in
              if wait <= 0 then failwith "the customer asked about does not have to wait";
              if wait <= longest_wait_pinned then note k (Printf.sprintf "%sa wait of %d" label wait);
              of_clerk k customers named
          | _ -> failwith "the table is not the expected one")
      | _ -> failwith "a table and a customer were expected")
  | k -> failwith ("unknown kind " ^ k)

(* The kinds, their prices and the mistakes that bear on them, in the order
   of the declarations; with each mistake, whether some question of the kind
   leaves it out because it comes to the right answer, and whether some does
   because it has nothing to enter. *)
let listed_always = [ "listed" ]
let listed_or_right = [ "listed"; "the right answer" ]

let kinds =
  [ ("stack_top", 1, [ ("other_container", listed_always); ("last_put", listed_or_right) ]);
    ("queue_front", 1, [ ("other_container", listed_always); ("last_put", listed_or_right) ]);
    ("postfix_three", 1, [ ("operands_reversed", listed_or_right); ("left_to_right", listed_or_right) ]);
    ("postfix_four", 2, [ ("operands_reversed", listed_or_right); ("left_to_right", listed_or_right) ]);
    ("front_slot", 2, [ ("no_wrap", listed_or_right); ("front_moved_back", listed_or_right) ]);
    ("free_slot", 2, [ ("no_wrap", listed_or_right); ("removals_subtracted", listed_always) ]);
    ("postfix_unknown", 3, [ ("operands_reversed", listed_or_right); ("infix_order", listed_always) ]);
    ("waiting_time", 3, [ ("idle_time_ignored", [ "listed"; "the right answer"; "nothing to enter" ]); ("own_service_added", listed_always) ]);
    ("leaving_time", 3, [ ("no_waiting", listed_always); ("services_added", listed_or_right) ]) ]

(* The description of each mistake, word for word, in the order of the
   declarations. *)
let described =
  [ ("other_container", "takes the items out in the order of the other container: the newest first from a queue, or the oldest first from a stack");
    ("last_put", "gives the number that was put in last");
    ("operands_reversed", "turns each subtraction round, taking the number on top of the stack as the one to take from");
    ("left_to_right", "applies the operators one after another to the numbers from the left, whatever their places");
    ("no_wrap", "counts on past the last slot, without going round to slot 0");
    ("front_moved_back", "moves the front backwards");
    ("removals_subtracted", "takes the items that left off the place of the next item");
    ("infix_order", "reads the expression as if the operators stood between the numbers, the multiplication first");
    ("idle_time_ignored", "takes the clerk to be busy from the first arrival on without a break");
    ("own_service_added", "adds the customer's own time of service to the wait");
    ("no_waiting", "lets the customer be served on arrival");
    ("services_added", "adds up the times of service, as if the clerk were never idle") ]

(* The kinds whose answers, right or mistaken, are whole numbers from 0 to
   99, which WeBWorK tells apart whenever they differ. *)
let small_answers = [ "stack_top"; "queue_front"; "front_slot"; "free_slot"; "waiting_time"; "leaving_time" ]

(* ---- Every expression that the grammar can print ---- *)

let operators = [ Plus; Minus; Times ]
let digits = range 2 9

(* The shapes of an expression with three numbers and with four, from its
   numbers and its operators in the order they stand. *)
let shapes_of_three = [ (fun a b c o p -> [ a; b; o; c; p ]); (fun a b c o p -> [ a; b; c; o; p ]) ]

let shapes_of_four =
  [ (fun a b c d o p q -> [ a; b; o; c; d; p; q ]); (fun a b c d o p q -> [ a; b; c; d; o; p; q ]); (fun a b c d o p q -> [ a; b; c; o; p; d; q ]) ]

(* Every expression with three numbers, or with four. *)
let every_expression ~four work =
  let number n = Number n in
  List.iter
    (fun a ->
      List.iter
        (fun b ->
          List.iter
            (fun c ->
              List.iter
                (fun o ->
                  List.iter
                    (fun p ->
                      if four then
                        List.iter
                          (fun d -> List.iter (fun q -> List.iter (fun shape -> work (shape (number a) (number b) (number c) (number d) o p q)) shapes_of_four) operators)
                          digits
                      else List.iter (fun shape -> work (shape (number a) (number b) (number c) o p)) shapes_of_three)
                    operators)
                operators)
            digits)
        digits)
    digits

(* The ways of writing that each form offers. *)
let written_three =
  List.sort_uniq compare
    (List.concat_map
       (fun shape -> List.concat_map (fun o -> List.map (fun p -> shape_of (shape (Number 2) (Number 2) (Number 2) o p)) operators) operators)
       shapes_of_three)

let written_four =
  List.sort_uniq compare
    (List.concat_map
       (fun shape ->
         List.concat_map
           (fun o -> List.concat_map (fun p -> List.map (fun q -> shape_of (shape (Number 2) (Number 2) (Number 2) (Number 2) o p q)) operators) operators)
           operators)
       shapes_of_four)

let written_unknown = [ "n x + n *"; "n x - n *"; "x n - n *" ]

(* ---- The working of this file, tried on examples ---- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  let every list condition = List.for_all condition list in
  (* fractions *)
  expect "fractions are in lowest terms" (fraction 6 (-4) = { top = -3; bottom = 2 } && fraction 0 5 = { top = 0; bottom = 1 } && fraction (-8) (-2) = of_int 4);
  expect "a fraction over 0 is refused" (refused (fun () -> fraction 1 0) && refused (fun () -> over (of_int 1) (of_int 0)));
  expect "the arithmetic of fractions"
    (plus (fraction 1 2) (fraction 1 3) = fraction 5 6
    && minus (fraction 1 2) (fraction 1 3) = fraction 1 6
    && times (fraction 2 3) (fraction 3 4) = fraction 1 2
    && over (fraction 2 3) (fraction 4 9) = fraction 3 2
    && is_whole (fraction 8 4)
    && (not (is_whole (fraction 8 3)))
    && less (fraction 1 3) (fraction 1 2)
    && (not (less (fraction 1 2) (fraction 1 2)))
    && less (fraction (-1) 2) (fraction 1 3)
    && magnitude (fraction (-7) 4) = fraction 7 4
    && show (fraction 6 4) = "3/2"
    && show (fraction (-6) 3) = "-2");
  (* what WeBWorK tells apart *)
  expect "a whole answer and itself" (not (told_apart (of_int 20) (of_int 20)));
  expect "whole answers up to 99"
    (every (range 0 99) (fun right -> every (range 0 99) (fun slip -> told_apart (of_int right) (of_int slip) = (slip <> right))));
  expect "a whole answer and a neighbour too near"
    ((not (told_apart (of_int 511) (of_int 512)))
    && (not (told_apart (of_int (-511)) (of_int (-512))))
    && told_apart (of_int 1023) (of_int 1024)
    && told_apart (of_int 499) (of_int 500)
    && not (told_apart (of_int 500) (of_int 501)));
  expect "a whole answer and a fraction" (told_apart (of_int 4) (fraction 95 8) && told_apart (of_int 0) (fraction 1 9) && not (told_apart (of_int 600) (fraction 6001 10)));
  (* reading *)
  expect "numbers as they are printed"
    (positive_number "29" = 29 && whole_number "0" = 0 && whole_number "10" = 10
    && refused (fun () -> positive_number "0")
    && refused (fun () -> positive_number "07")
    && refused (fun () -> positive_number "-7")
    && refused (fun () -> whole_number "00")
    && refused (fun () -> whole_number "7 ")
    && refused (fun () -> whole_number ""));
  expect "a signed number"
    (groups_of 1 a_signed "-30" = [ "-30" ]
    && groups_of 1 a_signed "5" = [ "5" ]
    && refused (fun () -> groups_of 1 a_signed "-0")
    && refused (fun () -> groups_of 1 a_signed "--3"));
  (* stacks and queues *)
  let example = [ Put 29; Take; Put 86; Put 77; Put 49; Take; Take ] in
  expect "the operations of a stack" (operations_of ~put:"push" ~take:"pop" "push [`29`], pop, push [`86`], push [`77`], push [`49`], pop, pop" = example);
  expect "the operations of a queue" (operations_of ~put:"enqueue" ~take:"dequeue" "enqueue [`64`], dequeue, enqueue [`30`]" = [ Put 64; Take; Put 30 ]);
  expect "operations that are not the container's are refused"
    (refused (fun () -> operations_of ~put:"push" ~take:"pop" "push [`29`], dequeue")
    && refused (fun () -> operations_of ~put:"push" ~take:"pop" "enqueue [`29`]")
    && refused (fun () -> operations_of ~put:"push" ~take:"pop" "push [`29`],pop")
    && refused (fun () -> operations_of ~put:"push" ~take:"pop" "push 29")
    && operations_of ~put:"push" ~take:"pop" "" = []);
  expect "a stack" (top_of_stack example = 86 && top_of_stack [ Put 5; Put 7; Take; Put 9 ] = 9 && top_of_stack [ Put 5; Put 7; Take ] = 5);
  expect "a queue"
    (front_of_queue example = 49
    && front_of_queue [ Put 5; Put 7; Take; Put 9 ] = 7
    && front_of_queue [ Put 5; Put 7; Put 9 ] = 5
    && front_of_queue [ Put 64; Put 24; Take; Put 75; Take; Put 30 ] = 75);
  expect "an empty container is refused"
    (refused (fun () -> top_of_stack [ Take ])
    && refused (fun () -> front_of_queue [ Put 5; Take; Take; Put 7 ])
    && refused (fun () -> top_of_stack [ Put 5; Take ])
    && refused (fun () -> front_of_queue [])
    && refused (fun () -> last_put [ Take ]));
  expect "the numbers put in" (put_in example = [ 29; 86; 77; 49 ] && last_put example = 49 && last_put [ Put 5; Put 7; Take ] = 7);
  expect "the order of the operations" (order_of example = "in out in in in out out" && List.mem (order_of example) five_orders);
  (* every list of up to seven operations, the numbers 11, 12, ... put in *)
  let rec lists length = if length = 0 then [ [] ] else List.concat_map (fun rest -> [ true :: rest; false :: rest ]) (lists (length - 1)) in
  let numbered puts =
    let next = ref 10 in
    List.map (fun put -> if put then begin incr next; Put !next end else Take) puts
  in
  let all_lists = List.map numbered (List.concat_map lists (range 1 7)) in
  let outcome work = match work () with number -> Some number | exception Failure _ -> None in
  expect "the lists of up to seven operations" (size all_lists = 254 && all_different all_lists);
  expect "a stack and a queue beside the list of what is in"
    (every all_lists (fun operations ->
         outcome (fun () -> top_of_stack operations) = outcome (fun () -> by_the_list ~newest_first:true operations)
         && outcome (fun () -> front_of_queue operations) = outcome (fun () -> by_the_list ~newest_first:false operations)));
  expect "the lists that a container can carry out"
    (List.length (List.filter (fun operations -> outcome (fun () -> top_of_stack operations) <> None) all_lists)
     = List.length (List.filter (fun operations -> outcome (fun () -> front_of_queue operations) <> None) all_lists)
    && every five_orders (fun order -> List.exists (fun operations -> order_of operations = order && outcome (fun () -> top_of_stack operations) <> None) all_lists));
  (* the promise of the grammar's comment: with a, b, c, d put in, a stack
     ends with a, b, d, b, d on top and a queue with d, d, c, c, c at the
     front *)
  let in_the_order order = numbered (List.map (fun word -> word = "in") (String.split_on_char ' ' order)) in
  expect "the five orders of the comment"
    (size five_orders = 5 && all_different five_orders
    && every five_orders (fun order -> put_in (in_the_order order) = [ 11; 12; 13; 14 ])
    && List.map (fun order -> top_of_stack (in_the_order order)) five_orders = [ 11; 12; 14; 12; 14 ]
    && List.map (fun order -> front_of_queue (in_the_order order)) five_orders = [ 14; 14; 13; 13; 13 ]);
  (* postfix expressions: the example of the grammar's header first *)
  let header = tokens_of "5 \\; 8 \\; + \\; 3 \\; \\times" in
  expect "the tokens of an expression" (header = [ Number 5; Number 8; Plus; Number 3; Times ] && tokens_of "x \\; 9 \\; -" = [ Unknown; Number 9; Minus ]);
  expect "tokens that are not of an expression are refused"
    (refused (fun () -> tokens_of "5 \\; 8 \\; /") && refused (fun () -> tokens_of "5 8 +") && refused (fun () -> tokens_of "5 \\;  8") && tokens_of "" = []
    && refused (fun () -> tokens_of "5 \\; -8 \\; +") && refused (fun () -> tokens_of "5 \\; y \\; +"));
  expect "the example of the header" (value_of header = (5 + 8) * 3 && worth (tree_of header) = 39 && value_of [ Number 7; Number 4; Minus ] = 7 - 4);
  let worked text = let tokens = tokens_of text in (value_of tokens, value_of ~turned:true tokens, from_the_left tokens) in
  expect "expressions worked by hand"
    (worked "6 \\; 9 \\; 8 \\; - \\; -" = (5, -7, -11)
    && worked "7 \\; 9 \\; - \\; 9 \\; +" = (7, 11, 7)
    && worked "3 \\; 6 \\; 7 \\; - \\; \\times" = (-3, 3, -21)
    && worked "4 \\; 8 \\; 3 \\; \\times \\; +" = (28, 28, 35)
    && worked "4 \\; 8 \\; 3 \\; 9 \\; + \\; - \\; -" = (8, 0, 0)
    && worked "9 \\; 3 \\; 8 \\; 2 \\; - \\; - \\; -" = (12, -18, -4)
    && worked "4 \\; 2 \\; 7 \\; 9 \\; \\times \\; + \\; \\times" = (260, 260, 135)
    && worked "2 \\; 3 \\; - \\; 4 \\; 6 \\; - \\; -" = (1, 1, -11));
  expect "an expression that does not come to one number is refused"
    (refused (fun () -> value_of [ Number 5; Plus ])
    && refused (fun () -> value_of [ Plus ])
    && refused (fun () -> value_of [ Number 5; Number 8 ])
    && refused (fun () -> value_of [])
    && refused (fun () -> value_of [ Unknown; Number 8; Plus ])
    && refused (fun () -> tree_of [ Number 5; Plus ])
    && refused (fun () -> tree_of [ Number 5; Number 8 ])
    && refused (fun () -> tree_of [ Unknown ])
    && refused (fun () -> from_the_left [ Number 5; Number 8 ])
    && refused (fun () -> from_the_left [ Number 5; Unknown; Plus ])
    && refused (fun () -> apply (Number 1) 2 3));
  (* the promises of the grammar's comments: a b o c p is (a o b) p c, and so
     on *)
  let a, b, c, d = (Leaf 9, Leaf 4, Leaf 7, Leaf 2) in
  let n tree = match tree with Leaf number -> Number number | Joined _ -> failwith "not a leaf" in
  let pairs = List.concat_map (fun o -> List.map (fun p -> (o, p)) operators) operators in
  expect "the two shapes with three numbers"
    (every pairs (fun (o, p) ->
         List.map (fun shape -> tree_of (shape (n a) (n b) (n c) o p)) shapes_of_three = [ Joined (p, Joined (o, a, b), c); Joined (p, a, Joined (o, b, c)) ]));
  expect "the three shapes with four numbers"
    (every pairs (fun (o, p) ->
         every operators (fun q ->
             List.map (fun shape -> tree_of (shape (n a) (n b) (n c) (n d) o p q)) shapes_of_four
             = [ Joined (q, Joined (o, a, b), Joined (p, c, d)); Joined (q, a, Joined (p, b, Joined (o, c, d))); Joined (q, Joined (p, a, Joined (o, b, c)), d) ])));
  expect "the ways of writing" (size written_three = 18 && size written_four = 81 && List.mem "n n + n *" written_three && List.mem "n n n - * n +" written_four);
  (* every expression that can be printed: the stack and the tree agree, a
     subtraction turned round is the difference with the other sign, and
     WeBWorK tells every mistaken value that differs from the right one *)
  List.iter
    (fun four ->
      let met = ref 0 and at_odds = ref 0 and too_near = ref 0 and plain = ref 0 and largest = ref 0 in
      every_expression ~four (fun tokens ->
          incr met;
          let right = value_of tokens in
          largest := max !largest (abs right);
          if worth (tree_of tokens) <> right then incr at_odds;
          let slips = [ value_of ~turned:true tokens; from_the_left tokens ] in
          if every slips (fun slip -> slip = right) then incr plain;
          if not (List.mem Minus tokens || value_of ~turned:true tokens = right) then incr at_odds;
          List.iter (fun slip -> if slip <> right && not (told_apart (of_int right) (of_int slip)) then incr too_near) slips);
      let name = if four then "four numbers" else "three numbers" in
      expect ("every expression with " ^ name) (!met = if four then 331776 else 9216);
      expect ("the stack and the tree, on every expression with " ^ name) (!at_odds = 0);
      expect ("the mistaken values of every expression with " ^ name) (!too_near = 0);
      expect ("the largest value of an expression with " ^ name) (!largest = if four then 6561 else 729);
      expect ("expressions without a mistake, with " ^ name) (!plain > 0 && !plain < !met))
    [ false; true ];
  (* an expression read with its operators between its operands *)
  let read text x = read_as_infix ~x:(of_int x) (tokens_of text) in
  expect "an expression read as infix"
    (read "2 \\; 3 \\; + \\; 4 \\; \\times" 0 = of_int (2 + (3 * 4))
    && read "2 \\; 3 \\; \\times \\; 4 \\; +" 0 = of_int ((2 * 3) + 4)
    && read "2 \\; 3 \\; - \\; 4 \\; \\times" 0 = of_int (2 - (3 * 4))
    && read "2 \\; 3 \\; 4 \\; \\times \\; \\times" 0 = of_int 24
    && read "9 \\; x \\; - \\; 4 \\; \\times" 5 = of_int (9 - (5 * 4))
    && read "x \\; 9 \\; - \\; 4 \\; \\times" 5 = of_int (5 - (9 * 4))
    && refused (fun () -> read "2 \\; 3" 0));
  expect "an unknown found"
    (the_one_x (fun x -> value_of ~x (tokens_of "x \\; 9 \\; - \\; 6 \\; \\times") = -30) = 4
    && the_one_x (fun x -> value_of ~turned:true ~x (tokens_of "x \\; 9 \\; - \\; 6 \\; \\times") = -30) = 14
    && the_one_x (fun x -> value_of ~x (tokens_of "9 \\; x \\; + \\; 8 \\; \\times") = 104) = 4
    && refused (fun () -> the_one_x (fun x -> value_of ~x (tokens_of "9 \\; x \\; + \\; 8 \\; \\times") = 103))
    && refused (fun () -> the_one_x (fun x -> x * x = 4))
    && refused (fun () -> the_one_x (fun x -> x = 101)));
  expect "an unknown found in the infix reading"
    (solved_as_infix (tokens_of "9 \\; x \\; + \\; 8 \\; \\times") 104 = fraction 95 8
    && solved_as_infix (tokens_of "x \\; 9 \\; - \\; 6 \\; \\times") (-30) = of_int 24
    && solved_as_infix (tokens_of "x \\; 6 \\; - \\; 5 \\; \\times") 5 = of_int 35
    && solved_as_infix (tokens_of "8 \\; x \\; - \\; 3 \\; \\times") 9 = fraction (-1) 3
    && refused (fun () -> solved_as_infix (tokens_of "8 \\; 2 \\; - \\; 3 \\; \\times") 9));
  (* every expression with an unknown: the unknown is found again, turning
     the subtraction round gives another whole number wherever there is one,
     the infix reading always gives another number, and WeBWorK tells them *)
  let unknowns = ref 0 and sound = ref true in
  List.iter
    (fun written ->
      List.iter
        (fun beside ->
          List.iter
            (fun x ->
              List.iter
                (fun multiplier ->
                  if beside <> x then begin
                    incr unknowns;
                    let tokens =
                      let numbers = ref [ beside; multiplier ] in
                      List.map
                        (function
                          | "n" -> ( match !numbers with number :: rest -> numbers := rest; Number number | [] -> failwith "too few numbers")
                          | "x" -> Unknown
                          | "+" -> Plus
                          | "-" -> Minus
                          | _ -> Times)
                        (String.split_on_char ' ' written)
                    in
                    let value = value_of ~x tokens in
                    let turned = the_one_x (fun x -> value_of ~turned:true ~x tokens = value) and read = solved_as_infix tokens value in
                    if
                      not
                        (the_one_x (fun x -> value_of ~x tokens = value) = x
                        && value <> 0
                        && List.mem Minus tokens = (turned <> x)
                        && (turned = x || told_apart (of_int x) (of_int turned))
                        && told_apart (of_int x) read)
                    then sound := false
                  end)
                digits)
            digits)
        digits)
    written_unknown;
  expect "every expression with an unknown" (!unknowns = 1344 && !sound);
  (* rings worked by hand *)
  let ring how slots front held leave join = ring_run how ~slots ~front ~held ~leave ~join in
  expect "a ring" (ring Sound 11 6 7 5 2 = (0, 4) && ring Sound 12 1 8 2 2 = (3, 11) && ring Sound 9 5 8 3 3 = (8, 7) && ring Sound 6 0 2 1 1 = (1, 3));
  expect "a ring that is not gone round" (ring Never_round 11 6 7 5 2 = (11, 15) && ring Never_round 9 5 8 3 3 = (8, 16) && ring Never_round 12 1 8 2 2 = (3, 11));
  expect "a front moved backwards" (fst (ring Front_backwards 12 1 8 2 2) = 11 && fst (ring Front_backwards 11 6 7 5 2) = 1 && fst (ring Front_backwards 6 2 5 3 1) = 5);
  expect "the next place taken back" (snd (ring Next_taken_back 11 6 7 5 2) = 10 && snd (ring Next_taken_back 9 5 8 3 3) = 4);
  expect "a ring that is over-full or left empty is refused"
    (refused (fun () -> ring Sound 6 0 7 1 1)
    && refused (fun () -> ring Sound 6 0 6 1 1)
    && refused (fun () -> ring Sound 6 3 5 1 2)
    && refused (fun () -> ring Sound 6 3 4 4 2)
    && refused (fun () -> ring Sound 6 3 4 5 2)
    && refused (fun () -> ring Sound 6 6 4 1 1)
    && refused (fun () -> ring Sound 6 (-1) 4 1 1)
    && not (refused (fun () -> ring Sound 6 3 5 2 2)));
  (* every ring that the grammar offers, with every slot for the front *)
  expect "the rings offered" (size rings_offered = 686 && all_different rings_offered);
  let rings = ref 0 and sound = ref true in
  List.iter
    (fun (slots, held, leave, join) ->
      List.iter
        (fun front ->
          incr rings;
          match List.map (fun k -> of_ring k ~slots ~front ~held ~leave ~join) [ "front_slot"; "free_slot" ] with
          | exception Failure _ -> sound := false
          | answers ->
              List.iter
                (fun (right, slips) ->
                  if right < 0 || right >= slots then sound := false;
                  List.iter (fun (_, slip) -> if slip <> right && not (told_apart (of_int right) (of_int slip)) then sound := false) slips)
                answers;
              (* the slot of the front and the slot for the next item are
                 not the same: the queue is not empty and the ring not full *)
              (match answers with [ (front_now, _); (next, _) ] -> if front_now = next then sound := false | _ -> sound := false))
        (range 0 (slots - 1)))
    rings_offered;
  expect "every ring offered" (!rings = 6742 && !sound);
  (* clerks worked by hand *)
  let table arrivals services = List.map2 (fun arrives service -> { arrives; service }) arrivals services in
  let minutes customers = List.map (fun served -> (served.begins, served.leaves)) (served_by_one_clerk customers) in
  let first_table = table [ 0; 5; 7; 11 ] [ 4; 2; 7; 9 ] and second_table = table [ 0; 1; 3; 8 ] [ 2; 9; 3; 4 ] in
  expect "a clerk" (minutes first_table = [ (0, 4); (5, 7); (7, 14); (14, 23) ] && minutes second_table = [ (0, 2); (2, 11); (11, 14); (14, 18) ]);
  expect "a clerk with one customer, and with none" (minutes (table [ 6 ] [ 3 ]) = [ (6, 9) ] && minutes [] = []);
  expect "two customers at one minute" (minutes (table [ 2; 2 ] [ 3; 1 ]) = [ (2, 5); (5, 6) ]);
  expect "a clerk without a break"
    (List.map (fun served -> (served.begins, served.leaves)) (served_without_a_break first_table) = [ (0, 4); (4, 6); (6, 13); (13, 22) ]
    && served_without_a_break [] = []);
  expect "a customer without a time is refused" (refused (fun () -> minutes (table [ 0 ] [ 0 ])) && refused (fun () -> minutes (table [ -1 ] [ 2 ])));
  expect "the questions on a clerk"
    (of_clerk "waiting_time" first_table 4 = (3, [ ("idle_time_ignored", gives 2); ("own_service_added", gives 12) ])
    && of_clerk "leaving_time" first_table 4 = (23, [ ("no_waiting", gives 20); ("services_added", gives 22) ])
    && of_clerk "leaving_time" second_table 4 = (18, [ ("no_waiting", gives 12); ("services_added", gives 18) ])
    && of_clerk "waiting_time" (table [ 0; 5; 6; 9 ] [ 2; 4; 3; 3 ]) 3 = (3, [ ("idle_time_ignored", Nothing_to_enter); ("own_service_added", gives 6) ])
    && refused (fun () -> of_clerk "waiting_time" first_table 5)
    && refused (fun () -> of_clerk "waiting_time" first_table 0)
    && refused (fun () -> of_clerk "front_slot" first_table 3));
  (* what makes the minutes of a clerk the right ones, on every table of
     arrivals with a few times of service *)
  let tables = ref 0 and sound = ref true in
  let few = [ 2; 5; 9 ] in
  List.iter
    (fun second ->
      List.iter
        (fun third_later ->
          List.iter
            (fun fourth_later ->
              List.iter
                (fun s1 ->
                  List.iter
                    (fun s2 ->
                      List.iter
                        (fun s3 ->
                          incr tables;
                          let third = second + third_later in
                          let customers = table [ 0; second; third; third + fourth_later ] [ s1; s2; s3; 7 ] in
                          let served = served_by_one_clerk customers in
                          let free_at = ref 0 in
                          List.iter2
                            (fun c s ->
                              (* served on arrival, or as soon as the one
                                 before has left, whichever is later; for
                                 its own time *)
                              if s.begins < c.arrives || s.begins < !free_at || (s.begins > c.arrives && s.begins > !free_at) || s.leaves - s.begins <> c.service
                              then sound := false;
                              free_at := s.leaves)
                            customers served;
                          (* without a break, each begins as the one before
                             leaves *)
                          let unbroken = served_without_a_break customers in
                          let free_at = ref 0 in
                          List.iter2
                            (fun c s ->
                              if s.begins <> !free_at || s.leaves - s.begins <> c.service then sound := false;
                              free_at := s.leaves)
                            customers unbroken;
                          (* a break only ever makes a customer later *)
                          List.iter2 (fun s u -> if u.begins > s.begins then sound := false) served unbroken)
                        few)
                    few)
                few)
            (range 1 6))
        (range 1 6))
    (range 1 6);
  expect "the minutes of a clerk, on every table of arrivals" (!tables = 5832 && !sound);
  (* the table of a clerk read back *)
  expect "the rows of an array"
    (rows_of "\\text{customer} & 1 & 2 \\\\ \\hline \\text{arrives at minute} & 0 & 10 \\\\ \\text{minutes of service} & 2 & 9"
     = [ (false, "\\text{customer}", [ 1; 2 ]); (true, "\\text{arrives at minute}", [ 0; 10 ]); (false, "\\text{minutes of service}", [ 2; 9 ]) ]
    && refused (fun () -> rows_of "\\text{customer} & 1 & x")
    && refused (fun () -> rows_of "\\text{customer} & 1 &  2")
    && refused (fun () -> rows_of "\\text{customer} & 1 & -2"));
  (* what is said of the kinds and of the mistakes *)
  expect "twelve mistakes" (size described = 12 && all_different (List.map fst described));
  expect "the mistakes of each kind are declared, in the order of the declarations"
    (every kinds (fun (_, _, bearing) ->
         let names = List.map fst bearing in
         List.filter (fun (name, _) -> List.mem name names) described |> List.map fst = names));
  expect "every mistake bears on a kind" (every described (fun (name, _) -> List.exists (fun (_, _, bearing) -> List.mem_assoc name bearing) kinds))

(* A number added to every seed, to try other questions. *)
let seed_offset = 0
let questions_at cost = if cost = 1 then 6000 else if cost = 2 then 20000 else 11000

(* The fraction that a value of the engine is. *)
let reading = function
  | Rhema_engine.Num n -> fraction n.Rhema_number.numerator n.Rhema_number.denominator
  | _ -> failwith "not a number"

let examine k p (q : Rhema_engine.question) =
  let bearing = match List.find_opt (fun (name, _, _) -> name = k) kinds with Some (_, _, bearing) -> List.map fst bearing | None -> [] in
  if q.Rhema_engine.context <> "Numeric" then fail (Printf.sprintf "%s in context %s" k q.Rhema_engine.context);
  (match Rhema_engine.attribute q.Rhema_engine.tree "text" with
   | Rhema_engine.Text t when t = p -> ()
   | _ -> fail (Printf.sprintf "%s: the prompt is not the text of the question, for %S" k p));
  match q.Rhema_engine.answers with
  | [] | _ :: _ :: _ -> fail (Printf.sprintf "%s: one answer was expected for %S" k p)
  | [ only ] -> (
      if q.Rhema_engine.answer <> only then fail (Printf.sprintf "%s: the answer is not the one blank's, for %S" k p);
      match reading only with
      | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
      | got -> (
          if not (is_whole got) then fail (Printf.sprintf "%s: the answer %s is not a whole number, for %S" k (show got) p);
          match expected q with
          | exception e -> fail (Printf.sprintf "%s: %s for %S" k (Printexc.to_string e) p)
          | want, slips ->
              let want = of_int want in
              if got <> want then fail (Printf.sprintf "%s: answer %s, recomputed %s, for %S" k (show got) (show want) p);
              if List.map fst slips <> bearing then fail (Printf.sprintf "%s: the mistakes worked out are not those that bear on it" k);
              (* where every answer is small, right or mistaken, it is a
                 whole number from 0 to 99 *)
              if List.mem k small_answers then
                List.iter
                  (fun (name, value) ->
                    if (not (is_whole value)) || value.top < 0 || value.top > 99 then
                      fail (Printf.sprintf "%s: %s is %s, not a whole number from 0 to 99, for %S" k name (show value) p))
                  (("the answer", want) :: List.filter_map (fun (name, verdict) -> match verdict with Gives slip -> Some (name, slip) | Nothing_to_enter -> None) slips);
              (* a mistake that comes to the right answer, or to nothing a
                 student would enter, is not listed; the others are, in the
                 order of their declarations *)
              let due =
                List.filter_map
                  (fun (name, verdict) ->
                    match verdict with
                    | Nothing_to_enter ->
                        Hashtbl.replace fates (k, name, "nothing to enter") ();
                        None
                    | Gives slip when slip = want ->
                        Hashtbl.replace fates (k, name, "the right answer") ();
                        None
                    | Gives slip ->
                        Hashtbl.replace fates (k, name, "listed") ();
                        Some (name, slip))
                  slips
              in
              List.iter
                (fun (name, slip) ->
                  (* a marker must not take the mistake for the answer *)
                  if not (told_apart want slip) then
                    fail (Printf.sprintf "%s: %s gives %s, too close to the answer %s, for %S" k name (show slip) (show want) p))
                due;
              let listed = q.Rhema_engine.mistakes in
              let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) listed in
              if names <> List.map fst due then
                fail
                  (Printf.sprintf "%s: the mistakes listed are [%s], not [%s], for %S" k (String.concat ", " names)
                     (String.concat ", " (List.map fst due))
                     p);
              List.iter
                (fun (m : Rhema_engine.mistaken) ->
                  (* each mistake is described as itself, not as another *)
                  (match List.assoc_opt m.mistake described with
                   | Some text -> if m.description <> text then fail (Printf.sprintf "%s is described as %S" m.mistake m.description)
                   | None -> fail ("an unknown mistake is listed: " ^ m.mistake));
                  match (m.mistaken_answers, List.assoc_opt m.mistake due) with
                  | Some [ value ], Some slip -> (
                      match reading value with
                      | exception Failure message -> fail (Printf.sprintf "%s: %s: %s, for %S" k m.mistake message p)
                      | wrong ->
                          if wrong <> slip then
                            fail (Printf.sprintf "%s: %s gives %s, recomputed %s, for %S" k m.mistake (show wrong) (show slip) p);
                          if wrong = got then fail (Printf.sprintf "%s: %s gives the right answer, for %S" k m.mistake p);
                          (* only the infix reading can give a fraction *)
                          if m.mistake = "infix_order" then note k (if is_whole wrong then "infix_order gives a whole number" else "infix_order gives a fraction")
                          else if not (is_whole wrong) then fail (Printf.sprintf "%s: %s gives %s, not a whole number, for %S" k m.mistake (show wrong) p))
                  | _, None -> ()
                  | _, Some _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                listed))

(* Every choice the grammar offers, form by form. *)
let offered =
  let numbered what values = List.map (fun value -> Printf.sprintf "%s %d" what value) values in
  let container k =
    (k, List.concat_map (fun place -> numbered (Printf.sprintf "number %d is" place) (range 10 99)) (range 1 4) @ List.map (fun order -> "order " ^ order) five_orders)
  in
  let expression k count written =
    ( k,
      List.map (fun shape -> "written " ^ shape) written
      @ List.concat_map (fun place -> numbered (Printf.sprintf "number %d is" place) digits) (range 1 count)
      @ List.concat_map
          (fun i ->
            List.concat_map
              (fun j ->
                if j > i then
                  List.concat_map (fun first -> List.map (fun second -> Printf.sprintf "numbers %d and %d are %d and %d" i j first second) digits) digits
                else [])
              (range 1 count))
          (range 1 count) )
  in
  let ring k =
    ( k,
      List.concat_map
        (fun slots ->
          List.concat_map (fun slot -> [ Printf.sprintf "%d slots, front in %d" slots slot; Printf.sprintf "%d slots, answer %d" slots slot ]) (range 0 (slots - 1)))
        (range 6 12)
      @ List.sort_uniq compare (List.map (fun (slots, held, _, _) -> Printf.sprintf "%d slots, %d held" slots held) rings_offered)
      @ List.sort_uniq compare (List.map (fun (_, _, leave, join) -> Printf.sprintf "%d leave, %d join" leave join) rings_offered) )
  in
  let clerk_drawn = List.combine clerk_draws clerk_choices in
  let clerk k =
    ( k,
      List.concat_map
        (fun named ->
          let label = Printf.sprintf "customer %d: " named in
          List.map (fun what -> label ^ what)
            (List.concat_map (fun (what, choices) -> numbered what choices) clerk_drawn @ numbered "a wait of" (range 1 longest_wait_pinned)))
        [ 3; 4 ] )
  in
  let clerk_pairs =
    List.concat_map
      (fun named ->
        List.concat
          (List.mapi
             (fun i (what, choices) ->
               List.concat
                 (List.mapi
                    (fun j (other, more) ->
                      if j > i then
                        List.concat_map (fun value -> List.map (fun further -> Printf.sprintf "customer %d: %s %d, %s %d" named what value other further) more) choices
                      else [])
                    clerk_drawn))
             clerk_drawn))
      [ 3; 4 ]
  in
  [ container "stack_top"; container "queue_front"; expression "postfix_three" 3 written_three; expression "postfix_four" 4 written_four;
    ring "front_slot"; ring "free_slot";
    ( "postfix_unknown",
      List.map (fun shape -> "written " ^ shape) written_unknown
      @ List.concat_map
          (fun shape ->
            List.concat_map
              (fun beside -> List.filter_map (fun x -> if x <> beside then Some (Printf.sprintf "written %s: number %d, unknown %d" shape beside x) else None) digits)
              digits
            @ List.map (Printf.sprintf "written %s: multiplier %d" shape) digits)
          written_unknown
      @ List.concat_map
          (fun first ->
            List.concat_map
              (fun multiplier -> [ Printf.sprintf "number %d, multiplier %d" first multiplier; Printf.sprintf "unknown %d, multiplier %d" first multiplier ])
              digits)
          digits
      @ [ "infix_order gives a whole number"; "infix_order gives a fraction" ] );
    clerk "waiting_time"; clerk "leaving_time";
    (either_ring, List.map (fun (slots, held, leave, join) -> Printf.sprintf "%d slots, %d held, %d leave, %d join" slots held leave join) rings_offered);
    (either_clerk, clerk_pairs) ]

let () =
  trials ();
  let base = load_file "stacks_queues.rhm" in
  let seen = Hashtbl.create 32 in
  (* a budget below the lowest or above the highest is refused *)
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
  (* the grammar as it is written, with the budget it sets itself, gives a
     question of price 2 *)
  for seed = 0 to 199 do
    Random.init (seed + seed_offset);
    match Rhema_engine.generate base with
    | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "the grammar's own budget, seed %d: %s" seed m)
    | q -> (
        match List.find_opt (fun (name, _, _) -> name = kind q) kinds with
        | Some (_, 2, _) when Rhema_engine.consumption q.Rhema_engine.tree "cost" = 2 -> ()
        | _ -> fail (Printf.sprintf "the grammar's own budget gave %s, not a question of price 2" (kind q)))
  done;
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at cost - 1 do
      Random.init (seed + seed_offset + (100000 * cost));
      match Rhema_engine.generate spec with
      | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "cost %d seed %d: %s" cost seed m)
      | q -> (
          let k = kind q and p = q.Rhema_engine.prompt in
          Hashtbl.replace seen k ();
          if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
          match List.find_opt (fun (name, _, _) -> name = k) kinds with
          | None -> fail ("a kind the header does not list: " ^ k)
          | Some (_, price, _) -> if price <> cost then fail (Printf.sprintf "%s at cost %d" k cost) else examine k p q)
    done
  done;
  List.iter (fun (k, _, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) kinds;
  (* each mistake met each of its fates on each of its forms, and no other *)
  List.iter
    (fun (k, _, bearing) ->
      List.iter
        (fun (mistake, due) ->
          List.iter
            (fun fate ->
              let met = Hashtbl.mem fates (k, mistake, fate) in
              if met && not (List.mem fate due) then fail (Printf.sprintf "%s: %s was %s on some question" k mistake fate);
              if List.mem fate due && not met then fail (Printf.sprintf "%s: %s was never %s" k mistake fate))
            [ "listed"; "the right answer"; "nothing to enter" ])
        bearing)
    kinds;
  (* every choice the grammar offers came up, and nothing else *)
  List.iter
    (fun (label, choices) ->
      List.iter (fun what -> if not (Hashtbl.mem asked (label, what)) then fail (label ^ ": never asked with " ^ what)) choices)
    offered;
  let offered_set = Hashtbl.create 8192 in
  List.iter (fun (label, choices) -> List.iter (fun what -> Hashtbl.replace offered_set (label, what) ()) choices) offered;
  Hashtbl.iter
    (fun (label, what) () ->
      if not (List.mem_assoc label offered) then fail ("nothing is known of what is offered for " ^ label)
      else if not (Hashtbl.mem offered_set (label, what)) then fail (label ^ ": asked with " ^ what))
    asked;
  if !failures = 0 then print_endline "Rhema stacks_queues tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d stacks_queues test(s) failed." !failures);
    exit 1
  end
