(* Independent checks for genetics.rhm. Nothing here uses the grammar's
   formulas. The numbers are read back from the printed question, the sentence
   is written again from them and must be the very one printed, and the answer
   is found again by counting:

   - the offspring of a cross are all the pairs of what the two parents can
     hand on, for one gene and for two;
   - every family of so many children is gone through, each child being one of
     the four pairs of its parents;
   - strands of DNA and of RNA are really built and their bases counted;
   - the share of an allele for which so many are ill is searched for.

   Each mistake is found again by doing what its description says. The
   mistakes listed are those due and no other, each far enough from the answer
   for WeBWorK and no two of one value. *)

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
let within what low high n = if n < low || n > high then failwith (Printf.sprintf "%s out of range: %d" what n)

(* ---- Reading the question ------------------------------------------------------ *)

(* Every whole number printed, in the order of the sentence. A minus sign or
   a point is not part of one. *)
let numbers text =
  let found = ref [] and current = ref "" in
  let close_one () = if !current <> "" then found := int_of_string !current :: !found; current := "" in
  String.iter (fun c -> if c >= '0' && c <= '9' then current := !current ^ String.make 1 c else close_one ()) text;
  close_one ();
  List.rev !found

let has part text =
  let n = String.length part in
  let rec from i = i + n <= String.length text && (String.sub text i n = part || from (i + 1)) in
  from 0

let say = Printf.sprintf
let fl = float_of_int
let strange kind = failwith ("the numbers of a " ^ kind ^ " question are not as expected")

(* ---- Crosses ------------------------------------------------------------------- *)

let count test list = List.length (List.filter test list)
let share test list = fl (count test list) /. fl (List.length list)

(* A parent hands on either of its two letters; a child is a pair of them. *)
let cross one two = List.concat_map (fun a -> List.map (fun b -> (a, b)) (List.of_seq (String.to_seq two))) (List.of_seq (String.to_seq one))
let capital c = c <> Char.lowercase_ascii c
let dominant (a, b) = capital a || capital b
let recessive child = not (dominant child)
let mixed (a, b) = capital a <> capital b

(* Every family of n children, each one of the pairs. *)
let rec families n pairs = if n = 0 then [ [] ] else List.concat_map (fun rest -> List.map (fun child -> child :: rest) pairs) (families (n - 1) pairs)

let halving f low high =
  let rec go low high n =
    let middle = (low +. high) /. 2.0 in
    if n = 0 then middle else if f middle > 0.0 then go low middle (n - 1) else go middle high (n - 1)
  in
  go low high 200

let partner = function "adenine" -> "thymine" | "thymine" -> "adenine" | "guanine" -> "cytosine" | "cytosine" -> "guanine" | b -> failwith ("no base: " ^ b)

let expected kind p =
  match (kind, numbers p) with
  | ("carriers_dominant" | "carriers_recessive" | "carriers_again" | "test_cross_dominant" | "test_cross_recessive"), [ many ] ->
      within "offspring" 16 360 many;
      if many mod 4 <> 0 then failwith "the offspring do not come in fours";
      let other = if has "plant [`Aa`] is crossed with a plant [`Aa`]" p then "Aa" else "aa" in
      let of_them test children = fl many *. share test children in
      let children = cross "Aa" other in
      let asked, test, slips =
        match kind with
        | "carriers_dominant" -> ("show the dominant trait?", dominant, [ ("other_trait", Some (of_them recessive children)) ])
        | "carriers_recessive" -> ("show the recessive trait?", recessive, [ ("other_trait", Some (of_them dominant children)) ])
        | "carriers_again" -> ("have the genotype [`Aa`]?", mixed, [ ("pure_counted_too", Some (of_them dominant children)) ])
        | "test_cross_dominant" -> ("show the dominant trait?", dominant, [ ("both_carriers", Some (of_them dominant (cross "Aa" "Aa"))) ])
        | _ -> ("show the recessive trait?", recessive, [ ("both_carriers", Some (of_them recessive (cross "Aa" "Aa"))) ])
      in
      if (other = "aa") <> has "test_cross" kind then failwith "the plants are not those of the kind";
      ( say "The allele [`A`] is dominant over [`a`]. A plant [`Aa`] is crossed with a plant [`%s`]. Of [`%d`] offspring, how many are expected to %s" other many asked,
        of_them test children,
        slips )
  | "share_of_base", [ x ] ->
      within "share" 11 39 x;
      let base = List.find (fun b -> has ("of the bases are " ^ b ^ ".") p) [ "adenine"; "thymine"; "guanine"; "cytosine" ] in
      let asked = List.find (fun b -> has ("of the bases are " ^ b ^ "?") p) [ "adenine"; "thymine"; "guanine"; "cytosine" ] in
      if asked = base || asked = partner base then failwith "the base asked for is given";
      (* one strand with the base given and one other, and the strand across *)
      let strand = List.map (fun n -> if n <= 2 * x then base else asked) (range 1 100) in
      let bases = strand @ List.map partner strand in
      let per_cent test = 100.0 *. share test bases in
      if not (close (per_cent (( = ) base)) (fl x)) then failwith "the strands are not built as they should be";
      ( say "In a piece of double-stranded DNA [`%d`] per cent of the bases are %s. What percentage of the bases are %s?" x base asked,
        per_cent (( = ) asked),
        [ ("partner_given", Some (per_cent (( = ) (partner base)))); ("rest_not_halved", Some (per_cent (fun b -> b <> base && b <> partner base))) ] )
  | "coding_bases", [ n ] ->
      within "amino acids" 20 320 n;
      let chain = List.map (fun _ -> "GCU") (range 1 n) in
      let bases codons = fl (String.length (String.concat "" codons)) in
      ( say
          "A protein is built as a chain of [`%d`] amino acids. How many bases has the part of the messenger RNA that codes for it, from the codon of the first amino acid to the stop codon, with both of these counted?"
          n,
        bases (chain @ [ "UAA" ]),
        [ ("stop_forgotten", Some (bases chain)); ("one_base_each", Some (fl (List.length (chain @ [ "UAA" ])))) ] )
  | "share_of_allele", [ pure; carry; without ] ->
      List.iter (within "plants" 2 60) [ pure; carry; without ];
      let plants carrier = List.concat_map (fun (n, letters) -> List.map (fun _ -> letters) (range 1 n)) [ (pure, "AA"); (carry, carrier); (without, "aa") ] in
      let of_a plants = share capital (List.of_seq (String.to_seq (String.concat "" plants))) in
      ( say
          "Of the plants in a field [`%d`] have the genotype [`AA`], [`%d`] have [`Aa`] and [`%d`] have [`aa`]. What fraction of all the alleles of this gene in the field are [`A`]?"
          pure carry without,
        of_a (plants "Aa"),
        [ ("carriers_left_out", Some (of_a (plants "aa"))); ("carriers_counted_whole", Some (of_a (plants "AA"))) ] )
  | ("two_genes_carriers" | "two_genes_mixed"), [ many ] ->
      within "offspring" 16 480 many;
      if many mod 16 <> 0 then failwith "the offspring do not come in sixteens";
      let first = if has "crossed with a plant [`Aa" p then "Aa" else "aa" in
      let second = if has "Bb`]. Of" p then "Bb" else "bb" in
      if (first = "Aa" && second = "Bb") <> (kind = "two_genes_carriers") then failwith "the plants are not those of the kind";
      let one_word = if has "the dominant trait of the first" p then "dominant" else "recessive" in
      let two_word = if has "the dominant trait of the second" p then "dominant" else "recessive" in
      let test word = if word = "dominant" then dominant else recessive in
      (* every pair for the first gene with every pair for the second *)
      let offspring one two = List.concat_map (fun a -> List.map (fun b -> (a, b)) (cross "Bb" two)) (cross "Aa" one) in
      let both (a, b) = test one_word a && test two_word b in
      ( say
          "The alleles [`A`] and [`B`] of two genes are dominant over [`a`] and [`b`], and the genes are inherited independently. A plant [`AaBb`] is crossed with a plant [`%s%s`]. Of [`%d`] offspring, how many are expected to show the %s trait of the first gene and the %s trait of the second?"
          first second many one_word two_word,
        fl many *. share both (offspring first second),
        ("first_gene_only", Some (fl many *. share (fun (a, _) -> test one_word a) (offspring first second)))
        :: (if kind = "two_genes_carriers" then [] else [ ("same_ratio_always", Some (fl many *. share both (offspring "Aa" "Bb"))) ]) )
  | "carriers_in_population", [ one_in; people ] ->
      within "people" 48 8640 people;
      let ill = 1.0 /. fl one_in in
      let q = halving (fun q -> (q *. q) -. ill) 0.0 1.0 in
      let carriers q = fl people *. ((q *. (1.0 -. q)) +. ((1.0 -. q) *. q)) in
      let found = carriers q in
      if not (close found (Float.round found)) then failwith "the carriers are not whole";
      if close found (fl one_in) || close found (fl people) then failwith "the answer is a number printed";
      ( say
          "An illness is shown only by people who have a recessive allele twice. In a population in Hardy-Weinberg equilibrium one person in [`%d`] has it. How many of [`%d`] people are expected to be carriers, with the allele once?"
          one_in people,
        found,
        [ ("two_forgotten", Some (fl people *. q *. (1.0 -. q))); ("root_not_taken", Some (carriers ill)); ("free_of_it", Some (fl people *. (1.0 -. q) *. (1.0 -. q))) ] )
  | ("family_of_carriers" | "family_with_carrier"), [ n; k ] ->
      within "children" 3 6 n;
      within "children asked for" 1 (n - 1) k;
      let other = if kind = "family_of_carriers" then "Aa" else "aa" in
      let word = if has "the dominant trait?" p then "dominant" else "recessive" in
      let test = if word = "dominant" then dominant else recessive in
      let all = families n (cross "Aa" other) in
      let found = share (fun family -> count test family = k) all in
      let single = share (fun family -> List.for_all2 (fun child place -> test child = (place <= k)) family (range 1 n)) all in
      let turned = share (fun family -> count (fun child -> not (test child)) family = k) all in
      ( say
          "The allele [`A`] is dominant over [`a`]. The parents of a family have the genotypes [`Aa`] and [`%s`], and they have [`%d`] children. What is the probability that exactly [`%d`] of the children show%s the %s trait?"
          other n k
          (if k = 1 then "s" else "")
          word,
        found,
        ("orders_forgotten", Some single)
        :: (* with aa both traits are equally likely *)
        (if other = "aa" then [] else [ ("other_trait", if close turned found || close turned single then None else Some turned) ]) )
  | "risk_of_child", [ 1; rate ] ->
      within "rate" 10 90 rate;
      let children = cross "Aa" "Aa" in
      (* the woman is one of the healthy children, or one of all of them *)
      let carrier among = share mixed among in
      let ill_child = share recessive children in
      let risk woman = woman *. (1.0 /. fl rate) *. ill_child in
      ( say
          "An illness is shown only by people who have a recessive allele twice. A woman is healthy, and so are her parents, but her %s has the illness. Her husband is healthy and is a carrier with probability [`\\frac{1}{%d}`]. What is the probability that their first child has the illness?"
          (if has "her brother" p then "brother" else "sister")
          rate,
        risk (carrier (List.filter dominant children)),
        [ ("health_not_used", Some (risk (carrier children))); ("quarter_forgotten", Some (carrier (List.filter dominant children) /. fl rate)) ] )
  | "recombination", [ a; b; c; d ] ->
      let all = a + b + c + d in
      if all mod 100 <> 0 || all < 200 || all > 1000 then failwith "a strange number of offspring";
      if c + d >= a + b then failwith "more recombinants than others";
      let per_cent part whole = 100.0 *. fl part /. fl whole in
      let found = per_cent (all - a - b) all in
      if List.exists (fun n -> close found (fl n)) [ a; b; c; d ] then failwith "the answer is a number printed";
      ( say
          "A plant got the alleles [`A`] and [`B`] of two linked genes from one parent and [`a`] and [`b`] from the other. It is crossed with a plant [`aabb`]. Of the offspring [`%d`] are [`AaBb`], [`%d`] are [`aabb`], [`%d`] are [`Aabb`] and [`%d`] are [`aaBb`]. What percentage of the offspring are recombinants?"
          a b c d,
        found,
        [ ("one_class_only", Some (per_cent c all)); ("compared_with_others", Some (per_cent (c + d) (a + b))) ] )
  | _ -> strange kind

let declared =
  [ ("other_trait", "counts those that show the other trait");
    ("pure_counted_too", "counts all that show the dominant trait, the pure ones too");
    ("both_carriers", "works as if both parents were carriers");
    ("partner_given", "gives the share of the base that it is paired with");
    ("rest_not_halved", "gives the other two bases together");
    ("stop_forgotten", "leaves out the stop codon");
    ("one_base_each", "counts one base for an amino acid, not three");
    ("carriers_left_out", "leaves out the alleles that the carriers have");
    ("carriers_counted_whole", "counts a carrier as if it had the allele twice");
    ("first_gene_only", "looks at the first gene only");
    ("same_ratio_always", "takes the ratio 9 : 3 : 3 : 1, which needs two parents that carry both genes");
    ("two_forgotten", "leaves out the factor 2, though the allele can come from either parent");
    ("root_not_taken", "takes the share of the ill for the share of the allele");
    ("free_of_it", "gives those who do not have the allele at all");
    ("orders_forgotten", "works out one order of the children only");
    ("health_not_used", "takes one half, and does not use that the woman is healthy");
    ("quarter_forgotten", "leaves out that only one child in four of two carriers is ill");
    ("one_class_only", "counts one of the two classes of recombinants");
    ("compared_with_others", "divides by the other offspring, not by all") ]

(* Each kind, its price and the mistakes that bear on it. *)
let kinds =
  [ ("carriers_dominant", 1, [ "other_trait" ]);
    ("carriers_recessive", 1, [ "other_trait" ]);
    ("carriers_again", 1, [ "pure_counted_too" ]);
    ("test_cross_dominant", 1, [ "both_carriers" ]);
    ("test_cross_recessive", 1, [ "both_carriers" ]);
    ("share_of_base", 1, [ "partner_given"; "rest_not_halved" ]);
    ("coding_bases", 1, [ "stop_forgotten"; "one_base_each" ]);
    ("share_of_allele", 2, [ "carriers_left_out"; "carriers_counted_whole" ]);
    ("two_genes_carriers", 2, [ "first_gene_only" ]);
    ("two_genes_mixed", 2, [ "first_gene_only"; "same_ratio_always" ]);
    ("carriers_in_population", 2, [ "two_forgotten"; "root_not_taken"; "free_of_it" ]);
    ("family_of_carriers", 3, [ "orders_forgotten"; "other_trait" ]);
    ("family_with_carrier", 3, [ "orders_forgotten" ]);
    ("risk_of_child", 3, [ "health_not_used"; "quarter_forgotten" ]);
    ("recombination", 3, [ "one_class_only"; "compared_with_others" ]) ]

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
      | exception Failure m -> wrong m
      | (sentence, right, slips), answers ->
          if sentence <> p then wrong (Printf.sprintf "the wording is not %S" sentence);
          (match answers with [ a ] when close a right -> () | _ -> wrong (Printf.sprintf "the answer is not %g" right));
          if abs_float right < 1e-6 then wrong "the answer is 0";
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
  known "a cross of two carriers" (count recessive (cross "Aa" "Aa") = 1 && count mixed (cross "Aa" "Aa") = 2);
  known "the families of two children" (List.length (families 2 (cross "Aa" "aa")) = 16);
  known "one half of two children" (close (share (fun f -> count recessive f = 1) (families 2 (cross "Aa" "aa"))) 0.5);
  let base = load_file "genetics.rhm" in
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
  if !failures = 0 then print_endline "Rhema genetics tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d genetics test(s) failed." !failures);
    exit 1
  end
