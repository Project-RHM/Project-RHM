(* Independent checks for proportion.rhm. Nothing here uses the grammar's
   formulas. Every question is matched against the whole sentence of its
   form, each number in the sentence is read from a group, and the answer is
   found again from what was read, in exact fractions. Where a question is
   built backwards from its answer, the answer is not found by turning a
   formula round: what the question tells is written forwards as a function
   of the unknown (the price after the change, the profit less its share of
   the selling price, the part of the tank filled), the unknown is found
   from two values of that function, as the zero of a straight line, or by
   going through the whole numbers, and it is then put back into the
   question. Form by form:

   - price_raised, price_lowered: the percentage is that many hundredths of
     the price, put on the price or taken off it. The mistake change_only
     gives the hundredths themselves; percent_as_amount puts the percentage
     on as dollars, or takes it off. A price lowered by 50 per cent is its
     own change, and the percentage of a price of 100 dollars is that number
     of dollars: the mistake must not be listed there. Nor is the percentage
     taken off as dollars a mistake where it leaves no price above 0 (40
     dollars lowered by 40 per cent or by more): it must be listed where it
     leaves one, and only there.
   - ratio_share: every way of dividing the profit into two whole numbers of
     dollars is gone through, and the one in which the two shares are as the
     printed numbers (first share times second number = second share times
     first number) is kept; there must be one. The promises: the ratio is in
     lowest terms, its numbers differ, and each part of the ratio is worth 2
     to 12 dollars. The mistake sum_not_used divides the profit by the other
     partner's number, where the sum of the two numbers belongs; it must be
     listed where that gives less than the whole profit (the partner asked
     about has the smaller number), and only there.
   - percent_rise, percent_fall: the percentage p by which the old price must
     be changed to give the new one, as the zero of (old price changed by p)
     less the new price; the old price changed by it must be the new price.
     The mistake new_as_base takes the difference of the prices as a
     percentage of the new one.
   - before_rise, before_fall: the price x which, changed by the printed
     percentage, gives the printed price, as the zero of (x changed) less
     the printed price; changed forwards it must give the printed price. The
     mistake percent_of_new changes the printed price back by the same
     percentage, taken of that price.
   - successive_changes: a price of 100 is changed by the first percentage
     and what comes of it by the second; what is left is taken as a
     percentage of the 100. A price of 240 must give the same. All four
     orders of a rise and a fall are asked. The mistake percents_added takes
     both changes of the first price; it must be listed where that leaves
     more than 0 per cent (it leaves nothing after two falls of 50 per
     cent), and only there.
   - inverse_proportion: the job is a day's work of each painter of the
     first crew for each of its days; the second crew is set to it, and each
     day takes a day's work of each of its painters off what is left, until
     nothing is left; the days are counted. The promise: the two crews
     differ. The mistake direct_proportion multiplies the days by the second
     crew over the first.
   - mixture_strength: the litres of acid in each solution are its strength
     in hundredths of its litres; the acid of the two together is taken as a
     percentage of the litres of the two together. The promises: the amounts
     differ, the strengths differ, and the plain average of the strengths,
     which is the mistake strengths_averaged, is more than 1 per cent from
     the answer.
   - two_ratios: every way of dividing the sum into three whole shares is
     gone through, and the one in which both printed ratios hold is kept;
     there must be one. The promises: both ratios are in lowest terms with
     different numbers, and the numbers that stand for the middle share in
     the two differ. The mistake ratios_joined takes the three shares to be
     as the first, second and fourth number printed.
   - working_together: the time t after which the parts of the tank the two
     pipes have filled, t over each pipe's hours, add up to one tank, as the
     zero of that sum less 1; the rates of the two pipes in tanks per hour,
     added, must fill one tank in that time. The promise: the first pipe is
     the faster. The mistake times_averaged is the plain average of the two
     times.
   - target_strength: 1, 2, 3, ... litres of the strong solution are added
     to the litres that are there, and the strength of the mixture is found
     each time from its litres of acid, until it is the strength wanted; it
     must come to it exactly. The promises: the wanted strength lies between
     the two others, all three are in steps of 5, and the two differences
     (strong less wanted, wanted less weak) are not equal, so that the
     answer is never the number of litres printed. The mistake
     differences_inverted multiplies the litres that are there by (strong
     less wanted) over (wanted less weak), the ratio the right way up being
     the other one.
   - selling_price: the price S at which the profit, S less the cost, is the
     printed percentage of S, as the zero of the profit less that many
     hundredths of S; the profit at that price, as a percentage of the
     price, must be the printed one. The mistake margin_as_markup puts the
     percentage of the cost on the cost.

   The promises of the header: every price that is asked or given is a whole
   number of dollars; the price a question starts from (the coat, the old
   price, the bicycle before its change, the selling price of the lamp) is a
   multiple of 20; every percentage in a question is a multiple of 5, as is
   the answer where a rise or a fall is asked; a change by which a price is
   to be found again, and a margin, is 10 per cent or more. No number that
   stands before a unit is 1.

   Every answer is a positive number, whole in every form but two: the
   strength of a mixture and the time of two pipes are whole in some
   questions and fractions in others.

   Besides the answers: the mistakes a form declares are listed on each of
   its questions, in the order of their declarations, each with the value
   found here, described in the words of the header's list, and far enough
   from the right answer for WeBWorK's grading (one part in a thousand) not
   to take it for right: more than 1% away, or, where the right answer is a
   whole number, which the engine has graded more tightly, a different number
   more than 0.2% away below 1000; a mistake is left out where it comes to
   the right answer or where the grammar says it does not count (above), and
   only there. Each kind appears at its price alone and
   spends its budget; a budget outside 1..3 gives no question; the budget the
   grammar sets itself is the middle price; and the numbers each form is
   asked with are exactly those the grammar offers, none missing and none
   more. The ranges and the descriptions are the only things taken from the
   grammar. The weights are not looked at.

   The working of this file is itself tried first, on exercises whose
   answers are known. *)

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

let ints first last = List.init (max 0 (last - first + 1)) (fun n -> first + n)

(* ---- Exact fractions -------------------------------------------------------- *)

(* A fraction in lowest terms with a positive denominator, so that two equal
   fractions are equal as records. The numbers of this grammar are small:
   nothing here comes near the size of an OCaml integer. *)
type fraction = { top : int; bottom : int }

let fraction n d =
  if d = 0 then failwith "a fraction over 0";
  let rec gcd a b = if b = 0 then abs a else gcd b (a mod b) in
  let g = gcd n d * if d < 0 then -1 else 1 in
  { top = n / g; bottom = d / g }

let whole n = { top = n; bottom = 1 }
let zero = whole 0
let one = whole 1
let hundred = whole 100
let ( +: ) a b = fraction ((a.top * b.bottom) + (b.top * a.bottom)) (a.bottom * b.bottom)
let ( -: ) a b = fraction ((a.top * b.bottom) - (b.top * a.bottom)) (a.bottom * b.bottom)
let ( *: ) a b = fraction (a.top * b.top) (a.bottom * b.bottom)
let ( /: ) a b = if b.top = 0 then failwith "a division by 0" else fraction (a.top * b.bottom) (a.bottom * b.top)
let size a = { a with top = abs a.top }
let more a b = (a -: b).top > 0
let is_whole a = a.bottom = 1
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom

(* The whole number that a fraction is. *)
let whole_of what a = if is_whole a then a.top else failwith (Printf.sprintf "%s, %s, is not a whole number" what (show a))

(* ---- The zero of a straight line -------------------------------------------- *)

(* The number at which a function is 0, where the function is a straight
   line: found from its values at 0 and at 1. That it is a straight line is
   tried at 2, and the number found is put back into the function. *)
let zero_of f =
  let at_0 = f zero and at_1 = f one in
  let slope = at_1 -: at_0 in
  if slope = zero then failwith "the unknown changes nothing";
  if f (whole 2) -: at_1 <> slope then failwith "the function is not a straight line";
  let x = zero -: (at_0 /: slope) in
  if f x <> zero then failwith "the number found is not a zero";
  x

(* ---- Percentages ------------------------------------------------------------- *)

type direction = Up | Down

let back = function Up -> Down | Down -> Up

(* So many per cent of an amount: that many hundredths of it. *)
let per_cent_of percent amount = amount *: percent /: hundred

(* What an amount is of a base, in per cent. *)
let as_per_cent_of base amount = amount /: base *: hundred

(* A price after a rise or a fall by a percentage of it. *)
let changed direction percent price =
  match direction with Up -> price +: per_cent_of percent price | Down -> price -: per_cent_of percent price

(* The percentage by which a price must rise or fall to become another. *)
let change_between direction old_price new_price = zero_of (fun p -> changed direction p old_price -: new_price)

(* The price which, after a rise or a fall by a percentage, is the price
   given. *)
let price_before direction percent new_price = zero_of (fun x -> changed direction percent x -: new_price)

(* What is left of a price after one change and then another of what the
   first left, as a percentage of the price. *)
let after_two_changes ~start (direction1, percent1) (direction2, percent2) =
  as_per_cent_of start (changed direction2 percent2 (changed direction1 percent1 start))

(* The price at which the profit on something bought at a cost is a
   percentage of that price. *)
let price_for_margin ~cost percent = zero_of (fun s -> s -: cost -: per_cent_of percent s)

(* ---- Shares ------------------------------------------------------------------- *)

(* Whether two numbers have no common divisor but 1: every number up to the
   smaller is tried. *)
let in_lowest_terms a b = List.for_all (fun d -> a mod d <> 0 || b mod d <> 0) (ints 2 (min a b))

(* Every way of dividing a whole number of dollars into two whole shares, a
   dollar or more each, that are to each other as a to b. *)
let two_shares total (a, b) =
  List.filter_map (fun x -> if x * b = (total - x) * a then Some (x, total - x) else None) (ints 1 (total - 1))

(* Every way of dividing a whole number of dollars into three whole shares, a
   dollar or more each, of which the first is to the second as a to b and
   the second to the third as c to d. *)
let three_shares total (a, b) (c, d) =
  let found = ref [] in
  for x = 1 to total - 2 do
    for y = 1 to total - x - 1 do
      let z = total - x - y in
      if x * b = y * a && y * d = z * c then found := (x, y, z) :: !found
    done
  done;
  List.rev !found

(* ---- Painters ---------------------------------------------------------------- *)

(* The days a crew takes over a job that is so many days' work of one
   painter: each day takes a day's work of each painter of the crew off what
   is left, and the days are counted until nothing is left. *)
let days_of_crew crew job =
  if crew < 1 then failwith "a crew without painters";
  let rec day left count =
    if left = 0 then count else if left < crew then failwith "the job does not end with a day" else day (left - crew) (count + 1)
  in
  day job 0

(* ---- Solutions ---------------------------------------------------------------- *)

(* The strength in per cent of solutions poured together, each given by its
   litres and its strength: the litres of acid of all over the litres of
   all. *)
let strength_of parts =
  let acid = List.fold_left (fun sum (litres, strength) -> sum +: per_cent_of (whole strength) (whole litres)) zero parts in
  let litres = List.fold_left (fun sum (litres, _) -> sum + litres) 0 parts in
  as_per_cent_of (whole litres) acid

(* The whole number of litres of a strong solution that brings the litres
   that are there, of a weaker one, to the strength wanted: litre after litre
   is added until the strength is reached. *)
let litres_to_add ~strong ~there ~weak ~wanted =
  if not (weak < wanted && wanted < strong) then failwith "the strength wanted is not between the two others";
  let rec add x =
    if x > 10000 then failwith "ten thousand litres are not enough"
    else
      let reached = strength_of [ (x, strong); (there, weak) ] in
      if reached = whole wanted then x
      else if more reached (whole wanted) then failwith "no whole number of litres gives the strength wanted"
      else add (x + 1)
  in
  add 1

(* ---- Pipes -------------------------------------------------------------------- *)

(* The hours after which pipes that fill a tank alone in the given hours
   have filled it together: the parts each has filled add up to one tank. *)
let hours_together alone =
  let filled t = List.fold_left (fun sum hours -> sum +: (t /: whole hours)) zero alone in
  let t = zero_of (fun t -> filled t -: one) in
  (* the rates in tanks per hour, added, fill one tank in that time *)
  let rate = List.fold_left (fun sum hours -> sum +: (one /: whole hours)) zero alone in
  if rate *: t <> one then failwith "the rates of the pipes do not fill the tank in the time found";
  t

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

(* A percentage as the header promises it: a multiple of 5. *)
let percentage text =
  let n = integer text in
  if n mod 5 <> 0 then failwith (Printf.sprintf "a percentage that is not a multiple of 5: %d" n) else n

let words = Str.quote

(* The groups of a sentence that is matched from end to end. *)
let read count pattern prompt =
  if Str.string_match (Str.regexp pattern) prompt 0 && Str.match_end () = String.length prompt then
    List.init count (fun n -> Str.matched_group (n + 1) prompt)
  else failwith "the wording is not the expected one"

let a_number = "\\([0-9]+\\)"
let one_of choices = "\\(" ^ String.concat "\\|" (List.map words choices) ^ "\\)"

(* Whether a text has a 1 before a unit, which is then in the plural. *)
let one_before_a_unit =
  let pattern = Str.regexp (words "[`1`] " ^ one_of [ "dollars"; "per cent"; "painters"; "days"; "litres"; "hours" ]) in
  fun text -> match Str.search_forward pattern text 0 with _ -> true | exception Not_found -> false

(* What was generated besides the kinds: each choice the grammar offers. *)
let noted : (string, string list) Hashtbl.t = Hashtbl.create 64

let note topic choice =
  let so_far = Option.value ~default:[] (Hashtbl.find_opt noted topic) in
  if not (List.mem choice so_far) then Hashtbl.replace noted topic (choice :: so_far)

let note_number topic n = note topic (string_of_int n)
let pair a b = Printf.sprintf "%d and %d" a b
let ratio a b = Printf.sprintf "%d : %d" a b

(* Whether WeBWorK, which grades to one part in a thousand, tells a mistaken
   answer from the right one: it is more than 1% away. A right answer that
   is a whole number is graded more tightly by the engine (no other whole
   number passes), so there a different number is enough, more than 0.2%
   away below 1000. *)
let told_apart right slip =
  let gap = size (slip -: right) in
  if is_whole right then slip <> right && (abs right.top >= 1000 || more gap (size right /: whole 500))
  else more gap (size right /: hundred)

(* What a mistake makes of a question: a value, or nothing where the grammar
   does not count it as a mistake. *)
let made value = Some value
let made_if counted value = if counted then Some value else None

(* A price that the header promises to be a multiple of 20 dollars. *)
let in_twenties what price = if price mod 20 <> 0 then failwith (Printf.sprintf "%s, %d dollars, is not a multiple of 20" what price)

(* ---- Price 1 ---------------------------------------------------------------- *)

let change_sentence done_to_it =
  words "The price of a coat is [`" ^ a_number
  ^ words ("`] dollars. It is " ^ done_to_it ^ " by [`")
  ^ a_number
  ^ words "`] per cent. Find the new price, in dollars."

let examine_change k prompt =
  let direction, done_to_it = if k = "price_raised" then (Up, "raised") else (Down, "lowered") in
  match read 2 (change_sentence done_to_it) prompt with
  | [ price; percent ] ->
      let price = integer price and percent = percentage percent in
      in_twenties "the price of the coat" price;
      note_number "change: price" price;
      note_number "change: percentage" percent;
      let right = changed direction (whole percent) (whole price) in
      (* the dollars that the price moves by *)
      let change = size (right -: whole price) in
      if direction = Down then note "price_lowered: the change is" (if change = right then "the new price" else "another amount");
      note "change: the percentage, as dollars, is" (if change = whole percent then "the change" else "another amount");
      (* the student stops at the change, or moves the price by as many
         dollars as the percentage has units; that is a mistake to look for
         only where it leaves a price above 0 *)
      let as_dollars = match direction with Up -> price + percent | Down -> price - percent in
      if direction = Down then
        note "price_lowered: the percentage, taken off as dollars, leaves"
          (if as_dollars > 0 then "a price above 0" else if as_dollars = 0 then "nothing" else "less than nothing");
      (right, [ ("change_only", made change); ("percent_as_amount", made_if (as_dollars > 0) (whole as_dollars)) ])
  | _ -> failwith "two fields were expected"

let share_sentence =
  words "Two partners share a profit of [`" ^ a_number ^ words "`] dollars in the ratio [`" ^ a_number ^ " : " ^ a_number
  ^ words "`]. How many dollars does the "
  ^ one_of [ "first"; "second" ]
  ^ words " partner get?"

let examine_share prompt =
  match read 4 share_sentence prompt with
  | [ total; a; b; partner ] -> (
      let total = integer total and a = integer a and b = integer b in
      if not (in_lowest_terms a b) then failwith "the ratio is not in lowest terms";
      if a = b then failwith "the two numbers of the ratio are equal";
      match two_shares total (a, b) with
      | [ (first, second) ] ->
          note "ratio_share: ratio" (ratio a b);
          note "ratio_share: partner" partner;
          (* what one part of the ratio is worth *)
          if first mod a <> 0 || first / a * b <> second then failwith "a part of the ratio is not a whole number of dollars";
          note_number "ratio_share: dollars to a part" (first / a);
          let share, own, other = if partner = "first" then (first, a, b) else (second, b, a) in
          (* the student takes `own` parts of the profit over `other`, where
             it is `own` parts over the sum of the two numbers; that is a
             mistake to look for only where it gives less than the profit *)
          let divided = whole total *: whole own /: whole other in
          let less = more (whole total) divided in
          note "ratio_share: the profit over the other number is" (if less then "less than the profit" else "the profit or more");
          (whole share, [ ("sum_not_used", made_if less divided) ])
      | [] -> failwith "the profit cannot be shared in whole dollars"
      | _ -> failwith "the profit can be shared in more than one way")
  | _ -> failwith "four fields were expected"

let difference_sentence way asked =
  words ("A price goes " ^ way ^ " from [`")
  ^ a_number ^ words "`] dollars to [`" ^ a_number
  ^ words ("`] dollars. By how many per cent does it " ^ asked ^ "?")

let examine_difference k prompt =
  let direction, way, asked = if k = "percent_rise" then (Up, "up", "rise") else (Down, "down", "fall") in
  match read 2 (difference_sentence way asked) prompt with
  | [ old_price; new_price ] ->
      let old_price = integer old_price and new_price = integer new_price in
      in_twenties "the old price" old_price;
      if new_price < 1 then failwith "nothing is left of the price";
      let right = change_between direction (whole old_price) (whole new_price) in
      if not (more right zero) then failwith "the price does not go the way the question says";
      let percent = whole_of "the percentage" right in
      if percent mod 5 <> 0 then failwith "the percentage is not a multiple of 5";
      note_number "difference: old price" old_price;
      note_number "difference: percentage" percent;
      (* the student takes the change of the new price *)
      let change = size (whole new_price -: whole old_price) in
      (right, [ ("new_as_base", made (as_per_cent_of (whole new_price) change)) ])
  | _ -> failwith "two fields were expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

let before_sentence change =
  words ("After a " ^ change ^ " of [`")
  ^ a_number
  ^ words "`] per cent the price of a bicycle is [`"
  ^ a_number
  ^ words ("`] dollars. Find its price before the " ^ change ^ ", in dollars.")

let examine_before k prompt =
  let direction, change = if k = "before_rise" then (Up, "rise") else (Down, "fall") in
  match read 2 (before_sentence change) prompt with
  | [ percent; new_price ] ->
      let percent = percentage percent and new_price = integer new_price in
      if percent < 10 then failwith "a change of less than 10 per cent";
      let right = price_before direction (whole percent) (whole new_price) in
      let old_price = whole_of "the price before" right in
      in_twenties "the price before" old_price;
      note_number "before: percentage" percent;
      note_number "before: price before" old_price;
      (* the student goes back by the same percentage, taken of the new price *)
      (right, [ ("percent_of_new", made (changed (back direction) (whole percent) (whole new_price))) ])
  | _ -> failwith "two fields were expected"

let successive_sentence =
  words "A price is " ^ one_of [ "raised"; "lowered" ] ^ words " by [`" ^ a_number
  ^ words "`] per cent, and the new price is then "
  ^ one_of [ "raised"; "lowered" ]
  ^ words " by [`" ^ a_number
  ^ words "`] per cent. What percentage of the first price is the last price?"

let examine_successive prompt =
  match read 4 successive_sentence prompt with
  | [ first; r; second; s ] ->
      let r = percentage r and s = percentage s in
      note "successive_changes: changes" (Printf.sprintf "%s by %d, %s by %d" first r second s);
      let way word = if word = "raised" then Up else Down in
      let earlier = (way first, whole r) and later = (way second, whole s) in
      let right = after_two_changes ~start:hundred earlier later in
      if after_two_changes ~start:(whole 240) earlier later <> right then failwith "another first price gives another percentage";
      (* the student takes each change of the first price: what each alone
         adds to 100 or takes off it, put together; that is a mistake to look
         for only where it leaves more than 0 per cent *)
      let alone (direction, percent) = changed direction percent hundred -: hundred in
      let added = hundred +: alone earlier +: alone later in
      if more zero added then failwith "the two percentages added leave less than nothing";
      note "successive_changes: the percentages added leave" (if more added zero then "something" else "nothing");
      (right, [ ("percents_added", made_if (more added zero) added) ])
  | _ -> failwith "four fields were expected"

let workers_sentence =
  words "[`" ^ a_number ^ words "`] painters take [`" ^ a_number
  ^ words "`] days to paint a hall. At the same rate of work, how many days would [`"
  ^ a_number ^ words "`] painters take?"

let examine_workers prompt =
  match read 3 workers_sentence prompt with
  | [ before; days; after ] ->
      let before = integer before and days = integer days and after = integer after in
      if before = after then failwith "the number of painters does not change";
      note "inverse_proportion: painters before and after" (pair before after);
      note "inverse_proportion: days and painters after" (pair days after);
      (* a day's work of each painter of the first crew, for each of its days *)
      let job = List.fold_left (fun sum _ -> sum + before) 0 (ints 1 days) in
      let right = days_of_crew after job in
      (* the student has the days grow as the painters do *)
      (whole right, [ ("direct_proportion", made (whole days *: whole after /: whole before)) ])
  | _ -> failwith "three fields were expected"

let mixture_sentence =
  words "[`" ^ a_number ^ words "`] litres of a solution that is [`" ^ a_number ^ words "`] per cent acid are mixed with [`"
  ^ a_number
  ^ words "`] litres of a solution that is [`"
  ^ a_number
  ^ words "`] per cent acid. How many per cent of the mixture is acid?"

let examine_mixture prompt =
  match read 4 mixture_sentence prompt with
  | [ a; p; b; q ] ->
      let a = integer a and p = percentage p and b = integer b and q = percentage q in
      if a = b then failwith "the two amounts are equal";
      if p = q then failwith "the two strengths are equal";
      let right = strength_of [ (a, p); (b, q) ] in
      let plain = (whole p +: whole q) /: whole 2 in
      let apart = size (plain -: right) in
      if not (more apart (right /: hundred)) then failwith "the plain average of the strengths is within 1 per cent of the answer";
      note "mixture_strength: litres" (pair a b);
      note_number "mixture_strength: first strength" p;
      note_number "mixture_strength: second strength" q;
      note "mixture_strength: the plain average is" (if more apart (right /: whole 80) then "more than 1.25% away" else "1% to 1.25% away");
      (right, [ ("strengths_averaged", made plain) ])
  | _ -> failwith "four fields were expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

let chain_sentence =
  words "Three partners [`A`], [`B`] and [`C`] share [`" ^ a_number
  ^ words "`] dollars. The share of [`A`] is to the share of [`B`] as [`"
  ^ a_number ^ " : " ^ a_number
  ^ words "`], and the share of [`B`] is to the share of [`C`] as [`"
  ^ a_number ^ " : " ^ a_number
  ^ words "`]. How many dollars does [`"
  ^ one_of [ "A"; "C" ]
  ^ words "`] get?"

let examine_chain prompt =
  match read 6 chain_sentence prompt with
  | [ total; a; b; c; d; asked ] -> (
      let total = integer total and a = integer a and b = integer b and c = integer c and d = integer d in
      if not (in_lowest_terms a b && in_lowest_terms c d) then failwith "a ratio is not in lowest terms";
      if a = b || c = d then failwith "the two numbers of a ratio are equal";
      if b = c then failwith "the middle share has the same number in both ratios";
      match three_shares total (a, b) (c, d) with
      | [ (first, _, third) ] ->
          note "two_ratios: first ratio" (ratio a b);
          note "two_ratios: second ratio" (ratio c d);
          note "two_ratios: numbers of the middle share" (pair b c);
          note "two_ratios: asked" asked;
          (* the sum is a whole number of times what the three shares come to
             when the two ratios are brought to the same middle number *)
          let parts = (a * c) + (b * c) + (b * d) in
          if total mod parts <> 0 then failwith "the sum is not a multiple of the parts";
          note_number "two_ratios: the sum over the parts" (total / parts);
          (* the student takes the shares to be as a : b : d *)
          let share, own = if asked = "A" then (first, a) else (third, d) in
          (whole share, [ ("ratios_joined", made (whole total *: whole own /: whole (a + b + d))) ])
      | [] -> failwith "the sum cannot be shared in whole dollars"
      | _ -> failwith "the sum can be shared in more than one way")
  | _ -> failwith "six fields were expected"

let pipes_sentence =
  words "One pipe fills a tank in [`" ^ a_number ^ words "`] hours, and another fills it in [`" ^ a_number
  ^ words "`] hours. How many hours do the two pipes take to fill the tank together?"

let examine_pipes prompt =
  match read 2 pipes_sentence prompt with
  | [ a; b ] ->
      let a = integer a and b = integer b in
      if not (a < b) then failwith "the first pipe is not the faster";
      note "working_together: hours" (pair a b);
      (hours_together [ a; b ], [ ("times_averaged", made ((whole a +: whole b) /: whole 2)) ])
  | _ -> failwith "two fields were expected"

let target_sentence =
  words "How many litres of a solution that is [`" ^ a_number ^ words "`] per cent acid must be added to [`" ^ a_number
  ^ words "`] litres of a solution that is [`"
  ^ a_number
  ^ words "`] per cent acid to make a solution that is [`"
  ^ a_number
  ^ words "`] per cent acid?"

let examine_target prompt =
  match read 4 target_sentence prompt with
  | [ strong; there; weak; wanted ] ->
      let strong = percentage strong and there = integer there and weak = percentage weak and wanted = percentage wanted in
      let right = litres_to_add ~strong ~there ~weak ~wanted in
      let above = strong - wanted and below = wanted - weak in
      if above = below then failwith "the two differences of strength are equal";
      if right = there then failwith "the answer is the number of litres printed";
      note_number "target_strength: weak strength" weak;
      note "target_strength: wanted above weak, strong above wanted" (pair below above);
      (* the litres that are there are a whole number for every 5 per cent
         from the wanted strength to the strong one *)
      if there * 5 mod above <> 0 then failwith "the litres that are there are not a multiple of the steps to the strong strength";
      note_number "target_strength: litres there to a step of 5" (there * 5 / above);
      (* the student has the ratio of the two differences the other way up *)
      (whole right, [ ("differences_inverted", made (whole there *: whole above /: whole below)) ])
  | _ -> failwith "four fields were expected"

let margin_sentence =
  words "A shop buys a lamp for [`" ^ a_number ^ words "`] dollars. Its profit on the lamp is to be [`" ^ a_number
  ^ words "`] per cent of the price at which it sells it. Find that price, in dollars."

let examine_margin prompt =
  match read 2 margin_sentence prompt with
  | [ cost; percent ] ->
      let cost = integer cost and percent = percentage percent in
      if percent < 10 then failwith "a margin of less than 10 per cent";
      let right = price_for_margin ~cost:(whole cost) (whole percent) in
      if as_per_cent_of right (right -: whole cost) <> whole percent then failwith "the profit is not the percentage of the price found";
      let selling = whole_of "the selling price" right in
      in_twenties "the selling price" selling;
      note_number "selling_price: percentage" percent;
      note_number "selling_price: price" selling;
      (* the student puts the percentage of the cost on the cost *)
      (right, [ ("margin_as_markup", made (changed Up (whole percent) (whole cost))) ])
  | _ -> failwith "two fields were expected"

(* The right answer of a question and what each mistake that bears on its
   form makes of it, found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match kind q with
  | ("price_raised" | "price_lowered") as k -> examine_change k prompt
  | "ratio_share" -> examine_share prompt
  | ("percent_rise" | "percent_fall") as k -> examine_difference k prompt
  | ("before_rise" | "before_fall") as k -> examine_before k prompt
  | "successive_changes" -> examine_successive prompt
  | "inverse_proportion" -> examine_workers prompt
  | "mixture_strength" -> examine_mixture prompt
  | "two_ratios" -> examine_chain prompt
  | "working_together" -> examine_pipes prompt
  | "target_strength" -> examine_target prompt
  | "selling_price" -> examine_margin prompt
  | k -> failwith ("unknown kind " ^ k)

(* ---- The engine's answer ------------------------------------------------------ *)

(* An answer as a fraction: every answer of this grammar is a number. *)
let reading = function
  | Rhema_engine.Num n -> fraction n.Rhema_number.numerator n.Rhema_number.denominator
  | other -> failwith ("an answer of an unexpected type: " ^ Rhema_engine.describe_value other)

(* ---- The working of this file, tried on examples --------------------------- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  List.iter
    (fun text -> expect ("this number should be refused: " ^ text) (refused (fun () -> integer text)))
    [ "01"; ""; "+3"; "3 "; "3.0"; "x" ];
  expect "a number is read" (integer "36" = 36 && integer "0" = 0);
  expect "a percentage is read" (percentage "35" = 35 && refused (fun () -> percentage "12"));
  expect "a 1 before a unit is seen"
    (one_before_a_unit "[`1`] painters take" && one_before_a_unit "is [`1`] per cent acid" && one_before_a_unit "in [`1`] hours, and"
    && one_before_a_unit "[`1`] litres" && one_before_a_unit "[`1`] days" && one_before_a_unit "[`1`] dollars"
    && (not (one_before_a_unit "[`11`] painters take [`21`] days"))
    && not (one_before_a_unit "in the ratio [`1 : 6`]. How"));
  (* fractions *)
  expect "fractions are in lowest terms" (fraction 6 (-4) = { top = -3; bottom = 2 } && fraction 0 5 = zero);
  expect "a fraction over 0 is refused" (refused (fun () -> fraction 1 0) && refused (fun () -> one /: zero));
  expect "the arithmetic of fractions"
    (fraction 1 2 +: fraction 1 3 = fraction 5 6
    && fraction 1 2 -: fraction 1 3 = fraction 1 6
    && fraction 2 3 *: fraction 3 4 = fraction 1 2
    && fraction 2 3 /: fraction 4 9 = fraction 3 2
    && size (fraction (-2) 3) = fraction 2 3
    && more (fraction 2 3) (fraction 3 5)
    && (not (more (fraction 1 2) (fraction 2 4)))
    && is_whole (fraction 8 4)
    && (not (is_whole (fraction 7 4)))
    && show (fraction 7 4) = "7/4"
    && show (whole (-3)) = "-3");
  expect "whole numbers are told from others" (whole_of "x" (fraction 6 3) = 2 && refused (fun () -> whole_of "x" (fraction 5 2)));
  (* the zero of a straight line *)
  expect "3x - 7 is 0 at 7/3" (zero_of (fun x -> (whole 3 *: x) -: whole 7) = fraction 7 3);
  expect "x/2 + x/3 - 5 is 0 at 6" (zero_of (fun x -> (x /: whole 2) +: (x /: whole 3) -: whole 5) = whole 6);
  expect "a constant is refused" (refused (fun () -> zero_of (fun _ -> whole 4)));
  expect "a curve is refused" (refused (fun () -> zero_of (fun x -> (x *: x) -: whole 4)));
  (* percentages *)
  expect "15 per cent of 240 is 36" (per_cent_of (whole 15) (whole 240) = whole 36);
  expect "36 is 15 per cent of 240" (as_per_cent_of (whole 240) (whole 36) = whole 15);
  expect "240 raised and lowered by 15 per cent" (changed Up (whole 15) (whole 240) = whole 276 && changed Down (whole 15) (whole 240) = whole 204);
  expect "from 80 up to 100 is 25 per cent, down from 100 to 80 is 20"
    (change_between Up (whole 80) (whole 100) = whole 25 && change_between Down (whole 100) (whole 80) = whole 20);
  expect "from 80 to 90 is 12.5 per cent" (change_between Up (whole 80) (whole 90) = fraction 25 2);
  expect "120 after a rise of 20 per cent was 100, after a fall of 20 per cent 150"
    (price_before Up (whole 20) (whole 120) = whole 100 && price_before Down (whole 20) (whole 120) = whole 150);
  expect "up 10 and down 10 leaves 99 per cent, down 50 twice 25, up 20 and up 50 gives 180"
    (after_two_changes ~start:hundred (Up, whole 10) (Down, whole 10) = whole 99
    && after_two_changes ~start:(whole 60) (Down, whole 50) (Down, whole 50) = whole 25
    && after_two_changes ~start:hundred (Up, whole 20) (Up, whole 50) = whole 180);
  expect "a cost of 60 and a margin of 25 per cent: 80; a cost of 70 and 30 per cent: 100"
    (price_for_margin ~cost:(whole 60) (whole 25) = whole 80 && price_for_margin ~cost:(whole 70) (whole 30) = whole 100);
  expect "a margin of 100 per cent is refused" (refused (fun () -> price_for_margin ~cost:(whole 60) hundred));
  (* shares *)
  expect "lowest terms" (in_lowest_terms 3 4 && in_lowest_terms 1 7 && in_lowest_terms 1 1 && (not (in_lowest_terms 2 4)) && not (in_lowest_terms 3 3));
  expect "40 as 3 : 5 is 15 and 25" (two_shares 40 (3, 5) = [ (15, 25) ]);
  expect "41 as 3 : 5 cannot be shared" (two_shares 41 (3, 5) = []);
  expect "40 as 6 : 10 is 15 and 25 as well" (two_shares 40 (6, 10) = [ (15, 25) ]);
  expect "70 as 2 : 3 and 4 : 5 is 16, 24 and 30" (three_shares 70 (2, 3) (4, 5) = [ (16, 24, 30) ]);
  expect "26 as 3 : 2 and 4 : 3 is 12, 8 and 6" (three_shares 26 (3, 2) (4, 3) = [ (12, 8, 6) ]);
  expect "59 as 2 : 3 and 4 : 5 cannot be shared" (three_shares 59 (2, 3) (4, 5) = []);
  (* painters *)
  expect "a job of 24 days' work: 4 painters take 6 days, 24 take 1" (days_of_crew 4 24 = 6 && days_of_crew 24 24 = 1);
  expect "5 painters do not end a job of 24 with a day" (refused (fun () -> days_of_crew 5 24));
  expect "no painters are refused" (refused (fun () -> days_of_crew 0 24));
  (* solutions *)
  expect "3 litres at 80 and 7 at 50 are at 59" (strength_of [ (3, 80); (7, 50) ] = whole 59);
  expect "2 litres at 10 and 5 at 25 are at 145/7" (strength_of [ (2, 10); (5, 25) ] = fraction 145 7);
  expect "one solution keeps its strength" (strength_of [ (4, 35) ] = whole 35);
  expect "16 litres at 30 bring 4 litres at 5 to 25" (litres_to_add ~strong:30 ~there:4 ~weak:5 ~wanted:25 = 16);
  expect "3 litres at 50 bring 9 litres at 30 to 35" (litres_to_add ~strong:50 ~there:9 ~weak:30 ~wanted:35 = 3);
  expect "no whole number of litres at 50 brings 5 litres at 30 to 35" (refused (fun () -> litres_to_add ~strong:50 ~there:5 ~weak:30 ~wanted:35));
  expect "a strength that is not between the others is refused"
    (refused (fun () -> litres_to_add ~strong:50 ~there:5 ~weak:30 ~wanted:60) && refused (fun () -> litres_to_add ~strong:50 ~there:5 ~weak:30 ~wanted:30));
  (* pipes *)
  expect "pipes of 3 and 6 hours take 2 together, of 2 and 3 hours 6/5" (hours_together [ 3; 6 ] = whole 2 && hours_together [ 2; 3 ] = fraction 6 5);
  expect "one pipe takes its own time" (hours_together [ 7 ] = whole 7);
  (* what WeBWorK tells apart *)
  expect "1% away is not enough" (not (told_apart (fraction 25 2) (fraction 25 2 +: fraction 1 8)));
  expect "more than 1% away is" (told_apart (fraction 25 2) (fraction 51 4) && told_apart (fraction 25 2) (fraction (-25) 2));
  expect "a whole answer and another number" (told_apart hundred (fraction 201 2) && told_apart hundred (whole 99) && told_apart zero (whole 3));
  expect "a whole answer and a number too near" (not (told_apart hundred (fraction 1001 10)) && not (told_apart (whole 500) (whole 501)));
  expect "a whole answer and itself" (not (told_apart (whole 2000) (whole 2000)) && not (told_apart zero zero));
  expect "a large whole answer and another number" (told_apart (whole 2000) (whole 2001));
  expect "a mistake that counts and one that does not" (made one = Some one && made_if true zero = Some zero && made_if false one = None);
  (* twenties *)
  expect "twenties" (refused (fun () -> in_twenties "x" 50) && not (refused (fun () -> in_twenties "x" 60)));
  (* answers as they are written *)
  expect "numbers are read"
    (reading (Rhema_engine.Num (Rhema_number.make 6 2)) = whole 3 && reading (Rhema_engine.Num (Rhema_number.make 7 2)) = fraction 7 2);
  List.iter
    (fun (name, value) -> expect (name ^ " is refused") (refused (fun () -> reading value)))
    [ ("a text", Rhema_engine.Text "3"); ("a plain number", Rhema_engine.Plain (Rhema_engine.Num (Rhema_number.of_int 3))) ]

(* ---- The questions ----------------------------------------------------------- *)

let questions_at_each_budget = 30000
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ("change_only", "gives the amount of the change, where the new price is asked");
    ("percent_as_amount", "adds or takes away the percentage as if it were a number of dollars");
    ("sum_not_used", "divides by the other number of the ratio, where the sum of the two numbers belongs");
    ("new_as_base", "takes the change as a percentage of the new price, where the old price is the base");
    ("percent_of_new", "takes the percentage of the new price to go back, where the new price is to be divided");
    ("percents_added", "adds the two percentages, as if the second were also taken of the first price");
    ("direct_proportion", "takes more workers to need more days in the same ratio");
    ("strengths_averaged", "averages the two strengths as they stand, without the amounts");
    ("ratios_joined", "joins the two ratios as they stand, though the middle share has a different number in each");
    ("times_averaged", "averages the two times");
    ("differences_inverted", "turns the ratio of the two differences of strength over");
    ("margin_as_markup", "adds the percentage to the cost, where it is a percentage of the selling price") ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* The kinds, their prices, the mistakes that bear on them, and the type of
   their answers: a whole number, or a number that is whole in some questions
   and a fraction in others. *)
type shape = Whole | Whole_or_fraction

let kinds =
  [ ("price_raised", 1, [ "change_only"; "percent_as_amount" ], Whole); ("price_lowered", 1, [ "change_only"; "percent_as_amount" ], Whole);
    ("ratio_share", 1, [ "sum_not_used" ], Whole); ("percent_rise", 1, [ "new_as_base" ], Whole); ("percent_fall", 1, [ "new_as_base" ], Whole);
    ("before_rise", 2, [ "percent_of_new" ], Whole); ("before_fall", 2, [ "percent_of_new" ], Whole);
    ("successive_changes", 2, [ "percents_added" ], Whole); ("inverse_proportion", 2, [ "direct_proportion" ], Whole);
    ("mixture_strength", 2, [ "strengths_averaged" ], Whole_or_fraction); ("two_ratios", 3, [ "ratios_joined" ], Whole);
    ("working_together", 3, [ "times_averaged" ], Whole_or_fraction); ("target_strength", 3, [ "differences_inverted" ], Whole);
    ("selling_price", 3, [ "margin_as_markup" ], Whole) ]

let lookup k = List.find_opt (fun (name, _, _, _) -> name = k) kinds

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
          if not (more got zero) then fail (Printf.sprintf "%s: the answer %s is not a positive number, for %S" k (show got) p);
          match expected q with
          | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
          | want, slips ->
              if got <> want then fail (Printf.sprintf "%s: answer %s, worked out %s, for %S" k (show got) (show want) p);
              if List.map fst slips <> bearing then fail (Printf.sprintf "%s: the mistakes worked out are not those that bear on it" k);
              (* a mistake that the grammar does not count here, or that comes
                 to the right answer, is not one here *)
              let slips =
                List.filter_map (fun (name, slip) -> match slip with Some slip when slip <> want -> Some (name, slip) | _ -> None) slips
              in
              List.iter
                (fun (name, slip) ->
                  if not (told_apart want slip) then
                    fail (Printf.sprintf "%s: %s, worked out %s, is too near the answer %s, for %S" k name (show slip) (show want) p))
                slips;
              let due = List.map fst slips in
              let made = q.Rhema_engine.mistakes in
              let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) made in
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
                          if not (told_apart got given) then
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
  let base = load_file "proportion.rhm" in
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
    if count < questions_at_each_budget / 2 then fail (Printf.sprintf "only %d questions at cost %d" count cost)
  done;
  List.iter (fun (k, _, _, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) kinds;
  (* Every choice the grammar offers is taken at least once, and no other. *)
  let numbers list = List.map string_of_int list in
  let steps ~of_ first last = numbers (List.map (fun n -> of_ * n) (ints first last)) in
  let pairs_of list = List.sort_uniq compare list |> List.map (fun (a, b) -> pair a b) in
  let all list other = List.concat_map (fun a -> List.map (fun b -> (a, b)) other) list in
  (* the ratios in lowest terms with different numbers, each number in a range *)
  let ratios first last =
    List.filter (fun (a, b) -> a <> b && in_lowest_terms a b) (all (ints first last) (ints first last)) |> List.map (fun (a, b) -> ratio a b)
  in
  (* the crews and days of the painters: p q painters take r s days and p r
     painters are asked about, with q and r different *)
  let painters =
    List.concat_map
      (fun p ->
        List.concat_map
          (fun q -> List.concat_map (fun r -> if q = r then [] else List.map (fun s -> (p * q, r * s, p * r)) (ints 1 4)) (ints 2 5))
          (ints 2 5))
      (ints 1 4)
  in
  let changes =
    List.concat_map
      (fun (first, second) ->
        List.concat_map (fun r -> List.map (fun s -> Printf.sprintf "%s by %d, %s by %d" first (10 * r) second (10 * s)) (ints 1 5)) (ints 1 5))
      [ ("raised", "raised"); ("raised", "lowered"); ("lowered", "lowered"); ("lowered", "raised") ]
  in
  let sorts =
    List.filter_map
      (fun (k, _, _, shape) -> if shape = Whole_or_fraction then Some (k ^ ": the answer is", [ "a whole number"; "a fraction" ]) else None)
      kinds
  in
  let choices =
    [ ("change: price", steps ~of_:20 2 40); ("change: percentage", steps ~of_:5 1 19);
      ("price_lowered: the change is", [ "the new price"; "another amount" ]);
      ("change: the percentage, as dollars, is", [ "the change"; "another amount" ]);
      ("price_lowered: the percentage, taken off as dollars, leaves", [ "a price above 0"; "nothing"; "less than nothing" ]);
      ("ratio_share: the profit over the other number is", [ "less than the profit"; "the profit or more" ]);
      ("successive_changes: the percentages added leave", [ "something"; "nothing" ]); ("ratio_share: ratio", ratios 1 7);
      ("ratio_share: partner", [ "first"; "second" ]); ("ratio_share: dollars to a part", numbers (ints 2 12));
      ("difference: old price", steps ~of_:20 2 30); ("difference: percentage", steps ~of_:5 1 15);
      ("before: percentage", steps ~of_:5 2 12); ("before: price before", steps ~of_:20 2 40); ("successive_changes: changes", changes);
      ("inverse_proportion: painters before and after", pairs_of (List.map (fun (before, _, after) -> (before, after)) painters));
      ("inverse_proportion: days and painters after", pairs_of (List.map (fun (_, days, after) -> (days, after)) painters));
      ("mixture_strength: litres", pairs_of (List.filter (fun (a, b) -> a <> b) (all (ints 2 9) (ints 2 9))));
      ("mixture_strength: first strength", steps ~of_:5 1 18); ("mixture_strength: second strength", steps ~of_:5 1 18);
      ("mixture_strength: the plain average is", [ "1% to 1.25% away"; "more than 1.25% away" ]); ("two_ratios: first ratio", ratios 2 5);
      ("two_ratios: second ratio", ratios 2 5);
      ( "two_ratios: numbers of the middle share",
        pairs_of (List.filter (fun (b, c) -> b <> c) (all (ints 2 5) (ints 2 5))) );
      ("two_ratios: asked", [ "A"; "C" ]); ("two_ratios: the sum over the parts", numbers (ints 1 6));
      ("working_together: hours", pairs_of (List.filter (fun (a, b) -> a < b) (all (ints 2 12) (ints 2 12))));
      ("target_strength: weak strength", steps ~of_:5 1 6);
      ( "target_strength: wanted above weak, strong above wanted",
        let fives = List.map (fun n -> 5 * n) (ints 1 6) in
        pairs_of (List.filter (fun (below, above) -> below <> above) (all fives fives)) );
      ("target_strength: litres there to a step of 5", numbers (ints 2 5));
      ("selling_price: percentage", steps ~of_:5 2 12); ("selling_price: price", steps ~of_:20 2 40) ]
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
  if !failures = 0 then print_endline "Rhema proportion tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d proportion test(s) failed." !failures);
    exit 1
  end
