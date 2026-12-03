(* Independent checks for discrete_distributions.rhm. Nothing here uses the
   grammar's closed formulas. Every question is matched against the whole
   sentence of its form, the numbers are read from the sentence alone, and
   the answer is found again from the definition of its distribution: by
   really listing the samples, the draws or the sequences of trials and
   counting them, with exact fractions of this file's own, or by summing a
   probability mass function that is built here term by term. Form by form:

   - poisson_mean: counts in periods that do not overlap are independent, so
     the chance of no event in a part of the hour follows from the chance of
     none in the hour (the term k = 0 of the hour's mass function): its root
     for the largest length that divides both the hour and the period, and
     that root multiplied by itself for the period. The count in the period
     is a Poisson count; its mean is searched for by bisection until the
     chance of none is that one, and the answer is the sum of k p(k) over
     the mass function p(k) = lambda^k e^(-lambda) / k! of that mean, the
     power and the factorial built up as products. The mistake
     unit_not_changed counts the minutes as hours: so many times the mean of
     an hour, itself a sum of k p(k).
   - poisson_deviation: the variance of the count in one kilometre is the
     sum of (k - mean)^2 p(k) over the mass function of the printed mean;
     the kilometres are independent, so the variance of their sum is that
     of one kilometre added up over the kilometres, and the answer is its
     square root. The promise that it is a whole number is checked on the
     printed numbers (their product is a square). variance_given is that
     variance without its root; rate_root_scaled is the root of the variance
     of one kilometre times the length, and is offered only where the rate
     is a perfect square, so that a student would get a whole number.
   - hypergeometric_mean, hypergeometric_variance: every sample of the
     printed size is listed (all the subsets of the stock, the faulty bulbs
     being the first of it), and the number of faulty bulbs is counted in
     each; the mean and the variance (the mean of the squared distance from
     that mean) are taken over the list, with exact fractions.
     proportion_only is the mean of a sample of one bulb;
     not_marked_counted is the mean number of sound bulbs over the same
     list, which is the right answer when half the bulbs are faulty and is
     then not listed; correction_forgotten is the variance of the number of
     successes over all the sequences of as many independent trials, each
     with the chance that one bulb is faulty.
   - waiting_mean: the trials are gone through one at a time, keeping the
     chance of each number of successes so far; the chance that the k-th
     success comes at trial n is the chance of k - 1 so far times the chance
     of a success, and the mean wait is the sum of n times that chance, far
     enough for what is left to be nothing. (The stepping is checked here
     against a list of all the sequences of a few trials.) single_success is
     the same for the first success; failures_only is the sum of (n - k)
     times the chance.
   - hypergeometric_exact: every committee is listed (the subsets of the
     people of the size asked) and those with the number of women asked are
     counted. with_replacement lists every way of drawing the same number of
     people one after the other, each put back, and counts in the same way;
     one_order_only multiplies the chances along one order, the women first,
     nobody being put back. The grammar turns away the committees for which
     drawing with putting back comes within 1% of the answer: exactly those
     found here by listing are missing, and no other that can be formed
     with women and men on it.
   - poisson_exact: the term of the mass function, built as products.
     factorial_forgotten is the power times e^(-mean), mean_not_raised the
     mean times e^(-mean) over the factorial; with mean 1 that is the right
     answer and it is not listed.
   - quiet_period: the chance of no event in the period, from that of none
     in the hour as for poisson_mean. period_not_used is the chance of none
     in an hour; complement_taken is the sum of the mass function of the
     period (its mean found by bisection) from 1 on.
   - negative_binomial: all the sequences of n tosses are listed with their
     exact chances, and those are added whose k-th head falls on the last
     toss. one_order_only is the chance of one of them (the tails first);
     any_arrangement adds every sequence with k heads.
   - poisson_at_least_two: the mean of the period by bisection as above, and
     the mass function summed from 2 on. period_not_used does the same with
     the mean of an hour, which is the right answer for a period of an hour
     and is then not listed; zero_only is 1 less the term 0; two_taken_too
     is 1 less the terms 0, 1 and 2. The promise that the mean is 6 at most
     is checked, and that it turns away exactly the periods with a larger
     mean, which are exactly those where zero_only would come within 1% of
     the answer.
   - poisson_approximation: the mean of the binomial count is found by
     summing k b(k) over its own mass function (C(n, k) p^k (1 - p)^(n - k),
     built as products), and the answer is the term of the Poisson mass
     function of that mean. It must also be near the exact binomial
     probability for the printed numbers, as the many trials and the small
     chance promise: within 0.005 of it.
     factorial_forgotten and mean_not_raised as for poisson_exact, but
     mean_not_raised is offered only for 2 faulty parts or more: for none
     and for one there is no power and no factorial to go wrong, and no
     mistake at all is listed; for 2 or more each is listed exactly where
     it changes the value.
   - hypergeometric_at_least_one: every sample is listed and those with a
     cracked bottle are counted. with_replacement lists every way of drawing
     with putting back; complement_forgotten counts the samples with none;
     chances_added is the chance that one bottle is cracked, added up over
     the bottles taken, and is offered only where that is below 1. A crate
     from which a cracked bottle is certain to be picked is turned away, and
     no other.
   - poisson_split: the joint chances P(X = j) P(Y = n - j) are found from
     the two mass functions; the answer is the one for j = k over their sum
     for j = 0 to n, which is the chance of the total. As a second opinion
     (the promise of the grammar's comment) it must be the sum, over all the
     sequences of n messages with k from the first source, of the chances
     along the sequence, the chance for one message being found from the
     joint chances with a total of 1. one_order_only is one such sequence;
     equal_chances counts the sequences with k from the first source among
     all 2^n.

   An answer found with exact fractions is compared exactly; one found by
   summing is compared to nine places. The answers of the Poisson forms that
   ask for a probability are formulas that hold e and nothing else, worth
   less than 1000, and are evaluated; every other answer is a number, and
   the standard deviation a whole one.

   Besides the answers: the mistakes a form can make are worked out here on
   each question; one that is not offered or that comes to the right answer
   must not be listed, and every other one must be, in the order of the
   declarations, with the value found here, described in the words of its
   declaration, written as the answer is, and more than 1% away from the
   right answer (where the right answer is a whole number: different from
   it, and more than 0.2% away), since WeBWorK compares to one part in a
   thousand. Where each mistake is listed and where it is not is pinned.
   Each kind appears at its price alone and spends its budget; a budget
   outside 1..3 gives no question; the budget the grammar sets itself is the
   middle price; the numbers each form is asked with take exactly the values
   the grammar offers, none missing and none more, and where a form turns
   some questions away, exactly the combinations left are pinned. Those
   ranges and the descriptions are the only things taken from the grammar.
   The weights are not looked at. The working of this file is itself tried
   first on examples with known answers and on sentences that are not
   written as they should be. *)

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

(* Two numbers that are the same to nine places of the larger. *)
let near a b = Float.abs (a -. b) <= 1e-9 *. Float.max (Float.abs a) (Float.abs b)

(* ---- Exact fractions ------------------------------------------------------- *)

(* A fraction in lowest terms, with a positive bottom. *)
type fraction = { top : int; bottom : int }

let rec gcd a b = if b = 0 then abs a else gcd b (a mod b)

let too_large () = failwith "a whole number too large for the fractions of this file"

let times a b = if a = 0 || b = 0 then 0 else if abs a > max_int / abs b then too_large () else a * b

let plus a b =
  let sum = a + b in
  if a >= 0 = (b >= 0) && sum >= 0 <> (a >= 0) then too_large () else sum

let fraction top bottom =
  if bottom = 0 then failwith "a fraction over 0";
  let common = gcd top bottom and sign = if bottom < 0 then -1 else 1 in
  { top = sign * (top / common); bottom = sign * (bottom / common) }

let whole n = { top = n; bottom = 1 }

let add a b =
  let common = gcd a.bottom b.bottom in
  fraction
    (plus (times a.top (b.bottom / common)) (times b.top (a.bottom / common)))
    (times a.bottom (b.bottom / common))

let subtract a b = add a { b with top = -b.top }

let multiply a b =
  let one = gcd a.top b.bottom and other = gcd b.top a.bottom in
  fraction (times (a.top / one) (b.top / other)) (times (a.bottom / other) (b.bottom / one))

let to_float q = float_of_int q.top /. float_of_int q.bottom
let sum = List.fold_left add (whole 0)
let product = List.fold_left multiply (whole 1)
let written q = if q.bottom = 1 then string_of_int q.top else Printf.sprintf "%d/%d" q.top q.bottom

(* ---- Listing and counting -------------------------------------------------- *)

(* What was listed already is not listed again. *)
let listed : (string * int * int * int, int array) Hashtbl.t = Hashtbl.create 256

let remembered what ~stock ~marked ~taken count =
  if not (0 <= marked && marked <= stock && 0 <= taken && taken <= stock) then failwith "a sample that cannot be taken";
  let key = (what, stock, marked, taken) in
  match Hashtbl.find_opt listed key with
  | Some counts -> counts
  | None ->
      let counts = Array.make (taken + 1) 0 in
      count counts;
      Hashtbl.replace listed key counts;
      counts

(* Every sample of `taken` items from a stock whose first `marked` items are
   the marked ones: each subset of the stock of that size is gone through
   once, and the result says how many of them hold 0, 1, 2, ... marked
   items. *)
let samples ~stock ~marked ~taken =
  remembered "samples" ~stock ~marked ~taken (fun counts ->
      let rec take from left held =
        if left = 0 then counts.(held) <- counts.(held) + 1
        else
          for item = from to stock - left do
            take (item + 1) (left - 1) (if item < marked then held + 1 else held)
          done
      in
      take 0 taken 0)

(* Every way of drawing `taken` items one after the other, each put back
   before the next is drawn: how many of them hold 0, 1, 2, ... marked
   items. *)
let draws ~stock ~marked ~taken =
  remembered "draws" ~stock ~marked ~taken (fun counts ->
      if float_of_int stock ** float_of_int taken > 1e6 then failwith "too many draws to list";
      let rec draw left held =
        if left = 0 then counts.(held) <- counts.(held) + 1
        else
          for item = 0 to stock - 1 do
            draw (left - 1) (if item < marked then held + 1 else held)
          done
      in
      draw taken 0)

let all counts = Array.fold_left ( + ) 0 counts

(* The share of the listed cases whose number of marked items is one of
   those chosen. *)
let chance counts chosen =
  let favourable = ref 0 in
  Array.iteri (fun held number -> if chosen held then favourable := !favourable + number) counts;
  fraction !favourable (all counts)

(* The mean, over the listed cases, of a quantity that depends on the number
   of marked items. *)
let mean_over counts quantity =
  sum (Array.to_list (Array.mapi (fun held number -> multiply (quantity held) (fraction number (all counts))) counts))

(* The variance: the mean of the squared distance from the mean. *)
let variance_over counts =
  let mean = mean_over counts whole in
  mean_over counts (fun held ->
      let distance = subtract (whole held) mean in
      multiply distance distance)

(* Every sequence of n trials, true standing for a success. *)
let rec sequences n = if n = 0 then [ [] ] else List.concat_map (fun rest -> [ true :: rest; false :: rest ]) (sequences (n - 1))

let successes sequence = List.length (List.filter Fun.id sequence)

(* The chance of a sequence of independent trials with chance p of success
   each: the chances of its trials multiplied. *)
let chance_of p sequence = product (List.map (fun success -> if success then p else subtract (whole 1) p) sequence)

(* The trial at which the k-th success of a sequence comes, if it has one. *)
let trial_of_success k sequence =
  let rec go trial so_far = function
    | [] -> None
    | success :: rest ->
        let so_far = if success then so_far + 1 else so_far in
        if so_far = k then Some trial else go (trial + 1) so_far rest
  in
  if k < 1 then None else go 1 0 sequence

(* The chances of the sequences of n trials that are chosen, added. *)
let chance_of_sequences p n chosen = sum (List.map (chance_of p) (List.filter chosen (sequences n)))

(* ---- Mass functions -------------------------------------------------------- *)

let rec power x n = if n <= 0 then 1.0 else x *. power x (n - 1)
let rec factorial n = if n <= 1 then 1.0 else float_of_int n *. factorial (n - 1)

let total first last term =
  let sum = ref 0.0 in
  for k = first to last do
    sum := !sum +. term k
  done;
  !sum

(* The chance that a Poisson count with mean lambda is k, by its definition
   lambda^k e^(-lambda) / k!: the power and the factorial are built up
   together, one factor lambda / i at a time, so that neither grows out of
   range. *)
let poisson lambda k =
  let p = ref (exp (-.lambda)) in
  for i = 1 to k do
    p := !p *. lambda /. float_of_int i
  done;
  !p

(* Far enough for the terms left out to come to nothing. *)
let enough lambda = int_of_float (lambda +. (40.0 *. sqrt lambda) +. 60.0)

let poisson_mean lambda = total 0 (enough lambda) (fun k -> float_of_int k *. poisson lambda k)

let poisson_variance lambda =
  let mean = poisson_mean lambda in
  total 0 (enough lambda) (fun k -> power (float_of_int k -. mean) 2 *. poisson lambda k)

(* The chance that the count is `first` or more. *)
let poisson_from first lambda = total first (enough lambda) (poisson lambda)

(* The chance of k successes in n independent trials with chance p each, by
   its definition C(n, k) p^k (1 - p)^(n - k), built up as products. *)
let binomial n p k =
  let b = ref 1.0 in
  for i = 1 to k do
    b := !b *. float_of_int (n - k + i) /. float_of_int i *. p
  done;
  for _ = 1 to n - k do
    b := !b *. (1.0 -. p)
  done;
  !b

(* The mean of that count: the sum of k b(k), as far as the terms are worth
   anything. All that is left out must come to nothing. *)
let binomial_mean n p =
  let last = min n 300 in
  if Float.abs (total 0 last (binomial n p) -. 1.0) > 1e-12 then failwith "the binomial mass function is not summed far enough";
  total 0 last (fun k -> float_of_int k *. binomial n p k)

(* Where a function that falls from above 0 at `low` to below 0 at `high`
   crosses 0. *)
let bisect f low high =
  if not (f low > 0.0 && f high < 0.0) then failwith "a bisection that does not start on both sides";
  let rec go low high left =
    let middle = (low +. high) /. 2.0 in
    if left = 0 then middle else if f middle > 0.0 then go middle high (left - 1) else go low middle (left - 1)
  in
  go low high 200

(* The chance of no event in a period of some minutes, and the mean of the
   count in it, for events that come at a mean rate of so many an hour. The
   counts in periods that do not overlap are independent: with u the largest
   number of minutes that divides the hour and the period, the chance of
   none in the hour is that of none in u minutes multiplied 60 / u times
   over, and the chance of none in the period the same multiplied
   minutes / u times. The count in the period is a Poisson count, and its
   mean is the one for which the chance of none is that. *)
let period ~rate ~minutes =
  if rate < 1 || minutes < 1 then failwith "a rate or a period that is not positive";
  let none_in_the_hour = poisson (float_of_int rate) 0 in
  let unit = gcd minutes 60 in
  let none_in_a_unit = Float.pow none_in_the_hour (1.0 /. float_of_int (60 / unit)) in
  if not (near (power none_in_a_unit (60 / unit)) none_in_the_hour) then failwith "the root for a part of the hour is not one";
  let none = power none_in_a_unit (minutes / unit) in
  (none, bisect (fun lambda -> poisson lambda 0 -. none) 0.0 200.0)

(* The chance that the k-th success comes at trial n, for n = 1, 2, ... in
   turn, with chance p of a success at each trial: the trials are gone
   through one at a time, `waiting.(j)` being the chance of j successes so
   far with the k-th still to come. `use n chance` is called for each trial,
   until what is left of the chance is nothing. *)
let wait_for ~success:k p use =
  if k < 1 || not (p > 0.0 && p < 1.0) then failwith "a wait that cannot be worked out";
  let waiting = Array.make k 0.0 in
  waiting.(0) <- 1.0;
  let trial = ref 0 and settled = ref 0.0 in
  while Array.fold_left ( +. ) 0.0 waiting > 1e-18 do
    incr trial;
    if !trial > 100000 then failwith "a wait without end";
    let comes = waiting.(k - 1) *. p in
    for j = k - 1 downto 0 do
      waiting.(j) <- (waiting.(j) *. (1.0 -. p)) +. if j > 0 then waiting.(j - 1) *. p else 0.0
    done;
    settled := !settled +. comes;
    use !trial comes
  done;
  if Float.abs (!settled -. 1.0) > 1e-12 then failwith "the chances of the waits do not add up to 1"

(* The mean of a quantity that depends on the trial of the k-th success. *)
let mean_wait ~success p quantity =
  let mean = ref 0.0 in
  wait_for ~success p (fun trial chance -> mean := !mean +. (quantity trial *. chance));
  !mean

(* A whole number that is a perfect square has a whole square root. *)
let square_root n =
  let rec up r = if r * r >= n then r else up (r + 1) in
  let r = up 0 in
  if n >= 0 && r * r = n then Some r else None

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

(* A probability printed as a fraction in lowest terms, strictly between 0
   and 1. *)
let probability top bottom =
  let top = integer top and bottom = integer bottom in
  if not (0 < top && top < bottom) then failwith "a probability that is not between 0 and 1";
  if gcd top bottom <> 1 then failwith "a probability that is not in lowest terms";
  fraction top bottom

let ordinals = [ ("second", 2); ("third", 3); ("fourth", 4); ("fifth", 5); ("sixth", 6); ("seventh", 7) ]

let ordinal word =
  match List.assoc_opt word ordinals with Some n -> n | None -> failwith ("not a place in a row: " ^ word)

let words = Str.quote

let fields count pattern prompt =
  if Str.string_match (Str.regexp pattern) prompt 0 && Str.match_end () = String.length prompt then
    Some (List.init count (fun n -> Str.matched_group (n + 1) prompt))
  else None

let a_number = "\\([0-9]+\\)"
let a_word = "\\([a-z]+\\)"
let shown inside = words "[`" ^ inside ^ words "`]"
let a_fraction = words "\\frac{" ^ a_number ^ words "}{" ^ a_number ^ words "}"
let one_of choices = "\\(" ^ String.concat "\\|" (List.map words choices) ^ "\\)"
let not_the_wording () = failwith "the wording is not the expected one"

(* How a sentence about events that come at random begins, and what the
   events are called in it. *)
let events =
  [ ("Calls reach a help desk", "calls"); ("Cars pass a gate", "cars"); ("Messages reach a server", "messages");
    ("Customers enter a shop", "customers") ]

let exact_value = " Give the exact value, with [`e`] left as it is."

(* A sentence about a period: what the events are called, the rate an hour
   and the minutes of the period. *)
let read_period ~asks ~goes_on ~ends prompt =
  match
    fields 4
      (one_of (List.map fst events) ^ words " at random at a mean rate of " ^ shown a_number
      ^ words (" an hour, so that their number in any period has a Poisson distribution. " ^ asks)
      ^ a_word ^ words goes_on ^ shown a_number ^ words (" minutes." ^ ends))
      prompt
  with
  | Some [ begins; rate; things; minutes ] ->
      if List.assoc_opt begins events <> Some things then failwith "the events are not called as the sentence begins";
      (things, integer rate, integer minutes)
  | _ -> not_the_wording ()

(* What was generated besides the kinds: each choice the grammar offers. *)
let noted : (string, string list) Hashtbl.t = Hashtbl.create 64

let note topic choice =
  let so_far = Option.value ~default:[] (Hashtbl.find_opt noted topic) in
  if not (List.mem choice so_far) then Hashtbl.replace noted topic (choice :: so_far)

let note_number topic n = note topic (string_of_int n)
let note_numbers topic numbers = note topic (String.concat ", " (List.map string_of_int numbers))

(* A value found here: with exact fractions, or by summing. *)
type found = Exact of fraction | About of float

let number = function Exact q -> to_float q | About x -> x
let shows = function Exact q -> written q | About x -> Printf.sprintf "%.12g" x

(* Whether two values found here are the same. *)
let same a b = match (a, b) with Exact p, Exact q -> p = q | _ -> near (number a) (number b)

(* What a mistake gives, and whether the grammar offers it for this
   question at all. *)
type slip = { mistake : string; gives : found; offered : bool }

let slip ?(offered = true) mistake gives = { mistake; gives; offered }

(* What a question comes to, worked out here. *)
type worked = {
  right : found;  (* the answer *)
  slips : slip list;  (* each mistake its form can make, with what it gives *)
  case : string;  (* which case of its form it is, where what is listed depends on it *)
}

(* ---- Price 1 ---------------------------------------------------------------- *)

let examine_poisson_mean prompt =
  let things, rate, minutes = read_period ~asks:"Find the mean number of " ~goes_on:" in a period of " ~ends:"" prompt in
  let _, lambda = period ~rate ~minutes in
  (* the minutes counted as hours: so many times the mean of an hour *)
  let as_hours = float_of_int minutes *. poisson_mean (float_of_int rate) in
  note "poisson_mean: events" things;
  note_number "poisson_mean: rate" rate;
  note_number "poisson_mean: minutes" minutes;
  { right = About (poisson_mean lambda); slips = [ slip "unit_not_changed" (About as_hours) ]; case = "any" }

let examine_poisson_deviation prompt =
  match
    fields 2
      (words "The number of faults in a cable has a Poisson distribution, with a mean of "
      ^ shown a_number
      ^ words " faults in a kilometre. Find the standard deviation of the number of faults in "
      ^ shown a_number ^ words " kilometres of the cable.")
      prompt
  with
  | Some [ rate; length ] ->
      let rate = integer rate and length = integer length in
      if rate < 1 || length < 1 then failwith "a rate or a length that is not positive";
      (* the promise: the standard deviation is a whole number *)
      if square_root (rate * length) = None then failwith "the standard deviation is not a whole number";
      (* independent kilometres: the variances add up *)
      let of_one = poisson_variance (float_of_int rate) in
      let variance = total 1 length (fun _ -> of_one) in
      let square = square_root rate <> None in
      note_numbers "poisson_deviation: rate and length" [ rate; length ];
      { right = About (sqrt variance);
        slips =
          [ slip "variance_given" (About variance);
            slip ~offered:square "rate_root_scaled" (About (sqrt of_one *. float_of_int length)) ];
        case = (if square then "rate a square" else "rate not a square") }
  | _ -> not_the_wording ()

(* The box of bulbs of the mean and of the variance. *)
let read_box asked prompt =
  match
    fields 3
      (words "A box holds " ^ shown a_number ^ words " bulbs, of which " ^ shown a_number ^ words " are faulty. "
      ^ shown a_number
      ^ words (" of the bulbs are taken out at random, none being put back. Find the " ^ asked ^ " of faulty bulbs among them."))
      prompt
  with
  | Some found -> (
      match List.map integer found with
      | [ stock; faulty; taken ] ->
          if not (0 < faulty && faulty < stock && 0 < taken && taken < stock) then failwith "a box that makes no question";
          (stock, faulty, taken)
      | _ -> not_the_wording ())
  | None -> not_the_wording ()

let examine_hypergeometric_mean prompt =
  let stock, faulty, taken = read_box "mean number" prompt in
  let counts = samples ~stock ~marked:faulty ~taken in
  (* the share of faulty bulbs: the mean of a sample of one *)
  let share = mean_over (samples ~stock ~marked:faulty ~taken:1) whole in
  note_number "hypergeometric_mean: stock" stock;
  note_number "hypergeometric_mean: faulty" faulty;
  note_number "hypergeometric_mean: taken" taken;
  { right = Exact (mean_over counts whole);
    slips =
      [ slip "proportion_only" (Exact share); slip "not_marked_counted" (Exact (mean_over counts (fun held -> whole (taken - held)))) ];
    case = (if 2 * faulty = stock then "half are faulty" else "another share") }

let examine_waiting_mean prompt =
  let read wording begins goes_on ends =
    match
      fields 3
        (words begins ^ shown a_fraction ^ words goes_on ^ a_word ^ words ends)
        prompt
    with
    | Some [ top; bottom; place ] -> Some (wording, probability top bottom, ordinal place)
    | _ -> None
  in
  let wording, p, k =
    match
      read "throws" "A player hits a target with probability "
        " at each throw, independently of the other throws. Find the mean number of throws up to and including the " " hit."
    with
    | Some found -> found
    | None -> (
        match
          read "parts" "A machine turns out a faulty part with probability "
            " each time, independently of the other parts. Find the mean number of parts made up to and including the "
            " faulty one."
        with
        | Some found -> found
        | None -> not_the_wording ())
  in
  let chance = to_float p in
  note "waiting_mean: wording, chance and success" (Printf.sprintf "%s, %s, %d" wording (written p) k);
  { right = About (mean_wait ~success:k chance float_of_int);
    slips =
      [ slip "single_success" (About (mean_wait ~success:1 chance float_of_int));
        slip "failures_only" (About (mean_wait ~success:k chance (fun trial -> float_of_int (trial - k)))) ];
    case = "any" }

(* ---- Price 2 ---------------------------------------------------------------- *)

(* A committee of n with exactly k women, from so many women and men: the
   answer, and what drawing with putting back and one order alone give. *)
let committee ~women ~men ~size ~asked =
  let people = women + men in
  let right = chance (samples ~stock:people ~marked:women ~taken:size) (fun held -> held = asked) in
  let put_back = chance (draws ~stock:people ~marked:women ~taken:size) (fun held -> held = asked) in
  (* the women first, then the men, nobody being put back *)
  let one_order =
    product
      (List.init asked (fun i -> fraction (women - i) (people - i))
      @ List.init (size - asked) (fun i -> fraction (men - i) (people - asked - i)))
  in
  (right, put_back, one_order)

let examine_hypergeometric_exact prompt =
  match
    fields 4
      (words "A committee of " ^ shown a_number ^ words " is chosen at random from " ^ shown a_number ^ words " women and "
      ^ shown a_number ^ words " men. Find the probability that the number of women on it is exactly " ^ shown a_number
      ^ words ".")
      prompt
  with
  | Some found -> (
      match List.map integer found with
      | [ size; women; men; asked ] ->
          if size > women + men then failwith "a committee larger than the people";
          let right, put_back, one_order = committee ~women ~men ~size ~asked in
          if right.top = 0 then failwith "a committee that cannot be formed";
          note_numbers "hypergeometric_exact: women, men, size and women on it" [ women; men; size; asked ];
          { right = Exact right; slips = [ slip "with_replacement" (Exact put_back); slip "one_order_only" (Exact one_order) ];
            case = "any" }
      | _ -> not_the_wording ())
  | None -> not_the_wording ()

(* The two mistakes with a term of a Poisson mass function: the factorial
   left out, and the mean not raised to the power, which a form may offer
   for some numbers only. *)
let term_slips ?(power_offered = true) lambda k =
  [ slip "factorial_forgotten" (About (power lambda k *. poisson lambda 0));
    slip ~offered:power_offered "mean_not_raised" (About (lambda *. poisson lambda 0 /. factorial k)) ]

let counted = [ "misprints on a page of a book"; "goals in a match of a league"; "flaws in a sheet of glass" ]

let examine_poisson_exact prompt =
  match
    fields 3
      (words "The number of " ^ one_of counted ^ words " has a Poisson distribution with mean " ^ shown a_number
      ^ words ". Find the probability that it is exactly " ^ shown a_number
      ^ words ("." ^ exact_value))
      prompt
  with
  | Some [ what; mean; asked ] ->
      let mean = integer mean and asked = integer asked in
      if mean < 1 then failwith "a mean that is not positive";
      let lambda = float_of_int mean in
      note "poisson_exact: what is counted" what;
      note_numbers "poisson_exact: mean and number" [ mean; asked ];
      { right = About (poisson lambda asked); slips = term_slips lambda asked; case = (if mean = 1 then "mean 1" else "mean over 1") }
  | _ -> not_the_wording ()

let examine_quiet_period prompt =
  let things, rate, minutes =
    read_period ~asks:"Find the probability of no " ~goes_on:" at all in a period of " ~ends:exact_value prompt
  in
  let none, lambda = period ~rate ~minutes in
  note "quiet_period: events" things;
  note_number "quiet_period: rate" rate;
  note_number "quiet_period: minutes" minutes;
  { right = About none;
    slips =
      [ slip "period_not_used" (About (poisson (float_of_int rate) 0)); slip "complement_taken" (About (poisson_from 1 lambda)) ];
    case = "any" }

let examine_negative_binomial prompt =
  match
    fields 4
      (words "A coin shows heads with probability " ^ shown a_fraction
      ^ words " at each toss, independently of the other tosses. Find the probability that the "
      ^ a_word ^ words " head comes at the " ^ a_word ^ words " toss.")
      prompt
  with
  | Some [ top; bottom; head; toss ] ->
      let p = probability top bottom and k = ordinal head and n = ordinal toss in
      if n > 12 then failwith "too many tosses to list";
      let right = chance_of_sequences p n (fun sequence -> trial_of_success k sequence = Some n) in
      if right.top = 0 then failwith "a head that cannot come at that toss";
      (* one of those sequences: the tails first, then the heads *)
      let one_order = chance_of p (List.init n (fun toss -> toss >= n - k)) in
      let anywhere = chance_of_sequences p n (fun sequence -> successes sequence = k) in
      note "negative_binomial: chance, head and toss" (Printf.sprintf "%s, %d, %d" (written p) k n);
      { right = Exact right; slips = [ slip "one_order_only" (Exact one_order); slip "any_arrangement" (Exact anywhere) ];
        case = "any" }
  | _ -> not_the_wording ()

(* ---- Price 3 ---------------------------------------------------------------- *)

let examine_at_least_two prompt =
  let things, rate, minutes =
    read_period ~asks:"Find the probability of at least two " ~goes_on:" in a period of " ~ends:exact_value prompt
  in
  let _, lambda = period ~rate ~minutes in
  (* the promise: a mean of 6 at most *)
  if lambda > 6.0 +. 1e-9 then failwith "the mean number in the period is over 6";
  note "poisson_at_least_two: events" things;
  note_numbers "poisson_at_least_two: rate and minutes" [ rate; minutes ];
  { right = About (poisson_from 2 lambda);
    slips =
      [ slip "period_not_used" (About (poisson_from 2 (float_of_int rate)));
        slip "zero_only" (About (1.0 -. poisson lambda 0));
        slip "two_taken_too" (About (1.0 -. poisson lambda 0 -. poisson lambda 1 -. poisson lambda 2)) ];
    case = (if minutes = 60 then "an hour" else "another period") }

let examine_approximation prompt =
  match
    fields 4
      (words "Each of the " ^ shown a_number ^ words " parts that a factory makes in a day is faulty with probability "
      ^ shown a_fraction
      ^ words
          ", independently of the others. Use the Poisson approximation to find the probability that the number of faulty \
           parts in a day is exactly "
      ^ shown a_number
      ^ words ("." ^ exact_value))
      prompt
  with
  | Some [ trials; top; bottom; asked ] ->
      let trials = integer trials and p = to_float (probability top bottom) and asked = integer asked in
      if asked > trials then failwith "more faulty parts than parts";
      (* the Poisson count with the mean of the binomial count *)
      let lambda = binomial_mean trials p in
      let right = poisson lambda asked in
      (* the promise: nearly the binomial count *)
      if Float.abs (right -. binomial trials p asked) > 0.005 then failwith "the approximation is not near the binomial probability";
      let mean = int_of_float (Float.round lambda) in
      if not (near lambda (float_of_int mean)) then failwith "the mean number of faulty parts is not a whole number";
      note_numbers "poisson_approximation: parts and mean" [ trials; mean ];
      note_numbers "poisson_approximation: mean and number" [ mean; asked ];
      let case =
        (if asked = 0 then "none" else if asked = 1 then "one" else "several") ^ if mean = 1 then ", mean 1" else ", mean over 1"
      in
      (* the promise: no power to go wrong for none and for one *)
      { right = About right; slips = term_slips ~power_offered:(asked >= 2) lambda asked; case }
  | _ -> not_the_wording ()

(* A crate from which some bottles are picked: the chance of a cracked one
   among them, and what drawing with putting back gives. *)
let crate ~stock ~cracked ~taken =
  let some held = held >= 1 in
  (chance (samples ~stock ~marked:cracked ~taken) some, chance (draws ~stock ~marked:cracked ~taken) some)

let examine_at_least_one prompt =
  match
    fields 3
      (words "A crate holds " ^ shown a_number ^ words " bottles, of which " ^ shown a_number ^ words " are cracked. "
      ^ shown a_number
      ^ words " of the bottles are picked at random, none being put back. Find the probability that at least one of them is cracked.")
      prompt
  with
  | Some found -> (
      match List.map integer found with
      | [ stock; cracked; taken ] ->
          if not (0 < cracked && cracked < stock && 0 < taken && taken < stock) then failwith "a crate that makes no question";
          let right, put_back = crate ~stock ~cracked ~taken in
          let none = chance (samples ~stock ~marked:cracked ~taken) (fun held -> held = 0) in
          if none.top = 0 then failwith "a cracked bottle is certain to be picked";
          (* the chance that one bottle is cracked, added up over the bottles *)
          let of_one = mean_over (samples ~stock ~marked:cracked ~taken:1) whole in
          let added = sum (List.init taken (fun _ -> of_one)) in
          let below = added.top < added.bottom in
          note_numbers "hypergeometric_at_least_one: stock, cracked and taken" [ stock; cracked; taken ];
          { right = Exact right;
            slips =
              [ slip "with_replacement" (Exact put_back); slip "complement_forgotten" (Exact none);
                slip ~offered:below "chances_added" (Exact added) ];
            case = (if below then "sum below 1" else "sum 1 or more") }
      | _ -> not_the_wording ())
  | None -> not_the_wording ()

let examine_poisson_split prompt =
  match
    fields 4
      (words "Messages come to a server from two sources, independently and at random, at mean rates of "
      ^ shown a_number ^ words " and " ^ shown a_number
      ^ words " an hour, each number having a Poisson distribution. In one hour exactly "
      ^ shown a_number ^ words " messages came in all. Find the probability that exactly " ^ shown a_number
      ^ words " of them came from the first source.")
      prompt
  with
  | Some found -> (
      match List.map integer found with
      | [ first; second; in_all; asked ] ->
          if first < 1 || second < 1 || asked > in_all || in_all > 12 then failwith "two sources that make no question";
          (* j from the first source and the others from the second *)
          let joint in_all j = poisson (float_of_int first) j *. poisson (float_of_int second) (in_all - j) in
          let right = joint in_all asked /. total 0 in_all (joint in_all) in
          (* the chance that one message is from the first source *)
          let one = joint 1 1 /. total 0 1 (joint 1) in
          let along sequence = List.fold_left (fun chance from_first -> chance *. if from_first then one else 1.0 -. one) 1.0 sequence in
          let with_asked = List.filter (fun sequence -> successes sequence = asked) (sequences in_all) in
          (* the promise: a binomial count of the messages *)
          if not (near right (List.fold_left (fun sum sequence -> sum +. along sequence) 0.0 with_asked)) then
            failwith "the split is not a binomial count of the messages";
          note_numbers "poisson_split: rates" [ first; second ];
          note_numbers "poisson_split: messages and from the first" [ in_all; asked ];
          { right = About right;
            slips =
              [ slip "one_order_only" (About (along (List.init in_all (fun message -> message < asked))));
                slip "equal_chances" (Exact (fraction (List.length with_asked) (List.length (sequences in_all)))) ];
            case = "any" }
      | _ -> not_the_wording ())
  | None -> not_the_wording ()

let examine_hypergeometric_variance prompt =
  let stock, faulty, taken = read_box "variance of the number" prompt in
  let counts = samples ~stock ~marked:faulty ~taken in
  (* as many independent trials, each with the chance that one bulb is
     faulty: the variance of the number of successes over all sequences *)
  let share = mean_over (samples ~stock ~marked:faulty ~taken:1) whole in
  let outcomes = sequences taken in
  let over quantity = sum (List.map (fun sequence -> multiply (quantity (successes sequence)) (chance_of share sequence)) outcomes) in
  let mean = over whole in
  let binomial_variance =
    over (fun held ->
        let distance = subtract (whole held) mean in
        multiply distance distance)
  in
  note_number "hypergeometric_variance: stock" stock;
  note_number "hypergeometric_variance: faulty" faulty;
  note_number "hypergeometric_variance: taken" taken;
  { right = Exact (variance_over counts); slips = [ slip "correction_forgotten" (Exact binomial_variance) ]; case = "any" }

(* A question worked out from its kind and its prompt. *)
let work k prompt =
  match k with
  | "poisson_mean" -> examine_poisson_mean prompt
  | "poisson_deviation" -> examine_poisson_deviation prompt
  | "hypergeometric_mean" -> examine_hypergeometric_mean prompt
  | "waiting_mean" -> examine_waiting_mean prompt
  | "hypergeometric_exact" -> examine_hypergeometric_exact prompt
  | "poisson_exact" -> examine_poisson_exact prompt
  | "quiet_period" -> examine_quiet_period prompt
  | "negative_binomial" -> examine_negative_binomial prompt
  | "poisson_at_least_two" -> examine_at_least_two prompt
  | "poisson_approximation" -> examine_approximation prompt
  | "hypergeometric_at_least_one" -> examine_at_least_one prompt
  | "poisson_split" -> examine_poisson_split prompt
  | "hypergeometric_variance" -> examine_hypergeometric_variance prompt
  | _ -> failwith ("unknown kind " ^ k)

(* ---- The engine's answer ------------------------------------------------------ *)

module F = Rhema_formula

(* How a value is written: a number, or a formula that holds e and nothing
   else. *)
type shape = Number | With_e

let name_of = function Number -> "a number" | With_e -> "a formula with e"

(* What a formula holds besides numbers and arithmetic. The power of e is a
   negative number. *)
let rec held = function
  | F.Constant _ -> []
  | F.Pi -> [ "pi" ]
  | F.Variable name -> [ "the variable " ^ name ]
  | F.Add (a, b) | F.Subtract (a, b) | F.Multiply (a, b) | F.Divide (a, b) -> held a @ held b
  | F.Power (a, _) | F.Negate a -> held a
  | F.Exp (F.Constant c) when Rhema_number.compare c Rhema_number.zero < 0 -> [ "e" ]
  | F.Sin a | F.Cos a | F.Tan a | F.Sqrt a | F.Exp a | F.Ln a -> "a function that does not belong" :: held a

(* A value of the engine: the number it is worth, the fraction it is when it
   is one, and how it is written. *)
type read = { worth : float; fraction_read : fraction option; shape : shape }

let reading = function
  | Rhema_engine.Num n ->
      { worth = Rhema_number.to_float n;
        fraction_read = Some (fraction n.Rhema_number.numerator n.Rhema_number.denominator);
        shape = Number }
  | Rhema_engine.Formula f -> (
      match List.sort_uniq compare (held f) with
      | [ "e" ] -> { worth = F.evaluate_with (fun _ -> None) f; fraction_read = None; shape = With_e }
      | [] -> failwith "a formula of numbers alone"
      | things -> failwith ("a formula that holds " ^ String.concat " and " things))
  | other -> failwith ("a value of an unexpected type: " ^ Rhema_engine.describe_value other)

(* Whether a value of the engine is the one found here: exactly, where both
   are fractions. *)
let agrees found read =
  match (found, read.fraction_read) with Exact q, Some given -> q = given | _ -> near (number found) read.worth

let is_whole read = match read.fraction_read with Some q -> q.bottom = 1 | None -> false

(* Whether a mistaken value is clear of the right answer for a marker that
   compares to one part in a thousand: more than 1% away, or, from a right
   answer that is a whole number, different and more than 0.2% away. *)
let clear_of ~answer given =
  let apart = Float.abs (given -. answer.worth) and size = Float.abs answer.worth in
  if is_whole answer then given <> answer.worth && (size >= 1000.0 || apart > 0.002 *. size) else apart > 0.01 *. size

(* ---- The kinds ---------------------------------------------------------------- *)

(* Each kind with its price and with how its answer is written. *)
let kinds =
  [ ("poisson_mean", 1, Number); ("poisson_deviation", 1, Number); ("hypergeometric_mean", 1, Number);
    ("waiting_mean", 1, Number); ("hypergeometric_exact", 2, Number); ("poisson_exact", 2, With_e);
    ("quiet_period", 2, With_e); ("negative_binomial", 2, Number); ("poisson_at_least_two", 3, With_e);
    ("poisson_approximation", 3, With_e); ("hypergeometric_at_least_one", 3, Number); ("poisson_split", 3, Number);
    ("hypergeometric_variance", 3, Number) ]

(* What each mistake's description says, word for word, in the order of the
   declarations. *)
let said =
  [ ("unit_not_changed", "multiplies the hourly rate by the minutes as they stand");
    ("variance_given", "gives the variance, without taking the square root");
    ("rate_root_scaled", "takes the square root of the rate alone and multiplies it by the length");
    ("proportion_only", "gives the share of marked items, without the number taken");
    ("not_marked_counted", "counts the items that are not marked");
    ("single_success", "gives the mean wait for one success");
    ("failures_only", "counts the failures alone, and leaves the successes out");
    ("with_replacement", "works as if each item were put back before the next is taken");
    ("one_order_only", "multiplies the chances along one order, and does not count the orders");
    ("factorial_forgotten", "leaves out the factorial underneath");
    ("mean_not_raised", "does not raise the mean to the power");
    ("period_not_used", "uses the hourly rate as the mean, whatever the period");
    ("complement_taken", "gives the chance of at least one event, where that of none is asked");
    ("any_arrangement", "lets the last success fall anywhere among the trials");
    ("zero_only", "takes away the chance of no event alone");
    ("two_taken_too", "takes away the chance of exactly two as well");
    ("complement_forgotten", "gives the chance of none, and does not take it from 1");
    ("chances_added", "adds the chance for each item taken");
    ("equal_chances", "takes the two sources to be equally likely");
    ("correction_forgotten", "leaves out the correction for a finite stock, and gives the variance of a binomial count") ]

(* One question: Failure says what is wrong with it. *)
let examine k (q : Rhema_engine.question) =
  let only =
    match q.Rhema_engine.answers with
    | [ only ] -> only
    | answers -> failwith (Printf.sprintf "%d answers and not one" (List.length answers))
  in
  if only <> q.Rhema_engine.answer then failwith "the answer is not the one of the only blank";
  let got = reading only in
  let { right; slips; case } = work k q.Rhema_engine.prompt in
  if not (agrees right got) then failwith (Printf.sprintf "the answer is worked out here as %s" (shows right));
  let expected =
    match List.find_opt (fun (name, _, _) -> name = k) kinds with
    | Some (_, _, shape) -> shape
    | None -> failwith ("unknown kind " ^ k)
  in
  if got.shape <> expected then
    failwith (Printf.sprintf "the answer is %s, where %s is expected" (name_of got.shape) (name_of expected));
  if k = "poisson_deviation" && not (is_whole got) then failwith "a standard deviation that is not a whole number";
  if got.shape = With_e && Float.abs got.worth >= 1000.0 then failwith "a formula answer worth 1000 or more";
  note (Printf.sprintf "%s: answer, %s" k case) (name_of got.shape);
  (* the mistakes: one that is not offered, or that comes to the right
     answer, is not a mistake of this question *)
  List.iter (fun made -> if not (List.mem_assoc made.mistake said) then failwith ("a mistake with no description: " ^ made.mistake)) slips;
  let expected_names =
    List.filter_map
      (fun (mistake, _) ->
        match List.find_opt (fun made -> made.mistake = mistake) slips with
        | None -> None
        | Some made ->
            if made.offered && not (same made.gives right) then Some mistake
            else begin
              note (Printf.sprintf "%s: %s, %s" k mistake case) "not listed";
              None
            end)
      said
  in
  let listed = q.Rhema_engine.mistakes in
  let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) listed in
  if names <> expected_names then
    failwith
      (Printf.sprintf "the mistakes listed are [%s], not [%s]" (String.concat ", " names) (String.concat ", " expected_names));
  List.iter
    (fun (m : Rhema_engine.mistaken) ->
      if List.assoc_opt m.mistake said <> Some m.description then
        failwith (Printf.sprintf "%s is described as %S" m.mistake m.description);
      match m.mistaken_answers with
      | Some [ value ] ->
          let given = reading value in
          let made = List.find (fun made -> made.mistake = m.mistake) slips in
          if not (agrees made.gives given) then
            failwith (Printf.sprintf "%s gives %.12g, and redone here %s" m.mistake given.worth (shows made.gives));
          if given.shape <> expected then
            failwith (Printf.sprintf "%s gives %s, where %s is expected" m.mistake (name_of given.shape) (name_of expected));
          if not (clear_of ~answer:got given.worth) then
            failwith (Printf.sprintf "%s gives %.12g, too near the right answer %.12g" m.mistake given.worth got.worth);
          note (Printf.sprintf "%s: %s, %s" k m.mistake case) ("listed as " ^ name_of given.shape)
      | _ -> failwith (m.mistake ^ " does not give one answer"))
    listed

(* ---- The working of this file, tried on examples --------------------------- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  (* fractions *)
  expect "6/8 is 3/4" (fraction 6 8 = { top = 3; bottom = 4 });
  expect "3/-6 is -1/2" (fraction 3 (-6) = { top = -1; bottom = 2 });
  expect "0/5 is 0" (fraction 0 5 = whole 0);
  expect "1/6 + 1/10" (add (fraction 1 6) (fraction 1 10) = fraction 4 15);
  expect "1/6 - 1/10" (subtract (fraction 1 6) (fraction 1 10) = fraction 1 15);
  expect "4/9 times 3/8" (multiply (fraction 4 9) (fraction 3 8) = fraction 1 6);
  expect "a sum and a product"
    (sum [ fraction 1 2; fraction 1 3; fraction 1 6 ] = whole 1 && product [ fraction 1 2; fraction 2 3 ] = fraction 1 3);
  expect "a fraction is written" (written (fraction 6 4) = "3/2" && written (whole 7) = "7");
  expect "a fraction over 0 is refused" (refused (fun () -> fraction 1 0));
  expect "a product out of range is refused" (refused (fun () -> multiply (whole max_int) (whole 2)));
  expect "a sum out of range is refused" (refused (fun () -> add (whole max_int) (whole 1)));
  (* samples: 2 of 5 with 2 marked are 10, of which 3 hold none, 6 one and 1 both *)
  expect "the samples of 2 from 5" (samples ~stock:5 ~marked:2 ~taken:2 = [| 3; 6; 1 |]);
  expect "the samples of 3 from 6" (samples ~stock:6 ~marked:3 ~taken:3 = [| 1; 9; 9; 1 |]);
  expect "the samples of 6 from 30 are 593775" (all (samples ~stock:30 ~marked:8 ~taken:6) = 593775);
  expect "the draws of 2 from 5" (draws ~stock:5 ~marked:2 ~taken:2 = [| 9; 12; 4 |]);
  expect "the draws of 3 from 4" (draws ~stock:4 ~marked:1 ~taken:3 = [| 27; 27; 9; 1 |]);
  expect "a sample larger than the stock is refused" (refused (fun () -> samples ~stock:4 ~marked:1 ~taken:5));
  expect "too many draws are refused" (refused (fun () -> draws ~stock:30 ~marked:8 ~taken:6));
  let five = samples ~stock:5 ~marked:2 ~taken:2 in
  expect "a chance over the samples"
    (chance five (fun held -> held = 1) = fraction 3 5 && chance five (fun held -> held >= 1) = fraction 7 10);
  expect "a mean over the samples" (mean_over five whole = fraction 4 5);
  expect "a variance over the samples" (variance_over five = fraction 9 25);
  (* sequences of trials *)
  expect "the sequences of 3 trials are 8" (List.length (sequences 3) = 8 && List.length (List.sort_uniq compare (sequences 3)) = 8);
  expect "the successes of a sequence" (successes [ true; false; true ] = 2);
  expect "the chance of a sequence" (chance_of (fraction 1 3) [ true; false; false ] = fraction 4 27);
  expect "the chances of all sequences add up to 1" (chance_of_sequences (fraction 2 5) 5 (fun _ -> true) = whole 1);
  expect "the trial of the second success" (trial_of_success 2 [ false; true; false; true; true ] = Some 4);
  expect "no third success" (trial_of_success 3 [ true; true; false ] = None);
  expect "the second head at the third toss of a fair coin"
    (chance_of_sequences (fraction 1 2) 3 (fun sequence -> trial_of_success 2 sequence = Some 3) = fraction 1 4);
  (* the mass functions *)
  expect "a power and a factorial" (power 3.0 4 = 81.0 && factorial 5 = 120.0 && factorial 0 = 1.0);
  expect "the Poisson term 2 of mean 3" (near (poisson 3.0 2) (4.5 *. exp (-3.0)));
  expect "the Poisson terms add up to 1" (near (poisson_from 0 45.0) 1.0 && near (poisson_from 0 0.5) 1.0);
  expect "the mean of a Poisson count" (near (poisson_mean 7.5) 7.5);
  expect "the variance of a Poisson count" (near (poisson_variance 45.0) 45.0);
  expect "at least one of mean 2" (near (poisson_from 1 2.0) (1.0 -. exp (-2.0)));
  expect "the binomial term 2 of 4 trials" (near (binomial 4 0.25 2) (54.0 /. 256.0));
  expect "the binomial terms of 1000 trials add up to 1" (near (total 0 1000 (binomial 1000 0.005)) 1.0);
  expect "the mean of a binomial count" (near (binomial_mean 400 0.0125) 5.0);
  expect "a binomial count with a large mean is refused" (refused (fun () -> binomial_mean 1000 0.5));
  expect "a bisection" (near (bisect (fun x -> 2.0 -. (x *. x)) 0.0 2.0) (sqrt 2.0));
  expect "a bisection from one side is refused" (refused (fun () -> bisect (fun x -> 2.0 +. x) 0.0 2.0));
  (* a part of the hour *)
  let none, mean = period ~rate:6 ~minutes:40 in
  expect "no event in 40 minutes at 6 an hour" (near none (exp (-4.0)) && near mean 4.0);
  let none, mean = period ~rate:5 ~minutes:150 in
  expect "no event in 150 minutes at 5 an hour" (near none (exp (-12.5)) && near mean 12.5);
  let none, mean = period ~rate:12 ~minutes:150 in
  expect "no event in 150 minutes at 12 an hour" (near none (exp (-30.0)) && near mean 30.0);
  expect "a period of no minutes is refused" (refused (fun () -> period ~rate:3 ~minutes:0));
  (* waits: the stepping against the list of the sequences *)
  List.iter
    (fun (p, k) ->
      wait_for ~success:k (to_float p) (fun trial comes ->
          if trial <= 9 then
            expect
              (Printf.sprintf "the chance of success %d at trial %d with chance %s" k trial (written p))
              (near comes (to_float (chance_of_sequences p trial (fun sequence -> trial_of_success k sequence = Some trial)))
              || (trial < k && comes = 0.0))))
    [ (fraction 1 2, 1); (fraction 1 3, 2); (fraction 3 4, 3); (fraction 2 5, 4) ];
  expect "the mean wait for a six" (near (mean_wait ~success:1 (1.0 /. 6.0) float_of_int) 6.0);
  expect "the mean wait for the third head" (near (mean_wait ~success:3 0.5 float_of_int) 6.0);
  expect "a wait for a success that never comes is refused" (refused (fun () -> mean_wait ~success:2 0.0 float_of_int));
  expect "a square root" (square_root 36 = Some 6 && square_root 35 = None && square_root 0 = Some 0);
  (* what is read *)
  expect "a whole number is read" (integer "12" = 12);
  List.iter
    (fun text -> expect ("this number should be refused: " ^ text) (refused (fun () -> integer text)))
    [ "012"; "+3"; ""; "1.5"; "0x10" ];
  expect "a probability is read" (probability "2" "5" = fraction 2 5);
  List.iter
    (fun (top, bottom) ->
      expect (Printf.sprintf "this probability should be refused: %s/%s" top bottom) (refused (fun () -> probability top bottom)))
    [ ("2", "4"); ("5", "5"); ("7", "5"); ("0", "5") ];
  expect "a place is read" (ordinal "fifth" = 5 && refused (fun () -> ordinal "first"));
  (* how values are written *)
  let constant top bottom = F.Constant (Rhema_number.make top bottom) in
  let reads name value expected =
    expect ("the value " ^ name)
      (match reading value with
       | read -> ( match expected with Some (worth, shape) -> near read.worth worth && read.shape = shape | None -> false)
       | exception Failure _ -> expected = None)
  in
  reads "3/4" (Rhema_engine.Num (Rhema_number.make 3 4)) (Some (0.75, Number));
  reads "3 e^(-2)" (Rhema_engine.Formula (F.Multiply (constant 3 1, F.Exp (constant (-2) 1)))) (Some (3.0 *. exp (-2.0), With_e));
  reads "1 - 7/3 e^(-4/3)"
    (Rhema_engine.Formula (F.Subtract (constant 1 1, F.Multiply (constant 7 3, F.Exp (constant (-4) 3)))))
    (Some (1.0 -. (7.0 /. 3.0 *. exp (-4.0 /. 3.0)), With_e));
  reads "the formula 3/4" (Rhema_engine.Formula (constant 3 4)) None;
  reads "e^2" (Rhema_engine.Formula (F.Exp (constant 2 1))) None;
  reads "e^(-x)" (Rhema_engine.Formula (F.Exp (F.Negate (F.Variable "x")))) None;
  reads "pi e^(-2)" (Rhema_engine.Formula (F.Multiply (F.Pi, F.Exp (constant (-2) 1)))) None;
  reads "ln 2 e^(-2)" (Rhema_engine.Formula (F.Multiply (F.Ln (constant 2 1), F.Exp (constant (-2) 1)))) None;
  reads "a plain number" (Rhema_engine.Plain (Rhema_engine.Num (Rhema_number.make 3 4))) None;
  reads "a text" (Rhema_engine.Text "3/4") None;
  let number_read top bottom = reading (Rhema_engine.Num (Rhema_number.make top bottom)) in
  expect "an exact value agrees exactly"
    (agrees (Exact (fraction 2 3)) (number_read 4 6) && not (agrees (Exact (fraction 2 3)) (number_read 3 4)));
  expect "a summed value agrees to nine places"
    (agrees (About 0.75000000000001) (number_read 3 4) && not (agrees (About 0.7500001) (number_read 3 4)));
  expect "values found here are compared"
    (same (Exact (fraction 1 2)) (About 0.5) && not (same (Exact (fraction 1 2)) (Exact (fraction 2 3))));
  expect "1.011 is clear of 1" (clear_of ~answer:(number_read 1 1) 1.011 && clear_of ~answer:(number_read 2 3) 0.674);
  expect "0.672 is not clear of 2/3" (not (clear_of ~answer:(number_read 2 3) 0.672));
  expect "121 is clear of 120, and 120.2 is not"
    (clear_of ~answer:(number_read 120 1) 121.0 && not (clear_of ~answer:(number_read 120 1) 120.2));
  expect "a whole number is not clear of itself"
    (not (clear_of ~answer:(number_read 2000 1) 2000.0) && clear_of ~answer:(number_read 2000 1) 2001.0);
  (* sentences: the questions, and what is not written as it should be *)
  let comes k prompt value slips =
    expect ("this sentence should be read: " ^ prompt)
      (match work k prompt with
       | worked ->
           near (number worked.right) value
           && List.length worked.slips = List.length slips
           && List.for_all2
                (fun made (mistake, gives, offered) ->
                  made.mistake = mistake && near (number made.gives) gives && made.offered = offered)
                worked.slips slips
       | exception Failure _ -> false)
  in
  let not_read k prompt = expect ("this sentence should be refused: " ^ prompt) (refused (fun () -> work k prompt)) in
  let so_that = ", so that their number in any period has a Poisson distribution. " in
  let hint = " Give the exact value, with [`e`] left as it is." in
  let mean_asked begins rate things minutes =
    Printf.sprintf "%s at random at a mean rate of [`%s`] an hour%sFind the mean number of %s in a period of [`%s`] minutes."
      begins rate so_that things minutes
  in
  comes "poisson_mean" (mean_asked "Cars pass a gate" "8" "cars" "45") 6.0 [ ("unit_not_changed", 360.0, true) ];
  comes "poisson_mean" (mean_asked "Calls reach a help desk" "7" "calls" "40") (14.0 /. 3.0) [ ("unit_not_changed", 280.0, true) ];
  not_read "poisson_mean" (mean_asked "Cars pass a gate" "8" "calls" "45");
  not_read "poisson_mean" (mean_asked "Lorries pass a gate" "8" "lorries" "45");
  not_read "poisson_mean" (mean_asked "Cars pass a gate" "08" "cars" "45");
  not_read "poisson_mean" (mean_asked "Cars pass a gate" "8" "cars" "45" ^ hint);
  not_read "poisson_mean" (mean_asked "Cars pass a gate" "8" "cars" "0");
  let deviation rate length =
    Printf.sprintf
      "The number of faults in a cable has a Poisson distribution, with a mean of [`%d`] faults in a kilometre. Find the \
       standard deviation of the number of faults in [`%d`] kilometres of the cable."
      rate length
  in
  comes "poisson_deviation" (deviation 12 27) 18.0
    [ ("variance_given", 324.0, true); ("rate_root_scaled", sqrt 12.0 *. 27.0, false) ];
  comes "poisson_deviation" (deviation 9 4) 6.0 [ ("variance_given", 36.0, true); ("rate_root_scaled", 12.0, true) ];
  comes "poisson_deviation" (deviation 16 36) 24.0 [ ("variance_given", 576.0, true); ("rate_root_scaled", 144.0, true) ];
  not_read "poisson_deviation" (deviation 12 5);
  not_read "poisson_deviation" (deviation 0 4);
  not_read "poisson_deviation" (deviation 9 4 ^ " ");
  let box stock faulty taken asked =
    Printf.sprintf
      "A box holds [`%d`] bulbs, of which [`%d`] are faulty. [`%d`] of the bulbs are taken out at random, none being put \
       back. Find the %s of faulty bulbs among them."
      stock faulty taken asked
  in
  comes "hypergeometric_mean" (box 20 2 5 "mean number") 0.5 [ ("proportion_only", 0.1, true); ("not_marked_counted", 4.5, true) ];
  comes "hypergeometric_mean" (box 10 5 4 "mean number") 2.0 [ ("proportion_only", 0.5, true); ("not_marked_counted", 2.0, true) ];
  not_read "hypergeometric_mean" (box 20 2 5 "variance of the number");
  not_read "hypergeometric_mean" (box 20 20 5 "mean number");
  not_read "hypergeometric_mean" (box 20 2 20 "mean number");
  comes "hypergeometric_variance" (box 30 8 3 "variance of the number") (396.0 /. 725.0)
    [ ("correction_forgotten", 44.0 /. 75.0, true) ];
  comes "hypergeometric_variance" (box 10 5 2 "variance of the number") (4.0 /. 9.0) [ ("correction_forgotten", 0.5, true) ];
  not_read "hypergeometric_variance" (box 30 8 3 "mean number");
  not_read "hypergeometric_variance" (box 30 0 3 "variance of the number");
  let throws p place =
    Printf.sprintf
      "A player hits a target with probability [`%s`] at each throw, independently of the other throws. Find the mean \
       number of throws up to and including the %s hit."
      p place
  and parts p place =
    Printf.sprintf
      "A machine turns out a faulty part with probability [`%s`] each time, independently of the other parts. Find the \
       mean number of parts made up to and including the %s faulty one."
      p place
  in
  comes "waiting_mean" (parts "\\frac{1}{5}" "fourth") 20.0 [ ("single_success", 5.0, true); ("failures_only", 16.0, true) ];
  comes "waiting_mean" (throws "\\frac{2}{5}" "third") 7.5 [ ("single_success", 2.5, true); ("failures_only", 4.5, true) ];
  not_read "waiting_mean" (throws "\\frac{2}{4}" "third");
  not_read "waiting_mean" (throws "\\frac{2}{5}" "3rd");
  not_read "waiting_mean" (throws "0.4" "third");
  not_read "waiting_mean" (throws "\\frac{5}{2}" "third");
  let committee_asked size women men asked =
    Printf.sprintf
      "A committee of [`%d`] is chosen at random from [`%d`] women and [`%d`] men. Find the probability that the number of \
       women on it is exactly [`%d`]."
      size women men asked
  in
  comes "hypergeometric_exact" (committee_asked 2 5 6 1) (6.0 /. 11.0)
    [ ("with_replacement", 60.0 /. 121.0, true); ("one_order_only", 3.0 /. 11.0, true) ];
  comes "hypergeometric_exact" (committee_asked 5 6 5 3) (100.0 /. 231.0)
    [ ("with_replacement", 54000.0 /. 161051.0, true); ("one_order_only", 10.0 /. 231.0, true) ];
  not_read "hypergeometric_exact" (committee_asked 5 3 6 4);
  not_read "hypergeometric_exact" (committee_asked 5 6 3 1);
  not_read "hypergeometric_exact" (committee_asked 12 6 3 1);
  let exactly what mean asked =
    Printf.sprintf "The number of %s has a Poisson distribution with mean [`%d`]. Find the probability that it is exactly [`%d`].%s"
      what mean asked hint
  in
  comes "poisson_exact" (exactly "flaws in a sheet of glass" 2 3) (4.0 /. 3.0 *. exp (-2.0))
    [ ("factorial_forgotten", 8.0 *. exp (-2.0), true); ("mean_not_raised", exp (-2.0) /. 3.0, true) ];
  comes "poisson_exact" (exactly "goals in a match of a league" 1 4) (exp (-1.0) /. 24.0)
    [ ("factorial_forgotten", exp (-1.0), true); ("mean_not_raised", exp (-1.0) /. 24.0, true) ];
  not_read "poisson_exact" (exactly "goals in a match" 1 4);
  not_read "poisson_exact" (exactly "flaws in a sheet of glass" 0 3);
  not_read "poisson_exact"
    "The number of flaws in a sheet of glass has a Poisson distribution with mean [`2`]. Find the probability that it is exactly [`3`].";
  let quiet begins rate things minutes =
    Printf.sprintf "%s at random at a mean rate of [`%d`] an hour%sFind the probability of no %s at all in a period of [`%d`] minutes.%s"
      begins rate so_that things minutes hint
  in
  comes "quiet_period" (quiet "Messages reach a server" 3 "messages" 20) (exp (-1.0))
    [ ("period_not_used", exp (-3.0), true); ("complement_taken", 1.0 -. exp (-1.0), true) ];
  comes "quiet_period" (quiet "Customers enter a shop" 6 "customers" 150) (exp (-15.0))
    [ ("period_not_used", exp (-6.0), true); ("complement_taken", 1.0 -. exp (-15.0), true) ];
  not_read "quiet_period" (quiet "Customers enter a shop" 6 "messages" 150);
  not_read "quiet_period" (mean_asked "Cars pass a gate" "8" "cars" "45");
  let coin p head toss =
    Printf.sprintf
      "A coin shows heads with probability [`%s`] at each toss, independently of the other tosses. Find the probability \
       that the %s head comes at the %s toss."
      p head toss
  in
  comes "negative_binomial" (coin "\\frac{1}{2}" "fourth" "fifth") 0.125
    [ ("one_order_only", 1.0 /. 32.0, true); ("any_arrangement", 5.0 /. 32.0, true) ];
  comes "negative_binomial" (coin "\\frac{2}{3}" "second" "fifth") (16.0 /. 243.0)
    [ ("one_order_only", 4.0 /. 243.0, true); ("any_arrangement", 40.0 /. 243.0, true) ];
  not_read "negative_binomial" (coin "\\frac{2}{3}" "fifth" "second");
  not_read "negative_binomial" (coin "\\frac{2}{3}" "second" "eighth");
  not_read "negative_binomial" (coin "\\frac{4}{6}" "second" "fifth");
  let two begins rate things minutes =
    Printf.sprintf "%s at random at a mean rate of [`%d`] an hour%sFind the probability of at least two %s in a period of [`%d`] minutes.%s"
      begins rate so_that things minutes hint
  in
  comes "poisson_at_least_two" (two "Cars pass a gate" 3 "cars" 20) (1.0 -. (2.0 *. exp (-1.0)))
    [ ("period_not_used", 1.0 -. (4.0 *. exp (-3.0)), true); ("zero_only", 1.0 -. exp (-1.0), true);
      ("two_taken_too", 1.0 -. (2.5 *. exp (-1.0)), true) ];
  comes "poisson_at_least_two" (two "Calls reach a help desk" 4 "calls" 60) (1.0 -. (5.0 *. exp (-4.0)))
    [ ("period_not_used", 1.0 -. (5.0 *. exp (-4.0)), true); ("zero_only", 1.0 -. exp (-4.0), true);
      ("two_taken_too", 1.0 -. (13.0 *. exp (-4.0)), true) ];
  not_read "poisson_at_least_two" (two "Cars pass a gate" 5 "cars" 90);
  not_read "poisson_at_least_two" (quiet "Cars pass a gate" 3 "cars" 20);
  let factory parts p asked =
    Printf.sprintf
      "Each of the [`%d`] parts that a factory makes in a day is faulty with probability [`%s`], independently of the \
       others. Use the Poisson approximation to find the probability that the number of faulty parts in a day is exactly \
       [`%d`].%s"
      parts p asked hint
  in
  comes "poisson_approximation" (factory 1000 "\\frac{1}{200}" 3) (125.0 /. 6.0 *. exp (-5.0))
    [ ("factorial_forgotten", 125.0 *. exp (-5.0), true); ("mean_not_raised", 5.0 /. 6.0 *. exp (-5.0), true) ];
  comes "poisson_approximation" (factory 100 "\\frac{1}{20}" 0) (exp (-5.0))
    [ ("factorial_forgotten", exp (-5.0), true); ("mean_not_raised", 5.0 *. exp (-5.0), false) ];
  not_read "poisson_approximation" (factory 100 "\\frac{1}{30}" 1);
  not_read "poisson_approximation" (factory 2 "\\frac{1}{2}" 3);
  not_read "poisson_approximation" (factory 4 "\\frac{1}{2}" 2);
  not_read "poisson_approximation" (factory 10 "\\frac{1}{5}" 2);
  not_read "poisson_approximation" (factory 100 "\\frac{5}{100}" 1);
  let crate_asked stock cracked taken =
    Printf.sprintf
      "A crate holds [`%d`] bottles, of which [`%d`] are cracked. [`%d`] of the bottles are picked at random, none being \
       put back. Find the probability that at least one of them is cracked."
      stock cracked taken
  in
  comes "hypergeometric_at_least_one" (crate_asked 12 5 2) (15.0 /. 22.0)
    [ ("with_replacement", 95.0 /. 144.0, true); ("complement_forgotten", 7.0 /. 22.0, true);
      ("chances_added", 5.0 /. 6.0, true) ];
  comes "hypergeometric_at_least_one" (crate_asked 8 4 2) (11.0 /. 14.0)
    [ ("with_replacement", 0.75, true); ("complement_forgotten", 3.0 /. 14.0, true); ("chances_added", 1.0, false) ];
  not_read "hypergeometric_at_least_one" (crate_asked 8 5 4);
  not_read "hypergeometric_at_least_one" (crate_asked 8 0 4);
  let sources first second in_all asked =
    Printf.sprintf
      "Messages come to a server from two sources, independently and at random, at mean rates of [`%d`] and [`%d`] an \
       hour, each number having a Poisson distribution. In one hour exactly [`%d`] messages came in all. Find the \
       probability that exactly [`%d`] of them came from the first source."
      first second in_all asked
  in
  comes "poisson_split" (sources 3 1 3 1) (9.0 /. 64.0)
    [ ("one_order_only", 3.0 /. 64.0, true); ("equal_chances", 0.375, true) ];
  comes "poisson_split" (sources 3 2 5 2) (144.0 /. 625.0)
    [ ("one_order_only", 72.0 /. 3125.0, true); ("equal_chances", 0.3125, true) ];
  not_read "poisson_split" (sources 3 2 5 6);
  not_read "poisson_split" (sources 0 2 5 2);
  not_read "no_such_kind" (sources 3 2 5 2);
  (* nothing of the trials is counted among what the grammar offers *)
  Hashtbl.reset noted

(* ---- The questions ----------------------------------------------------------- *)

let questions_at_each_budget = 12000

(* Added to every seed: another number gives other draws, and the suite
   passes with them too. *)
let seed_offset = 0

(* A question that was looked at already, with the same answer and the same
   mistakes, is not worked out again. *)
let examined : (string, unit) Hashtbl.t = Hashtbl.create 4096

let () =
  trials ();
  let base = load_file "discrete_distributions.rhm" in
  if base.Rhema_check.mistakes <> said then fail "the mistakes declared are not the twenty of the header, in its order";
  let seen = Hashtbl.create 16 and generated = Hashtbl.create 4 in
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at_each_budget - 1 do
      Random.init (seed_offset + seed + (100000 * cost));
      match Rhema_engine.generate spec with
      | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "cost %d seed %d: %s" cost seed m)
      | q -> (
          let k = kind q and p = q.Rhema_engine.prompt in
          Hashtbl.replace seen k ();
          Hashtbl.replace generated cost (1 + Option.value ~default:0 (Hashtbl.find_opt generated cost));
          if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
          if q.Rhema_engine.context <> "Numeric" then fail (Printf.sprintf "%s in context %s, not Numeric" k q.Rhema_engine.context);
          (match Rhema_engine.attribute q.Rhema_engine.tree "text" with
           | Rhema_engine.Text t when t = p -> ()
           | _ -> fail (Printf.sprintf "%s: the prompt is not the text of the question, for %S" k p));
          match List.find_opt (fun (name, _, _) -> name = k) kinds with
          | None -> fail ("a kind the header does not list: " ^ k)
          | Some (_, price, _) ->
              if price <> cost then fail (Printf.sprintf "%s at cost %d" k cost)
              else
                let whole_question = String.concat "\n" (k :: p :: q.Rhema_engine.answer_text :: Rhema_engine.describe_mistakes q) in
                if not (Hashtbl.mem examined whole_question) then begin
                  Hashtbl.replace examined whole_question ();
                  let wrong what = fail (Printf.sprintf "%s: %s, answer %s, for %S" k what q.Rhema_engine.answer_text p) in
                  try examine k q with Failure m -> wrong m | e -> wrong (Printexc.to_string e)
                end)
    done
  done;
  for cost = 1 to 3 do
    let count = Option.value ~default:0 (Hashtbl.find_opt generated cost) in
    if count < questions_at_each_budget then fail (Printf.sprintf "only %d questions at cost %d" count cost)
  done;
  List.iter (fun (k, _, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) kinds;
  (* Every choice the grammar offers is taken at least once, and no other. *)
  let ints first last = List.init (last - first + 1) (fun n -> first + n) in
  let range first last = List.map string_of_int (ints first last) in
  let numbers = List.map string_of_int in
  let each things f = List.concat_map f things in
  let together = List.map (fun parts -> String.concat ", " (List.map string_of_int parts)) in
  let things = List.map snd events in
  let a_number = [ "a number" ] and with_e = [ "a formula with e" ] in
  let listed_number = [ "listed as a number" ] and listed_e = [ "listed as a formula with e" ] and not_listed = [ "not listed" ] in
  (* the cable: a rate d m^2 and a length d n^2, both 2 at least *)
  let cable =
    List.sort_uniq compare
      (each (ints 1 5) (fun d ->
           each (ints 1 3) (fun m ->
               List.filter_map
                 (fun n -> if d * m * m >= 2 && d * n * n >= 2 then Some [ d * m * m; d * n * n ] else None)
                 (ints 1 3))))
  in
  let chances = [ "1/2"; "1/3"; "1/4"; "1/5"; "1/6"; "2/5"; "2/3"; "3/4" ] in
  (* the committees with women and men on them that can be formed, less
     those for which drawing with putting back comes within 1% of the
     answer: found here by listing *)
  let committees =
    each (ints 3 7) (fun women ->
        each (ints 3 7) (fun men ->
            each (ints 2 5) (fun size ->
                List.filter_map
                  (fun asked ->
                    if asked > women || size - asked > men then None
                    else
                      let right, put_back, _ = committee ~women ~men ~size ~asked in
                      if Float.abs (to_float put_back -. to_float right) > 0.01 *. to_float right then Some [ women; men; size; asked ]
                      else None)
                  (ints 1 (size - 1)))))
  in
  (* the periods with a mean of 6 at most, found here by bisection *)
  let periods =
    each (ints 1 6) (fun rate ->
        List.filter_map
          (fun minutes -> if snd (period ~rate ~minutes) <= 6.0 +. 1e-9 then Some [ rate; minutes ] else None)
          [ 20; 30; 40; 60; 90; 120 ])
  in
  (* The promise of that bound: a period is turned away exactly where taking
     away the chance of none alone would come within 1% of the answer. *)
  List.iter
    (fun rate ->
      List.iter
        (fun minutes ->
          let _, lambda = period ~rate ~minutes in
          let right = poisson_from 2 lambda and none_alone = 1.0 -. poisson lambda 0 in
          if Float.abs (none_alone -. right) > 0.01 *. right <> List.mem [ rate; minutes ] periods then
            fail
              (Printf.sprintf "poisson_at_least_two: the bound on the mean does not keep zero_only clear, at %d an hour for %d minutes"
                 rate minutes))
        [ 20; 30; 40; 60; 90; 120 ])
    (ints 1 6);
  (* the crates from which the bottles picked may all be sound *)
  let crates =
    each (ints 8 15) (fun stock ->
        each (ints 2 5) (fun cracked ->
            List.filter_map (fun taken -> if stock - cracked >= taken then Some [ stock; cracked; taken ] else None) (ints 2 4)))
  in
  let choices =
    [ ("poisson_mean: events", things); ("poisson_mean: rate", range 2 12);
      ("poisson_mean: minutes", numbers [ 10; 15; 20; 30; 40; 45; 90; 150 ]);
      ("poisson_mean: answer, any", a_number); ("poisson_mean: unit_not_changed, any", listed_number);
      ("poisson_deviation: rate and length", together cable);
      ("poisson_deviation: answer, rate a square", a_number); ("poisson_deviation: answer, rate not a square", a_number);
      ("poisson_deviation: variance_given, rate a square", listed_number);
      ("poisson_deviation: variance_given, rate not a square", listed_number);
      ("poisson_deviation: rate_root_scaled, rate a square", listed_number);
      ("poisson_deviation: rate_root_scaled, rate not a square", not_listed);
      ("hypergeometric_mean: stock", numbers [ 10; 12; 15; 20; 24; 30 ]); ("hypergeometric_mean: faulty", range 2 8);
      ("hypergeometric_mean: taken", range 2 6);
      ("hypergeometric_mean: answer, half are faulty", a_number); ("hypergeometric_mean: answer, another share", a_number);
      ("hypergeometric_mean: proportion_only, half are faulty", listed_number);
      ("hypergeometric_mean: proportion_only, another share", listed_number);
      ("hypergeometric_mean: not_marked_counted, half are faulty", not_listed);
      ("hypergeometric_mean: not_marked_counted, another share", listed_number);
      ( "waiting_mean: wording, chance and success",
        each [ "throws"; "parts" ] (fun wording ->
            each chances (fun chance -> List.map (fun k -> Printf.sprintf "%s, %s, %d" wording chance k) (ints 2 5))) );
      ("waiting_mean: answer, any", a_number); ("waiting_mean: single_success, any", listed_number);
      ("waiting_mean: failures_only, any", listed_number);
      ("hypergeometric_exact: women, men, size and women on it", together committees);
      ("hypergeometric_exact: answer, any", a_number); ("hypergeometric_exact: with_replacement, any", listed_number);
      ("hypergeometric_exact: one_order_only, any", listed_number);
      ("poisson_exact: what is counted", counted);
      ("poisson_exact: mean and number", together (each (ints 1 6) (fun mean -> List.map (fun k -> [ mean; k ]) (ints 2 5))));
      ("poisson_exact: answer, mean 1", with_e); ("poisson_exact: answer, mean over 1", with_e);
      ("poisson_exact: factorial_forgotten, mean 1", listed_e); ("poisson_exact: factorial_forgotten, mean over 1", listed_e);
      ("poisson_exact: mean_not_raised, mean 1", not_listed); ("poisson_exact: mean_not_raised, mean over 1", listed_e);
      ("quiet_period: events", things); ("quiet_period: rate", range 1 6);
      ("quiet_period: minutes", numbers [ 10; 20; 30; 40; 90; 120; 150 ]);
      ("quiet_period: answer, any", with_e); ("quiet_period: period_not_used, any", listed_e);
      ("quiet_period: complement_taken, any", listed_e);
      ( "negative_binomial: chance, head and toss",
        each [ "1/2"; "1/3"; "2/3"; "1/4"; "3/4" ] (fun chance ->
            each (ints 2 4) (fun k -> List.map (fun more -> Printf.sprintf "%s, %d, %d" chance k (k + more)) (ints 1 3))) );
      ("negative_binomial: answer, any", a_number); ("negative_binomial: one_order_only, any", listed_number);
      ("negative_binomial: any_arrangement, any", listed_number);
      ("poisson_at_least_two: events", things); ("poisson_at_least_two: rate and minutes", together periods);
      ("poisson_at_least_two: answer, an hour", with_e); ("poisson_at_least_two: answer, another period", with_e);
      ("poisson_at_least_two: period_not_used, an hour", not_listed);
      ("poisson_at_least_two: period_not_used, another period", listed_e);
      ("poisson_at_least_two: zero_only, an hour", listed_e); ("poisson_at_least_two: zero_only, another period", listed_e);
      ("poisson_at_least_two: two_taken_too, an hour", listed_e);
      ("poisson_at_least_two: two_taken_too, another period", listed_e);
      ( "poisson_approximation: parts and mean",
        together (each [ 100; 200; 250; 400; 500; 1000 ] (fun parts -> List.map (fun mean -> [ parts; mean ]) (ints 1 5))) );
      ( "poisson_approximation: mean and number",
        together (each (ints 1 5) (fun mean -> List.map (fun k -> [ mean; k ]) (ints 0 3))) );
      ("hypergeometric_at_least_one: stock, cracked and taken", together crates);
      ("hypergeometric_at_least_one: answer, sum below 1", a_number);
      ("hypergeometric_at_least_one: answer, sum 1 or more", a_number);
      ("hypergeometric_at_least_one: with_replacement, sum below 1", listed_number);
      ("hypergeometric_at_least_one: with_replacement, sum 1 or more", listed_number);
      ("hypergeometric_at_least_one: complement_forgotten, sum below 1", listed_number);
      ("hypergeometric_at_least_one: complement_forgotten, sum 1 or more", listed_number);
      ("hypergeometric_at_least_one: chances_added, sum below 1", listed_number);
      ("hypergeometric_at_least_one: chances_added, sum 1 or more", not_listed);
      ( "poisson_split: rates",
        together (each (ints 1 5) (fun a -> List.filter_map (fun b -> if a <> b then Some [ a; b ] else None) (ints 1 5))) );
      ( "poisson_split: messages and from the first",
        together (each (ints 3 5) (fun n -> List.map (fun k -> [ n; k ]) (ints 1 (n - 1)))) );
      ("poisson_split: answer, any", a_number); ("poisson_split: one_order_only, any", listed_number);
      ("poisson_split: equal_chances, any", listed_number);
      ("hypergeometric_variance: stock", numbers [ 10; 12; 15; 20; 24; 30 ]); ("hypergeometric_variance: faulty", range 2 8);
      ("hypergeometric_variance: taken", range 2 6);
      ("hypergeometric_variance: answer, any", a_number); ("hypergeometric_variance: correction_forgotten, any", listed_number) ]
    (* the approximation: no mistake for none and for one; for more, where
       each of its two mistakes changes the value *)
    @ each
        [ ("none, mean 1", false, false); ("none, mean over 1", false, false); ("one, mean 1", false, false);
          ("one, mean over 1", false, false); ("several, mean 1", true, false); ("several, mean over 1", true, true) ]
        (fun (case, factorial_shows, power_shows) ->
          [ ("poisson_approximation: answer, " ^ case, with_e);
            ("poisson_approximation: factorial_forgotten, " ^ case, if factorial_shows then listed_e else not_listed);
            ("poisson_approximation: mean_not_raised, " ^ case, if power_shows then listed_e else not_listed) ])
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
    Random.init (seed_offset + seed);
    match Rhema_engine.generate base with
    | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "the grammar's own budget, seed %d: %s" seed m)
    | q -> (
        match List.find_opt (fun (name, _, _) -> name = kind q) kinds with
        | Some (_, 2, _) when Rhema_engine.consumption q.Rhema_engine.tree "cost" = 2 -> ()
        | _ -> fail (Printf.sprintf "the grammar's own budget gave %s, not a question of price 2" (kind q)))
  done;
  (* A budget that no form is priced at gives no question. *)
  List.iter
    (fun cost ->
      for seed = 0 to 19 do
        Random.init (seed_offset + seed);
        match Rhema_engine.generate (with_initial base "cost" cost) with
        | exception Rhema_engine.Generation_error _ -> ()
        | q -> fail (Printf.sprintf "budget %d gave a question: %s" cost q.Rhema_engine.prompt)
      done)
    [ 0; 4; 5; 6 ];
  if !failures = 0 then print_endline "Rhema discrete_distributions tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d discrete_distributions test(s) failed." !failures);
    exit 1
  end
