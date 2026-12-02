(* Independent checks for machine_numbers.rhm. Every question is matched
   against the whole sentence of its form, the numbers, the words of bits and
   the hexadecimal digits are read back from it as they are printed, and the
   answer is found again by doing on bits what the question says, never by
   taking 256 or a power of 2 away, by a division or by a remainder as the
   grammar does. A word is a list of bits; a bit weighs twice the one after
   it and the last one weighs 1, and in two's complement the first bit
   weighs its weight taken negative:

   twos_value        the eight printed bits are weighed, the first one
                     negative. The word is also the one word of the 256 that
                     stands for that number. It is not 0000 0000, and a word
                     that begins with 1 stands for the number without sign
                     less the number of words, as the comment says.
   largest_signed,
   smallest_signed,
   largest_unsigned  the largest number has a 1 wherever the weight is
                     positive and the smallest a 1 wherever it is negative,
                     so the weights of one sign are added. For a length up
                     to 16 every word of that length is listed and weighed
                     as well, and the largest and the smallest of the list
                     must be the same numbers. For every length there are as
                     many numbers from the smallest to the largest as there
                     are words, the number of words being 1 doubled once for
                     each bit (and counted, where the words are listed).
   bitwise_and,
   bitwise_or        the two words are gone through place by place: a 1
                     where both have a 1, or where one of them has. Neither
                     word has all the 1s of the other, and the result is
                     neither of the two words, as the comment promises.
   twos_encode       the 256 words are searched for the one that stands for
                     the printed negative number in two's complement:
                     exactly one. It is also the bits of the size of the
                     number inverted, and 1 added with carries, as the
                     comment says.
   signed_overflow,
   unsigned_overflow each of the two numbers is written as its eight bits
                     (found by search among the 256 words), the two words
                     are added from the right with carries, the carry out of
                     the first place is dropped, and the word that is left
                     is read back, in two's complement or without sign. The
                     true sum does not fit the range of the words, and the
                     number that comes out is one count of the words away
                     from it.
   arithmetic_shift  the negative number is written as its eight bits, the
                     list of bits loses its last bit and gains a copy of its
                     first bit in front, as many times as there are places,
                     and the word is read back. The result is the largest
                     whole number that, doubled once for each place, does
                     not pass the number: the shift rounds down.
   bit_field         the number is written as its eight bits, the list is
                     moved to the right with zeros coming in, the result is
                     gone through place by place with the bits of the mask,
                     and the word is read back. It is also the bits of the
                     number cut out directly: the last bits dropped, one for
                     each place, and of the rest as many kept as the mask
                     has 1s.
   float_value       the printed word is cut into its three fields, the
                     three bits and the four bits are weighed, and the
                     formula the question prints is worked out with exact
                     fractions. The three bits are a number from 1 to 6.
   float_gap         the numbers the format keeps are listed for every
                     exponent from -2 to 16 and every f, as exact fractions;
                     the printed power of 2 is among them, and the gap is
                     the next larger one less that number. From the number
                     to twice the number the numbers kept are evenly spaced,
                     as many steps as the fraction has values, as the
                     comment says. The gap is not asked after 1, where it
                     could be read off the format as it is printed.
   hex_word          each hexadecimal digit is the place it has in the row
                     of the sixteen digits, and becomes the four bits that
                     stand for that number (found by search); the sixteen
                     bits are weighed, the first one negative. The word
                     begins with F, and stands for the number without sign
                     less the number of words of sixteen bits.

   The mistakes are found again from what their descriptions say the student
   does. unsigned_read weighs every bit positive. sign_magnitude reads the
   first bit as a sign and weighs the others; to write a negative number it
   takes the one word that reads so. sign_bit_forgotten gives the largest
   number without sign of the length, symmetric_range the largest number in
   two's complement taken negative, count_for_largest the number of words.
   and_or_exchanged does the other of the two operations place by place.
   ones_complement inverts the bits of the size of the number and stops
   there; reading a word, it inverts the bits, weighs them and puts the
   minus sign in front. no_wrap gives the true sum, saturated the end of the
   range the sum went past. rounded_towards_zero halves the size of the
   number once for each place, dropping the half each time, and puts the
   minus sign back. mask_before_shift goes through the word with the mask
   first and moves the result afterwards. hidden_bit_forgotten works the
   printed formula out without its 1, bias_forgotten with 2^e for 2^(e - 3).
   gap_everywhere_same gives the gap after 1, found by the same listing.

   A mistake whose working leaves the answer as it is concerns no question,
   by the rules of the language, so a question lists exactly the mistakes of
   its form whose value found here differs from the right answer, in the
   order of their declarations. Five can come to the right answer:
   unsigned_read and sign_magnitude on a word that begins with 0 (and
   sign_magnitude on 1100 0000 too), sign_magnitude on the bits of -64,
   rounded_towards_zero where the bits shifted out are zeros,
   mask_before_shift where the mask loses nothing. The questions where they
   do are asked as well, and must come up; every other mistake always
   changes the answer, gap_everywhere_same among them, since the gap is
   never asked after 1. Each mistake must be listed on each of its forms
   somewhere, and is described as itself, word for word as the grammar
   declares it.

   Every kind must come up at its price and at no other, the budget must be
   spent, the grammar's own budget must give a question of price 2, a budget
   outside 1 to 3 must give no question, and the answer must have the type
   of its form: a whole number, a fraction or a whole number for the two
   floating-point forms, and for the forms that ask for bits a number of at
   most eight digits 0 and 1 that is compared exactly. What each form is
   asked with is pinned as well: every choice must come up, and nothing
   else. The word of twos_value is each of the 255 words that are not all
   zeros; a range is asked for each of the lengths 4 to 8, 11 to 16, 20, 24
   and 32; each word of a bitwise question is each of the 254 words that are
   neither all zeros nor all ones, and two words without a 1 in common, or
   with a 1 in every place between them, are asked as well; -1 to -127 are
   written as bits; the numbers of a sum are 65 to 127, or their negatives
   together, or 165 to 227 without sign, and the last digits of the two come
   up each with each; -3 to -127 are shifted by 1 to 4 places, each with
   each; 16 to 255 are shifted by 1 to 4 places and masked with 3, 7 or 15,
   and each last digit of the number comes up with each shift and each mask;
   a floating-point word has each sign, each exponent from 1 to 6 and each
   fraction together; a gap is asked for each denominator from 8 to 1024
   with each power of 2 from 2 to 16384; a hexadecimal word stands for each
   number from -2 to -400. The weights of the forms are not pinned.

   A marker with a tolerance of one part in a thousand must not take a
   mistaken answer for the right one. A whole number is written by the
   engine so that no other whole number passes: a mistaken answer is then to
   be another number and, where the right one is below 1000, more than 0.2%
   away. A right answer that is not whole has every mistaken answer more
   than 1% away. A word of bits is compared exactly, so another word is
   enough.

   The working of this file is itself tried first, on words whose reading is
   known. *)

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

(* The one thing of its sort, where exactly one is promised. *)
let only what = function
  | [ one ] -> one
  | list -> failwith (Printf.sprintf "%d %s, where exactly one was expected" (size list) what)

(* A step taken a number of times. *)
let rec repeat times step start = if times <= 0 then start else repeat (times - 1) step (step start)

let double n = 2 * n

(* ---- Exact fractions ---- *)

(* A fraction in lowest terms, with a positive denominator. *)
type fraction = { top : int; bottom : int }

let rec common_divisor a b = if b = 0 then abs a else common_divisor b (a mod b)

let fraction top bottom =
  if bottom = 0 then failwith "a fraction over 0";
  let sign = if bottom < 0 then -1 else 1 in
  let divisor = max 1 (common_divisor top bottom) in
  { top = sign * top / divisor; bottom = sign * bottom / divisor }

let whole n = fraction n 1
let times a b = fraction (a.top * b.top) (a.bottom * b.bottom)
let plus a b = fraction ((a.top * b.bottom) + (b.top * a.bottom)) (a.bottom * b.bottom)
let minus a b = plus a (times (whole (-1)) b)
let less a b = a.top * b.bottom < b.top * a.bottom
let in_order a b = if less a b then -1 else if less b a then 1 else 0
let size_of a = { a with top = abs a.top }
let is_whole a = a.bottom = 1

(* 2 to a power: 1 doubled or halved that many times. *)
let two_to e = if e >= 0 then whole (repeat e double 1) else fraction 1 (repeat (-e) double 1)

(* ---- Answers ---- *)

(* An answer: a number, or a whole number whose decimal digits are bits and
   which is compared exactly. *)
type answer = Number of fraction | Bits of int

let number n = Number (whole n)

let show = function
  | Number f when is_whole f -> string_of_int f.top
  | Number f -> Printf.sprintf "%d/%d" f.top f.bottom
  | Bits n -> Printf.sprintf "the digits %d" n

let read = function
  | Rhema_engine.Num n -> Number (fraction n.Rhema_number.numerator n.Rhema_number.denominator)
  | Rhema_engine.Exactly n when Rhema_number.is_integer n -> Bits n.Rhema_number.numerator
  | other -> failwith ("not a number or an exact whole number: " ^ Rhema_engine.describe_value other)

(* What a form asks for. *)
let has_shape k answer =
  match (k, answer) with
  | ("bitwise_and" | "bitwise_or" | "twos_encode"), Bits n ->
      let digits = string_of_int n in
      n >= 0 && String.length digits <= 8 && String.for_all (fun c -> c = '0' || c = '1') digits
  | ("bitwise_and" | "bitwise_or" | "twos_encode"), Number _ -> false
  | ("float_value" | "float_gap"), Number _ -> true
  | _, Number f -> is_whole f
  | _, Bits _ -> false

(* See the paragraph on the marker in the header. *)
let apart wrong right =
  match (wrong, right) with
  | Bits w, Bits r -> w <> r
  | Number w, Number r ->
      let distance = size_of (minus w r) and extent = size_of r in
      if not (is_whole r) then less extent (times (whole 100) distance)
      else if less extent (whole 1000) then less extent (times (whole 500) distance)
      else less (fraction 1 2) distance
  | _ -> false

(* ---- Words of bits ---- *)

let bit = function '0' -> 0 | '1' -> 1 | _ -> failwith "a character that is not a bit"

(* A word as it is printed, and back. *)
let bits_of text = List.init (String.length text) (fun i -> bit text.[i])
let written word = String.concat "" (List.map string_of_int word)

(* A word of bits read as a number written in decimal digits: what a student
   types, zeros in front left out. *)
let digits_read word = int_of_string (written word)

(* The weights of a word of n bits, from the first bit to the last: the last
   bit weighs 1 and each other bit twice the one after it. *)
let weights =
  let known = Hashtbl.create 64 in
  fun n ->
    match Hashtbl.find_opt known n with
    | Some list -> list
    | None ->
        let list = List.rev (List.init n (fun place -> repeat place double 1)) in
        Hashtbl.replace known n list;
        list

(* In two's complement the first bit weighs its weight taken negative. *)
let twos_weights n = match weights n with [] -> [] | first :: others -> -first :: others

let weighed weights word = List.fold_left2 (fun total weight b -> total + (weight * b)) 0 weights word

(* The three readings of a word: a number without sign, a number in two's
   complement, and a sign followed by a size. *)
let without_sign word = weighed (weights (size word)) word
let in_twos_complement word = weighed (twos_weights (size word)) word

let by_sign_and_size = function
  | [] -> failwith "a word without bits"
  | sign :: others -> if sign = 1 then -without_sign others else without_sign others

(* Every word of n bits. *)
let words_of n =
  let rec go n = if n = 0 then [ [] ] else List.concat_map (fun w -> [ 0 :: w; 1 :: w ]) (go (n - 1)) in
  go n

let bytes = words_of 8
let nibbles = words_of 4

(* The word of eight bits that a reading takes for a number, by search. *)
let byte_for reading =
  let table = List.map (fun word -> (reading word, word)) bytes in
  fun value ->
    only
      (Printf.sprintf "words of eight bits stand for %d" value)
      (List.filter_map (fun (stands_for, word) -> if stands_for = value then Some word else None) table)

let twos_byte = byte_for in_twos_complement
let plain_byte = byte_for without_sign
let sign_and_size_byte = byte_for by_sign_and_size

(* The smallest and the largest number a reading gives on eight bits. *)
let ends_of reading =
  let values = List.map reading bytes in
  (List.fold_left min max_int values, List.fold_left max min_int values)

let inverted word = List.map (fun b -> 1 - b) word

(* Two words gone through place by place. *)
let and_of a b = List.map2 (fun x y -> if x = 1 && y = 1 then 1 else 0) a b
let or_of a b = List.map2 (fun x y -> if x = 1 || y = 1 then 1 else 0) a b

(* Whether the first word has a 1 wherever the second has one. *)
let has_all_ones_of a b = List.for_all2 (fun x y -> y = 0 || x = 1) a b

(* The sum of two words by the school method, from the right with carries;
   the carry out of the first place is dropped. *)
let added a b =
  let rec go a b =
    match (a, b) with
    | [], [] -> ([], 0)
    | x :: a, y :: b ->
        let later, carry = go a b in
        let total = x + y + carry in
        ((total mod 2) :: later, total / 2)
    | _ -> failwith "two words of different lengths"
  in
  fst (go a b)

(* A word moved one place to the right: the last bit falls off and a bit
   comes in at the left. *)
let rec without_last = function
  | [] -> failwith "a word without bits"
  | [ _ ] -> []
  | b :: others -> b :: without_last others

let moved_right ~incoming word = incoming :: without_last word
let shifted_with_zeros places word = repeat places (moved_right ~incoming:0) word
let shifted_with_sign places word = repeat places (fun w -> moved_right ~incoming:(List.hd w) w) word

(* The last bits of a word, as many as are asked for. *)
let rec last count word = if size word <= count then word else last count (List.tl word)

(* The four bits of a hexadecimal digit: its place in the row of the digits
   is the number, and the word that stands for it is found by search. *)
let hexadecimal = "0123456789ABCDEF"

let nibble digit =
  match String.index_opt hexadecimal digit with
  | Some value -> only "words of four bits stand for the digit" (List.filter (fun w -> without_sign w = value) nibbles)
  | None -> failwith "a character that is not a hexadecimal digit"

(* ---- The range of a length ---- *)

type span = { largest_signed : int; smallest_signed : int; largest_unsigned : int; count : int }

(* The largest number has a 1 wherever the weight is positive, the smallest
   wherever it is negative. Up to sixteen bits every word is listed too. *)
let span_of =
  let known = Hashtbl.create 32 in
  fun n ->
    match Hashtbl.find_opt known n with
    | Some span -> span
    | None ->
        if n < 2 || n > 40 then failwith "a length out of reach";
        let plain = weights n and signed = twos_weights n in
        let total keep list = List.fold_left ( + ) 0 (List.filter keep list) in
        let positive w = w > 0 and negative w = w < 0 in
        let span =
          { largest_signed = total positive signed;
            smallest_signed = total negative signed;
            largest_unsigned = total positive plain;
            count = repeat n double 1 }
        in
        (* every word stands for another number, and none is left out *)
        if span.largest_signed - span.smallest_signed + 1 <> span.count
           || span.largest_unsigned - total negative plain + 1 <> span.count
        then failwith "there are not as many numbers in the range as there are words";
        if n <= 16 then begin
          let all = words_of n in
          let ends reading =
            let values = List.map reading all in
            (List.fold_left min max_int values, List.fold_left max min_int values)
          in
          if size all <> span.count then failwith "the words listed are not as many as 1 doubled for each bit";
          if ends in_twos_complement <> (span.smallest_signed, span.largest_signed)
             || ends without_sign <> (0, span.largest_unsigned)
          then failwith "the words listed do not have the range found from the weights"
        end;
        Hashtbl.replace known n span;
        span

(* ---- The gap of a floating-point format ---- *)

(* The gap from a number to the next larger one the format keeps, the
   numbers kept being listed for the exponents from -2 to 16. *)
let gap_after =
  let known = Hashtbl.create 128 in
  fun denominator power ->
    match Hashtbl.find_opt known (denominator, power) with
    | Some gap -> gap
    | None ->
        if denominator < 1 || denominator > 4096 then failwith "a format out of reach";
        let start = whole power in
        let kept =
          List.concat_map
            (fun e ->
              List.map
                (fun f -> times (plus (whole 1) (fraction f denominator)) (two_to e))
                (range 0 (denominator - 1)))
            (range (-2) 16)
        in
        if not (List.mem start kept) then failwith "the format does not keep the number the gap is asked after";
        (* the numbers kept from the number asked to twice it, in order *)
        let twice = times (whole 2) start in
        let stretch = List.sort in_order (List.filter (fun x -> not (less x start) && not (less twice x)) kept) in
        let gap =
          match stretch with
          | first :: next :: _ when first = start && less first next -> minus next first
          | _ -> failwith "no larger number is kept"
        in
        (* evenly spaced, one step for each value of the fraction *)
        let rec even = function a :: (b :: _ as later) -> minus b a = gap && even later | _ -> true in
        if not (even stretch) || size stretch <> denominator + 1 then
          failwith "the numbers kept up to twice the number are not evenly spaced";
        Hashtbl.replace known (denominator, power) gap;
        gap

(* ---- The working of this file, tried on what is known ---- *)

let try_own_working () =
  let expect what ok = if not ok then fail ("own working: " ^ what) in
  expect "256 words of eight bits" (size bytes = 256 && size (List.sort_uniq compare bytes) = 256);
  expect "the numbers without sign are 0 to 255" (List.sort compare (List.map without_sign bytes) = range 0 255);
  expect "the numbers in two's complement are -128 to 127"
    (List.sort compare (List.map in_twos_complement bytes) = range (-128) 127);
  expect "the ends of the two ranges"
    (ends_of in_twos_complement = (-128, 127) && ends_of without_sign = (0, 255));
  expect "1111 1111 is -1" (in_twos_complement (bits_of "11111111") = -1 && without_sign (bits_of "11111111") = 255);
  expect "1000 0000 is -128" (in_twos_complement (bits_of "10000000") = -128);
  expect "0111 1111 is 127" (in_twos_complement (bits_of "01111111") = 127);
  expect "1000 0101 is -5 by sign and size" (by_sign_and_size (bits_of "10000101") = -5);
  expect "-3 is 1111 1101" (written (twos_byte (-3)) = "11111101" && written (sign_and_size_byte (-3)) = "10000011");
  expect "0110 0100 + 0110 0100" (written (added (bits_of "01100100") (bits_of "01100100")) = "11001000");
  expect "1111 1111 + 0000 0001" (written (added (bits_of "11111111") (bits_of "00000001")) = "00000000");
  expect "a shift with the sign" (written (shifted_with_sign 2 (bits_of "10010110")) = "11100101");
  expect "a shift with zeros" (written (shifted_with_zeros 3 (bits_of "10010110")) = "00010010");
  expect "AND and OR"
    (written (and_of (bits_of "1100") (bits_of "1010")) = "1000" && written (or_of (bits_of "1100") (bits_of "1010")) = "1110");
  expect "the 1s of a word"
    (has_all_ones_of (bits_of "1110") (bits_of "0110") && not (has_all_ones_of (bits_of "0110") (bits_of "1110")));
  expect "the digit A" (written (nibble 'A') = "1010" && written (nibble '7') = "0111");
  expect "the last bits" (last 3 (bits_of "10110") = bits_of "110");
  expect "digits read" (digits_read (bits_of "00010110") = 10110);
  expect "four bits" (span_of 4 = { largest_signed = 7; smallest_signed = -8; largest_unsigned = 15; count = 16 });
  expect "fractions" (plus (fraction 1 2) (fraction 1 3) = fraction 5 6 && times (fraction 2 3) (fraction 3 4) = fraction 1 2);
  expect "powers of 2" (two_to 5 = whole 32 && two_to (-3) = fraction 1 8);
  (* with f over 4, the numbers kept after 2 are 2, 2.5, 3, 3.5, 4 *)
  expect "a gap" (gap_after 4 2 = fraction 1 2 && gap_after 4 1 = fraction 1 4)

(* ---- Reading a question ---- *)

(* The pattern of a prompt is the whole sentence, with a group wherever a
   number, a word of bits or a hexadecimal digit stands. A number is written
   without a sign and without a leading zero. Eight bits are typed in
   \mathtt in two groups of four with a thin space between them. *)
let words = Str.quote
let a_number = "\\(0\\|[1-9][0-9]*\\)"
let four_bits = "\\([01][01][01][01]\\)"
let thin_space = words "\\,"
let a_byte = words "[`\\mathtt{" ^ four_bits ^ thin_space ^ four_bits ^ words "}`]"
let leading = words " Enter the eight bits; zeros in front may be left out."

let fields_if count pattern text =
  if Str.string_match (Str.regexp pattern) text 0 && Str.match_end () = String.length text then
    Some (List.init count (fun n -> Str.matched_group (n + 1) text))
  else None

let fields count pattern text =
  match fields_if count pattern text with Some list -> list | None -> failwith "the wording is not the expected one"

(* "place" for one place and "places" for more. *)
let places_agree count ending = if (ending = "") <> (count = 1) then failwith "place and places are mixed up"

(* ---- What each form was asked with ---- *)

let asked : (string * string, unit) Hashtbl.t = Hashtbl.create 8192
let note label what = Hashtbl.replace asked (label, what) ()
let numbers values = String.concat " " (List.map string_of_int values)
let each values = List.map string_of_int values

(* Every choice the grammar offers, form by form. *)
let offered =
  let lengths = each [ 4; 5; 6; 7; 8; 11; 12; 13; 14; 15; 16; 20; 24; 32 ] in
  let not_all bits = List.filter_map (fun w -> if List.for_all (fun b -> b = bits) w then None else Some (written w)) in
  let not_zero = not_all 0 bytes in
  let mixed = List.filter (fun w -> w <> "11111111") not_zero in
  let together firsts seconds = List.concat_map (fun a -> List.map (fun b -> numbers [ a; b ]) seconds) firsts in
  (* a number in front of each of a list of choices *)
  let with_each firsts choices = List.concat_map (fun a -> List.map (fun rest -> string_of_int a ^ " " ^ rest) choices) firsts in
  let powers_of_two first last = List.map (fun exponent -> repeat exponent double 1) (range first last) in
  [ ("twos_value", not_zero);
    ("largest_signed", lengths);
    ("smallest_signed", lengths);
    ("largest_unsigned", lengths);
    ("bitwise_and: first", mixed);
    ("bitwise_and: second", mixed);
    ("bitwise_or: first", mixed);
    ("bitwise_or: second", mixed);
    ("twos_encode", each (range 1 127));
    ("signed_overflow, above: first", each (range 65 127));
    ("signed_overflow, above: second", each (range 65 127));
    ("signed_overflow, below: first", each (range (-127) (-65)));
    ("signed_overflow, below: second", each (range (-127) (-65)));
    ("unsigned_overflow: first", each (range 165 227));
    ("unsigned_overflow: second", each (range 165 227));
    ("signed_overflow, above: last digits", together (range 0 9) (range 0 9));
    ("signed_overflow, below: last digits", together (range 0 9) (range 0 9));
    ("unsigned_overflow: last digits", together (range 0 9) (range 0 9));
    ("arithmetic_shift", together (range 3 127) (range 1 4));
    ("bit_field: number", each (range 16 255));
    ("bit_field: places and mask", together (range 1 4) [ 3; 7; 15 ]);
    ("bit_field: last digit, places and mask", with_each (range 0 9) (together (range 1 4) [ 3; 7; 15 ]));
    ("bitwise_and: nothing in common", [ "yes"; "no" ]);
    ("bitwise_or: every place taken", [ "yes"; "no" ]);
    ("float_value", with_each [ 0; 1 ] (together (range 1 6) (range 0 15)));
    ("float_gap", together (powers_of_two 3 10) (powers_of_two 1 14));
    ("hex_word", each (range (-400) (-2))) ]

(* ---- The answer of each form, found again ---- *)

(* The right answer of a question, and the answer of each mistake its form is
   open to, with whether that mistake may come to the right answer, all found
   again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let p = q.Rhema_engine.prompt in
  let k = kind q in
  match k with
  | "twos_value" -> (
      match fields 2 (words "Find the number that the eight bits " ^ a_byte ^ words " stand for in two's complement.") p with
      | [ front; back ] ->
          let word = bits_of (front ^ back) in
          if List.for_all (fun b -> b = 0) word then failwith "the word is 0000 0000";
          note k (written word);
          let right = in_twos_complement word in
          if twos_byte right <> word then failwith "the word found by search is another";
          (* a word that begins with 1 stands for the number without sign
             less the number of words *)
          let plain = without_sign word in
          if plain - right <> (if List.hd word = 1 then size bytes else 0) then
            failwith "the number is not the number without sign, less the number of words where the first bit is 1";
          (number right, [ ("unsigned_read", number plain, true); ("sign_magnitude", number (by_sign_and_size word), true) ])
      | _ -> failwith "two groups of bits were expected")
  | "largest_signed" | "smallest_signed" | "largest_unsigned" -> (
      let sentence =
        match k with
        | "largest_signed" -> ("Find the largest number that [`", "`] bits can keep in two's complement.")
        | "smallest_signed" ->
            ("Find the smallest number, the one furthest below [`0`], that [`", "`] bits can keep in two's complement.")
        | _ -> ("Find the largest whole number that [`", "`] bits can keep when they stand for a number without sign.")
      in
      match fields 1 (words (fst sentence) ^ a_number ^ words (snd sentence)) p with
      | [ n ] ->
          let span = span_of (int_of_string n) in
          note k n;
          if k = "largest_signed" then
            (number span.largest_signed, [ ("sign_bit_forgotten", number span.largest_unsigned, false) ])
          else if k = "smallest_signed" then
            (number span.smallest_signed, [ ("symmetric_range", number (-span.largest_signed), false) ])
          else (number span.largest_unsigned, [ ("count_for_largest", number span.count, false) ])
      | _ -> failwith "one number was expected")
  | "bitwise_and" | "bitwise_or" -> (
      match
        fields 5
          (words "Find the bitwise " ^ "\\(AND\\|OR\\)" ^ words " of the words " ^ a_byte ^ words " and " ^ a_byte
          ^ words "." ^ leading)
          p
      with
      | [ operation; a; b; c; d ] ->
          if operation <> (if k = "bitwise_and" then "AND" else "OR") then failwith "the operation named is the other one";
          let one = bits_of (a ^ b) and two = bits_of (c ^ d) in
          if has_all_ones_of one two || has_all_ones_of two one then failwith "one word has all the 1s of the other";
          note (k ^ ": first") (written one);
          note (k ^ ": second") (written two);
          let both = and_of one two and either = or_of one two in
          let right, other = if k = "bitwise_and" then (both, either) else (either, both) in
          if right = one || right = two then failwith "the result is one of the two words";
          let yes_or_no found = if found then "yes" else "no" in
          if k = "bitwise_and" then note "bitwise_and: nothing in common" (yes_or_no (List.for_all (fun b -> b = 0) both))
          else note "bitwise_or: every place taken" (yes_or_no (List.for_all (fun b -> b = 1) either));
          (Bits (digits_read right), [ ("and_or_exchanged", Bits (digits_read other), false) ])
      | _ -> failwith "five fields were expected")
  | "twos_encode" -> (
      match fields 1 (words "Write [`-" ^ a_number ^ words "`] as eight bits in two's complement." ^ leading) p with
      | [ n ] ->
          let n = int_of_string n in
          note k (string_of_int n);
          let right = twos_byte (-n) in
          (* the bits of the size inverted, and 1 added *)
          let turned = inverted (plain_byte n) in
          if added turned (plain_byte 1) <> right then failwith "the word is not the bits inverted and 1 added";
          ( Bits (digits_read right),
            [ ("sign_magnitude", Bits (digits_read (sign_and_size_byte (-n))), true);
              ("ones_complement", Bits (digits_read turned), false) ] )
      | _ -> failwith "one number was expected")
  | "signed_overflow" | "unsigned_overflow" ->
      let signed = k = "signed_overflow" in
      let ask sum =
        words
          (if signed then "A computer keeps whole numbers from [`-128`] to [`127`] as eight bits in two's complement"
           else "A computer keeps whole numbers from [`0`] to [`255`] as eight bits")
        ^ words ", and of a sum it keeps the last eight bits only. What number does it get for [`"
        ^ sum ^ words "`]?"
      in
      let above = ask (a_number ^ words " + " ^ a_number)
      and below = ask (words "(-" ^ a_number ^ words ") + (-" ^ a_number ^ words ")") in
      let one, two, label =
        match (fields_if 2 above p, if signed then fields_if 2 below p else None) with
        | Some [ a; b ], _ -> (int_of_string a, int_of_string b, if signed then k ^ ", above" else k)
        | None, Some [ a; b ] -> (-int_of_string a, -int_of_string b, k ^ ", below")
        | _ -> failwith "the wording is not the expected one"
      in
      let reading = if signed then in_twos_complement else without_sign in
      let byte = if signed then twos_byte else plain_byte in
      let lowest, highest = ends_of reading in
      let sum = one + two in
      if sum >= lowest && sum <= highest then failwith "the sum fits the word";
      note (label ^ ": first") (string_of_int one);
      note (label ^ ": second") (string_of_int two);
      note (label ^ ": last digits") (numbers [ abs one mod 10; abs two mod 10 ]);
      let right = reading (added (byte one) (byte two)) in
      (* one count of the words away from the true sum *)
      if abs (right - sum) <> size bytes then failwith "the number kept is not 256 away from the sum";
      (number right, [ ("no_wrap", number sum, false); ("saturated", number (if sum > highest then highest else lowest), false) ])
  | "arithmetic_shift" -> (
      match
        fields 3
          (words "The number [`-" ^ a_number
          ^ words "`] is kept as eight bits in two's complement. The bits are shifted to the right by [`"
          ^ a_number ^ words "`] place" ^ "\\(s?\\)"
          ^ words ", and copies of the sign bit come in at the left. What number do the eight bits stand for now?")
          p
      with
      | [ n; s; ending ] ->
          let n = int_of_string n and s = int_of_string s in
          places_agree s ending;
          note k (numbers [ n; s ]);
          let right = in_twos_complement (shifted_with_sign s (twos_byte (-n))) in
          (* the largest whole number that, doubled for each place, does not
             pass the number *)
          if not (repeat s double right <= -n && -n < repeat s double (right + 1)) then
            failwith "the shift does not divide by 2 for each place and round down";
          (* the size halved, the half dropped each time *)
          (number right, [ ("rounded_towards_zero", number (-repeat s (fun size -> size / 2) n), true) ])
      | _ -> failwith "three fields were expected")
  | "bit_field" -> (
      match
        fields 4
          (words "The number [`" ^ a_number ^ words "`] is kept as eight bits. The bits are shifted to the right by [`"
          ^ a_number ^ words "`] place" ^ "\\(s?\\)"
          ^ words ", with zeros coming in at the left, and the bitwise AND of the result with [`"
          ^ a_number ^ words "`] is taken. What number comes out?")
          p
      with
      | [ x; s; ending; mask ] ->
          let x = int_of_string x and s = int_of_string s and mask = int_of_string mask in
          places_agree s ending;
          note "bit_field: number" (string_of_int x);
          note "bit_field: places and mask" (numbers [ s; mask ]);
          note "bit_field: last digit, places and mask" (numbers [ x mod 10; s; mask ]);
          let word = plain_byte x and cover = plain_byte mask in
          let right = without_sign (and_of (shifted_with_zeros s word) cover) in
          (* the field cut out of the list of bits directly *)
          let width = size (List.filter (fun b -> b = 1) cover) in
          if without_sign (last width (repeat s without_last word)) <> right then
            failwith "the number is not the field of the word that the comment describes";
          (number right, [ ("mask_before_shift", number (without_sign (shifted_with_zeros s (and_of word cover))), true) ])
      | _ -> failwith "four fields were expected")
  | "float_value" -> (
      match
        fields 3
          (words
             "In a small floating-point format of eight bits, the first bit [`s`] is the sign, the next three bits are a \
              number [`e`] and the last four bits are a number [`f`], and for [`e`] from [`1`] to [`6`] the word stands \
              for [`(-1)^s \\left(1 + \\frac{f}{16}\\right) 2^{e - 3}`]. Find the number that the word [`\\mathtt{"
          ^ "\\([01]\\)" ^ thin_space ^ "\\([01][01][01]\\)" ^ thin_space ^ four_bits ^ words "}`] stands for.")
          p
      with
      | [ s; e; f ] ->
          let s = without_sign (bits_of s) and e = without_sign (bits_of e) and f = without_sign (bits_of f) in
          if e < 1 || e > 6 then failwith "the three bits are not a number from 1 to 6";
          note k (numbers [ s; e; f ]);
          (* the printed formula, with or without its 1 and its 3 *)
          let value ~hidden ~bias =
            times (repeat s (times (whole (-1))) (whole 1)) (times (plus (whole hidden) (fraction f 16)) (two_to (e - bias)))
          in
          ( Number (value ~hidden:1 ~bias:3),
            [ ("hidden_bit_forgotten", Number (value ~hidden:0 ~bias:3), false);
              ("bias_forgotten", Number (value ~hidden:1 ~bias:0), false) ] )
      | _ -> failwith "three fields were expected")
  | "float_gap" -> (
      match
        fields 3
          (words "A floating-point format keeps the numbers [`\\left(1 + \\frac{f}{" ^ a_number
          ^ words "}\\right) 2^{e}`], for whole numbers [`e`] and for [`f`] from [`0`] to [`"
          ^ a_number ^ words "`]. Find the gap between [`" ^ a_number
          ^ words "`] and the next larger number that it keeps.")
          p
      with
      | [ denominator; top; power ] ->
          let denominator = int_of_string denominator and top = int_of_string top and power = int_of_string power in
          if top <> denominator - 1 then failwith "the fraction does not run up to one step below 1";
          if power = 1 then failwith "the gap is asked after 1, where it can be read off the format";
          note k (numbers [ denominator; power ]);
          (Number (gap_after denominator power), [ ("gap_everywhere_same", Number (gap_after denominator 1), false) ])
      | _ -> failwith "three numbers were expected")
  | "hex_word" -> (
      match
        fields 1
          (words "Sixteen bits are written as the four hexadecimal digits [`\\mathtt{"
          ^ "\\([0-9A-F][0-9A-F][0-9A-F][0-9A-F]\\)"
          ^ words "}`]. Find the number they stand for in two's complement.")
          p
      with
      | [ digits ] ->
          if digits.[0] <> 'F' then failwith "the word does not begin with F";
          let word = List.concat_map nibble (List.init (String.length digits) (String.get digits)) in
          let right = in_twos_complement word in
          note k (string_of_int right);
          let plain = without_sign word in
          if plain - right <> (span_of 16).count then
            failwith "the number is not the number without sign less the number of words";
          (* the bits inverted and read as a size, with nothing added *)
          ( number right,
            [ ("unsigned_read", number plain, false); ("ones_complement", number (-without_sign (inverted word)), false) ] )
      | _ -> failwith "one word was expected")
  | k -> failwith ("unknown kind " ^ k)

let questions_at _cost = 60000

let () =
  try_own_working ();
  let base = load_file "machine_numbers.rhm" in
  let prices =
    [ ("twos_value", 1); ("largest_signed", 1); ("smallest_signed", 1); ("largest_unsigned", 1); ("bitwise_and", 1);
      ("bitwise_or", 1);
      ("twos_encode", 2); ("signed_overflow", 2); ("unsigned_overflow", 2); ("arithmetic_shift", 2); ("bit_field", 2);
      ("float_value", 3); ("float_gap", 3); ("hex_word", 3) ]
  in
  (* the description of each mistake, word for word *)
  let described =
    [ ("unsigned_read", "reads the word as a number without sign");
      ("sign_magnitude", "takes the first bit for the sign and the other bits for the size of the number");
      ("sign_bit_forgotten", "leaves the sign bit out of the count, and gives the largest number without sign");
      ("symmetric_range", "takes the range to be the same on both sides of 0");
      ( "count_for_largest",
        "gives the number of different words, where the largest number is one less since counting starts at 0" );
      ("and_or_exchanged", "exchanges AND and OR");
      ("ones_complement", "inverts the bits and does not add 1");
      ("no_wrap", "gives the sum as it stands, though it does not fit the word");
      ("saturated", "stops at the end of the range, where the bits that do not fit are simply dropped");
      ( "rounded_towards_zero",
        "halves the size of the number and rounds it down, where the shift rounds the number itself down" );
      ("mask_before_shift", "applies the mask first and shifts afterwards");
      ("hidden_bit_forgotten", "leaves out the 1 that stands in front of the fraction");
      ("bias_forgotten", "uses the exponent bits as they stand, without taking 3 away");
      ("gap_everywhere_same", "gives the gap just above 1, though the gap grows with the size of the number") ]
  in
  (* the mistakes of each form, in the order of their declarations *)
  let open_to =
    [ ("unsigned_read", "twos_value"); ("unsigned_read", "hex_word"); ("sign_magnitude", "twos_value");
      ("sign_magnitude", "twos_encode"); ("sign_bit_forgotten", "largest_signed"); ("symmetric_range", "smallest_signed");
      ("count_for_largest", "largest_unsigned"); ("and_or_exchanged", "bitwise_and"); ("and_or_exchanged", "bitwise_or");
      ("ones_complement", "twos_encode"); ("ones_complement", "hex_word"); ("no_wrap", "signed_overflow");
      ("no_wrap", "unsigned_overflow"); ("saturated", "signed_overflow"); ("saturated", "unsigned_overflow");
      ("rounded_towards_zero", "arithmetic_shift"); ("mask_before_shift", "bit_field");
      ("hidden_bit_forgotten", "float_value"); ("bias_forgotten", "float_value"); ("gap_everywhere_same", "float_gap") ]
  in
  (* the mistakes that come to the right answer on some questions *)
  let sometimes_right =
    [ ("unsigned_read", "twos_value"); ("sign_magnitude", "twos_value"); ("sign_magnitude", "twos_encode");
      ("rounded_towards_zero", "arithmetic_shift"); ("mask_before_shift", "bit_field") ]
  in
  let seen = Hashtbl.create 16 and made = Hashtbl.create 32 and harmless = Hashtbl.create 16 in
  let times_seen k = Option.value (Hashtbl.find_opt seen k) ~default:0 in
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
          Hashtbl.replace seen k (times_seen k + 1);
          if List.assoc_opt k prices <> Some cost then fail (Printf.sprintf "%s at cost %d" k cost);
          if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
          match (read q.Rhema_engine.answer, q.Rhema_engine.answers) with
          | exception e -> fail (Printf.sprintf "%s: %s for %S" k (Printexc.to_string e) p)
          | _, ([] | _ :: _ :: _) -> fail (Printf.sprintf "%s: one answer was expected for %S" k p)
          | got, [ _ ] -> (
              if not (has_shape k got) then
                fail (Printf.sprintf "%s: the answer %s is not of the type of its form, for %S" k (show got) p);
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
                                     (show wrong) (show got) p))
                      | _, None -> ()
                      | _, Some _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                    listed))
    done
  done;
  List.iter (fun (k, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) prices;
  Hashtbl.iter (fun k _ -> if not (List.mem_assoc k prices) then fail ("a kind the header does not list: " ^ k)) seen;
  (* fourteen mistakes are looked for, each on each of its forms *)
  if size described <> 14 || List.sort_uniq compare (List.map fst open_to) <> List.sort compare (List.map fst described) then
    fail "the mistakes of the forms are not the fourteen the header counts";
  List.iter
    (fun (mistake, k) ->
      if not (Hashtbl.mem made (mistake, k)) then fail (Printf.sprintf "%s never listed on %s" mistake k))
    open_to;
  (* the questions where a mistake comes to the right answer are asked too *)
  List.iter
    (fun (mistake, k) ->
      if not (Hashtbl.mem harmless (mistake, k)) then fail (Printf.sprintf "%s never comes to the right answer on %s" mistake k))
    sometimes_right;
  Hashtbl.iter
    (fun (mistake, k) () ->
      if not (List.mem (mistake, k) sometimes_right) then
        fail (Printf.sprintf "%s comes to the right answer on %s, which was not expected" mistake k))
    harmless;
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
  if !failures = 0 then print_endline "Rhema machine_numbers tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d machine_numbers test(s) failed." !failures);
    exit 1
  end
