(* Independent checks for information_theory.rhm. Every question is matched
   against the whole sentence of its form, the numbers are read back from it
   as they are printed, and the answer is found again by the definitions, on
   exact fractions, never with the shortcuts the grammar takes (the exponents
   it draws, its table of rounded logarithms, the comparison that chooses
   between its two Huffman trees, the Kraft sum, the entropy of the first
   choice written down as 3/2):

   joint_information  the two probabilities are multiplied, the events being
                      independent, and the information of the product is the
                      number of times 1 has to be halved to reach it.
   fixed_length       the binary words of length 0, 1, 2, ... are written out
                      and the first length that has a word for each of the n
                      symbols is taken. n is not a power of 2.
   entropy            the probabilities of the printed list are read as
                      fractions; they add up to 1, go down along the list and
                      each is a whole power of 1/2 (its information is found
                      by halving 1 until the probability is reached); the
                      entropy is the sum of p times that information.
   huffman_bits       Huffman's algorithm is run on the four printed
                      frequencies: the two lightest trees are joined, again
                      and again, and the bits are the sum of frequency times
                      depth. The same number is found twice more by brute
                      force: as the least cost over every order in which
                      trees can be joined two by two (every binary tree is
                      made so), and as the least over the two shapes a tree
                      of four leaves has, lengths 1, 2, 3, 3 handed out in
                      each of the 24 ways and lengths 2, 2, 2, 2. The printed
                      frequencies are the frequencies in falling order, turned
                      round by 0, 1, 2 or 3 places.
   prefix_room        every prefix code with the printed numbers of codewords
                      of lengths 1 to 4 is written out (there is one at
                      least); for each, the 16 words of length 4 are gone
                      through and those that are not a codeword and do not
                      begin with one are counted. The count is the same for
                      every code, and adding all those words to a code leaves
                      a prefix code. The text says "codeword" for one word of
                      length 1 and "codewords" for none.
   grouped_entropy    the full list of the messages is made, each with its
                      probability (that of its kind divided by the number of
                      messages of the kind); the probabilities add up to 1 and
                      the entropy is the sum of p times the information of p.
                      It is also the entropy of the kind plus the mean of the
                      entropies within the kinds.
   shannon_length     the four decimals are read as fractions that add up to
                      1 and go down; the length of a codeword is the smallest
                      whole number l with (1/2)^l <= p, found by halving on
                      exact fractions, and the mean is the sum of p times l.
   huffman_saving     the number of symbols is counted and the shortest fixed
                      length found as for fixed_length; Huffman's algorithm
                      is run on the printed probabilities (brought to whole
                      numbers over their common denominator), its mean length
                      is the sum of p times depth, which is also the least
                      over every order of joining and is the entropy of the
                      source; the saving is the difference, and is positive.

   The mistakes are found again from what their descriptions say the student
   does. informations_multiplied multiplies the informations of the two
   events. rounded_down takes the logarithm rounded down: for a fixed-length
   code the longest length whose words are no more than the symbols (in
   fixed_length and in huffman_saving, where the Huffman code is left as it
   is), for a Shannon code the largest l with (1/2)^l >= p for each symbol.
   informations_averaged adds the informations of the symbols and divides by
   their number. always_skewed splits off the most frequent symbol at each
   step: lengths 1, 2, 3 and 3 in falling order of frequency.
   prefixes_forgotten counts the words of length 4 that are not codewords.
   choice_left_out takes the mean of the entropies within the kinds, without
   the entropy of the kind. A mistake whose working leaves the answer as it
   is concerns no question, by the rules of the language, so a question lists
   exactly the mistakes of its form whose value found here differs from the
   right answer, in the order of the header. Four can come to the right
   answer, each exactly where it should and nowhere else:
   informations_averaged for a source whose symbols are equally likely,
   always_skewed where the two rarest symbols are together no more frequent
   than the most frequent one (the promise of the grammar's comment),
   rounded_down on a Shannon code whose probabilities are all whole powers of
   1/2, and rounded_down on the saving where the number of symbols is a power
   of 2. Those questions are asked as well and must come up. Each mistake
   must be listed on its form somewhere, described word for word as the
   grammar declares it.

   WeBWorK compares with a tolerance of one part in a thousand, so a mistaken
   answer must be more than 1% away from the right one; a right answer that
   is a whole number is written so that no other whole number passes for it,
   so there the mistake must be another number and more than 0.2% away.

   For every question: there is one blank, the context is Numeric, the answer
   is a `plain` number, whole at prices 1 and for the two counts of price 2,
   and otherwise whole or a fraction over a divisor of 8 (the entropies and
   the saving), 4 (the choice in two steps) or 20 (the Shannon code). Every
   kind must come up at its price and at no other, the budget must be spent,
   the grammar's own budget must give a question of price 2, and a budget
   outside 1 to 3 must give no question.

   What each form is asked with is pinned: every choice must come up, and
   nothing else. The two probabilities of joint_information are 1/2 to 1/64
   each, but not 1/4 with 1/4 (35 questions); fixed_length has the 120
   numbers from 3 to 127 that are not powers of 2; a source is any falling
   list of 3 to 9 probabilities out of 1/2, 1/4, 1/8 and 1/16 that adds up to
   1 (22 sources for entropy; the 20 of them where a Huffman code saves
   something for huffman_saving, all but four symbols of 1/4 and eight of
   1/8); the frequencies of huffman_bits are, in falling
   order, every list that goes down to a fourth of 2 to 8 by steps of 0 to 4,
   0 to 3 and 0 to 3 (560 lists), each of the four turns comes up, and so do
   all three cases (the skewed tree is better, the balanced one is, they
   tie); prefix_room has every choice of 0 or 1, 0 to 2, 0 to 3 and 0 to 3
   codewords for which a prefix code exists and that has a codeword shorter
   than 4 (67 questions); grouped_entropy has 1/2, 1/4, 1/4 in each of its
   three orders with 1, 2, 4 or 8 messages of each kind, not one of each (189
   questions); shannon_length has every list of four multiples of 0.05 that
   adds up to 1 and falls from at most 0.50, 0.40 and 0.30 (40 questions).
   The weights of the forms are not pinned. *)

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
let numbers values = String.concat " " (List.map string_of_int values)

(* ---- Exact fractions ---- *)

(* A fraction in lowest terms with a positive denominator, so that two equal
   fractions are equal as records. The numbers here are small. *)
type fraction = { top : int; bottom : int }

let rec gcd a b = if b = 0 then abs a else gcd b (a mod b)

let fraction top bottom =
  if bottom = 0 then failwith "division by zero";
  let top, bottom = if bottom < 0 then (-top, -bottom) else (top, bottom) in
  let divisor = gcd top bottom in
  { top = top / divisor; bottom = bottom / divisor }

let whole n = { top = n; bottom = 1 }
let zero = whole 0
let one = whole 1
let half = fraction 1 2
let is_whole a = a.bottom = 1
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom
let worth a = float_of_int a.top /. float_of_int a.bottom
let ( +: ) a b = fraction ((a.top * b.bottom) + (b.top * a.bottom)) (a.bottom * b.bottom)
let ( -: ) a b = fraction ((a.top * b.bottom) - (b.top * a.bottom)) (a.bottom * b.bottom)
let ( *: ) a b = fraction (a.top * b.top) (a.bottom * b.bottom)
let ( /: ) a b = if b.top = 0 then failwith "division by zero" else a *: fraction b.bottom b.top
let sum fractions = List.fold_left ( +: ) zero fractions
let less a b = a.top * b.bottom < b.top * a.bottom
let at_most a b = not (less b a)

(* A `plain` number, the one type of answer this grammar gives. *)
let number = function
  | Rhema_engine.Plain (Rhema_engine.Num n) -> Some (fraction n.Rhema_number.numerator n.Rhema_number.denominator)
  | _ -> None

(* Whether WeBWorK, which grades to one part in a thousand, tells a mistaken
   answer from the right one: it is more than 1% away. A right answer that
   is a whole number is graded more tightly by the engine (no other whole
   number passes), so there a different number is enough, more than 0.2%
   away below 1000. *)
let told_apart right slip =
  let r = worth right and s = worth slip in
  if is_whole right then slip <> right && (Float.abs r >= 1000.0 || Float.abs (s -. r) > 0.002 *. Float.abs r)
  else Float.abs (s -. r) > 0.01 *. Float.abs r

(* ---- Reading a question ---- *)

(* The pattern of a prompt is the whole sentence, with a group wherever a
   number stands. A number is written without a sign and without a leading
   zero; a count of codewords may be 0. A source is one list between its
   backquotes, read piece by piece afterwards. *)
let words = Str.quote
let a_number = "\\([1-9][0-9]*\\)"
let a_count = "\\(0\\|[1-9][0-9]*\\)"
let a_decimal = words "0." ^ "\\([0-9][0-9]\\)"
let a_list = "\\([^`]*\\)"

let fields count pattern text =
  if Str.string_match (Str.regexp pattern) text 0 && Str.match_end () = String.length text then
    List.init count (fun n -> Str.matched_group (n + 1) text)
  else failwith "the wording is not the expected one"

let numbers_of count pattern text = List.map int_of_string (fields count pattern text)

(* The probabilities of a printed list, \frac{1}{2}, \frac{1}{4}, ... *)
let probabilities_of text =
  List.map
    (fun piece ->
      match numbers_of 1 (words "\\frac{1}{" ^ a_number ^ words "}") piece with
      | [ d ] -> fraction 1 d
      | _ -> failwith "a probability was expected")
    (Str.split_delim (Str.regexp_string ", ") text)

(* ---- Information, by the definition ---- *)

(* The information of an event of probability p, in bits, where it is a whole
   number: the number of times 1 is halved to reach p. A probability that is
   not a whole power of 1/2 is passed by, and has none. *)
let information p =
  if p.top <= 0 || less one p then failwith "not a probability";
  let rec go k power = if power = p then Some k else if less power p then None else go (k + 1) (power *: half) in
  go 0 one

let bits p = match information p with Some k -> k | None -> failwith "a probability that is not a whole power of 1/2"

(* The entropy: the sum of p log2(1 / p). *)
let entropy probabilities = sum (List.map (fun p -> p *: whole (bits p)) probabilities)

(* log2(1 / p) rounded up: the smallest whole number l with (1/2)^l <= p. *)
let log_rounded_up p =
  if p.top <= 0 || less one p then failwith "not a probability";
  let rec go l power = if at_most power p then l else go (l + 1) (power *: half) in
  go 0 one

(* log2(1 / p) rounded down: the largest whole number l with (1/2)^l >= p. *)
let log_rounded_down p =
  if p.top <= 0 || less one p then failwith "not a probability";
  let rec go l power = if less (power *: half) p then l else go (l + 1) (power *: half) in
  go 0 one

(* ---- Binary words ---- *)

(* Every binary word of a length, written out. *)
let all_words =
  let known = Hashtbl.create 16 in
  fun length ->
    match Hashtbl.find_opt known length with
    | Some list -> list
    | None ->
        if length < 0 || length > 10 then failwith "a length out of reach";
        let rec go n = if n = 0 then [ "" ] else List.concat_map (fun w -> [ w ^ "0"; w ^ "1" ]) (go (n - 1)) in
        let list = go length in
        Hashtbl.replace known length list;
        list

(* The shortest length that has a word for each of n symbols. *)
let shortest_fixed n =
  let rec go l = if size (all_words l) >= n then l else go (l + 1) in
  go 0

(* The logarithm of n rounded down: the longest length whose words are no
   more than the n symbols. *)
let longest_filled n =
  if n < 1 then failwith "no symbol";
  let rec go l = if size (all_words (l + 1)) > n then l else go (l + 1) in
  go 0

(* ---- Huffman codes ---- *)

let cost weights depths = List.fold_left2 (fun total w d -> total + (w * d)) 0 weights depths

(* Huffman's algorithm, run: the two lightest trees are joined, again and
   again, until one is left. A tree is kept as its weight and its leaves,
   each with its depth. The depths come back in the order of the weights. *)
let huffman_depths weights =
  if size weights < 2 then failwith "a code for fewer than two symbols";
  let rec join trees =
    match List.stable_sort (fun (a, _) (b, _) -> compare a b) trees with
    | [ (_, leaves) ] -> leaves
    | (a, left) :: (b, right) :: rest -> join ((a + b, List.map (fun (i, d) -> (i, d + 1)) (left @ right)) :: rest)
    | [] -> failwith "no tree"
  in
  let leaves = join (List.mapi (fun i w -> ((w : int), [ (i, 0) ])) weights) in
  List.mapi (fun i _ -> List.assoc i leaves) weights

(* The least cost over all binary trees, by brute force: a tree is made by
   joining two of the trees at hand, so every two are tried at every step,
   and a join costs the weight of the tree it makes. *)
let least_cost =
  let known : (int list, int) Hashtbl.t = Hashtbl.create 1024 in
  let rec least weights =
    match weights with
    | [] -> failwith "no tree"
    | [ _ ] -> 0
    | _ -> (
        match Hashtbl.find_opt known weights with
        | Some best -> best
        | None ->
            let n = size weights and best = ref max_int in
            for i = 0 to n - 2 do
              for j = i + 1 to n - 1 do
                let joined = List.nth weights i + List.nth weights j in
                let rest = List.filteri (fun k _ -> k <> i && k <> j) weights in
                best := min !best (joined + least (List.sort compare (joined :: rest)))
              done
            done;
            Hashtbl.replace known weights !best;
            !best)
  in
  fun weights -> least (List.sort compare weights)

(* The depths of the leaves of every binary tree of a number of leaves,
   sorted: the shapes a code can have. *)
let rec shapes leaves =
  if leaves = 1 then [ [ 0 ] ]
  else
    List.sort_uniq compare
      (List.concat_map
         (fun left ->
           List.concat_map
             (fun l -> List.map (fun r -> List.sort compare (List.map succ (l @ r))) (shapes (leaves - left)))
             (shapes left))
         (range 1 (leaves - 1)))

let rec permutations = function
  | [] -> [ [] ]
  | list ->
      List.concat_map
        (fun i -> List.map (fun rest -> List.nth list i :: rest) (permutations (List.filteri (fun k _ -> k <> i) list)))
        (range 0 (size list - 1))

(* The least number of bits a shape takes, its lengths handed out to the
   symbols in every way. *)
let least_of_shape weights lengths =
  List.fold_left (fun best order -> min best (cost weights order)) max_int (permutations lengths)

(* The most frequent symbol is split off at each step, whatever the
   frequencies are: one bit tells it from all the rest, and the last two
   symbols share the last length. *)
let split_off_cost weights =
  let rec go depth = function
    | [] | [ _ ] -> failwith "a code for fewer than two symbols"
    | [ a; b ] -> (a + b) * depth
    | most :: rest -> (most * depth) + go (depth + 1) rest
  in
  go 1 (List.sort (fun a b -> compare b a) weights)

(* A list turned round to the right by a number of places. *)
let turned places list =
  let n = size list in
  List.init n (fun i -> List.nth list ((i - places + n) mod n))

(* ---- Prefix codes ---- *)

(* Whether a word begins with another (or is it). *)
let is_prefix short long = String.length short <= String.length long && String.sub long 0 (String.length short) = short

(* No word of a prefix code begins with another, and no two are the same. *)
let is_prefix_code code =
  let placed = List.mapi (fun i w -> (i, w)) code in
  List.for_all (fun (i, a) -> List.for_all (fun (j, b) -> i = j || not (is_prefix a b)) placed) placed

(* Every way of taking a number of the items of a list. *)
let rec choose count list =
  if count = 0 then [ [] ]
  else
    match list with
    | [] -> []
    | x :: rest -> List.map (fun taken -> x :: taken) (choose (count - 1) rest) @ choose count rest

(* Every prefix code with the given numbers of codewords of lengths 1, 2,
   ...: the words of a length are taken, in every way, from those that do
   not begin with a codeword already taken. *)
let prefix_codes counts =
  let rec go length counts code =
    match counts with
    | [] -> [ code ]
    | n :: rest ->
        let open_words = List.filter (fun w -> not (List.exists (fun c -> is_prefix c w) code)) (all_words length) in
        List.concat_map (fun taken -> go (length + 1) rest (code @ taken)) (choose n open_words)
  in
  go 1 counts []

(* The room of the prefix codes with given numbers of codewords of lengths 1
   to 4: none if there is no such code; otherwise the number of words of
   length 4 that can still be added (the same for every code), and the
   number of words of length 4 that are not codewords. *)
let room =
  let known = Hashtbl.create 128 in
  fun counts ->
    match Hashtbl.find_opt known counts with
    | Some result -> result
    | None ->
        if size counts <> 4 then failwith "the lengths are 1 to 4";
        let free code = List.filter (fun w -> not (List.exists (fun c -> is_prefix c w) code)) (all_words 4) in
        let result =
          match prefix_codes counts with
          | [] -> None
          | first :: _ as codes ->
              let rooms = List.map (fun code -> size (free code)) codes in
              let most = List.fold_left max 0 rooms and least = List.fold_left min max_int rooms in
              if most <> least then failwith "the room depends on the code";
              if not (is_prefix_code first) then failwith "a code that is not a prefix code";
              (* all the free words can be added at once *)
              if not (is_prefix_code (first @ free first)) then failwith "the code filled up is not a prefix code";
              Some (most, size (List.filter (fun w -> not (List.mem w first)) (all_words 4)))
        in
        Hashtbl.replace known counts result;
        result

(* ---- Sources ---- *)

let common_bottom probabilities = List.fold_left (fun l p -> l * p.bottom / gcd l p.bottom) 1 probabilities

(* A source as it is read from a prompt: its probabilities add up to 1 and
   go down along the list. *)
let source_of text =
  let probabilities = probabilities_of text in
  if sum probabilities <> one then failwith "the probabilities do not add up to 1";
  let rec falling = function a :: (b :: _ as rest) -> at_most b a && falling rest | _ -> true in
  if not (falling probabilities) then failwith "the probabilities do not go down along the list";
  probabilities

let bottoms probabilities = numbers (List.map (fun p -> p.bottom) probabilities)

(* The mean length of a Huffman code for a source: the algorithm is run on
   the probabilities over their common denominator, and the result is no
   worse than any other tree. *)
let huffman_mean probabilities =
  let common = common_bottom probabilities in
  let weights = List.map (fun p -> p.top * (common / p.bottom)) probabilities in
  let total = cost weights (huffman_depths weights) in
  if total <> least_cost weights then failwith "Huffman's algorithm does not give the least mean length";
  fraction total common

(* Every source the grammar offers: a falling list of 3 to 9 probabilities
   out of 1/2, 1/4, 1/8 and 1/16 that adds up to 1. *)
let sources =
  List.concat_map
    (fun halves ->
      List.concat_map
        (fun quarters ->
          List.concat_map
            (fun eighths ->
              List.filter_map
                (fun sixteenths ->
                  let copies count bottom = List.init count (fun _ -> fraction 1 bottom) in
                  let list = copies halves 2 @ copies quarters 4 @ copies eighths 8 @ copies sixteenths 16 in
                  if size list >= 3 && size list <= 9 && sum list = one then Some list else None)
                (range 0 9))
            (range 0 9))
        (range 0 9))
    (range 0 9)

(* ---- What each form was asked with ---- *)

let asked : (string * string, unit) Hashtbl.t = Hashtbl.create 4096
let note label what = Hashtbl.replace asked (label, what) ()

(* Every choice the grammar offers, form by form. *)
let offered =
  let powers = [ 2; 4; 8; 16; 32; 64 ] in
  let falling_frequencies =
    List.concat_map
      (fun fourth ->
        List.concat_map
          (fun up3 ->
            List.concat_map
              (fun up2 ->
                List.map
                  (fun up1 ->
                    let third = fourth + up3 in
                    let second = third + up2 in
                    [ second + up1; second; third; fourth ])
                  (range 0 4))
              (range 0 3))
          (range 0 3))
      (range 2 8)
  in
  let shares =
    List.concat_map
      (fun w1 ->
        List.concat_map
          (fun w2 ->
            List.filter_map
              (fun w3 ->
                let w4 = 20 - w1 - w2 - w3 in
                if w1 >= w2 && w2 >= w3 && w3 >= w4 && w4 >= 1 then
                  Some (String.concat " " (List.map (fun w -> Printf.sprintf "%02d" (5 * w)) [ w1; w2; w3; w4 ]))
                else None)
              (range 1 6))
          (range 1 8))
      (range 1 10)
  in
  [ ( "joint_information",
      List.concat_map (fun a -> List.filter_map (fun b -> if a = 4 && b = 4 then None else Some (numbers [ a; b ])) powers) powers
    );
    ("fixed_length", List.filter_map (fun n -> if List.mem n powers then None else Some (string_of_int n)) (range 3 127));
    ("entropy", List.map bottoms sources);
    ("huffman_bits", List.map numbers falling_frequencies);
    ("huffman_bits: turn", List.map string_of_int (range 0 3));
    ("huffman_bits: the better tree", [ "skewed"; "balanced"; "either" ]);
    ( "prefix_room",
      List.concat_map
        (fun n1 ->
          List.concat_map
            (fun n2 ->
              List.concat_map
                (fun n3 ->
                  List.filter_map
                    (fun n4 ->
                      if n1 + n2 + n3 >= 1 && room [ n1; n2; n3; n4 ] <> None then Some (numbers [ n1; n2; n3; n4 ]) else None)
                    (range 0 3))
                (range 0 3))
            (range 0 2))
        (range 0 1) );
    ( "grouped_entropy",
      List.concat_map
        (fun kinds ->
          List.concat_map
            (fun a ->
              List.concat_map
                (fun b ->
                  List.filter_map
                    (fun c -> if a = 1 && b = 1 && c = 1 then None else Some (numbers (kinds @ [ a; b; c ])))
                    [ 1; 2; 4; 8 ])
                [ 1; 2; 4; 8 ])
            [ 1; 2; 4; 8 ])
        [ [ 2; 4; 4 ]; [ 4; 2; 4 ]; [ 4; 4; 2 ] ] );
    ("shannon_length", shares);
    ( "huffman_saving",
      List.filter_map
        (fun source -> if less (huffman_mean source) (whole (shortest_fixed (size source))) then Some (bottoms source) else None)
        sources ) ]

(* ---- The answer of each form, found again ---- *)

(* The right answer of a question, and the answer of each mistake its form is
   open to, with whether that mistake is to come to the right answer there,
   all found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let p = q.Rhema_engine.prompt in
  let k = kind q in
  match k with
  | "joint_information" -> (
      match
        numbers_of 2
          (words "Two independent events have the probabilities [`\\frac{1}{" ^ a_number ^ words "}`] and [`\\frac{1}{"
         ^ a_number ^ words "}`]. How many bits of information are gained on learning that both have happened?")
          p
      with
      | [ d1; d2 ] ->
          let first = fraction 1 d1 and second = fraction 1 d2 in
          (* the events are independent: both happen with the product of the
             probabilities *)
          let both = first *: second in
          note k (numbers [ d1; d2 ]);
          (whole (bits both), [ ("informations_multiplied", whole (bits first * bits second), false) ])
      | _ -> failwith "two numbers were expected")
  | "fixed_length" -> (
      match
        numbers_of 1
          (words "Each of [`" ^ a_number
          ^ words
              "`] different symbols is to have a binary codeword, and all the codewords are to have the same length. What \
               is the smallest length that will do?")
          p
      with
      | [ n ] ->
          if information (fraction 1 n) <> None then failwith "the number of symbols is a power of 2";
          note k (string_of_int n);
          (whole (shortest_fixed n), [ ("rounded_down", whole (longest_filled n), false) ])
      | _ -> failwith "a number was expected")
  | "entropy" -> (
      match
        fields 1
          (words "The symbols of a source have the probabilities [`" ^ a_list
          ^ words "`]. Find the entropy of the source, in bits per symbol.")
          p
      with
      | [ list ] ->
          let source = source_of list in
          let informations = List.map bits source in
          let averaged = fraction (List.fold_left ( + ) 0 informations) (size source) in
          let equally_likely = List.for_all (fun probability -> probability = List.hd source) source in
          note k (bottoms source);
          (entropy source, [ ("informations_averaged", averaged, equally_likely) ])
      | _ -> failwith "a list was expected")
  | "huffman_bits" -> (
      match
        numbers_of 4
          (words "In a message the symbols [`A`], [`B`], [`C`] and [`D`] occur [`" ^ a_number ^ words "`], [`" ^ a_number
         ^ words "`], [`" ^ a_number ^ words "`] and [`" ^ a_number
          ^ words "`] times. The message is written with a Huffman code for these frequencies. How many bits does it take?")
          p
      with
      | [ _; _; _; _ ] as frequencies -> (
          let taken = cost frequencies (huffman_depths frequencies) in
          if taken <> least_cost frequencies then failwith "Huffman's algorithm does not give the fewest bits";
          let skewed = least_of_shape frequencies [ 1; 2; 3; 3 ] and balanced = least_of_shape frequencies [ 2; 2; 2; 2 ] in
          if taken <> min skewed balanced then failwith "neither of the two shapes takes the bits of the Huffman code";
          let split_off = split_off_cost frequencies in
          if split_off <> skewed then failwith "splitting off the most frequent symbol is not the best skewed tree";
          note "huffman_bits: the better tree"
            (if skewed < balanced then "skewed" else if balanced < skewed then "balanced" else "either");
          match List.sort (fun a b -> compare b a) frequencies with
          | [ first; _; third; fourth ] as falling ->
              note k (numbers falling);
              (match List.filter (fun places -> turned places falling = frequencies) (range 0 3) with
              | [] -> failwith "the frequencies are not in falling order, turned round"
              (* frequencies that are not all different can be turned round
                 in more than one way to the same list *)
              | [ places ] -> note "huffman_bits: turn" (string_of_int places)
              | _ -> ());
              (* the promises of the comment: where the two rarest symbols are
                 together as frequent as the most frequent one, both trees
                 take the same number of bits, and nowhere else; the skewed
                 tree is a Huffman tree exactly when the two are together no
                 more frequent than the most frequent one *)
              if (third + fourth = first) <> (skewed = balanced) then
                failwith "the two trees do not tie exactly where the two rarest symbols weigh what the most frequent does";
              (whole taken, [ ("always_skewed", whole split_off, third + fourth <= first) ])
          | _ -> failwith "four numbers were expected")
      | _ -> failwith "four numbers were expected")
  | "prefix_room" -> (
      match
        fields 5
          (words "A binary prefix code has [`" ^ a_count ^ words "`] " ^ "\\(codewords?\\)" ^ words " of length [`1`], [`"
         ^ a_count ^ words "`] of length [`2`], [`" ^ a_count ^ words "`] of length [`3`] and [`" ^ a_count
          ^ words
              "`] of length [`4`]. How many more codewords of length [`4`] can it be given, at most, and still be a prefix \
               code?")
          p
      with
      | [ n1; noun; n2; n3; n4 ] -> (
          let counts = List.map int_of_string [ n1; n2; n3; n4 ] in
          if noun <> (if n1 = "1" then "codeword" else "codewords") then failwith "the noun does not agree with its number";
          match room counts with
          | None -> failwith "there is no prefix code with these numbers of codewords"
          | Some (free, not_codewords) ->
              note k (numbers counts);
              (whole free, [ ("prefixes_forgotten", whole not_codewords, false) ]))
      | _ -> failwith "four numbers and a noun were expected")
  | "grouped_entropy" -> (
      match
        numbers_of 6
          (words "A message is of kind [`A`], [`B`] or [`C`], with the probabilities [`\\frac{1}{" ^ a_number
         ^ words "}`], [`\\frac{1}{" ^ a_number ^ words "}`] and [`\\frac{1}{" ^ a_number
          ^ words "}`]. The numbers of different messages of the three kinds are [`"
          ^ a_number ^ words "`], [`" ^ a_number ^ words "`] and [`" ^ a_number
          ^ words "`], in that order, and the messages of one kind are equally likely. Find the entropy of the message, in bits.")
          p
      with
      | [ d1; d2; d3; m1; m2; m3 ] ->
          let kinds = [ (fraction 1 d1, m1); (fraction 1 d2, m2); (fraction 1 d3, m3) ] in
          if sum (List.map fst kinds) <> one then failwith "the probabilities of the kinds do not add up to 1";
          (* every message, with its probability *)
          let messages = List.concat_map (fun (kind, count) -> List.init count (fun _ -> kind /: whole count)) kinds in
          if sum messages <> one then failwith "the probabilities of the messages do not add up to 1";
          let all = entropy messages in
          (* the entropy of the kind, and the mean of the entropies of the
             messages of each kind *)
          let first_choice = entropy (List.map fst kinds) in
          if first_choice <> fraction 3 2 then failwith "the entropy of the kind is not 3/2";
          let within (_, count) = entropy (List.init count (fun _ -> fraction 1 count)) in
          let second_alone = sum (List.map (fun ((kind, _) as group) -> kind *: within group) kinds) in
          if all <> first_choice +: second_alone then failwith "the entropy is not that of the two choices together";
          note k (numbers [ d1; d2; d3; m1; m2; m3 ]);
          (all, [ ("choice_left_out", second_alone, false) ])
      | _ -> failwith "six numbers were expected")
  | "shannon_length" -> (
      match
        fields 4
          (words
             "A Shannon code gives a symbol of probability [`p`] a codeword of [`\\log_2 \\frac{1}{p}`] bits, rounded up to \
              a whole number. Four symbols have the probabilities [`"
          ^ a_decimal ^ words "`], [`" ^ a_decimal ^ words "`], [`" ^ a_decimal ^ words "`] and [`" ^ a_decimal
          ^ words "`]. Find the mean length of a codeword, in bits per symbol.")
          p
      with
      | [ _; _; _; _ ] as decimals ->
          let source = List.map (fun places -> fraction (int_of_string places) 100) decimals in
          if sum source <> one then failwith "the probabilities do not add up to 1";
          let mean length = sum (List.map (fun probability -> probability *: whole (length probability)) source) in
          let all_whole = List.for_all (fun probability -> information probability <> None) source in
          note k (String.concat " " decimals);
          (mean log_rounded_up, [ ("rounded_down", mean log_rounded_down, all_whole) ])
      | _ -> failwith "four decimals were expected")
  | "huffman_saving" -> (
      match
        fields 1
          (words "The symbols of a source have the probabilities [`" ^ a_list
          ^ words
              "`]. How many bits per symbol does a Huffman code save, on average, over the shortest code whose codewords \
               all have the same length?")
          p
      with
      | [ list ] ->
          let source = source_of list in
          let symbols = size source in
          let mean = huffman_mean source in
          (* the promise of the comment: with powers of 1/2 a Huffman code
             has the mean length of the entropy *)
          if mean <> entropy source then failwith "the Huffman code does not have the mean length of the entropy";
          let fixed = whole (shortest_fixed symbols) and down = whole (longest_filled symbols) in
          if not (less mean fixed) then failwith "the Huffman code saves nothing";
          note k (bottoms source);
          (fixed -: mean, [ ("rounded_down", down -: mean, information (fraction 1 symbols) <> None) ])
      | _ -> failwith "a list was expected")
  | k -> failwith ("unknown kind " ^ k)

(* ---- The working of this file, tried on examples ---- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  expect "fractions" (fraction 6 (-8) = fraction (-3) 4 && (half +: fraction 1 3) -: fraction 5 6 = zero);
  expect "fractions compared" (less (fraction 1 3) half && at_most half half && not (less half (fraction 1 3)));
  expect "the information of 1/8" (information (fraction 1 8) = Some 3 && information one = Some 0);
  expect "no whole information" (information (fraction 1 3) = None && information (fraction 3 8) = None);
  expect "a probability above 1 is refused" (refused (fun () -> information (whole 2)));
  expect "a fair coin and a fair die of four sides"
    (entropy [ half; half ] = one && entropy (List.init 4 (fun _ -> fraction 1 4)) = whole 2);
  expect "an entropy that is a fraction" (entropy [ half; fraction 1 4; fraction 1 4 ] = fraction 3 2);
  expect "rounding at a power of 2"
    (log_rounded_up (fraction 1 4) = 2 && log_rounded_down (fraction 1 4) = 2 && log_rounded_up half = 1
    && log_rounded_down half = 1);
  expect "rounding between powers of 2"
    (log_rounded_up (fraction 3 10) = 2 && log_rounded_down (fraction 3 10) = 1 && log_rounded_up (fraction 1 20) = 5
    && log_rounded_down (fraction 1 20) = 4);
  (* the promise of the grammar's comment: log2(20 / w) is whole for w = 5
     and w = 10 only *)
  expect "the twentieths that are powers of 1/2"
    (List.filter (fun w -> information (fraction w 20) <> None) (range 1 10) = [ 5; 10 ]);
  expect "fixed lengths"
    (List.map shortest_fixed [ 1; 2; 3; 4; 5; 8; 9; 127 ] = [ 0; 1; 2; 2; 3; 3; 4; 7 ]
    && List.map longest_filled [ 1; 2; 3; 4; 5; 8; 9; 127 ] = [ 0; 1; 1; 2; 2; 3; 3; 6 ]);
  (* a textbook example: 224 bits *)
  let textbook = [ 5; 9; 12; 13; 16; 45 ] in
  expect "Huffman's algorithm"
    (huffman_depths textbook = [ 4; 4; 3; 3; 3; 1 ] && cost textbook (huffman_depths textbook) = 224);
  expect "every tree tried" (least_cost textbook = 224 && least_cost [ 1; 1 ] = 2 && least_cost [ 7 ] = 0);
  expect "the shapes of four leaves" (shapes 4 = [ [ 1; 2; 3; 3 ]; [ 2; 2; 2; 2 ] ] && shapes 3 = [ [ 1; 2; 2 ] ]);
  expect "the shapes handed out"
    (least_of_shape [ 1; 2; 3; 10 ] [ 1; 2; 3; 3 ] = 25 && least_of_shape [ 1; 2; 3; 10 ] [ 2; 2; 2; 2 ] = 32);
  expect "the most frequent split off" (split_off_cost [ 3; 10; 1; 2 ] = 25 && split_off_cost [ 5; 5; 5; 5 ] = 45);
  expect "turned round"
    (turned 1 [ 4; 3; 2; 1 ] = [ 1; 4; 3; 2 ] && turned 3 [ 4; 3; 2; 1 ] = [ 3; 2; 1; 4 ] && turned 0 [ 4; 3 ] = [ 4; 3 ]);
  expect "prefixes" (is_prefix "01" "011" && is_prefix "01" "01" && (not (is_prefix "011" "01")) && not (is_prefix "10" "011"));
  expect "prefix codes"
    (is_prefix_code [ "0"; "10"; "110" ] && (not (is_prefix_code [ "0"; "01" ])) && not (is_prefix_code [ "1"; "1" ]));
  expect "ways of taking" (size (choose 2 [ 1; 2; 3; 4 ]) = 6 && choose 3 [ 1; 2 ] = [] && choose 0 [ 1 ] = [ [] ]);
  expect "the prefix codes of some lengths"
    (size (prefix_codes [ 1; 0; 0; 0 ]) = 2 && size (prefix_codes [ 1; 1; 0; 0 ]) = 4 && prefix_codes [ 1; 2; 1; 0 ] = []
    && size (prefix_codes [ 0; 4; 0; 0 ]) = 1);
  expect "room"
    (room [ 1; 0; 0; 0 ] = Some (8, 16) && room [ 1; 1; 1; 1 ] = Some (1, 15) && room [ 1; 2; 0; 1 ] = None
    && room [ 0; 0; 0; 3 ] = Some (13, 13));
  (* a codeword of length l rules out 2^(4 - l) of the 16 words of length 4 *)
  expect "what one codeword rules out"
    (List.map
       (fun counts -> Option.map fst (room counts))
       [ [ 1; 0; 0; 0 ]; [ 0; 1; 0; 0 ]; [ 0; 0; 1; 0 ]; [ 0; 0; 0; 1 ]; [ 0; 0; 0; 0 ] ]
    = [ Some 8; Some 12; Some 14; Some 15; Some 16 ]);
  expect "a source is read" (source_of "\\frac{1}{2}, \\frac{1}{4}, \\frac{1}{4}" = [ half; fraction 1 4; fraction 1 4 ]);
  List.iter
    (fun text -> expect ("this source should be refused: " ^ text) (refused (fun () -> source_of text)))
    [ "\\frac{1}{2}, \\frac{1}{4}"; "\\frac{1}{4}, \\frac{1}{2}, \\frac{1}{4}"; "\\frac{1}{2},\\frac{1}{2}";
      "\\frac{2}{4}, \\frac{1}{2}"; "\\frac{1}{02}, \\frac{1}{2}"; "" ];
  expect "the mean length of a Huffman code"
    (huffman_mean [ half; fraction 1 4; fraction 1 4 ] = fraction 3 2
    && huffman_mean (List.init 3 (fun _ -> fraction 1 3)) = fraction 5 3);
  (* the sources: 22 of them, of 3 to 9 symbols, and a Huffman code saves
     nothing on two of them alone, the four symbols of 1/4 and the eight of
     1/8 *)
  expect "the sources" (size sources = 22 && size (List.sort_uniq compare sources) = 22);
  expect "the sizes of the sources" (List.sort_uniq compare (List.map size sources) = range 3 9);
  expect "the sources a Huffman code saves on"
    (List.filter (fun source -> not (List.mem (bottoms source) (List.assoc "huffman_saving" offered))) sources
    = [ List.init 8 (fun _ -> fraction 1 8); List.init 4 (fun _ -> fraction 1 4) ]);
  (* what WeBWorK tells apart *)
  expect "1% away is not enough" (not (told_apart (fraction 201 2) (fraction 203 2)));
  expect "more than 1% away is" (told_apart (fraction 5 2) (fraction 13 5));
  expect "a whole answer and another number" (told_apart (whole 100) (fraction 201 2));
  expect "a whole answer and a number too near" (not (told_apart (whole 100) (fraction 1001 10)));
  expect "a whole answer and itself" (not (told_apart (whole 2000) (whole 2000)));
  expect "nothing and something" (told_apart zero (whole 16))

let questions_at cost = if cost = 1 then 12000 else if cost = 2 then 40000 else 20000

let () =
  trials ();
  let base = load_file "information_theory.rhm" in
  (* each form with its price and what the denominator of its answer divides *)
  let forms =
    [ ("joint_information", 1, 1); ("fixed_length", 1, 1); ("entropy", 2, 8); ("huffman_bits", 2, 1); ("prefix_room", 2, 1);
      ("grouped_entropy", 3, 4); ("shannon_length", 3, 20); ("huffman_saving", 3, 8) ]
  in
  let prices = List.map (fun (k, price, _) -> (k, price)) forms in
  (* the description of each mistake, word for word *)
  let described =
    [ ("informations_multiplied", "multiplies the informations of the two events, where those of independent events add");
      ("rounded_down", "rounds the logarithm down, where a codeword needs it rounded up");
      ( "informations_averaged",
        "averages the informations of the symbols as they stand, without weighting each by its probability" );
      ( "always_skewed",
        "splits off the most frequent symbol each time, to lengths 1, 2, 3 and 3, whatever the frequencies are" );
      ( "prefixes_forgotten",
        "counts the words of that length not yet used, without removing those that begin with a shorter codeword" );
      ("choice_left_out", "leaves out the entropy of the first choice, and averages the entropies of the second alone") ]
  in
  let seen = Hashtbl.create 16 and made = Hashtbl.create 16 and harmless = Hashtbl.create 16 in
  (* a budget below the lowest or above the highest is refused *)
  List.iter
    (fun cost ->
      match Rhema_check.with_initial base "cost" cost with
      | Error _ -> ()
      | Ok spec ->
          for seed = 0 to 19 do
            Random.init seed;
            match Rhema_engine.generate spec with
            | exception Rhema_engine.Generation_error _ -> ()
            | q -> fail (Printf.sprintf "budget %d gave a question: %s" cost q.Rhema_engine.prompt)
          done)
    [ -1; 0; 4; 5; 6; 9 ];
  (* the grammar as it is written, with the budget it sets itself, gives a
     question of price 2 *)
  for seed = 0 to 199 do
    Random.init seed;
    match Rhema_engine.generate base with
    | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "the grammar's own budget, seed %d: %s" seed m)
    | q ->
        if List.assoc_opt (kind q) prices <> Some 2 || Rhema_engine.consumption q.Rhema_engine.tree "cost" <> 2 then
          fail (Printf.sprintf "the grammar's own budget gave %s, not a question of price 2" (kind q))
  done;
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at cost - 1 do
      Random.init (seed + (100000 * cost));
      match Rhema_engine.generate spec with
      | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "cost %d seed %d: %s" cost seed m)
      | q -> (
          let k = kind q and p = q.Rhema_engine.prompt in
          Hashtbl.replace seen k ();
          if List.assoc_opt k prices <> Some cost then fail (Printf.sprintf "%s at cost %d" k cost);
          if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
          if q.Rhema_engine.context <> "Numeric" then fail (Printf.sprintf "%s in context %s" k q.Rhema_engine.context);
          match (number q.Rhema_engine.answer, q.Rhema_engine.answers) with
          | None, _ | _, ([] | _ :: _ :: _) ->
              fail (Printf.sprintf "%s: one plain number was expected as the answer of %S" k p)
          | Some got, [ only ] -> (
              if number only <> Some got then fail (Printf.sprintf "%s: the answer is not the one blank's, for %S" k p);
              (match List.find_opt (fun (form, _, _) -> form = k) forms with
              | Some (_, _, divided) ->
                  if divided mod got.bottom <> 0 then
                    fail (Printf.sprintf "%s: the answer %s is not a number of the expected form, for %S" k (show got) p)
              | None -> ());
              match expected q with
              | exception e -> fail (Printf.sprintf "%s: %s for %S" k (Printexc.to_string e) p)
              | want, slips ->
                  if got <> want then fail (Printf.sprintf "%s: answer %s, recomputed %s, for %S" k (show got) (show want) p);
                  List.iter
                    (fun (name, slip, coincides) ->
                      (* a mistake comes to the right answer where it should,
                         and only there *)
                      if (slip = want) <> coincides then
                        fail
                          (Printf.sprintf "%s: %s gives %s and the right answer is %s, for %S" k name (show slip) (show want) p);
                      if slip = want then Hashtbl.replace harmless (name, k) ()
                      else if
                        (* a marker with a tolerance of one part in a thousand
                           must not take the mistake for the answer *)
                        not (told_apart want slip)
                      then
                        fail
                          (Printf.sprintf "%s: %s gives %s, too close to the answer %s, for %S" k name (show slip) (show want) p))
                    slips;
                  (* a mistake whose working leaves the answer as it is
                     concerns no question *)
                  let slips = List.filter_map (fun (name, slip, _) -> if slip = want then None else Some (name, slip)) slips in
                  let listed = q.Rhema_engine.mistakes in
                  let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) listed in
                  if names <> List.map fst slips then
                    fail
                      (Printf.sprintf "%s: the mistakes listed are [%s], not [%s], for %S" k (String.concat ", " names)
                         (String.concat ", " (List.map fst slips))
                         p);
                  List.iter
                    (fun (m : Rhema_engine.mistaken) ->
                      Hashtbl.replace made (m.mistake, k) ();
                      (* each mistake is described as itself, not as another *)
                      (match List.assoc_opt m.mistake described with
                      | Some text ->
                          if m.description <> text then fail (Printf.sprintf "%s is described as %S" m.mistake m.description)
                      | None -> fail ("an unknown mistake is listed: " ^ m.mistake));
                      match (m.mistaken_answers, List.assoc_opt m.mistake slips) with
                      | Some [ value ], Some slip -> (
                          match number value with
                          | Some wrong ->
                              if wrong <> slip then
                                fail
                                  (Printf.sprintf "%s: %s gives %s, recomputed %s, for %S" k m.mistake (show wrong) (show slip) p);
                              if wrong = got then fail (Printf.sprintf "%s: %s gives the right answer, for %S" k m.mistake p)
                          | None -> fail (Printf.sprintf "%s: %s does not give a plain number, for %S" k m.mistake p))
                      | _, None -> ()
                      | _, Some _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                    listed))
    done
  done;
  List.iter (fun (k, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) prices;
  Hashtbl.iter (fun k () -> if not (List.mem_assoc k prices) then fail ("a kind the header does not list: " ^ k)) seen;
  (* each mistake is listed on each of its forms *)
  List.iter
    (fun (mistake, k) ->
      if not (Hashtbl.mem made (mistake, k)) then fail (Printf.sprintf "%s never listed on %s" mistake k))
    [ ("informations_multiplied", "joint_information"); ("rounded_down", "fixed_length"); ("informations_averaged", "entropy");
      ("always_skewed", "huffman_bits"); ("prefixes_forgotten", "prefix_room"); ("choice_left_out", "grouped_entropy");
      ("rounded_down", "shannon_length"); ("rounded_down", "huffman_saving") ];
  (* the questions where a mistake comes to the right answer are asked too *)
  List.iter
    (fun (mistake, k) ->
      if not (Hashtbl.mem harmless (mistake, k)) then fail (Printf.sprintf "%s never comes to the right answer on %s" mistake k))
    [ ("informations_averaged", "entropy"); ("always_skewed", "huffman_bits"); ("rounded_down", "shannon_length");
      ("rounded_down", "huffman_saving") ];
  (* every choice the grammar offers came up, and nothing else *)
  List.iter
    (fun (label, choices) ->
      List.iter
        (fun what -> if not (Hashtbl.mem asked (label, what)) then fail (label ^ ": never asked with " ^ what))
        choices)
    offered;
  let offered_set = Hashtbl.create 4096 in
  List.iter (fun (label, choices) -> List.iter (fun what -> Hashtbl.replace offered_set (label, what) ()) choices) offered;
  Hashtbl.iter
    (fun (label, what) () ->
      if not (List.mem_assoc label offered) then fail ("nothing is known of what is offered for " ^ label)
      else if not (Hashtbl.mem offered_set (label, what)) then fail (label ^ ": asked with " ^ what))
    asked;
  if !failures = 0 then print_endline "Rhema information_theory tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d information_theory test(s) failed." !failures);
    exit 1
  end
