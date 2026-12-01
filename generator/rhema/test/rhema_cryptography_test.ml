(* Independent checks for cryptography.rhm. Every question is matched against
   the whole sentence of its form, the numbers and the words of bits are read
   back from it as they are printed, and the answer is found again by trying
   every candidate in the rule the question prints, never by an inverse
   modulo 26, by Euler's function or by the power the grammar takes:

   caesar_encrypt  the printed letter is put through the printed rule: the
                   key is added and the sum brought back into 0 to 25. The
                   letter is not the one numbered 0, which would show the
                   key.
   caesar_decrypt  each of the 26 letters is put through the rule, and those
                   it sends to the printed letter are kept: exactly one.
   caesar_key      each of the 25 keys from 1 to 25 is tried on the plain
                   letter, and those that give the cipher letter are kept:
                   exactly one. The two letters are different, and the plain
                   one is not the letter numbered 0, whose cipher letter
                   would be the key.
   one_time_pad    the two words of eight bits are added character by
                   character modulo 2; the word that comes out, read as a
                   number in decimal digits, is the answer, and it is to be
                   compared exactly. Neither word is 00000000, which would
                   leave the other as it stands.
   affine_encrypt  the printed letter, which is not the one numbered 0,
                   is put through the printed rule a x + b. The rule is a
                   cipher: the 26 letters go to 26 different letters, so a
                   is one of the numbers with an inverse, and it is not 1.
   affine_decrypt  each of the 26 letters is put through the rule, and those
                   it sends to the printed letter are kept: exactly one, and
                   not the letter numbered 0. The rule is a cipher, as
                   above.
   affine_keys     every pair (a, b) of numbers from 0 to n - 1 is tried: it
                   counts when x -> a x + b sends the n symbols to n
                   different symbols. The count is also that of the a for
                   which some i makes a i leave 1 modulo n, times n, as the
                   comment says.
   vigenere        the key stream is written out, the three numbers again
                   and again, until it reaches the printed place; the number
                   standing at that place is added to the letter and the sum
                   brought back into 0 to 25. The three numbers of the key
                   are different, and the letter is not the one numbered 0.
   diffie_hellman  the powers of the base modulo the prime are written out
                   by repeated multiplication: they are all the numbers from
                   1 to p - 1, each once, so the base is a primitive root of
                   the prime (which is tried for divisors), as the comment
                   promises. Bob's secret exponent is the one exponent from
                   1 to p - 1 whose power is the number he sends; the key is
                   the base multiplied by itself a b times, and it lies from
                   1 to p - 1 as the text says.
   affine_key      each of the 26 x 26 pairs (a, b) is tried on the two
                   plain letters, and those that give the two cipher letters
                   are kept: exactly one, and it is a cipher. The two plain
                   letters differ by an odd number that is not 13, and
                   neither is the letter numbered 0, which would show b.
   hill_decrypt    each of the 26 x 26 pairs of letters is put through the
                   printed rule, and those that give the printed pair are
                   kept: exactly one. The rule is a cipher: the 676 pairs go
                   to 676 different pairs, and the determinant of its matrix
                   has an inverse, found by search. The pair asked for is
                   not (0, 0), which every key leaves where it is.

   The mistakes are found again from what their descriptions say the student
   does. not_wrapped gives the number as it comes out of the rule: the sum
   for a Caesar cipher (the difference when decrypting), a x + b for an
   affine cipher, the letter and its shift for a Vigenere cipher; brought
   back into range it must be the right answer. shift_direction puts the
   cipher letter through the rule once more. difference_reversed takes the
   plain letter less the cipher letter, brought into range: it is the key
   that takes the cipher letter back to the plain one, which is checked by
   trying the keys. carried adds the two words by the school method, from
   the right with carries, which may give nine bits; it gives the right word
   exactly where no place has a 1 in both, as the comment says.
   multiplier_not_inverted takes the shift away and multiplies by a.
   shift_after multiplies the cipher letter by the inverse of a (the one
   number i from 0 to 25 for which a i leaves 1, found by search) and takes
   the shift away afterwards. all_multipliers counts all the pairs (a, b).
   first_key_always adds the first number of the key. multiplied_for_power
   multiplies the number received by the secret number, modulo the prime.
   difference_not_inverted multiplies the difference of the cipher letters
   by that of the plain letters for a, and takes the b that then fits the
   first pair of letters (found by trying the 26). determinant_not_inverted
   puts the cipher pair through the matrix of cofactors (d, -b; -c, a).

   A mistake whose working leaves the answer as it is concerns no question,
   by the rules of the language, so a question lists exactly the mistakes of
   its form whose value found here differs from the right answer, in the
   order of their declarations. Only all_multipliers always differs; each
   other mistake can come to the right answer on each of its forms, the
   questions where it does are asked as well, and must come up. Each mistake
   must be listed on each of its forms somewhere, and is described as
   itself, word for word as the grammar declares it.

   Every kind must come up at its price and at no other, the budget must be
   spent, the grammar's own budget must give a question of price 2, a budget
   outside 1 to 3 must give no question, and the answer must have the type
   of its form: one whole number, a whole number compared exactly for the
   one-time pad, a point of two whole numbers for the key of an affine
   cipher and for the Hill cipher. What each form is asked with is pinned as
   well: every choice must come up, and nothing else. A Caesar cipher is
   asked with every key and every letter from 1 to 25 together, the key of
   one with every plain letter from 1 to 25 and every other cipher letter, the Diffie-Hellman exchange
   with each of its 320 questions, the number of keys with each of its 30
   alphabets: the numbers from 8 to 100 that are a power of 2, 3 or 5, or
   such a power times a larger prime up to 11. The forms
   with more questions than can be waited for are pinned by their parts: the
   words of a pad each by its place, the rule of an affine cipher and its
   letter, the numbers of a Vigenere key each by its place and the place
   with the letter, the two plain letters of the key recovery together, the
   coefficients of a Hill matrix each by its place, its determinant and the
   two letters. The weights of the forms are not pinned.

   A marker with a tolerance of one part in a thousand must not take a
   mistaken answer for the right one. A whole number is written by the
   engine so that no other whole number passes: a mistaken answer is then to
   be another number and, where the right one is below 1000, more than 0.2%
   away. The word of a pad is compared exactly, so another word is enough. A
   mistaken point is more than 1% away in some coordinate, and no coordinate
   of a point is 1000 or more. *)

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

(* ---- Answers ---- *)

(* An answer: a whole number, a whole number whose decimal digits are bits
   and which is compared exactly, or a point of two whole numbers. *)
type answer = Whole of int | Bits of int | Pair of int * int

let show = function
  | Whole n -> string_of_int n
  | Bits n -> Printf.sprintf "the digits %d" n
  | Pair (x, y) -> Printf.sprintf "(%d, %d)" x y

let read = function
  | Rhema_engine.Num n when Rhema_number.is_integer n -> Whole n.Rhema_number.numerator
  | Rhema_engine.Exactly n when Rhema_number.is_integer n -> Bits n.Rhema_number.numerator
  | Rhema_engine.Point [ x; y ] when Rhema_number.is_integer x && Rhema_number.is_integer y ->
      Pair (x.Rhema_number.numerator, y.Rhema_number.numerator)
  | other -> failwith ("not a whole number, an exact one or a point of whole numbers: " ^ Rhema_engine.describe_value other)

(* What a form asks for. *)
let has_shape k answer =
  match (k, answer) with
  | "one_time_pad", Bits _ -> true
  | ("affine_key" | "hill_decrypt"), Pair _ -> true
  | ("one_time_pad" | "affine_key" | "hill_decrypt"), _ -> false
  | _, Whole _ -> true
  | _ -> false

(* Whether `wrong` is more than one part in `parts` of `right` away from it. *)
let beyond parts wrong right = abs right < parts * abs (wrong - right)

(* See the last paragraph of the header. *)
let apart wrong right =
  match (wrong, right) with
  | Whole w, Whole r -> w <> r && (abs r >= 1000 || beyond 500 w r)
  | Bits w, Bits r -> w <> r
  | Pair (wx, wy), Pair (rx, ry) -> beyond 100 wx rx || beyond 100 wy ry
  | _ -> false

(* No coordinate of a point is 1000 or more in size. *)
let small = function Pair (x, y) -> abs x < 1000 && abs y < 1000 | Whole _ | Bits _ -> true

(* ---- Reading a question ---- *)

(* The pattern of a prompt is the whole sentence, with a group wherever a
   number or a word of bits stands. A number is written without a sign and
   without a leading zero; a word is eight 0s and 1s typed in \mathtt; a
   coefficient of a Hill cipher is a digit from 2 to 9, or nothing for 1. *)
let words = Str.quote
let a_number = "\\(0\\|[1-9][0-9]*\\)"
let a_coefficient = "\\([2-9]?\\)"
let a_word = words "[`\\mathtt{" ^ "\\([01][01][01][01][01][01][01][01]\\)" ^ words "}`]"
let numbering = words "The letters are numbered [`A = 0`], [`B = 1`] and so on to [`Z = 25`]. "

let fields count pattern text =
  if Str.string_match (Str.regexp pattern) text 0 && Str.match_end () = String.length text then
    List.init count (fun n -> Str.matched_group (n + 1) text)
  else failwith "the wording is not the expected one"

let whole_numbers count pattern text = List.map int_of_string (fields count pattern text)

let range first last = List.init (max 0 (last - first + 1)) (fun i -> first + i)
let size = List.length
let all_different list = size (List.sort_uniq compare list) = size list

(* The one thing of its sort, where exactly one is promised. *)
let only what = function
  | [ one ] -> one
  | list -> failwith (Printf.sprintf "%d %s, where exactly one was expected" (size list) what)

(* ---- Letters ---- *)

let letters = range 0 25

(* A number brought back into the range 0 to n - 1. *)
let bring n value = ((value mod n) + n) mod n
let wrap = bring 26

let caesar key x = wrap (x + key)
let affine a b x = wrap ((a * x) + b)

(* A rule on the letters is a cipher when no two letters go to the same one. *)
let is_cipher rule = all_different (List.map rule letters)

(* The multipliers of an affine cipher that the grammar offers: the numbers
   with an inverse modulo 26, without 1. *)
let multipliers = [ 3; 5; 7; 9; 11; 15; 17; 19; 21; 23; 25 ]

(* ---- Words of bits, character by character ---- *)

let bit = function '0' -> 0 | '1' -> 1 | _ -> failwith "a character that is not a bit"

(* The sum of two words, bit by bit modulo 2. *)
let added_bitwise a b =
  if String.length a <> String.length b then failwith "two words of different lengths";
  String.init (String.length a) (fun i -> if (bit a.[i] + bit b.[i]) mod 2 = 0 then '0' else '1')

(* The sum of two words as numbers in binary, by the school method: from the
   right, with carries, and one more bit in front when a carry is left. *)
let added_with_carries a b =
  if String.length a <> String.length b then failwith "two words of different lengths";
  let rec go place carry written =
    if place < 0 then if carry = 1 then "1" ^ written else written
    else
      let total = bit a.[place] + bit b.[place] + carry in
      go (place - 1) (total / 2) (string_of_int (total mod 2) ^ written)
  in
  go (String.length a - 1) 0 ""

(* Whether some place has a 1 in both words. *)
let share_a_one a b = List.exists (fun i -> a.[i] = '1' && b.[i] = '1') (range 0 (String.length a - 1))

(* A word of bits read as a number written in decimal digits. *)
let digits_read word =
  String.iter (fun c -> ignore (bit c)) word;
  int_of_string word

(* Every word of eight bits. *)
let bytes =
  let rec go n = if n = 0 then [ "" ] else List.concat_map (fun w -> [ w ^ "0"; w ^ "1" ]) (go (n - 1)) in
  go 8

(* ---- The affine ciphers on n symbols ---- *)

(* How many pairs (a, b) from 0 to n - 1 give a rule that can be undone, and
   how many pairs there are; every pair is tried. *)
let keys_on =
  let known = Hashtbl.create 32 in
  fun n ->
    match Hashtbl.find_opt known n with
    | Some counts -> counts
    | None ->
        if n < 2 || n > 100 then failwith "an alphabet out of reach";
        let symbols = range 0 (n - 1) in
        let pairs = List.concat_map (fun a -> List.map (fun b -> (a, b)) symbols) symbols in
        (* each symbol is put through the rule and the one it goes to is
           marked: the rule can be undone when none is marked twice *)
        let undone (a, b) =
          let reached = Array.make n false in
          List.for_all
            (fun x ->
              let y = bring n ((a * x) + b) in
              let fresh = not reached.(y) in
              reached.(y) <- true;
              fresh)
            symbols
        in
        let good = size (List.filter undone pairs) in
        (* as many multipliers as n has units, and n shifts *)
        let units = size (List.filter (fun a -> List.exists (fun i -> bring n (a * i) = 1) symbols) symbols) in
        if good <> units * n then failwith "the ciphers are not the units times the shifts";
        let counts = (good, size pairs) in
        Hashtbl.replace known n counts;
        counts

(* ---- Powers modulo a prime ---- *)

(* The base multiplied by itself, `exponent` factors in all, modulo p. *)
let power base exponent p =
  let rec go made value = if made = exponent then value else go (made + 1) (value * base mod p) in
  if exponent < 1 then failwith "a power without factors" else go 1 (base mod p)

let is_prime p = p >= 2 && List.for_all (fun d -> p mod d <> 0) (range 2 (p - 1))

(* The primes and bases of the exchange. *)
let exchanges = [ (11, 2); (13, 2); (17, 3); (19, 2); (23, 5) ]

(* ---- The Hill cipher ---- *)

let pairs_of_letters = List.concat_map (fun x -> List.map (fun y -> (x, y)) letters) letters
let hill (a, b, c, d) (x1, x2) = (wrap ((a * x1) + (b * x2)), wrap ((c * x1) + (d * x2)))

(* A key matrix is checked once: the 676 pairs go to 676 different pairs, and
   its determinant has an inverse modulo 26. The determinant is returned. *)
let hill_key =
  let known = Hashtbl.create 4096 in
  fun ((a, b, c, d) as key) ->
    match Hashtbl.find_opt known key with
    | Some determinant -> determinant
    | None ->
        if not (all_different (List.map (hill key) pairs_of_letters)) then failwith "two pairs are replaced by the same pair";
        let determinant = wrap ((a * d) - (b * c)) in
        if not (List.exists (fun i -> wrap (determinant * i) = 1) letters) then
          failwith "the determinant has no inverse modulo 26";
        Hashtbl.replace known key determinant;
        determinant

(* ---- What each form was asked with ---- *)

let asked : (string * string, unit) Hashtbl.t = Hashtbl.create 8192
let note label what = Hashtbl.replace asked (label, what) ()
let numbers values = String.concat " " (List.map string_of_int values)
let each values = List.map string_of_int values

(* Every choice the grammar offers, form by form. *)
let offered =
  (* the letter numbered 0 is not put through a cipher *)
  let not_a = range 1 25 in
  let key_and_letter = List.concat_map (fun key -> List.map (fun x -> numbers [ key; x ]) not_a) (range 1 25) in
  let rules = List.concat_map (fun a -> List.map (fun b -> numbers [ a; b ]) (range 1 25)) multipliers in
  let words_not_zero = List.filter (fun w -> w <> "00000000") bytes in
  [ ("caesar_encrypt", key_and_letter);
    ("caesar_decrypt", key_and_letter);
    ( "caesar_key",
      List.concat_map (fun x -> List.filter_map (fun y -> if x = y then None else Some (numbers [ x; y ])) letters) not_a );
    ("one_time_pad: message", words_not_zero);
    ("one_time_pad: key", words_not_zero);
    ("affine_encrypt: rule", rules);
    ("affine_encrypt: letter", each not_a);
    ("affine_decrypt: rule", rules);
    ("affine_decrypt: letter", each letters);
    ("affine_decrypt: answer", each not_a);
    ( "affine_keys",
      each
        [ 8; 9; 10; 12; 14; 15; 16; 20; 21; 22; 24; 25; 27; 28; 32; 33; 35; 40; 44; 45; 48; 55; 56; 63; 64; 80; 81; 88;
          96; 99 ] );
    ("vigenere: first", each (range 1 25));
    ("vigenere: second", each (range 1 25));
    ("vigenere: third", each (range 1 25));
    ( "vigenere: place and letter",
      List.concat_map (fun place -> List.map (fun x -> numbers [ place; x ]) not_a) (range 4 12) );
    ( "diffie_hellman",
      List.concat_map
        (fun (p, g) ->
          List.concat_map (fun a -> List.map (fun b -> numbers [ p; g; a; power g b p ]) (range 2 9)) (range 2 9))
        exchanges );
    ("diffie_hellman: Bob's secret number", each (range 2 9));
    ("affine_key: multiplier", each multipliers);
    ("affine_key: shift", each letters);
    ( "affine_key: plain letters",
      List.concat_map
        (fun x ->
          List.filter_map
            (fun y -> if abs (x - y) mod 2 = 1 && abs (x - y) <> 13 then Some (numbers [ x; y ]) else None)
            not_a)
        not_a );
    ("hill_decrypt: a", each (range 1 9));
    ("hill_decrypt: b", each (range 1 9));
    ("hill_decrypt: c", each (range 1 9));
    ("hill_decrypt: d", each (range 1 9));
    ("hill_decrypt: determinant", each (1 :: multipliers));
    ("hill_decrypt: first letter", each letters);
    ("hill_decrypt: second letter", each letters) ]

(* ---- The answer of each form, found again ---- *)

let encrypt_ending = words "Find the number of the letter that the letter numbered [`" ^ a_number ^ words "`] is replaced by."
let decrypt_ending = words "Find the number of the letter that is replaced by the letter numbered [`" ^ a_number ^ words "`]."

(* The right answer of a question, and the answer of each mistake its form is
   open to, with whether that mistake may come to the right answer, all found
   again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let p = q.Rhema_engine.prompt in
  let k = kind q in
  (* the number as it comes out of a rule: brought back, it is the letter *)
  let not_wrapped raw right =
    if wrap raw <> right then failwith "the number as it comes out is not the answer before it is brought back";
    ("not_wrapped", Whole raw, true)
  in
  match k with
  | "caesar_encrypt" | "caesar_decrypt" -> (
      let ending = if k = "caesar_encrypt" then encrypt_ending else decrypt_ending in
      match
        whole_numbers 2
          (numbering
          ^ words "A Caesar cipher replaces the letter numbered [`x`] by the letter numbered [`x + "
          ^ a_number ^ words "`] modulo [`26`]. " ^ ending)
          p
      with
      | [ key; letter ] ->
          note k (numbers [ key; letter ]);
          if k = "caesar_encrypt" then
            let right = caesar key letter in
            (Whole right, [ not_wrapped (letter + key) right ])
          else
            let right = only "letters go to the printed one" (List.filter (fun x -> caesar key x = letter) letters) in
            (* going on the same way as for encrypting *)
            (Whole right, [ not_wrapped (letter - key) right; ("shift_direction", Whole (caesar key letter), true) ])
      | _ -> failwith "two numbers were expected")
  | "caesar_key" -> (
      match
        whole_numbers 2
          (numbering
          ^ words
              "A Caesar cipher replaces the letter numbered [`x`] by the letter numbered [`x + k`] modulo [`26`], for a \
               key [`k`] from [`1`] to [`25`]. It replaces the letter numbered [`"
          ^ a_number ^ words "`] by the letter numbered [`" ^ a_number ^ words "`]. Find [`k`].")
          p
      with
      | [ plain; cipher ] ->
          if plain = cipher then failwith "the two letters are the same";
          note k (numbers [ plain; cipher ]);
          let keys = range 1 25 in
          let right = only "keys fit" (List.filter (fun key -> caesar key plain = cipher) keys) in
          (* the plain letter less the cipher letter: the key that goes back *)
          let reversed = wrap (plain - cipher) in
          if only "keys go back" (List.filter (fun key -> caesar key cipher = plain) keys) <> reversed then
            failwith "the difference the wrong way round is not the key that goes back";
          (Whole right, [ ("difference_reversed", Whole reversed, true) ])
      | _ -> failwith "two numbers were expected")
  | "one_time_pad" -> (
      match
        fields 2
          (words "A one-time pad adds a key to a message bit by bit modulo [`2`]. Encrypt the message "
          ^ a_word ^ words " with the key " ^ a_word
          ^ words ". Enter the eight bits; zeros in front may be left out.")
          p
      with
      | [ message; key ] ->
          if message = "00000000" then failwith "the message is 00000000, and the answer is the key as it stands";
          if key = "00000000" then failwith "the key is 00000000, and the answer is the message as it stands";
          note "one_time_pad: message" message;
          note "one_time_pad: key" key;
          let right = added_bitwise message key and carried = added_with_carries message key in
          (* adding with carries gives the same word where no place has a 1
             in both *)
          if (carried = right) = share_a_one message key then
            failwith "carrying changes the word exactly where the comment says it does not";
          (Bits (digits_read right), [ ("carried", Bits (digits_read carried), true) ])
      | _ -> failwith "two words were expected")
  | "affine_encrypt" | "affine_decrypt" -> (
      let ending = if k = "affine_encrypt" then encrypt_ending else decrypt_ending in
      match
        whole_numbers 3
          (numbering
          ^ words "An affine cipher replaces the letter numbered [`x`] by the letter numbered [`"
          ^ a_number ^ words "x + " ^ a_number ^ words "`] modulo [`26`]. " ^ ending)
          p
      with
      | [ a; b; letter ] ->
          if not (is_cipher (affine a b)) then failwith "the rule sends two letters to the same letter";
          note (k ^ ": rule") (numbers [ a; b ]);
          note (k ^ ": letter") (string_of_int letter);
          if k = "affine_encrypt" then
            let right = affine a b letter in
            (Whole right, [ not_wrapped ((a * letter) + b) right ])
          else
            let right = only "letters go to the printed one" (List.filter (fun x -> affine a b x = letter) letters) in
            note "affine_decrypt: answer" (string_of_int right);
            let inverse = only "numbers undo the multiplier" (List.filter (fun i -> wrap (a * i) = 1) letters) in
            ( Whole right,
              [ ("multiplier_not_inverted", Whole (wrap (a * (letter - b))), true);
                ("shift_after", Whole (wrap ((inverse * letter) - b)), true) ] )
      | _ -> failwith "three numbers were expected")
  | "affine_keys" -> (
      match
        whole_numbers 3
          (words "An affine cipher on an alphabet of [`" ^ a_number
          ^ words
              "`] symbols, numbered from [`0`], replaces the symbol numbered [`x`] by the one numbered [`ax + b`] modulo [`"
          ^ a_number ^ words "`]. How many pairs [`(a, b)`] of numbers from [`0`] to [`" ^ a_number
          ^ words "`] give a cipher that can be undone?")
          p
      with
      | [ n; modulus; last ] ->
          if modulus <> n then failwith "the modulus is not the number of symbols";
          if last <> n - 1 then failwith "the last number is not the last symbol";
          note k (string_of_int n);
          let good, all = keys_on n in
          (Whole good, [ ("all_multipliers", Whole all, false) ])
      | _ -> failwith "three numbers were expected")
  | "vigenere" -> (
      match
        whole_numbers 5
          (numbering ^ words "A Vigenere cipher has the key [`(" ^ a_number ^ words ", " ^ a_number ^ words ", " ^ a_number
          ^ words
              ")`]: the first letter of a message is shifted forward by the first number, the second by the second, the \
               third by the third, the fourth by the first again, and so on. The letter in place [`"
          ^ a_number ^ words "`] of a message is numbered [`" ^ a_number
          ^ words "`]. Find the number of the letter it is replaced by.")
          p
      with
      | [ one; two; three; place; letter ] ->
          let key = [ one; two; three ] in
          if not (all_different key) then failwith "two numbers of the key are the same";
          note "vigenere: first" (string_of_int one);
          note "vigenere: second" (string_of_int two);
          note "vigenere: third" (string_of_int three);
          note "vigenere: place and letter" (numbers [ place; letter ]);
          (* the key again and again, until it reaches the place *)
          let rec stream written = if size written >= place then written else stream (written @ key) in
          let shift = List.nth (stream []) (place - 1) in
          let right = wrap (letter + shift) in
          (Whole right, [ not_wrapped (letter + shift) right; ("first_key_always", Whole (wrap (letter + one)), true) ])
      | _ -> failwith "five numbers were expected")
  | "diffie_hellman" -> (
      match
        whole_numbers 5
          (words "In a Diffie-Hellman exchange with the prime [`" ^ a_number ^ words "`] and the base [`" ^ a_number
          ^ words "`], Alice's secret number is [`" ^ a_number ^ words "`] and Bob sends her the number [`" ^ a_number
          ^ words "`]. Find the key they share, as a number from [`1`] to [`" ^ a_number ^ words "`].")
          p
      with
      | [ p; g; a; received; top ] ->
          if not (is_prime p) then failwith "the modulus is not a prime";
          if top <> p - 1 then failwith "the key is not asked from 1 to p - 1";
          let exponents = range 1 (p - 1) in
          (* the powers of the base are all the numbers from 1 to p - 1 *)
          if List.sort compare (List.map (fun e -> power g e p) exponents) <> exponents then
            failwith "the base is not a primitive root of the prime";
          let b = only "exponents give the number received" (List.filter (fun e -> power g e p = received) exponents) in
          let right = power g (a * b) p in
          if right < 1 || right > p - 1 then failwith "the key is not from 1 to p - 1";
          note k (numbers [ p; g; a; received ]);
          note "diffie_hellman: Bob's secret number" (string_of_int b);
          (Whole right, [ ("multiplied_for_power", Whole (received * a mod p), true) ])
      | _ -> failwith "five numbers were expected")
  | "affine_key" -> (
      match
        whole_numbers 4
          (numbering
          ^ words
              "An affine cipher replaces the letter numbered [`x`] by the letter numbered [`ax + b`] modulo [`26`], with \
               [`a`] and [`b`] from [`0`] to [`25`]. It replaces the letter numbered [`"
          ^ a_number ^ words "`] by the letter numbered [`" ^ a_number ^ words "`], and the letter numbered [`" ^ a_number
          ^ words "`] by the letter numbered [`" ^ a_number ^ words "`]. Enter the point [`(a, b)`].")
          p
      with
      | [ first; one; second; two ] ->
          let between = abs (first - second) in
          if between mod 2 = 0 || between = 13 then failwith "the plain letters do not differ by an odd number other than 13";
          let fits (a, b) = affine a b first = one && affine a b second = two in
          let a, b = only "pairs fit the two letters" (List.filter fits pairs_of_letters) in
          if not (is_cipher (affine a b)) then failwith "the rule that fits sends two letters to the same letter";
          note "affine_key: multiplier" (string_of_int a);
          note "affine_key: shift" (string_of_int b);
          note "affine_key: plain letters" (numbers [ first; second ]);
          (* the two differences multiplied, and the shift that then fits
             the first pair of letters *)
          let wrong = wrap ((one - two) * (first - second)) in
          let shift = only "shifts fit the first letter" (List.filter (fun s -> affine wrong s first = one) letters) in
          (Pair (a, b), [ ("difference_not_inverted", Pair (wrong, shift), true) ])
      | _ -> failwith "four numbers were expected")
  | "hill_decrypt" -> (
      match
        fields 6
          (numbering
          ^ words "A Hill cipher replaces a pair of letters, numbered [`(x_1, x_2)`], by the pair numbered [`("
          ^ a_coefficient ^ words "x_1 + " ^ a_coefficient ^ words "x_2, " ^ a_coefficient ^ words "x_1 + " ^ a_coefficient
          ^ words "x_2)`] modulo [`26`]. Which pair is replaced by the pair numbered [`(" ^ a_number ^ words ", " ^ a_number
          ^ words ")`]? Enter it as a point.")
          p
      with
      | [ a; b; c; d; y1; y2 ] ->
          let coefficient text = if text = "" then 1 else int_of_string text in
          let a = coefficient a and b = coefficient b and c = coefficient c and d = coefficient d in
          let y1 = int_of_string y1 and y2 = int_of_string y2 in
          let key = (a, b, c, d) in
          let determinant = hill_key key in
          let sent_there = List.filter (fun pair -> hill key pair = (y1, y2)) pairs_of_letters in
          let x1, x2 = only "pairs go to the printed pair" sent_there in
          if (x1, x2) = (0, 0) then failwith "the pair asked for is (0, 0), which every key leaves where it is";
          note "hill_decrypt: a" (string_of_int a);
          note "hill_decrypt: b" (string_of_int b);
          note "hill_decrypt: c" (string_of_int c);
          note "hill_decrypt: d" (string_of_int d);
          note "hill_decrypt: determinant" (string_of_int determinant);
          note "hill_decrypt: first letter" (string_of_int x1);
          note "hill_decrypt: second letter" (string_of_int x2);
          (* the matrix of cofactors (d, -b; -c, a) as it stands *)
          ( Pair (x1, x2),
            [ ("determinant_not_inverted", Pair (wrap ((d * y1) - (b * y2)), wrap ((a * y2) - (c * y1))), true) ] )
      | _ -> failwith "six fields were expected")
  | k -> failwith ("unknown kind " ^ k)

let questions_at _cost = 60000

let () =
  let base = load_file "cryptography.rhm" in
  let prices =
    [ ("caesar_encrypt", 1); ("caesar_decrypt", 1); ("caesar_key", 1); ("one_time_pad", 1);
      ("affine_encrypt", 2); ("affine_decrypt", 2); ("affine_keys", 2); ("vigenere", 2);
      ("diffie_hellman", 3); ("affine_key", 3); ("hill_decrypt", 3) ]
  in
  (* the description of each mistake, word for word *)
  let described =
    [ ("not_wrapped", "leaves the number as it comes out, without bringing it back into the range 0 to 25");
      ("shift_direction", "shifts the same way as for encrypting, where decrypting goes back");
      ( "difference_reversed",
        "takes the plain letter less the cipher letter, where the key is the cipher letter less the plain one" );
      ("carried", "adds the two words as numbers in binary, with carries, where each bit is added on its own");
      ("multiplier_not_inverted", "multiplies by the multiplier itself, where its inverse modulo 26 belongs");
      ("shift_after", "takes the shift away after multiplying by the inverse, where it is to be taken away first");
      ("all_multipliers", "counts every number as a multiplier, where only those with an inverse will do");
      ("first_key_always", "uses the first number of the key for every letter");
      ( "multiplied_for_power",
        "multiplies the number received by the secret number, where it is to be raised to that power" );
      ( "difference_not_inverted",
        "multiplies the difference of the cipher letters by the difference of the plain letters, where it is to be \
         divided by it modulo 26" );
      ( "determinant_not_inverted",
        "leaves out the inverse of the determinant, and uses the matrix of cofactors as it stands" ) ]
  in
  (* the mistakes of each form, in the order of their declarations *)
  let open_to =
    [ ("not_wrapped", "caesar_encrypt"); ("not_wrapped", "caesar_decrypt"); ("shift_direction", "caesar_decrypt");
      ("difference_reversed", "caesar_key"); ("carried", "one_time_pad"); ("not_wrapped", "affine_encrypt");
      ("multiplier_not_inverted", "affine_decrypt"); ("shift_after", "affine_decrypt");
      ("all_multipliers", "affine_keys"); ("not_wrapped", "vigenere"); ("first_key_always", "vigenere");
      ("multiplied_for_power", "diffie_hellman"); ("difference_not_inverted", "affine_key");
      ("determinant_not_inverted", "hill_decrypt") ]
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
          match (read q.Rhema_engine.answer, q.Rhema_engine.answers) with
          | exception e -> fail (Printf.sprintf "%s: %s for %S" k (Printexc.to_string e) p)
          | _, ([] | _ :: _ :: _) -> fail (Printf.sprintf "%s: one answer was expected for %S" k p)
          | got, [ _ ] -> (
              if not (has_shape k got) then
                fail (Printf.sprintf "%s: the answer %s is not of the type of its form, for %S" k (show got) p);
              if not (small got) then
                fail (Printf.sprintf "%s: the answer %s has a coordinate of 1000 or more, for %S" k (show got) p);
              match expected q with
              | exception e -> fail (Printf.sprintf "%s: %s for %S" k (Printexc.to_string e) p)
              | want, slips ->
                  if got <> want then fail (Printf.sprintf "%s: answer %s, recomputed %s, for %S" k (show got) (show want) p);
                  (* a form is open to its own mistakes, in their order *)
                  if List.map (fun (name, _, _) -> (name, k)) slips <> List.filter (fun (_, form) -> form = k) open_to then
                    fail (k ^ ": the mistakes recomputed are not those of its form");
                  (* a mistake that must change the answer and does not *)
                  List.iter
                    (fun (name, slip, may_coincide) ->
                      if slip = want then
                        if may_coincide then Hashtbl.replace harmless (name, k) ()
                        else fail (Printf.sprintf "%s: %s gives the right answer %s, for %S" k name (show want) p))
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
                          match read value with
                          | exception e -> fail (Printf.sprintf "%s: %s: %s for %S" k m.mistake (Printexc.to_string e) p)
                          | wrong ->
                              if wrong <> slip then
                                fail
                                  (Printf.sprintf "%s: %s gives %s, recomputed %s, for %S" k m.mistake (show wrong)
                                     (show slip) p);
                              if not (apart wrong got) then
                                fail
                                  (Printf.sprintf "%s: %s gives %s, too near the right answer %s, for %S" k m.mistake
                                     (show wrong) (show got) p);
                              if not (small wrong) then
                                fail
                                  (Printf.sprintf "%s: %s gives %s, with a coordinate of 1000 or more, for %S" k m.mistake
                                     (show wrong) p))
                      | _, None -> ()
                      | _, Some _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                    listed))
    done
  done;
  List.iter (fun (k, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) prices;
  Hashtbl.iter (fun k _ -> if not (List.mem_assoc k prices) then fail ("a kind the header does not list: " ^ k)) seen;
  (* eleven mistakes are looked for, each on each of its forms *)
  if size described <> 11 || List.sort_uniq compare (List.map fst open_to) <> List.sort compare (List.map fst described) then
    fail "the mistakes of the forms are not the eleven the header counts";
  List.iter
    (fun (mistake, k) ->
      if not (Hashtbl.mem made (mistake, k)) then fail (Printf.sprintf "%s never listed on %s" mistake k))
    open_to;
  (* the questions where a mistake comes to the right answer are asked too *)
  List.iter
    (fun (mistake, k) ->
      if mistake <> "all_multipliers" && not (Hashtbl.mem harmless (mistake, k)) then
        fail (Printf.sprintf "%s never comes to the right answer on %s" mistake k))
    open_to;
  (* every choice the grammar offers came up, and nothing else *)
  List.iter
    (fun (label, choices) ->
      List.iter
        (fun what -> if not (Hashtbl.mem asked (label, what)) then fail (label ^ ": never asked with " ^ what))
        choices)
    offered;
  let offered_set = Hashtbl.create 8192 in
  List.iter (fun (label, choices) -> List.iter (fun what -> Hashtbl.replace offered_set (label, what) ()) choices) offered;
  Hashtbl.iter
    (fun (label, what) () ->
      if not (List.mem_assoc label offered) then fail ("nothing is known of what is offered for " ^ label)
      else if not (Hashtbl.mem offered_set (label, what)) then fail (label ^ ": asked with " ^ what))
    asked;
  if !failures = 0 then print_endline "Rhema cryptography tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d cryptography test(s) failed." !failures);
    exit 1
  end
