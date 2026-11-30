(* Independent checks for coding_theory.rhm. Every question is matched against
   the whole sentence of its form, the binary words, the digits and the
   numbers are read back from it as they are printed, and the answer is found
   again on the words themselves, character by character, never with the bit
   arithmetic, the binomial coefficients or the remainders the grammar uses:

   hamming_distance  the two words of 8 bits are laid side by side and the
                     places where their characters differ are counted. The
                     distance is not 0 and is not the number of places where
                     they agree (so not 4).
   parity_bit        each of the bits 0 and 1 is written after the word and
                     the 1s of the nine characters are counted; exactly one
                     of the two makes their number even.
   errors_detected,  for the minimum distance d printed, every number s from
   errors_corrected  0 to d is tried in the defining property (s errors are
                     detected exactly when s + 1 <= d, t corrected exactly
                     when 2 t + 1 <= d) and the largest that holds is taken.
                     The same two numbers are then found by an actual search
                     on a code of that minimum distance, the two words of d
                     0s and of d 1s (its distance is measured, not assumed):
                     over every word of length d as the word received, s
                     errors are detected when no word at a distance of 1 to
                     s from a codeword is a codeword, and t are corrected
                     when every word within t of a codeword is nearer to it
                     than to any other. The two ways must agree.
   minimum_distance  the three words of 8 bits are different, every pair of
                     them is compared character by character, and the
                     smallest of the three distances is taken.
   isbn_check_digit  each of the ten digits 0 to 9 is written after the nine
                     printed ones and tried in the printed rule, d1 + 2 d2 +
                     ... + 10 d10 divisible by 11; exactly one must fit (so
                     no ISBN that ends in X is asked).
   words_nearby      every binary word of the printed length is written out
                     (up to 32768 of them) and those within the printed
                     distance of one given word are counted.
   sphere_bound      the words of the printed length are written out, those
                     within the printed number of errors of one given word
                     are counted, and the number of all words is divided by
                     that count with integer division. The text says "error"
                     for one and "errors" for two.
   hamming_position  each of the 7 bits of the received word is changed in
                     turn and the word is tried in the printed rule (the
                     position numbers of its 1s are written in binary and
                     their digits added column by column; every column must
                     be even); exactly one change must give a codeword, and
                     its place counted from the left is the answer.
   linear_minimum    the sum u + v is made character by character, the four
                     words 00000000, u, v and u + v are checked to be
                     different (so u and v differ and neither is 0), every
                     pair of the four is compared, and the smallest of the
                     six distances is taken.

   The mistakes are found again from what their descriptions say the student
   does. agreements_counted counts the places where the characters of the
   two words are the same. odd_parity tries the two bits again and keeps the
   one that makes the number of 1s odd. detect_correct_swapped gives the
   number of errors corrected where the number detected is asked and the
   other way round, both from the search above (and the first is checked to
   be half of the second, rounded down, as the description says).
   first_pair_only gives the distance between the first two codewords.
   weights_ignored tries the ten digits in the plain sum of the ten digits,
   which must be divisible by 11; at most one fits, and where none does (the
   plain sum would want a 10, which is no digit) the mistake gives no answer
   and is not listed.
   centre_left_out counts the words near the given word without that word:
   that count is the answer for the words nearby, and the divisor for the
   sphere-packing bound. counted_from_right counts the place of the wrong
   bit from the right-hand end of the word. sum_left_out takes the smaller
   of the weights (the numbers of 1s) of u and v, the two given words, and
   leaves u + v out. A mistake whose working leaves the answer as it is concerns no
   question, by the rules of the language, so a question lists exactly the
   mistakes of its form whose value found here differs from the right answer;
   only first_pair_only (the first pair is the nearest), weights_ignored,
   centre_left_out on the sphere-packing bound (the two quotients round down
   to the same number), counted_from_right (the middle position) and
   sum_left_out can come to the right answer, and every other mistake must
   differ from it; the questions where those five do are asked as well, and
   must come up, as must an ISBN whose plain sum fits no digit. Each mistake
   must be listed on its form somewhere, and is described as itself, word
   for word as the grammar declares it.

   Every kind must come up at its price and at no other, the budget must be
   spent, the grammar's own budget must give a question of price 2, a budget
   outside 1 to 3 must give no question, and every answer must be one whole
   number. What each form is asked with is pinned as well: every choice must
   come up, and nothing else. For the forms with two or three words of 8
   bits, whose questions are too many to wait for each of them, what is
   pinned is each word by its place (all 256, or the 255 that are not 0 for
   a linear code), the answers the form can have and the distance of each
   pair of the three codewords, or the number of 1s of u + v, from 1 to 8;
   for an ISBN, each of its nine digits by its place, the tenth digit and the
   digit the plain sum gives, or that it gives none. The sphere-packing
   bound is asked for every length from 5 to 12 with 1 or 2 errors. The received words of the Hamming code are all the 112 words of
   length 7 that are not codewords. The weights of the forms are not pinned.

   Every answer is a whole number, which the engine writes so that no other
   whole number passes for it; a mistaken answer is therefore to be another
   number and, where the right one is below 1000, more than 0.2% away. *)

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

(* ---- Reading a question ---- *)

(* The pattern of a prompt is the whole sentence, with a group wherever a
   word, a run of digits or a number stands. A number is written without a
   sign and without a leading zero; a word is a run of 0s and 1s of the
   length of its form, typed in \mathtt. *)
let words = Str.quote
let a_number = "\\([1-9][0-9]*\\)"
let repeated count piece = String.concat "" (List.init count (fun _ -> piece))
let typed piece = words "[`\\mathtt{" ^ piece ^ words "}`]"
let a_word length = typed ("\\(" ^ repeated length "[01]" ^ "\\)")
let nine_digits = typed ("\\(" ^ repeated 9 "[0-9]" ^ "\\)")

let fields count pattern text =
  if Str.string_match (Str.regexp pattern) text 0 && Str.match_end () = String.length text then
    List.init count (fun n -> Str.matched_group (n + 1) text)
  else failwith "the wording is not the expected one"

let range first last = List.init (max 0 (last - first + 1)) (fun i -> first + i)
let size = List.length
let count_if f list = size (List.filter f list)

(* The largest number from 0 to `top` for which something holds. *)
let largest top holds =
  match List.filter holds (range 0 top) with
  | [] -> failwith "nothing holds"
  | list -> List.fold_left max 0 list

(* ---- Words, character by character ---- *)

let letters word = List.init (String.length word) (String.get word)

let bit = function '0' -> 0 | '1' -> 1 | _ -> failwith "a character that is not a bit"

(* The places where two words of one length differ, counted. *)
let distance a b =
  if String.length a <> String.length b then failwith "two words of different lengths";
  count_if (fun i -> a.[i] <> b.[i]) (range 0 (String.length a - 1))

(* The places where they agree, counted. *)
let agreements a b =
  if String.length a <> String.length b then failwith "two words of different lengths";
  count_if (fun i -> a.[i] = b.[i]) (range 0 (String.length a - 1))

let ones word = count_if (fun c -> bit c = 1) (letters word)

(* The sum of two words, bit by bit modulo 2. *)
let sum a b =
  if String.length a <> String.length b then failwith "two words of different lengths";
  String.init (String.length a) (fun i -> if (bit a.[i] + bit b.[i]) mod 2 = 0 then '0' else '1')

(* A word with the bit of one position, counted from 1 at the left, changed. *)
let changed word position =
  String.mapi (fun i c -> if i = position - 1 then (if bit c = 0 then '1' else '0') else c) word

(* Every binary word of a length, written out. *)
let all_words =
  let known = Hashtbl.create 16 in
  fun length ->
    match Hashtbl.find_opt known length with
    | Some list -> list
    | None ->
        if length < 0 || length > 16 then failwith "a length out of reach";
        let rec go n = if n = 0 then [ "" ] else List.concat_map (fun w -> [ w ^ "0"; w ^ "1" ]) (go (n - 1)) in
        let list = go length in
        Hashtbl.replace known length list;
        list

(* The smallest distance between two words of a code, every pair compared. *)
let minimum_distance code =
  let rec pairs = function [] -> [] | x :: rest -> List.map (fun y -> distance x y) rest @ pairs rest in
  match pairs code with [] -> failwith "a code of fewer than two words" | d :: more -> List.fold_left min d more

let all_different list = size (List.sort_uniq compare list) = size list

(* ---- The words near a word ---- *)

(* A given word of a length: one that is neither all 0s nor all 1s. *)
let given_word length = String.init length (fun i -> if i mod 3 = 0 then '1' else '0')

(* How many words of a length are within a distance of the given word: with
   that word itself, and without it. All the words of the length are gone
   through. *)
let near =
  let known = Hashtbl.create 64 in
  fun length radius ->
    match Hashtbl.find_opt known (length, radius) with
    | Some counts -> counts
    | None ->
        let centre = given_word length in
        let within = List.filter (fun w -> distance centre w <= radius) (all_words length) in
        let counts = (size within, count_if (fun w -> w <> centre) within) in
        Hashtbl.replace known (length, radius) counts;
        counts

(* ---- What a code of minimum distance d is sure to do ---- *)

(* The numbers of errors detected and corrected, found twice: by trying every
   number in the defining property, and by a search on the code of the two
   words of d 0s and of d 1s, with every word of length d as the word
   received. *)
let capability =
  let known = Hashtbl.create 16 in
  fun d ->
    match Hashtbl.find_opt known d with
    | Some pair -> pair
    | None ->
        if d < 1 || d > 14 then failwith "a minimum distance out of reach";
        let detected = largest d (fun s -> s + 1 <= d) and corrected = largest d (fun t -> (2 * t) + 1 <= d) in
        let code = [ String.make d '0'; String.make d '1' ] in
        if minimum_distance code <> d then failwith "the code searched has another minimum distance";
        let received = all_words d in
        (* no word at a distance of 1 to s from a codeword is a codeword *)
        let detects s =
          List.for_all
            (fun c ->
              List.for_all
                (fun r ->
                  let errors = distance c r in
                  errors = 0 || errors > s || not (List.mem r code))
                received)
            code
        in
        (* every word within t of a codeword is nearer to it than to any
           other codeword *)
        let corrects t =
          List.for_all
            (fun c ->
              List.for_all
                (fun r ->
                  let errors = distance c r in
                  errors > t || List.for_all (fun other -> other = c || distance other r > errors) code)
                received)
            code
        in
        if largest d detects <> detected then failwith "the search detects another number of errors";
        if largest d corrects <> corrected then failwith "the search corrects another number of errors";
        Hashtbl.replace known d (detected, corrected);
        (detected, corrected)

(* ---- The Hamming code of length 7, by the printed rule ---- *)

(* The binary digits of a position number from 1 to 7, units first. *)
let binary_digits position = [ position mod 2; position / 2 mod 2; position / 4 mod 2 ]

(* A word is a codeword when the position numbers of its 1s, written in
   binary and added bit by bit without carrying, give 0. *)
let is_codeword word =
  let positions = List.filter (fun p -> bit word.[p - 1] = 1) (range 1 (String.length word)) in
  let total =
    List.fold_left (fun columns p -> List.map2 (fun column digit -> (column + digit) mod 2) columns (binary_digits p))
      [ 0; 0; 0 ] positions
  in
  total = [ 0; 0; 0 ]

(* ---- An ISBN-10 ---- *)

(* The tenth digits, of the ten there are, that make a sum of the ten digits
   divisible by 11. *)
let fitting total nine = List.filter (fun tenth -> total (nine @ [ tenth ]) mod 11 = 0) (range 0 9)

let weighted_sum digits = List.fold_left ( + ) 0 (List.mapi (fun i d -> (i + 1) * d) digits)
let plain_sum digits = List.fold_left ( + ) 0 digits

(* ---- What each form was asked with ---- *)

let asked : (string * string, unit) Hashtbl.t = Hashtbl.create 4096
let note label what = Hashtbl.replace asked (label, what) ()
let numbers values = String.concat " " (List.map string_of_int values)

(* Every choice the grammar offers, form by form. *)
let offered =
  let bytes = all_words 8 in
  let not_zero = List.filter (fun w -> ones w > 0) bytes in
  let digits = List.map string_of_int (range 0 9) in
  let lengths_and_radii first last = List.concat_map (fun n -> List.map (fun t -> (n, t)) [ 1; 2 ]) (range first last) in
  [ ("hamming_distance: first", bytes);
    ("hamming_distance: second", bytes);
    ("hamming_distance: answer", List.map string_of_int [ 1; 2; 3; 5; 6; 7; 8 ]);
    ("parity_bit", bytes);
    ("errors_detected", List.map string_of_int (range 3 12));
    ("errors_corrected", List.map string_of_int (range 3 12));
    ("minimum_distance: first", bytes);
    ("minimum_distance: second", bytes);
    ("minimum_distance: third", bytes);
    (* three different words of 8 bits are at most 5 apart, each from each *)
    ("minimum_distance: answer", List.map string_of_int (range 1 5));
    ("minimum_distance: first pair", List.map string_of_int (range 1 8));
    ("minimum_distance: outer pair", List.map string_of_int (range 1 8));
    ("minimum_distance: last pair", List.map string_of_int (range 1 8)) ]
  @ List.map (fun place -> (Printf.sprintf "isbn_check_digit: digit %d" place, digits)) (range 1 9)
  @ [ ("isbn_check_digit: answer", digits);
      ("isbn_check_digit: plain sum", "none" :: digits);
      ("words_nearby", List.map (fun (n, t) -> numbers [ n; t ]) (lengths_and_radii 5 15));
      ("sphere_bound", List.map (fun (n, t) -> numbers [ n; t ]) (lengths_and_radii 5 12));
      ("hamming_position", List.filter (fun w -> not (is_codeword w)) (all_words 7));
      ("linear_minimum: u", not_zero);
      ("linear_minimum: v", not_zero);
      ("linear_minimum: answer", List.map string_of_int (range 1 5));
      (* u and v differ in 1 to 8 places *)
      ("linear_minimum: 1s of the sum", List.map string_of_int (range 1 8)) ]

(* ---- The answer of each form, found again ---- *)

(* The right answer of a question, and the answer of each mistake its form is
   open to, with whether that mistake may come to the right answer, all found
   again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let p = q.Rhema_engine.prompt in
  let k = kind q in
  match k with
  | "hamming_distance" -> (
      match fields 2 (words "Find the Hamming distance between the words " ^ a_word 8 ^ words " and " ^ a_word 8 ^ words ".") p with
      | [ first; second ] ->
          let apart = distance first second and same = agreements first second in
          if apart = 0 then failwith "the two words are the same";
          if apart = same then failwith "the two words agree in as many places as they differ";
          note "hamming_distance: first" first;
          note "hamming_distance: second" second;
          note "hamming_distance: answer" (string_of_int apart);
          (apart, [ ("agreements_counted", same, false) ])
      | _ -> failwith "two words were expected")
  | "parity_bit" -> (
      match
        fields 1
          (words "The word " ^ a_word 8
          ^ words " is sent with one more bit after it, chosen so that the number of [`1`]s sent is even. What is that bit?")
          p
      with
      | [ word ] -> (
          let sent b = ones (word ^ string_of_int b) in
          note "parity_bit" word;
          match (List.filter (fun b -> sent b mod 2 = 0) [ 0; 1 ], List.filter (fun b -> sent b mod 2 = 1) [ 0; 1 ]) with
          | [ even ], [ odd ] -> (even, [ ("odd_parity", odd, false) ])
          | _ -> failwith "not exactly one bit makes the number of 1s even")
      | _ -> failwith "a word was expected")
  | "errors_detected" | "errors_corrected" -> (
      match
        fields 2
          (words "A code has the minimum distance [`" ^ a_number
          ^ words "`]. What is the largest number of errors in a word that it is sure to "
          ^ "\\(detect\\|correct\\)" ^ words "?")
          p
      with
      | [ d; verb ] ->
          let d = int_of_string d in
          if k <> "errors_" ^ verb ^ "ed" then failwith "the question asked is not the one of its kind";
          let detected, corrected = capability d in
          if corrected <> detected / 2 then failwith "the errors corrected are not half of those detected, rounded down";
          note k (string_of_int d);
          if verb = "detect" then (detected, [ ("detect_correct_swapped", corrected, false) ])
          else (corrected, [ ("detect_correct_swapped", detected, false) ])
      | _ -> failwith "a number and a verb were expected")
  | "minimum_distance" -> (
      match
        fields 3
          (words "A code has the three codewords " ^ a_word 8 ^ words ", " ^ a_word 8 ^ words " and " ^ a_word 8
          ^ words ". Find its minimum distance.")
          p
      with
      | [ first; second; third ] ->
          let code = [ first; second; third ] in
          if not (all_different code) then failwith "two of the codewords are the same";
          let least = minimum_distance code and first_pair = distance first second in
          note "minimum_distance: first" first;
          note "minimum_distance: second" second;
          note "minimum_distance: third" third;
          note "minimum_distance: answer" (string_of_int least);
          note "minimum_distance: first pair" (string_of_int first_pair);
          note "minimum_distance: outer pair" (string_of_int (distance first third));
          note "minimum_distance: last pair" (string_of_int (distance second third));
          (least, [ ("first_pair_only", first_pair, true) ])
      | _ -> failwith "three words were expected")
  | "isbn_check_digit" -> (
      match
        fields 1
          (words
             "The ten digits [`d_1 d_2 \\ldots d_{10}`] of an ISBN-10 make [`d_1 + 2d_2 + 3d_3 + \\cdots + 10d_{10}`] \
              divisible by [`11`]. The first nine digits of one are "
          ^ nine_digits ^ words ". Find its tenth digit.")
          p
      with
      | [ text ] -> (
          let nine = List.map (fun c -> Char.code c - Char.code '0') (letters text) in
          match (fitting weighted_sum nine, fitting plain_sum nine) with
          | [ tenth ], plain ->
              List.iteri (fun i d -> note (Printf.sprintf "isbn_check_digit: digit %d" (i + 1)) (string_of_int d)) nine;
              note "isbn_check_digit: answer" (string_of_int tenth);
              (* where no digit makes the plain sum divisible, the mistake
                 gives no answer and is not listed *)
              let slips =
                match plain with
                | [] ->
                    note "isbn_check_digit: plain sum" "none";
                    []
                | [ digit ] ->
                    note "isbn_check_digit: plain sum" (string_of_int digit);
                    [ ("weights_ignored", digit, true) ]
                | _ -> failwith "more than one digit makes the plain sum divisible by 11"
              in
              (tenth, slips)
          | _ -> failwith "not exactly one digit fits the rule")
      | _ -> failwith "nine digits were expected")
  | "words_nearby" -> (
      match
        fields 2
          (words "How many binary words of length [`" ^ a_number ^ words "`] are at a Hamming distance of at most [`"
         ^ a_number ^ words "`] from a given word of that length?")
          p
      with
      | [ n; t ] ->
          let n = int_of_string n and t = int_of_string t in
          let with_centre, without = near n t in
          note "words_nearby" (numbers [ n; t ]);
          (with_centre, [ ("centre_left_out", without, false) ])
      | _ -> failwith "two numbers were expected")
  | "sphere_bound" -> (
      match
        fields 3
          (words "A binary code of length [`" ^ a_number ^ words "`] corrects every pattern of up to [`" ^ a_number
         ^ words "`] " ^ "\\(errors?\\)"
          ^ words ". By the sphere-packing bound, what is the largest number of codewords it can have?")
          p
      with
      | [ n; t; noun ] ->
          let n = int_of_string n and t = int_of_string t in
          if noun <> (if t = 1 then "error" else "errors") then failwith "the noun does not agree with its number";
          let all = size (all_words n) and with_centre, without = near n t in
          note "sphere_bound" (numbers [ n; t ]);
          (all / with_centre, [ ("centre_left_out", all / without, true) ])
      | _ -> failwith "two numbers and a noun were expected")
  | "hamming_position" -> (
      match
        fields 1
          (words
             "In the Hamming code of length [`7`], a word is a codeword when the position numbers of its [`1`]s, written \
              in binary and added bit by bit without carrying, give [`0`]; the positions are numbered [`1`] to [`7`] \
              from the left. Exactly one bit of the received word "
          ^ a_word 7 ^ words " is wrong. In which position is it?")
          p
      with
      | [ received ] -> (
          match List.filter (fun position -> is_codeword (changed received position)) (range 1 7) with
          | [ position ] ->
              note "hamming_position" received;
              (* the same bit, counted from the right-hand end: the bits from
                 it to the end of the word, itself among them *)
              let from_right = size (List.filter (fun other -> other >= position) (range 1 (String.length received))) in
              (position, [ ("counted_from_right", from_right, true) ])
          | _ -> failwith "not exactly one change of a bit gives a codeword")
      | _ -> failwith "a word was expected")
  | "linear_minimum" -> (
      match
        fields 2
          (words "A code consists of [`\\mathtt{00000000}`], [`u = \\mathtt{" ^ "\\(" ^ repeated 8 "[01]" ^ "\\)"
          ^ words "}`], [`v = \\mathtt{" ^ "\\(" ^ repeated 8 "[01]" ^ "\\)"
          ^ words "}`] and the sum [`u + v`], taken bit by bit modulo [`2`]. Find its minimum distance.")
          p
      with
      | [ u; v ] ->
          let code = [ "00000000"; u; v; sum u v ] in
          if not (all_different code) then failwith "the four words of the code are not different";
          let least = minimum_distance code in
          note "linear_minimum: u" u;
          note "linear_minimum: v" v;
          note "linear_minimum: answer" (string_of_int least);
          note "linear_minimum: 1s of the sum" (string_of_int (ones (sum u v)));
          (least, [ ("sum_left_out", min (ones u) (ones v), true) ])
      | _ -> failwith "two words were expected")
  | k -> failwith ("unknown kind " ^ k)

(* A marker with a tolerance of one part in a thousand must not take the
   mistaken answer for the right one. A right answer that is a whole number
   is written by the engine so that no other whole number passes: the
   mistaken answer is then another number and, below 1000, more than 0.2%
   away. *)
let apart wrong right = wrong <> right && (abs right >= 1000 || abs right < 500 * abs (wrong - right))

let questions_at _cost = 30000

let () =
  let base = load_file "coding_theory.rhm" in
  let prices =
    [ ("hamming_distance", 1); ("parity_bit", 1); ("errors_detected", 1); ("errors_corrected", 1);
      ("minimum_distance", 2); ("isbn_check_digit", 2); ("words_nearby", 2); ("sphere_bound", 3);
      ("hamming_position", 3); ("linear_minimum", 3) ]
  in
  (* the description of each mistake, word for word *)
  let described =
    [ ( "agreements_counted",
        "counts the places where the two words agree, where the distance counts those where they differ" );
      ("odd_parity", "makes the number of 1s odd, where it is to be even");
      ( "detect_correct_swapped",
        "exchanges the two numbers: d - 1 errors are detected, and half of that, rounded down, corrected" );
      ("first_pair_only", "gives the distance between the first two codewords, where a smaller one is found with the third");
      ("weights_ignored", "makes the plain sum of the ten digits divisible by 11, without the weights 1 to 10");
      ("centre_left_out", "leaves the word itself out of the words near it");
      ("counted_from_right", "counts the position from the right-hand end");
      ( "sum_left_out",
        "takes the smaller of the weights of the two given words, where their sum is a codeword too and may weigh less" )
    ]
  in
  let seen = Hashtbl.create 16 and made = Hashtbl.create 16 and harmless = Hashtbl.create 16 in
  let times k = Option.value (Hashtbl.find_opt seen k) ~default:0 in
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
  for seed = 0 to 19 do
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
          Hashtbl.replace seen k (times k + 1);
          if List.assoc_opt k prices <> Some cost then fail (Printf.sprintf "%s at cost %d" k cost);
          if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
          match (whole q.Rhema_engine.answer, q.Rhema_engine.answers) with
          | None, _ | _, ([] | _ :: _ :: _) ->
              fail (Printf.sprintf "%s: one whole number was expected as the answer of %S" k p)
          | Some got, [ _ ] -> (
              match expected q with
              | exception e -> fail (Printf.sprintf "%s: %s for %S" k (Printexc.to_string e) p)
              | want, slips ->
                  if got <> want then fail (Printf.sprintf "%s: answer %d, recomputed %d, for %S" k got want p);
                  (* a mistake that must change the answer and does not *)
                  List.iter
                    (fun (name, slip, may_coincide) ->
                      if slip = want then
                        if may_coincide then Hashtbl.replace harmless (name, k) ()
                        else fail (Printf.sprintf "%s: %s gives the right answer %d, for %S" k name want p))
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
                      | Some words ->
                          if m.description <> words then
                            fail (Printf.sprintf "%s is described as %S" m.mistake m.description)
                      | None -> fail ("an unknown mistake is listed: " ^ m.mistake));
                      match (m.mistaken_answers, List.assoc_opt m.mistake slips) with
                      | Some [ value ], Some slip -> (
                          match whole value with
                          | Some wrong ->
                              if wrong <> slip then
                                fail (Printf.sprintf "%s: %s gives %d, recomputed %d, for %S" k m.mistake wrong slip p);
                              if not (apart wrong got) then
                                fail
                                  (Printf.sprintf "%s: %s gives %d, too near the right answer %d, for %S" k m.mistake
                                     wrong got p)
                          | None -> fail (Printf.sprintf "%s: %s does not give a whole number, for %S" k m.mistake p))
                      | _, None -> ()
                      | _, Some _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                    listed))
    done
  done;
  List.iter (fun (k, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) prices;
  Hashtbl.iter (fun k _ -> if not (List.mem_assoc k prices) then fail ("a kind the header does not list: " ^ k)) seen;
  List.iter
    (fun (mistake, k) ->
      if not (Hashtbl.mem made (mistake, k)) then fail (Printf.sprintf "%s never listed on %s" mistake k))
    [ ("agreements_counted", "hamming_distance"); ("odd_parity", "parity_bit");
      ("detect_correct_swapped", "errors_detected"); ("detect_correct_swapped", "errors_corrected");
      ("first_pair_only", "minimum_distance"); ("weights_ignored", "isbn_check_digit");
      ("centre_left_out", "words_nearby"); ("centre_left_out", "sphere_bound");
      ("counted_from_right", "hamming_position"); ("sum_left_out", "linear_minimum") ];
  (* the questions where a mistake comes to the right answer are asked too *)
  List.iter
    (fun (mistake, k) ->
      if not (Hashtbl.mem harmless (mistake, k)) then
        fail (Printf.sprintf "%s never comes to the right answer on %s" mistake k))
    [ ("first_pair_only", "minimum_distance"); ("weights_ignored", "isbn_check_digit");
      ("centre_left_out", "sphere_bound"); ("counted_from_right", "hamming_position");
      ("sum_left_out", "linear_minimum") ];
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
  if !failures = 0 then print_endline "Rhema coding_theory tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d coding_theory test(s) failed." !failures);
    exit 1
  end
