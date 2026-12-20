(* Independent checks for trig_identities.rhm. No identity is used here. The
   numbers are read back from the printed question, the sentence is written
   again from them and must be the very one printed, and then the angle that
   the question does not ask for is found, with an inverse function or by
   halving, and the sine, cosine or tangent is taken of the angle asked about.
   The largest value of a sin x + b cos x is climbed to, and an angle in
   degrees is looked for among 1 to 89. Where two angles fit what is given,
   both are tried and must give one answer.

   Each mistake is worked out from what its description says. The mistakes
   listed are those due and no other, none of them a sine or cosine beyond 1,
   each far enough from the answer for WeBWorK and no two of one value. *)

let failures = ref 0

let fail message =
  incr failures;
  if !failures <= 40 then prerr_endline ("FAIL: " ^ message)

let load_file filename =
  match Rhema_load.parse_file filename with
  | Ok spec -> spec
  | Error errors ->
      List.iter (fun error -> fail (Rhema_load.string_of_failure error)) errors;
      exit 1

let with_initial spec name value =
  match Rhema_check.with_initial spec name value with Ok s -> s | Error m -> fail m; spec

let range first last = List.init (last - first + 1) (fun n -> first + n)
let close a b = abs_float (a -. b) <= 1e-7 *. Float.max 1.0 (abs_float a)
let scan = Scanf.sscanf
let within what low high n = if n < low || n > high then failwith (Printf.sprintf "%s out of range: %d" what n)

(* ---- Angles --------------------------------------------------------------------- *)

let pi = Float.pi
let fl = float_of_int

(* One value for every angle that fits, or the question is not a good one. *)
let the_one f angles =
  match List.map f angles with
  | first :: rest when List.for_all (close first) rest -> first
  | _ -> failwith "the answer depends on the quadrant"

(* Both angles with a given cosine, sine or tangent. *)
let of_cosine v = [ acos v; -.acos v ]
let of_sine v = [ asin v; pi -. asin v ]
let of_tangent t = [ atan t; atan t +. pi ]

(* Both angles at which a function that rises from one place to the next and
   then falls again has a value. *)
let reaches f value (low, top) =
  let rec halve rising a b n =
    let m = (a +. b) /. 2.0 in
    if n = 0 then m else if f m > value = rising then halve rising a m (n - 1) else halve rising m b (n - 1)
  in
  [ halve true low top 100; halve false top (top +. pi) 100 ]

(* The largest value of a function on one turn: the best of 360 places, and
   then thirds taken away round it. *)
let peak f =
  let best = List.fold_left (fun b n -> if f (fl n *. pi /. 180.0) > f (fl b *. pi /. 180.0) then n else b) 0 (range 1 359) in
  let rec go a b n =
    let third = (b -. a) /. 3.0 in
    if n = 0 then f ((a +. b) /. 2.0) else if f (a +. third) < f (b -. third) then go (a +. third) b (n - 1) else go a (b -. third) (n - 1)
  in
  go (fl (best - 1) *. pi /. 180.0) (fl (best + 1) *. pi /. 180.0) 80

let degrees n = fl n *. pi /. 180.0

(* ---- Fractions as they are printed ------------------------------------------------ *)

let rec common a b = if b = 0 then a else common b (a mod b)

let printed (a, b) =
  let sign = if a < 0 then "-" else "" in
  if b = 1 then Printf.sprintf "%s%d" sign (abs a) else Printf.sprintf "%s\\frac{%d}{%d}" sign (abs a) b

(* The fraction that follows a given beginning, in lowest terms. *)
let fraction_after start p =
  let n = String.length start in
  if String.length p <= n || String.sub p 0 n <> start then failwith ("the question does not begin with " ^ start);
  let rest = String.sub p n (String.length p - n) in
  let sign, rest = if rest.[0] = '-' then (-1, String.sub rest 1 (String.length rest - 1)) else (1, rest) in
  let a, b = if rest.[0] = '\\' then scan rest "\\frac{%u}{%u}" (fun a b -> (a, b)) else scan rest "%u" (fun a -> (a, 1)) in
  if common a b <> 1 then failwith "a fraction that is not in lowest terms";
  (sign * a, b)

let value (a, b) = fl a /. fl b

(* A sine or a cosine, or a product of them, is at most 1. *)
let bounded v = if abs_float v <= 1.0 +. 1e-12 then Some v else None

let proper (a, b) = if a = 0 || abs a >= b || b > 10 then failwith "a value out of range"

let expected kind p =
  let one_value start ending work =
    let v = fraction_after start p in
    let right, slips = work v (value v) in
    (start ^ printed v ^ ending, right, slips)
  in
  match kind with
  | "cosine_2x_from_cosine" ->
      one_value "The angle [`x`] has [`\\cos x = " "`]. Find [`\\cos 2x`]." (fun f v ->
          proper f;
          let right = the_one (fun x -> cos (2.0 *. x)) (of_cosine v) in
          (right, [ ("sign_reversed", Some (1.0 -. (2.0 *. v *. v))); ("one_left_out", bounded (right +. 1.0)); ("value_multiplied", bounded (2.0 *. v)) ]))
  | "cosine_2x_from_sine" ->
      one_value "The angle [`x`] has [`\\sin x = " "`]. Find [`\\cos 2x`]." (fun f v ->
          proper f;
          let right = the_one (fun x -> cos (2.0 *. x)) (of_sine v) in
          (right, [ ("sign_reversed", Some ((2.0 *. v *. v) -. 1.0)); ("one_left_out", bounded (right -. 1.0)) ]))
  | "largest_value" ->
      scan p "What is the largest value that [`%u \\sin x %c %u" (fun a sign b ->
          within "coefficient" 3 175 a;
          within "coefficient" 3 175 b;
          let b' = match sign with '+' -> fl b | '-' -> -.fl b | _ -> failwith "neither + nor -" in
          ( Printf.sprintf "What is the largest value that [`%d \\sin x %c %d \\cos x`] takes?" a sign b,
            peak (fun x -> (fl a *. sin x) +. (b' *. cos x)),
            [ ("coefficients_added", Some (fl (a + b))); ("root_forgotten", Some (fl ((a * a) + (b * b)))); ("larger_coefficient", Some (fl (Stdlib.max a b))) ] ))
  | "combined_sine" | "combined_cosine" ->
      let sine = kind = "combined_sine" in
      let start = if sine then "For which angle [`x`] between [`0`] and [`90`] degrees is [`\\sin x = \\sin " else "For which angle [`x`] between [`0`] and [`90`] degrees is [`\\cos x = \\cos " in
      let n = String.length start in
      if String.length p <= n || String.sub p 0 n <> start then failwith "another beginning";
      scan (String.sub p n (String.length p - n)) "%u^\\circ \\cos %u^\\circ %c" (fun a b sign ->
          within "angle" 12 80 a;
          within "angle" 5 (a - 1) b;
          let first, second, third, fourth = if sine then ("sin", "cos", "cos", "sin") else ("cos", "cos", "sin", "sin") in
          let of_name name n = if name = "sin" then sin (degrees n) else cos (degrees n) in
          let whole = fun plus -> (of_name first a *. of_name second b) +. ((if plus then 1.0 else -1.0) *. of_name third a *. of_name fourth b) in
          let look target f = match List.filter (fun n -> abs_float (f (degrees n) -. target) < 1e-9) (range 1 89) with [ n ] -> fl n | _ -> failwith "not one whole angle" in
          let own, other = if sine then (sin, cos) else (cos, sin) in
          let plus = sign = '+' in
          let found = look (whole plus) own in
          if found = fl a || found = fl b then failwith "the answer is an angle printed";
          ( Printf.sprintf "%s%d^\\circ \\%s %d^\\circ %c \\%s %d^\\circ \\%s %d^\\circ`]? Give [`x`] in degrees." start a second b (if plus then '+' else '-') third a fourth b,
            found,
            [ ("sum_for_difference", Some (look (whole (not plus)) own)); ("other_function_angle", Some (look (whole plus) other)) ] ))
  | "sine_2x_from_sum" | "sine_2x_from_difference" ->
      let sum = kind = "sine_2x_from_sum" in
      one_value (if sum then "The angle [`x`] has [`\\sin x + \\cos x = " else "The angle [`x`] has [`\\sin x - \\cos x = ") "`]. Find [`\\sin 2x`]." (fun (_, under) k ->
          within "denominator" 2 10 under;
          let f x = if sum then sin x +. cos x else sin x -. cos x in
          let low = if sum then -3.0 *. pi /. 4.0 else -.pi /. 4.0 in
          let angles = reaches f k (low, low +. pi) in
          let right = the_one (fun x -> sin (2.0 *. x)) angles in
          ( right,
            [ ("sign_reversed", Some (-.right));
              ("one_left_out", bounded (if sum then k *. k else -.(k *. k)));
              ("product_given", Some (the_one (fun x -> sin x *. cos x) angles)) ] ))
  | "half_angle_sine" | "half_angle_cosine" ->
      let own, other, name = if kind = "half_angle_sine" then (sin, cos, "sin") else (cos, sin, "cos") in
      one_value "The angle [`x`] has [`\\cos x = " (Printf.sprintf "`]. Find [`\\%s^2 \\frac{x}{2}`]." name) (fun f c ->
          proper f;
          let squared g = the_one (fun x -> g (x /. 2.0) ** 2.0) (of_cosine c) in
          (squared own, [ ("other_square", Some (squared other)); ("half_forgotten", bounded (2.0 *. squared own)) ]))
  | "product_of_cosines" | "product_of_sines" ->
      let first = fraction_after "Two angles have [`\\cos(A + B) = " p in
      let start = "Two angles have [`\\cos(A + B) = " ^ printed first ^ "`] and [`\\cos(A - B) = " in
      let second = fraction_after start p in
      let own, other, name = if kind = "product_of_cosines" then (cos, sin, "cos") else (sin, cos, "sin") in
      List.iter (fun (a, b) -> if a = 0 || abs a >= b || b > 12 then failwith "a value out of range") [ first; second ];
      let pairs = List.concat_map (fun s -> List.map (fun d -> ((s +. d) /. 2.0, (s -. d) /. 2.0)) (of_cosine (value second))) (of_cosine (value first)) in
      let product g = match List.map (fun (a, b) -> g a *. g b) pairs with
        | v :: rest when List.for_all (close v) rest -> v
        | _ -> failwith "the answer depends on the quadrant" in
      let right = product own in
      if close right (value first) || close right (value second) then failwith "the answer is a value printed";
      ( Printf.sprintf "%s%s`]. Find [`\\%s A \\%s B`]." start (printed second) name name,
        right,
        [ ("half_forgotten", bounded (2.0 *. right)); ("other_product", Some (product other)); ("values_multiplied", Some (value first *. value second)) ] )
  | "tangent_2x" ->
      one_value "The angle [`x`] has [`\\tan x = " "`]. Find [`\\tan 2x`]." (fun (a, b) t ->
          if abs a > 9 || b > 9 || abs_float t < 0.2 then failwith "a value out of range";
          let right = the_one (fun x -> tan (2.0 *. x)) (of_tangent t) in
          (* with 1 + tan^2 x under the line it is the sine of the double angle *)
          (right, [ ("value_multiplied", Some (2.0 *. t)); ("square_added", Some (the_one (fun x -> sin (2.0 *. x)) (of_tangent t))) ]))
  | "sine_3x" | "cosine_3x" ->
      let sine = kind = "sine_3x" in
      let name = if sine then "sin" else "cos" in
      one_value (Printf.sprintf "The angle [`x`] has [`\\%s x = " name) (Printf.sprintf "`]. Find [`\\%s 3x`]." name) (fun f v ->
          proper f;
          let right = if sine then the_one (fun x -> sin (3.0 *. x)) (of_sine v) else the_one (fun x -> cos (3.0 *. x)) (of_cosine v) in
          let cube = v *. v *. v in
          let formula once cubed = if sine then once -. cubed else cubed -. once in
          ( right,
            [ ("sign_reversed", Some (-.right));
              ("value_multiplied", bounded (v +. v +. v));
              ("three_four_exchanged", bounded (formula (4.0 *. v) (3.0 *. cube)));
              ("square_for_cube", bounded (formula (3.0 *. v) (4.0 *. v *. v))) ] ))
  | "fourth_powers" | "sixth_powers" ->
      let n = if kind = "fourth_powers" then 4 else 6 in
      one_value "The angle [`x`] has [`\\sin 2x = " (Printf.sprintf "`]. Find [`\\sin^%d x + \\cos^%d x`]." n n) (fun f s ->
          proper f;
          let angles = List.map (fun double -> double /. 2.0) (of_sine s) in
          let right = the_one (fun x -> (sin x ** fl n) +. (cos x ** fl n)) angles in
          if close right (abs_float s) then failwith "the answer is the value printed";
          (* 1 less the whole square of sin 2x is the square of cos 2x *)
          (right, [ ("powers_sum_to_one", Some 1.0); ("whole_square_taken", Some (the_one (fun x -> cos (2.0 *. x) ** 2.0) angles)) ]))
  | "sine_from_half_tangent" | "cosine_from_half_tangent" ->
      let sine = kind = "sine_from_half_tangent" in
      one_value "The angle [`x`] has [`\\tan \\frac{x}{2} = " (Printf.sprintf "`]. Find [`\\%s x`]." (if sine then "sin" else "cos")) (fun (a, b) t ->
          if abs a > 9 || b > 9 || abs_float t < 0.2 then failwith "a value out of range";
          let angles = List.map (fun half -> 2.0 *. half) (of_tangent t) in
          let own, other = if sine then (sin, cos) else (cos, sin) in
          let above = if sine then t +. t else 1.0 -. (t *. t) in
          (the_one own angles, [ ("other_function", Some (the_one other angles)); ("denominator_left_out", bounded above) ]))
  | other -> failwith ("a kind this file does not know: " ^ other)

let declared =
  [ ("sign_reversed", "takes the two terms of the formula with the opposite signs");
    ("one_left_out", "leaves out the 1 of the formula");
    ("value_multiplied", "multiplies the value, where it is the angle that is multiplied");
    ("coefficients_added", "adds the two coefficients, as if sine and cosine were largest together");
    ("root_forgotten", "adds the squares of the coefficients and does not take the square root");
    ("larger_coefficient", "gives the larger of the two coefficients");
    ("sum_for_difference", "takes the sum of the angles for the difference, or the difference for the sum");
    ("other_function_angle", "gives the angle that fits the other function");
    ("product_given", "gives sin x cos x, not twice the product");
    ("other_square", "gives the square of the other function");
    ("half_forgotten", "leaves out the factor one half");
    ("other_product", "gives the product of the other two functions");
    ("values_multiplied", "multiplies the two values given");
    ("square_added", "adds the square in the denominator, where it is to be taken away");
    ("three_four_exchanged", "exchanges the 3 and the 4 of the formula");
    ("square_for_cube", "squares the value, where it is to be cubed");
    ("powers_sum_to_one", "takes the sum to be 1, as it is for the squares");
    ("whole_square_taken", "takes the whole of the square away from 1, not a part of it");
    ("other_function", "gives the other one of sine and cosine");
    ("denominator_left_out", "leaves out the denominator") ]

(* Each kind, its price and the mistakes that bear on it. *)
let kinds =
  [ ("cosine_2x_from_cosine", 1, [ "sign_reversed"; "one_left_out"; "value_multiplied" ]);
    ("cosine_2x_from_sine", 1, [ "sign_reversed"; "one_left_out" ]);
    ("largest_value", 1, [ "coefficients_added"; "root_forgotten"; "larger_coefficient" ]);
    ("combined_sine", 1, [ "sum_for_difference"; "other_function_angle" ]);
    ("combined_cosine", 1, [ "sum_for_difference"; "other_function_angle" ]);
    ("sine_2x_from_sum", 2, [ "sign_reversed"; "one_left_out"; "product_given" ]);
    ("sine_2x_from_difference", 2, [ "sign_reversed"; "one_left_out"; "product_given" ]);
    ("half_angle_sine", 2, [ "other_square"; "half_forgotten" ]);
    ("half_angle_cosine", 2, [ "other_square"; "half_forgotten" ]);
    ("product_of_cosines", 2, [ "half_forgotten"; "other_product"; "values_multiplied" ]);
    ("product_of_sines", 2, [ "half_forgotten"; "other_product"; "values_multiplied" ]);
    ("tangent_2x", 2, [ "value_multiplied"; "square_added" ]);
    ("sine_3x", 3, [ "sign_reversed"; "value_multiplied"; "three_four_exchanged"; "square_for_cube" ]);
    ("cosine_3x", 3, [ "sign_reversed"; "value_multiplied"; "three_four_exchanged"; "square_for_cube" ]);
    ("fourth_powers", 3, [ "powers_sum_to_one"; "whole_square_taken" ]);
    ("sixth_powers", 3, [ "powers_sum_to_one"; "whole_square_taken" ]);
    ("sine_from_half_tangent", 3, [ "other_function"; "denominator_left_out" ]);
    ("cosine_from_half_tangent", 3, [ "other_function"; "denominator_left_out" ]) ]

(* ---- The questions generated -------------------------------------------------- *)

let number = function
  | Rhema_engine.Num n -> Rhema_number.to_float n
  | other -> failwith ("an answer of an unexpected type: " ^ Rhema_engine.describe_value other)

(* A mistake that the grammar says is not listed is not due. *)
let due slips = List.filter_map (fun (name, slip) -> match slip with Some s -> Some (name, s) | None -> None) slips

(* Far enough apart for WeBWorK: a whole answer is graded to 0.2% below 1000
   and any other to 1%. *)
let told_apart right slip =
  let gap = abs_float (slip -. right) and size = abs_float right in
  if close right (Float.round right) then size >= 1000.0 || gap > 0.002 *. size else gap > 0.01 *. size

let questions_at_each_budget = 6000
let met = Hashtbl.create 64

let show list = String.concat "; " (List.map (fun (n, v) -> Printf.sprintf "%s %g" n v) list)
let in_order list = List.sort compare (List.map fst list)

let examine cost (q : Rhema_engine.question) =
  let p = q.prompt in
  let kind = match Rhema_engine.attribute q.tree "kind" with Rhema_engine.Text t -> t | _ -> "?" in
  let wrong message = fail (Printf.sprintf "%s: %s, for %S" kind message p) in
  Hashtbl.replace met (kind, "") ();
  if Rhema_engine.consumption q.tree "cost" <> cost then wrong "the budget is not spent";
  match List.find_opt (fun (k, _, _) -> k = kind) kinds with
  | None -> wrong "an unknown kind"
  | Some (_, price, bearing) -> (
      if price <> cost then wrong (Printf.sprintf "asked at cost %d" cost);
      match (expected kind p, List.map number q.answers) with
      | exception (Failure m | Scanf.Scan_failure m) -> wrong m
      | exception End_of_file -> wrong "the question ends too soon"
      | (sentence, right, slips), answers ->
          if sentence <> p then wrong (Printf.sprintf "the wording is not %S" sentence);
          (match answers with [ a ] when close a right -> () | _ -> wrong (Printf.sprintf "the answer is not %g" right));
          if right = 0.0 then wrong "the answer is 0";
          if in_order slips <> List.sort compare bearing then wrong "the mistakes worked out are not those that bear on it";
          List.iter (fun (name, slip) -> if slip <> None && close (Option.get slip) right then wrong (name ^ " gives the right answer")) slips;
          let due = due slips in
          List.iter (fun (name, slip) -> if not (told_apart right slip) then wrong (name ^ " is too near the answer")) due;
          List.iteri (fun i (_, a) -> List.iteri (fun j (_, b) -> if i < j && close a b then wrong "two mistakes give one value") due) due;
          let listed =
            List.map
              (fun (m : Rhema_engine.mistaken) ->
                Hashtbl.replace met (kind, m.mistake) ();
                if List.assoc_opt m.mistake declared <> Some m.description then wrong (m.mistake ^ " is described in other words");
                match m.mistaken_answers with Some [ v ] -> (m.mistake, number v) | _ -> (m.mistake, nan))
              q.mistakes
          in
          let same = in_order listed = in_order due && List.for_all (fun (n, v) -> close v (List.assoc n due)) listed in
          if not same then wrong (Printf.sprintf "the mistakes listed are [%s], not [%s]" (show listed) (show due)))

let () =
  (* the workings of this file, on cases known beforehand *)
  let known what condition = if not condition then fail ("this file's own working: " ^ what) in
  known "3 sin x + 4 cos x is 5 at most" (close (peak (fun x -> (3.0 *. sin x) +. (4.0 *. cos x))) 5.0);
  known "sin x + cos x is 1 at 0 and at 90 degrees"
    (match reaches (fun x -> sin x +. cos x) 1.0 (-3.0 *. pi /. 4.0, pi /. 4.0) with [ a; b ] -> close a 0.0 && close b (pi /. 2.0) | _ -> false);
  known "a half has its cosine at 60 degrees" (close (the_one (fun x -> cos (3.0 *. x)) (of_cosine 0.5)) (-1.0));
  known "fractions" (fraction_after "x = " "x = -\\frac{3}{4}`" = (-3, 4) && printed (-3, 4) = "-\\frac{3}{4}" && fraction_after "" "7`" = (7, 1));
  let base = load_file "trig_identities.rhm" in
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at_each_budget - 1 do
      Random.init (seed + (100000 * cost));
      match Rhema_engine.generate spec with
      | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "cost %d seed %d: %s" cost seed m)
      | q -> examine cost q
    done
  done;
  List.iter
    (fun (kind, _, bearing) -> List.iter (fun m -> if not (Hashtbl.mem met (kind, m)) then fail (Printf.sprintf "never met: %s %s" kind m)) ("" :: bearing))
    kinds;
  (* the budget the grammar sets itself is the middle price, and a budget that
     no form has gives no question *)
  for seed = 0 to 19 do
    Random.init seed;
    (match Rhema_engine.generate base with
     | exception Rhema_engine.Generation_error m -> fail ("the grammar's own budget: " ^ m)
     | q -> if Rhema_engine.consumption q.tree "cost" <> 2 then fail "the grammar's own budget is not 2");
    List.iter
      (fun cost ->
        match Rhema_engine.generate (with_initial base "cost" cost) with
        | exception Rhema_engine.Generation_error _ -> ()
        | q -> fail (Printf.sprintf "budget %d gave a question: %s" cost q.prompt))
      [ 0; 4; 5 ]
  done;
  if !failures = 0 then print_endline "Rhema trigonometric identities tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d trigonometric identities test(s) failed." !failures);
    exit 1
  end
