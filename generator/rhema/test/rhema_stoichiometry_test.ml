(* Independent checks for stoichiometry.rhm. Nothing here uses the grammar's
   formulas: neither the molar mass times the number in front of the formula
   times the turns, nor 24 times a count, nor a share of an expected mass is
   written anywhere. Every question is matched against the whole sentence of
   its form, each number in the sentence is read from its place (the
   constants too: the 24 cubic decimetres of a mole of gas, the 1000 cubic
   centimetres of a cubic decimetre), the equation is read back from its
   LaTeX and every formula in it is taken apart into its atoms, and the
   answer is found again from what a reaction is, in exact fractions:

   - a formula is read atom by atom, with its small numbers and its
     brackets (Mg(OH)2 has one magnesium, two oxygen and two hydrogen
     atoms); the molar mass of a formula is the relative atomic mass of
     each of its atoms added up, with the atomic masses of the textbooks
     (H 1, C 12, N 14, O 16, Na 23, Mg 24, Al 27, S 32, Ca 40, Fe 56,
     Cu 64), and each molar mass a question prints must be that one;
   - each substance a question names has its formula, known here apart
     from the grammar (oxygen is O2, iron oxide Fe2O3, ...), and must stand
     in the equation, on the side it is said to be on; an equation must be
     balanced, atom by atom, and so keeps the mass;
   - a reaction is run in a flask, one turn of the equation at a time: each
     turn takes from the flask as many moles of each reactant as the number
     in front of its formula and puts in as many moles of each product,
     until a reactant that is weighed out has too little left for a whole
     turn (then the part of a turn that it has is made); a reactant that is
     not weighed out is taken to be in excess;
   - a mole of a substance weighs its molar mass, and the moles in a mass
     are the times the molar mass goes into it;
   - a gas jar is filled one cubic decimetre at a time, each holding a
     share of a mole (one over the cubic decimetres of a mole), to find the
     moles in a volume; the volume of an amount is a mole's volume for each
     whole mole and a part of it for the part of a mole; a volume in cubic
     decimetres is put into cubic centimetres by the 1000 cubic centimetres
     of each;
   - a yield of y per cent is y hundredths of the mass the flask gives.

   The engine's answer must be the very fraction found. Form by form:

   - molar_mass: the atoms of the formula printed, with the atomic masses
     printed, which must be those of the elements of the formula, in the
     order they first come in it, and the true ones. The mistake
     subscripts_ignored takes each element of the formula once.
   - mole_ratio: the moles printed of the first substance are put in the
     flask, and the moles of the second that come out are counted. The
     mistake ratio_ignored runs the flask with an equation whose numbers in
     front of the formulas are all 1; ratio_inverted runs it with the
     numbers of the two substances exchanged. The promise: the answer is
     not the amount printed, so that the two substances never have the
     same number in front of their formulas.
   - volume_in_dm3, volume_in_cm3: the jar holding the moles printed; the
     mistake divided_for_multiplied (volume_in_dm3 alone) gives the moles
     over the volume of a mole, and dm3_kept (volume_in_cm3 alone) the
     volume in cubic decimetres. moles_from_volume: the jar filled to the
     volume printed; the mistake multiplied_for_divided (this kind alone)
     gives the volume times the volume of a mole.
   - reacting_mass: the moles in the mass printed go into the flask, and
     the moles of the product that come out are weighed. The mistake
     ratio_ignored runs the one-to-one flask; masses_in_ratio takes the
     mass of the product to be the mass printed times its number in the
     equation over the number of the reactant. The promise: the answer is
     not the mass printed.
   - gas_from_mass: as reacting_mass, the product being a gas, which fills
     the jar. ratio_ignored runs the one-to-one flask; wrong_molar_mass
     takes the moles in the mass printed with the molar mass of the gas.
     The promises: the product is a gas at room temperature, and the
     answer is not the 24 cubic decimetres of a mole.
   - percentage_yield: the mass the flask gives, and the hundredths of it
     that the mass made is. The mistake reactant_mass_used puts the mass of
     the reactant in place of that mass, and ratio_ignored puts the mass
     the one-to-one flask gives; each is listed where it comes to 100 per
     cent or less, and nowhere else.
   - limiting_product, excess_left: both reactants are weighed into the
     flask, which runs until one is used up; the mass of the product made,
     or of the reactant left. The mistake excess_used (limiting_product
     alone) runs the flask with the reactant that runs out taken to be in
     excess; whole_excess_given (excess_left alone) gives the whole mass
     of the reactant that is left. The promises: each reactant is weighed
     out for a whole number of turns, 1 to 10, the two being different, so
     that one reactant is left; the answer is neither of the two masses
     printed.
   - mass_at_yield: the mass the flask gives, at the yield printed. The
     mistake yield_forgotten gives the mass of the flask, yield_divided
     that mass over the yield. The promise: the answer is not the mass
     printed.

   In the forms of one reactant and one product the mass weighed is a
   whole number of turns of the equation: 1 to 20, or 10 to 50 in tens in
   the two forms of a yield, which is 50 to 90 per cent in tens. Every mass
   printed is a whole number of grams. The word "mole" follows the number 1
   and "moles" any other number, and no unit is in the plural after the
   number 1.

   Besides the answers: the mistakes that bear on a question are listed, in
   the order of their declarations, each with the value found here,
   described in the words of the header's list, and far enough from the
   right answer for WeBWorK's grading (one part in a thousand) not to take
   it for right: more than 1% away, or, where the right answer is a whole
   number, which the engine has graded more tightly, a different number
   more than 0.2% away below 1000; a mistake that comes to the right answer
   or that is not listed for the question's numbers is left out, and no
   other; no two mistakes that are listed on a question give one number;
   each of the thirteen mistakes is listed on some question of each kind it
   bears on. That distance is not left to the questions that happen to be
   drawn: every combination of numbers of every form is worked through, the
   number of combinations that are asked and that are turned away is fixed
   for each kind, with the number on which each mistake is listed. Each
   kind appears at its price alone and spends its budget; a budget outside
   1..3 gives no question; the budget the grammar sets itself is the middle
   price; and the numbers each form is asked with are exactly those the
   grammar offers, none missing and none more: each by itself, and the
   whole combination of the reaction and its numbers where a form has few
   enough combinations for all of them to come up. The ranges (the
   reactions, compounds and gases offered, and the numbers) and the
   descriptions are the only things taken from the grammar. The weights are
   not looked at.

   The working of this file is itself tried first: the fractions, the
   reading of a formula, an equation and a sentence, the flask and the jar
   against textbook cases whose answers are known. *)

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

(* Two numbers that agree to one part in a thousand million, or to that much
   of a unit where they are small. *)
let same a b = Float.abs (a -. b) <= 1e-9 *. Float.max 1.0 (Float.max (Float.abs a) (Float.abs b))

let ints first last = List.init (last - first + 1) (fun n -> first + n)
let by step first last = List.map (fun n -> step * n) (ints first last)

(* ---- Exact fractions -------------------------------------------------------- *)

(* A fraction in lowest terms with a positive denominator. *)
type fraction = { top : int; bottom : int }

let rec gcd a b = if b = 0 then abs a else gcd b (a mod b)

let fraction n d =
  if d = 0 then failwith "a fraction over 0";
  let g = gcd n d * if d < 0 then -1 else 1 in
  { top = n / g; bottom = d / g }

let of_int n = fraction n 1
let nothing = of_int 0
let one = of_int 1
let plus a b = fraction ((a.top * b.bottom) + (b.top * a.bottom)) (a.bottom * b.bottom)
let minus a b = fraction ((a.top * b.bottom) - (b.top * a.bottom)) (a.bottom * b.bottom)
let times a b = fraction (a.top * b.top) (a.bottom * b.bottom)
let over a b = fraction (a.top * b.bottom) (a.bottom * b.top)
let positive a = a.top > 0
let less a b = positive (minus b a)
let smaller a b = if less b a then b else a
let is_whole a = a.bottom = 1
let worth a = float_of_int a.top /. float_of_int a.bottom
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom

(* The whole part of a fraction that is not below nothing. *)
let whole_part a = a.top / a.bottom

(* Something done so many times. *)
let rec repeated count change thing = if count <= 0 then thing else repeated (count - 1) change (change thing)

(* ---- A question that is not to be asked ---------------------------------------- *)

(* Numbers that a form promises not to be asked with. *)
exception Turned_away of string

let turn_away reason = raise (Turned_away reason)
let read_off = "the answer is a number of the same sort that the question prints"

(* A right answer that is one of the numbers of its sort a question prints. *)
let not_printed printed right = if List.mem right printed then turn_away read_off

(* ---- Atoms and formulas ----------------------------------------------------------- *)

(* Relative atomic masses, to the whole number, as the textbooks give them. *)
let atomic_masses =
  [ ("H", 1); ("C", 12); ("N", 14); ("O", 16); ("Na", 23); ("Mg", 24); ("Al", 27); ("S", 32); ("Ca", 40); ("Fe", 56); ("Cu", 64) ]

let atomic_mass element =
  match List.assoc_opt element atomic_masses with Some mass -> mass | None -> failwith ("an element without an atomic mass: " ^ element)

(* A formula: the atoms of each element, in the order the elements first
   come in it. *)
type formula = (string * int) list

(* Atoms added to a formula, keeping the order of first coming. *)
let add_atoms (formula : formula) element count : formula =
  if List.mem_assoc element formula then List.map (fun (e, n) -> if e = element then (e, n + count) else (e, n)) formula else formula @ [ (element, count) ]

(* The atoms of a formula, whatever the order: what two formulas share
   when they are of one substance. *)
let atoms (formula : formula) = List.sort compare formula

let is_upper c = c >= 'A' && c <= 'Z'
let is_lower c = c >= 'a' && c <= 'z'
let is_digit c = c >= '0' && c <= '9'

(* A formula as LaTeX writes it inside \mathrm: elements, each followed by
   its small number where it has more than one atom (_2, or _{12} for a
   number of two figures), and groups in brackets with their own small
   number. *)
let read_formula text : formula =
  let n = String.length text and pos = ref 0 in
  let peek () = if !pos < n then Some text.[!pos] else None in
  let digits () =
    let start = !pos in
    while (match peek () with Some c -> is_digit c | None -> false) do incr pos done;
    String.sub text start (!pos - start)
  in
  let small_number () =
    match peek () with
    | Some '_' -> (
        incr pos;
        match peek () with
        | Some '{' ->
            incr pos;
            let written = digits () in
            if peek () <> Some '}' then failwith ("a small number is not closed in " ^ text);
            incr pos;
            if String.length written < 2 || written.[0] = '0' then failwith ("a small number of one figure in braces in " ^ text);
            int_of_string written
        | Some c when is_digit c && c >= '2' ->
            incr pos;
            Char.code c - Char.code '0'
        | _ -> failwith ("a small number that is not one in " ^ text))
    | _ -> 1
  in
  let rec group () =
    let found = ref [] in
    let continue = ref true in
    while !continue do
      match peek () with
      | Some c when is_upper c ->
          incr pos;
          let element = if (match peek () with Some d -> is_lower d | None -> false) then (incr pos; String.sub text (!pos - 2) 2) else String.make 1 c in
          ignore (atomic_mass element);
          let count = small_number () in
          found := add_atoms !found element count
      | Some '(' ->
          incr pos;
          let inner = group () in
          if peek () <> Some ')' then failwith ("a bracket is not closed in " ^ text);
          incr pos;
          let count = small_number () in
          if count < 2 then failwith ("a bracket without a small number in " ^ text);
          List.iter (fun (element, atoms) -> found := add_atoms !found element (atoms * count)) inner
      | _ -> continue := false
    done;
    if !found = [] then failwith ("an empty formula in " ^ text);
    !found
  in
  let formula = group () in
  if !pos <> n then failwith ("not a formula: " ^ text);
  formula

(* The molar mass of a formula, with the atomic masses given: each atom
   weighs the atomic mass of its element. *)
let molar_with masses (formula : formula) =
  List.fold_left
    (fun sum (element, count) ->
      match List.assoc_opt element masses with Some mass -> sum + repeated count (fun s -> s + mass) 0 | None -> failwith ("no atomic mass for " ^ element))
    0 formula

let molar_mass formula = molar_with atomic_masses formula

(* The substances a question may name, with their formulas, known here apart
   from the grammar, and whether each is a gas at room temperature. *)
let substances =
  [ ("water", [ ("H", 2); ("O", 1) ], false); ("carbon dioxide", [ ("C", 1); ("O", 2) ], true);
    ("calcium carbonate", [ ("Ca", 1); ("C", 1); ("O", 3) ], false); ("sulfuric acid", [ ("H", 2); ("S", 1); ("O", 4) ], false);
    ("ammonia", [ ("N", 1); ("H", 3) ], true); ("glucose", [ ("C", 6); ("H", 12); ("O", 6) ], false);
    ("sodium carbonate", [ ("Na", 2); ("C", 1); ("O", 3) ], false); ("aluminium oxide", [ ("Al", 2); ("O", 3) ], false);
    ("iron oxide", [ ("Fe", 2); ("O", 3) ], false); ("copper sulfate", [ ("Cu", 1); ("S", 1); ("O", 4) ], false);
    ("magnesium hydroxide", [ ("Mg", 1); ("O", 2); ("H", 2) ], false); ("ethanol", [ ("C", 2); ("H", 6); ("O", 1) ], false);
    ("magnesium", [ ("Mg", 1) ], false); ("oxygen", [ ("O", 2) ], true); ("magnesium oxide", [ ("Mg", 1); ("O", 1) ], false);
    ("calcium oxide", [ ("Ca", 1); ("O", 1) ], false); ("nitrogen", [ ("N", 2) ], true); ("hydrogen", [ ("H", 2) ], true);
    ("methane", [ ("C", 1); ("H", 4) ], true); ("aluminium", [ ("Al", 1) ], false); ("iron", [ ("Fe", 1) ], false);
    ("carbon monoxide", [ ("C", 1); ("O", 1) ], true) ]

let substance name =
  match List.find_opt (fun (n, _, _) -> n = name) substances with Some (_, formula, _) -> formula | None -> failwith ("a substance not known here: " ^ name)

let is_gas name = match List.find_opt (fun (n, _, _) -> n = name) substances with Some (_, _, gas) -> gas | None -> false
let substance_molar name = molar_mass (substance name)

(* ---- Equations -------------------------------------------------------------------- *)

type term = { count : int; formula : formula }
type equation = { reactants : term list; products : term list }

(* A term of an equation as LaTeX writes it: the number in front, where it
   is more than 1, then a thin space, then the formula. *)
let read_term text =
  if Str.string_match (Str.regexp "\\(\\([1-9][0-9]*\\)\\\\,\\)?\\\\mathrm{\\(.*\\)}$") text 0 then begin
    let count = match Str.matched_group 2 text with written -> int_of_string written | exception Not_found -> 1 in
    let inside = Str.matched_group 3 text in
    if count < 2 && (match Str.matched_group 2 text with _ -> true | exception Not_found -> false) then failwith ("a number 1 written in front of " ^ text);
    { count; formula = read_formula inside }
  end
  else failwith ("not a term of an equation: " ^ text)

(* The atoms of one side of an equation, all together. *)
let side_atoms terms =
  atoms (List.fold_left (fun sum t -> List.fold_left (fun s (e, n) -> add_atoms s e (t.count * n)) sum t.formula) [] terms)

(* An equation as LaTeX writes it; it must be balanced, atom by atom. *)
let read_equation text =
  match Str.split_delim (Str.regexp_string " \\rightarrow ") text with
  | [ left; right ] ->
      let side s = List.map read_term (Str.split_delim (Str.regexp_string " + ") s) in
      let equation = { reactants = side left; products = side right } in
      if side_atoms equation.reactants <> side_atoms equation.products then failwith ("an equation that is not balanced: " ^ text);
      let all = equation.reactants @ equation.products in
      if List.length (List.sort_uniq compare (List.map (fun t -> atoms t.formula) all)) <> List.length all then failwith ("a substance twice in " ^ text);
      equation
  | _ -> failwith ("not an equation: " ^ text)

(* The mass on each side of an equation, which must be one. *)
let side_mass terms = List.fold_left (fun sum t -> sum + (t.count * molar_mass t.formula)) 0 terms

(* Where a substance stands in an equation. *)
type side = Reactant | Product

let find_in equation name =
  let wanted = atoms (substance name) in
  let on terms = List.find_opt (fun t -> atoms t.formula = wanted) terms in
  match (on equation.reactants, on equation.products) with
  | Some t, None -> (Reactant, t)
  | None, Some t -> (Product, t)
  | _ -> failwith (name ^ " does not stand once in the equation")

let reactant equation name = match find_in equation name with Reactant, t -> t | Product, _ -> failwith (name ^ " is made, not used, by the reaction")
let product equation name = match find_in equation name with Product, t -> t | Reactant, _ -> failwith (name ^ " is used, not made, by the reaction")

(* The same equation with every number in front of a formula 1. *)
let one_to_one equation =
  let ones = List.map (fun t -> { t with count = 1 }) in
  { reactants = ones equation.reactants; products = ones equation.products }

(* The same equation with the numbers in front of two of its formulas
   exchanged. *)
let exchanged equation a b =
  let swap t = if atoms t.formula = atoms a.formula then { t with count = b.count } else if atoms t.formula = atoms b.formula then { t with count = a.count } else t in
  { reactants = List.map swap equation.reactants; products = List.map swap equation.products }

(* ---- The flask -------------------------------------------------------------------- *)

(* What a flask holds: so many moles of each substance, by its atoms. A
   reactant that is not weighed out is not in it, and is taken to be in
   excess. *)
type flask = { held : ((string * int) list * fraction) list; turns : fraction }

let amount flask formula = Option.value ~default:nothing (List.assoc_opt (atoms formula) flask.held)

let put formula moles flask =
  let key = atoms formula in
  { flask with held = (key, plus (amount flask formula) moles) :: List.remove_assoc key flask.held }

(* The most turns a flask is run for. *)
let most_turns = 1000

(* The reaction is run one turn at a time; a turn takes the reactants that
   are weighed out from the flask, as many moles of each as the number in
   front of its formula, and puts in the products. Where a reactant that is
   weighed out has too little left for a whole turn, the part of a turn it
   has is made, and the reaction stops. *)
let run equation ~weighed =
  if weighed = [] then failwith "nothing is weighed out";
  List.iter (fun (formula, _) -> if not (List.exists (fun t -> atoms t.formula = atoms formula) equation.reactants) then failwith "what is weighed out is no reactant") weighed;
  let start = List.fold_left (fun flask (formula, moles) -> put formula moles flask) { held = []; turns = nothing } weighed in
  let limited = List.filter (fun t -> List.mem_assoc (atoms t.formula) start.held) equation.reactants in
  let rec go flask =
    if less (of_int most_turns) flask.turns then failwith "the reaction does not stop";
    let part = List.fold_left (fun part t -> smaller part (over (amount flask t.formula) (of_int t.count))) one limited in
    if not (positive part) then flask
    else
      let take flask t = put t.formula (times (of_int (-t.count)) part) flask and give flask t = put t.formula (times (of_int t.count) part) flask in
      let flask = List.fold_left give (List.fold_left take flask limited) equation.products in
      let flask = { flask with turns = plus flask.turns part } in
      if part = one then go flask else flask
  in
  go start

(* ---- Masses and the gas jar ------------------------------------------------- *)

(* The moles in a mass: the times that the molar mass goes into it. *)
let moles_in ~molar grams = over grams (of_int molar)

(* The mass of an amount: the molar mass for each mole. *)
let mass_of ~molar moles = times moles (of_int molar)

(* The true volume of a mole of gas at room temperature and pressure, in
   cubic decimetres, and the cubic centimetres of a cubic decimetre. *)
let volume_of_a_mole = 24
let cubic_centimetres_in_a_cubic_decimetre = 1000

(* The volume of an amount of gas: a mole's volume for each whole mole, and
   a part of it for the part of a mole. *)
let volume_of ~molar_volume moles =
  if less moles nothing then failwith "an amount below nothing";
  let whole = whole_part moles in
  let filled = repeated whole (fun v -> v + molar_volume) 0 in
  plus (of_int filled) (times (minus moles (of_int whole)) (of_int molar_volume))

(* The moles in a volume of gas: a jar is filled one cubic decimetre at a
   time, each holding one over the cubic decimetres of a mole. *)
let moles_in_volume ~molar_volume volume =
  if volume < 0 then failwith "a volume below nothing";
  let share = fraction 1 molar_volume in
  repeated volume (fun moles -> plus moles share) nothing

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

(* The names of the substances, the longest first. *)
let name_pattern =
  let names = List.sort (fun a b -> compare (String.length b, b) (String.length a, a)) (List.map (fun (n, _, _) -> n) substances) in
  "\\(" ^ String.concat "\\|" (List.map Str.quote names) ^ "\\)"

(* A sentence is written here with # where a whole number stands that is not
   below zero, with @ where a plural s may stand, with $ where something of
   LaTeX stands (an equation or a formula), with & where the name of a
   substance stands, and with * where a list of atomic masses stands. What
   stands in those places of a prompt that is the sentence from end to end. *)
let fields sentence prompt =
  let buffer = Buffer.create 256 and count = ref 0 in
  let literal = Buffer.create 64 in
  let flush () =
    Buffer.add_string buffer (Str.quote (Buffer.contents literal));
    Buffer.clear literal
  in
  let field pattern =
    flush ();
    incr count;
    Buffer.add_string buffer pattern
  in
  String.iter
    (fun c ->
      match c with
      | '#' -> field "\\([0-9]+\\)"
      | '@' -> field "\\(s?\\)"
      | '$' -> field "\\([^`]+\\)"
      | '&' -> field name_pattern
      | '*' -> field "\\([^.]+\\)"
      | c -> Buffer.add_char literal c)
    sentence;
  flush ();
  if Str.string_match (Str.regexp (Buffer.contents buffer)) prompt 0 && Str.match_end () = String.length prompt then
    List.init !count (fun n -> Str.matched_group (n + 1) prompt)
  else failwith "the wording is not the expected one"

(* The one of several wordings that a prompt has, by its name, and what
   stands in its places. *)
let one_wording wordings prompt =
  match List.filter_map (fun (name, sentence) -> match fields sentence prompt with found -> Some (name, found) | exception Failure _ -> None) wordings with
  | [ found ] -> found
  | _ -> failwith "the wording is not one of those expected"

(* A number and the plural mark of the word "mole" after it. *)
let moles_word number mark =
  if (number = 1) <> (mark = "") then failwith (Printf.sprintf "%d is followed by \"mole%s\"" number mark);
  number

(* Whether a prompt has a word in the plural after the number 1. *)
let plural_after_one prompt =
  let pattern = Str.regexp "\\[`1`\\] \\([a-z]+\\)\\( \\([a-z]+\\)\\)?" in
  let rec go from =
    match Str.search_forward pattern prompt from with
    | exception Not_found -> false
    | _ ->
        let word = Str.matched_group 1 prompt and next = Str.match_end () in
        let word = if word = "cubic" then (try Str.matched_group 3 prompt with Not_found -> word) else word in
        word.[String.length word - 1] = 's' || go next
  in
  go 0

(* A formula printed in a question, as \mathrm{...}. *)
let printed_formula text =
  if Str.string_match (Str.regexp "\\\\mathrm{\\(.*\\)}$") text 0 then read_formula (Str.matched_group 1 text) else failwith ("not a formula: " ^ text)

(* A list of atomic masses as a question prints it: "H [`1`] and O [`16`]",
   or "Ca [`40`], C [`12`] and O [`16`]". *)
let read_atomic_list text =
  let item = Str.regexp "\\([A-Z][a-z]?\\) \\[`\\([0-9]+\\)`\\]" in
  let rec go from found =
    match Str.search_forward item text from with
    | exception Not_found -> List.rev found
    | _ -> go (Str.match_end ()) ((Str.matched_group 1 text, integer (Str.matched_group 2 text)) :: found)
  in
  let items = go 0 [] in
  let written = List.map (fun (e, m) -> Printf.sprintf "%s [`%d`]" e m) items in
  let rec joined = function [] -> "" | [ x ] -> x | [ x; y ] -> x ^ " and " ^ y | x :: rest -> x ^ ", " ^ joined rest in
  if List.length items < 2 || joined written <> text then failwith ("not a list of atomic masses: " ^ text);
  items

(* What was generated besides the kinds: each choice the grammar offers. *)
let noted : (string, string list) Hashtbl.t = Hashtbl.create 64

let note topic choice =
  let so_far = Option.value ~default:[] (Hashtbl.find_opt noted topic) in
  if not (List.mem choice so_far) then Hashtbl.replace noted topic (choice :: so_far)

let note_number topic n = note topic (string_of_int n)

(* Whether WeBWorK, which grades to one part in a thousand, tells a mistaken
   answer from the right one: it is more than 1% away. A right answer that
   is a whole number is graded more tightly by the engine (no other whole
   number passes), so there a different number is enough, more than 0.2%
   away below 1000. *)
let told_apart ~whole right slip =
  if whole then (not (same slip right)) && (Float.abs right >= 1000.0 || Float.abs (slip -. right) > 0.002 *. Float.abs right)
  else Float.abs (slip -. right) > 0.01 *. Float.abs right

(* Whether a working has a mistake come to the right answer. *)
let comes_right (right, slips) name = List.assoc_opt name slips = Some (Some right)

(* The molar mass a question prints for a substance, which must be the one
   its formula gives. *)
let read_molar name text =
  let printed = integer text in
  if printed <> substance_molar name then failwith (Printf.sprintf "the molar mass of %s is printed as %d, not %d" name printed (substance_molar name));
  printed

(* The volume of a mole that a question prints, which must be the true one. *)
let read_molar_volume text =
  let printed = integer text in
  if printed <> volume_of_a_mole then failwith (Printf.sprintf "a mole of gas is said to take up %d cubic decimetres" printed);
  printed

(* The reaction of a pair of substances, as it is noted. *)
let pair_name equation source target = Printf.sprintf "%s to %s in %s" source target equation

(* ---- Price 1 ---------------------------------------------------------------- *)

let molar_sentence = "The relative atomic masses are *. Find the molar mass of &, [`$`], in grams per mole."

let work_molar ~masses (formula : formula) =
  let right = of_int (molar_with masses formula) in
  not_printed (List.map (fun (_, m) -> of_int m) masses) right;
  (* each element taken once *)
  let once = of_int (molar_with masses (List.map (fun (e, _) -> (e, 1)) formula)) in
  (right, [ ("subscripts_ignored", Some once) ])

let examine_molar prompt =
  match fields molar_sentence prompt with
  | [ list; name; written ] ->
      let masses = read_atomic_list list and formula = printed_formula written in
      if atoms formula <> atoms (substance name) then failwith (Printf.sprintf "%s is not %s" name written);
      if List.map fst masses <> List.map fst formula then failwith "the atomic masses printed are not those of the elements of the formula, in its order";
      List.iter (fun (e, m) -> if m <> atomic_mass e then failwith (Printf.sprintf "the atomic mass of %s is printed as %d" e m)) masses;
      note "molar_mass: compound" name;
      work_molar ~masses formula
  | _ -> failwith "three fields were expected"

let ratio_sentence = "In the reaction [`$`], how many moles of & are made from [`#`] mole@ of &?"

(* The moles of a product that a reactant weighed out gives, in the flask. *)
let made_from equation ~source ~target moles = amount (run equation ~weighed:[ (source.formula, moles) ]) target.formula

let work_ratio equation ~source ~target ~given =
  let given = of_int given in
  let right = made_from equation ~source ~target given in
  not_printed [ given ] right;
  ( right,
    [ ("ratio_ignored", Some (made_from (one_to_one equation) ~source ~target given));
      ("ratio_inverted", Some (made_from (exchanged equation source target) ~source ~target given)) ] )

let examine_ratio prompt =
  match fields ratio_sentence prompt with
  | [ written; target_name; given; mark; source_name ] ->
      let equation = read_equation written in
      let source = reactant equation source_name and target = product equation target_name in
      let given = moles_word (integer given) mark in
      note "mole_ratio: reaction" (pair_name written source_name target_name);
      note_number "mole_ratio: moles" given;
      note "mole_ratio: reaction and moles" (Printf.sprintf "%s | %d" (pair_name written source_name target_name) given);
      work_ratio equation ~source ~target ~given
  | _ -> failwith "five fields were expected"

let molar_volume_sentence = " A mole of any gas takes up [`#`] cubic decimetres at room temperature and pressure."
let cm3_sentence = " A cubic decimetre is [`#`] cubic centimetres."

let volume_sentences =
  [ ("volume_in_dm3", "Find the volume of [`#`] moles of &, in cubic decimetres." ^ molar_volume_sentence);
    ("moles_from_volume", "Find the amount of & in [`#`] cubic decimetres of the gas, in moles." ^ molar_volume_sentence);
    ("volume_in_cm3", "Find the volume of [`#`] moles of &, in cubic centimetres." ^ molar_volume_sentence ^ cm3_sentence) ]

let work_volume_dm3 ~molar_volume ~moles =
  let moles = of_int moles in
  let right = volume_of ~molar_volume moles in
  not_printed [ of_int molar_volume ] right;
  (right, [ ("divided_for_multiplied", Some (over moles (of_int molar_volume))) ])

let work_moles_from_volume ~molar_volume ~volume =
  (moles_in_volume ~molar_volume volume, [ ("multiplied_for_divided", Some (times (of_int volume) (of_int molar_volume))) ])

let work_volume_cm3 ~molar_volume ~cm3 ~moles =
  let in_dm3 = volume_of ~molar_volume (of_int moles) in
  let right = times in_dm3 (of_int cm3) in
  not_printed [ of_int cm3 ] right;
  (right, [ ("dm3_kept", Some in_dm3) ])

let examine_volume k prompt =
  let wording, found = one_wording volume_sentences prompt in
  if wording <> k then failwith ("the wording is that of " ^ wording);
  let gas_name found = if not (is_gas found) then failwith (found ^ " is not a gas") else note (k ^ ": gas") found in
  match (k, found) with
  | "volume_in_dm3", [ number; name; molar_volume ] ->
      gas_name name;
      let number = integer number and molar_volume = read_molar_volume molar_volume in
      note_number (k ^ ": moles") number;
      work_volume_dm3 ~molar_volume ~moles:number
  | "moles_from_volume", [ name; number; molar_volume ] ->
      gas_name name;
      let number = integer number and molar_volume = read_molar_volume molar_volume in
      note_number (k ^ ": volume") number;
      work_moles_from_volume ~molar_volume ~volume:number
  | "volume_in_cm3", [ number; name; molar_volume; cm3 ] ->
      gas_name name;
      let number = integer number and molar_volume = read_molar_volume molar_volume and cm3 = integer cm3 in
      if cm3 <> cubic_centimetres_in_a_cubic_decimetre then failwith (Printf.sprintf "a cubic decimetre is said to be %d cubic centimetres" cm3);
      note_number (k ^ ": moles") number;
      work_volume_cm3 ~molar_volume ~cm3 ~moles:number
  | _ -> failwith "three or four fields were expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

let molar_pair_sentence = " The molar mass of & is [`#`] and that of & is [`#`] grams per mole."
let mass_sentence = "In the reaction [`$`], find the mass of & made from [`#`] grams of &, in grams." ^ molar_pair_sentence
let gas_sentence = "In the reaction [`$`], find the volume of & made from [`#`] grams of &, in cubic decimetres." ^ molar_pair_sentence ^ molar_volume_sentence

(* The parts of a sentence that name each substance a second time, which
   must be the names given first. *)
let named_again first again = if first <> again then failwith (Printf.sprintf "%s is named again as %s" first again)

(* What the flask makes of a mass of a reactant: the moles of the product. *)
let product_moles equation ~source ~target ~molar grams = made_from equation ~source ~target (moles_in ~molar grams)

(* The turns that the moles of a reactant weighed out make, which must be
   whole. *)
let turns_of equation ~source moles =
  let flask = run equation ~weighed:[ (source.formula, moles) ] in
  if not (is_whole flask.turns) then failwith "the mass weighed is not a whole number of turns of the equation";
  whole_part flask.turns

let work_mass equation ~source ~target ~source_molar ~target_molar ~weighed =
  let grams = of_int weighed in
  let right = mass_of ~molar:target_molar (product_moles equation ~source ~target ~molar:source_molar grams) in
  not_printed [ grams ] right;
  ( right,
    [ ("ratio_ignored", Some (mass_of ~molar:target_molar (product_moles (one_to_one equation) ~source ~target ~molar:source_molar grams)));
      (* the masses go as the numbers in front of the formulas *)
      ("masses_in_ratio", Some (times grams (fraction target.count source.count))) ] )

let work_gas equation ~source ~target ~source_molar ~target_molar ~molar_volume ~weighed =
  let grams = of_int weighed in
  let volume equation ~molar = volume_of ~molar_volume (product_moles equation ~source ~target ~molar grams) in
  let right = volume equation ~molar:source_molar in
  not_printed [ of_int molar_volume ] right;
  (right, [ ("ratio_ignored", Some (volume (one_to_one equation) ~molar:source_molar)); ("wrong_molar_mass", Some (volume equation ~molar:target_molar)) ])

(* The equation and the two substances of a sentence of one reactant and
   one product, with their molar masses. *)
let read_pair k written ~target_name ~source_name ~names_again ~molars =
  let equation = read_equation written in
  let source = reactant equation source_name and target = product equation target_name in
  (match names_again with
   | [ s; t ] -> named_again source_name s; named_again target_name t
   | _ -> failwith "two names were expected");
  let source_molar, target_molar = match molars with [ s; t ] -> (read_molar source_name s, read_molar target_name t) | _ -> failwith "two molar masses were expected" in
  note (k ^ ": reaction") (pair_name written source_name target_name);
  (equation, source, target, source_molar, target_molar)

let examine_mass prompt =
  match fields mass_sentence prompt with
  | [ written; target_name; weighed; source_name; s; source_molar; t; target_molar ] ->
      let k = "reacting_mass" in
      let equation, source, target, source_molar, target_molar =
        read_pair k written ~target_name ~source_name ~names_again:[ s; t ] ~molars:[ source_molar; target_molar ]
      in
      let weighed = integer weighed in
      let turns = turns_of equation ~source (moles_in ~molar:source_molar (of_int weighed)) in
      note_number (k ^ ": turns") turns;
      note (k ^ ": reaction and turns") (Printf.sprintf "%s | %d" (pair_name written source_name target_name) turns);
      work_mass equation ~source ~target ~source_molar ~target_molar ~weighed
  | _ -> failwith "eight fields were expected"

let examine_gas prompt =
  match fields gas_sentence prompt with
  | [ written; target_name; weighed; source_name; s; source_molar; t; target_molar; molar_volume ] ->
      let k = "gas_from_mass" in
      let equation, source, target, source_molar, target_molar =
        read_pair k written ~target_name ~source_name ~names_again:[ s; t ] ~molars:[ source_molar; target_molar ]
      in
      if not (is_gas target_name) then failwith (target_name ^ " is not a gas");
      let weighed = integer weighed and molar_volume = read_molar_volume molar_volume in
      let turns = turns_of equation ~source (moles_in ~molar:source_molar (of_int weighed)) in
      note_number (k ^ ": turns") turns;
      note (k ^ ": reaction and turns") (Printf.sprintf "%s | %d" (pair_name written source_name target_name) turns);
      work_gas equation ~source ~target ~source_molar ~target_molar ~molar_volume ~weighed
  | _ -> failwith "nine fields were expected"

let yield_sentence =
  "In the reaction [`$`], [`#`] grams of & give [`#`] grams of &." ^ molar_pair_sentence ^ " Find the percentage yield."

(* A per cent is a hundredth. *)
let per_cent = fraction 1 100

(* What a mass made is as a percentage of a mass, where it is 100 per cent
   or less. *)
let percentage_of ~made whole = over made (times whole per_cent)
let at_most_all value = if less (of_int 100) value then None else Some value

let work_yield equation ~source ~target ~source_molar ~target_molar ~weighed ~got =
  let grams = of_int weighed and got = of_int got in
  let possible equation = mass_of ~molar:target_molar (product_moles equation ~source ~target ~molar:source_molar grams) in
  let right = percentage_of ~made:got (possible equation) in
  ( right,
    [ ("ratio_ignored", at_most_all (percentage_of ~made:got (possible (one_to_one equation))));
      ("reactant_mass_used", at_most_all (percentage_of ~made:got grams)) ] )

let examine_yield prompt =
  match fields yield_sentence prompt with
  | [ written; weighed; source_name; got; target_name; s; source_molar; t; target_molar ] ->
      let k = "percentage_yield" in
      let equation, source, target, source_molar, target_molar =
        read_pair k written ~target_name ~source_name ~names_again:[ s; t ] ~molars:[ source_molar; target_molar ]
      in
      let weighed = integer weighed and got = integer got in
      let turns = turns_of equation ~source (moles_in ~molar:source_molar (of_int weighed)) in
      let ((right, _) as found) = work_yield equation ~source ~target ~source_molar ~target_molar ~weighed ~got in
      note_number (k ^ ": turns") turns;
      note (k ^ ": yield") (show right);
      note (k ^ ": reaction, turns and yield") (Printf.sprintf "%s | %d | %s" (pair_name written source_name target_name) turns (show right));
      found
  | _ -> failwith "nine fields were expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

let limiting_sentences =
  let start =
    "In the reaction [`$`], [`#`] grams of & and [`#`] grams of & are mixed and react until one of them is used up. The molar masses are & [`#`], & [`#`] and & [`#`] grams per mole. "
  in
  [ ("limiting_product", start ^ "Find the mass of & made, in grams."); ("excess_left", start ^ "Find the mass of the reactant in excess that is left over, in grams.") ]

let both_used = "the two reactants are used up together"

let work_limiting k equation ~first ~second ~made ~first_mass ~second_mass =
  let (a, a_molar), (b, b_molar), (m, m_molar) = (first, second, made) in
  let weighed = [ (a.formula, moles_in ~molar:a_molar (of_int first_mass)); (b.formula, moles_in ~molar:b_molar (of_int second_mass)) ] in
  let flask = run equation ~weighed in
  let left = List.filter (fun (t, _, _) -> positive (amount flask t.formula)) [ (a, a_molar, first_mass); (b, b_molar, second_mass) ] in
  match left with
  | [ (excess, excess_molar, excess_mass) ] ->
      let product equation weighed = mass_of ~molar:m_molar (amount (run equation ~weighed) m.formula) in
      let right = if k = "limiting_product" then product equation weighed else mass_of ~molar:excess_molar (amount flask excess.formula) in
      not_printed [ of_int first_mass; of_int second_mass ] right;
      (* the reactant that runs out is taken to be in excess *)
      let from_excess = product equation (List.filter (fun (f, _) -> atoms f = atoms excess.formula) weighed) in
      ( right,
        if k = "limiting_product" then [ ("excess_used", Some from_excess) ] else [ ("whole_excess_given", Some (of_int excess_mass)) ] )
  | [] -> turn_away both_used
  | _ -> failwith "both reactants are left"

let examine_limiting k prompt =
  let wording, found = one_wording limiting_sentences prompt in
  if wording <> k then failwith ("the wording is that of " ^ wording);
  let written, first_mass, first_name, second_mass, second_name, molars, made_name =
    match found with
    | [ written; fm; fname; sm; sname; f; f_molar; s; s_molar; m; m_molar; made ] ->
        named_again fname f;
        named_again sname s;
        named_again m made;
        (written, fm, fname, sm, sname, [ f_molar; s_molar; m_molar ], m)
    | [ written; fm; fname; sm; sname; f; f_molar; s; s_molar; m; m_molar ] ->
        named_again fname f;
        named_again sname s;
        (written, fm, fname, sm, sname, [ f_molar; s_molar; m_molar ], m)
    | _ -> failwith "eleven or twelve fields were expected"
  in
  let equation = read_equation written in
  let a = reactant equation first_name and b = reactant equation second_name and m = product equation made_name in
  if List.map (fun t -> atoms t.formula) equation.reactants <> [ atoms a.formula; atoms b.formula ] then failwith "the two reactants are not those of the equation, in its order";
  let a_molar, b_molar, m_molar =
    match molars with [ x; y; z ] -> (read_molar first_name x, read_molar second_name y, read_molar made_name z) | _ -> failwith "three molar masses"
  in
  let first_mass = integer first_mass and second_mass = integer second_mass in
  let turns t molar mass = turns_of equation ~source:t (moles_in ~molar (of_int mass)) in
  let first_turns = turns a a_molar first_mass and second_turns = turns b b_molar second_mass in
  note (k ^ ": reaction") written;
  note (k ^ ": turns of each") (Printf.sprintf "%d and %d" first_turns second_turns);
  note (k ^ ": reaction and turns of each") (Printf.sprintf "%s | %d and %d" written first_turns second_turns);
  work_limiting k equation ~first:(a, a_molar) ~second:(b, b_molar) ~made:(m, m_molar) ~first_mass ~second_mass

let at_yield_sentence =
  "In the reaction [`$`], [`#`] grams of & react with a yield of [`#`] per cent. The molar mass of & is [`#`] and that of & is [`#`] grams per mole. Find the mass of & made, in grams."

let work_at_yield equation ~source ~target ~source_molar ~target_molar ~weighed ~share =
  let grams = of_int weighed in
  let possible = mass_of ~molar:target_molar (product_moles equation ~source ~target ~molar:source_molar grams) in
  let part = times (of_int share) per_cent in
  let right = times possible part in
  not_printed [ grams ] right;
  (right, [ ("yield_forgotten", Some possible); ("yield_divided", Some (over possible part)) ])

let examine_at_yield prompt =
  match fields at_yield_sentence prompt with
  | [ written; weighed; source_name; share; s; source_molar; target_name; target_molar; t ] ->
      let k = "mass_at_yield" in
      named_again target_name t;
      let equation, source, target, source_molar, target_molar =
        read_pair k written ~target_name ~source_name ~names_again:[ s; target_name ] ~molars:[ source_molar; target_molar ]
      in
      let weighed = integer weighed and share = integer share in
      let turns = turns_of equation ~source (moles_in ~molar:source_molar (of_int weighed)) in
      note_number (k ^ ": turns") turns;
      note_number (k ^ ": yield") share;
      note (k ^ ": reaction, turns and yield") (Printf.sprintf "%s | %d | %d" (pair_name written source_name target_name) turns share);
      work_at_yield equation ~source ~target ~source_molar ~target_molar ~weighed ~share
  | _ -> failwith "nine fields were expected"

(* The right answer of a question and what each mistake that bears on it
   makes of it, found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match
    match kind q with
    | "molar_mass" -> examine_molar prompt
    | "mole_ratio" -> examine_ratio prompt
    | ("volume_in_dm3" | "moles_from_volume" | "volume_in_cm3") as k -> examine_volume k prompt
    | "reacting_mass" -> examine_mass prompt
    | "gas_from_mass" -> examine_gas prompt
    | "percentage_yield" -> examine_yield prompt
    | ("limiting_product" | "excess_left") as k -> examine_limiting k prompt
    | "mass_at_yield" -> examine_at_yield prompt
    | k -> failwith ("unknown kind " ^ k)
  with
  | found -> found
  | exception Turned_away reason -> failwith ("this is asked although " ^ reason)

(* ---- What the grammar offers -------------------------------------------------- *)

(* The compounds whose molar mass is asked. *)
let compounds =
  [ "water"; "carbon dioxide"; "calcium carbonate"; "sulfuric acid"; "ammonia"; "glucose"; "sodium carbonate"; "aluminium oxide"; "iron oxide";
    "copper sulfate"; "magnesium hydroxide"; "ethanol" ]

let magnesium_burns = "2\\,\\mathrm{Mg} + \\mathrm{O_2} \\rightarrow 2\\,\\mathrm{MgO}"
let limestone_heated = "\\mathrm{CaCO_3} \\rightarrow \\mathrm{CaO} + \\mathrm{CO_2}"
let ammonia_made = "\\mathrm{N_2} + 3\\,\\mathrm{H_2} \\rightarrow 2\\,\\mathrm{NH_3}"
let hydrogen_burns = "2\\,\\mathrm{H_2} + \\mathrm{O_2} \\rightarrow 2\\,\\mathrm{H_2O}"
let methane_burns = "\\mathrm{CH_4} + 2\\,\\mathrm{O_2} \\rightarrow \\mathrm{CO_2} + 2\\,\\mathrm{H_2O}"
let aluminium_burns = "4\\,\\mathrm{Al} + 3\\,\\mathrm{O_2} \\rightarrow 2\\,\\mathrm{Al_2O_3}"
let iron_made = "\\mathrm{Fe_2O_3} + 3\\,\\mathrm{CO} \\rightarrow 2\\,\\mathrm{Fe} + 3\\,\\mathrm{CO_2}"

(* The pairs of a reactant and a product, with their equation. *)
let pairs =
  [ (magnesium_burns, "magnesium", "magnesium oxide"); (magnesium_burns, "oxygen", "magnesium oxide"); (limestone_heated, "calcium carbonate", "calcium oxide");
    (limestone_heated, "calcium carbonate", "carbon dioxide"); (ammonia_made, "nitrogen", "ammonia"); (ammonia_made, "hydrogen", "ammonia");
    (hydrogen_burns, "hydrogen", "water"); (hydrogen_burns, "oxygen", "water"); (methane_burns, "methane", "carbon dioxide");
    (methane_burns, "methane", "water"); (methane_burns, "oxygen", "carbon dioxide"); (aluminium_burns, "aluminium", "aluminium oxide");
    (iron_made, "iron oxide", "iron"); (iron_made, "carbon monoxide", "carbon dioxide") ]

(* The reactions of two reactants, with the product asked. *)
let reactions =
  [ (magnesium_burns, "magnesium", "oxygen", "magnesium oxide"); (ammonia_made, "nitrogen", "hydrogen", "ammonia");
    (hydrogen_burns, "hydrogen", "oxygen", "water"); (aluminium_burns, "aluminium", "oxygen", "aluminium oxide");
    (iron_made, "iron oxide", "carbon monoxide", "iron"); (methane_burns, "methane", "oxygen", "carbon dioxide") ]

let gases = [ "oxygen"; "nitrogen"; "carbon dioxide"; "hydrogen"; "methane" ]

(* ---- Every combination of numbers ------------------------------------------- *)

(* Every combination of numbers of each kind, by the name it is noted with,
   as a working that gives the right answer and the mistakes, or turns the
   combination away. *)
let combinations () =
  let each list rest = List.concat_map rest list in
  let with_pair ?(select = fun _ -> true) rest =
    each (List.filter (fun (_, _, target_name) -> select target_name) pairs) (fun (written, source_name, target_name) ->
        let equation = read_equation written in
        let source = reactant equation source_name and target = product equation target_name in
        let source_molar = substance_molar source_name and target_molar = substance_molar target_name in
        (* the mass of a number of turns: so many moles of the reactant as its
           number in the equation, that many times *)
        let mass turns = whole_part (mass_of ~molar:source_molar (of_int (source.count * turns))) in
        rest (pair_name written source_name target_name) equation source target source_molar target_molar mass)
  in
  let with_target_mass equation ~source ~target ~source_molar ~target_molar turns =
    whole_part (mass_of ~molar:target_molar (made_from equation ~source ~target (moles_in ~molar:source_molar (of_int (source_molar * source.count * turns)))))
  in
  let limiting k =
    each reactions (fun (written, first_name, second_name, made_name) ->
        let equation = read_equation written in
        let a = reactant equation first_name and b = reactant equation second_name and m = product equation made_name in
        let molar name = substance_molar name in
        each (ints 1 10) (fun first ->
            each (ints 1 10) (fun second ->
                [ ( Printf.sprintf "%s | %d and %d" written first second,
                    fun () ->
                      work_limiting k equation ~first:(a, molar first_name) ~second:(b, molar second_name) ~made:(m, molar made_name)
                        ~first_mass:(molar first_name * a.count * first) ~second_mass:(molar second_name * b.count * second) ) ])))
  in
  let volumes k work = (k, each gases (fun gas -> each (ints 2 40) (fun n -> [ (Printf.sprintf "%s | %d" gas n, fun () -> work n) ]))) in
  [ ("molar_mass", List.map (fun name -> (name, fun () -> work_molar ~masses:atomic_masses (substance name))) compounds);
    ( "mole_ratio",
      with_pair (fun pair equation source target _ _ _ ->
          each (ints 1 20) (fun given -> [ (Printf.sprintf "%s | %d" pair given, fun () -> work_ratio equation ~source ~target ~given) ])) );
    volumes "volume_in_dm3" (fun n -> work_volume_dm3 ~molar_volume:volume_of_a_mole ~moles:n);
    volumes "moles_from_volume" (fun n -> work_moles_from_volume ~molar_volume:volume_of_a_mole ~volume:(6 * n));
    volumes "volume_in_cm3" (fun n -> work_volume_cm3 ~molar_volume:volume_of_a_mole ~cm3:cubic_centimetres_in_a_cubic_decimetre ~moles:n);
    ( "reacting_mass",
      with_pair (fun pair equation source target source_molar target_molar mass ->
          each (ints 1 20) (fun turns ->
              [ (Printf.sprintf "%s | %d" pair turns, fun () -> work_mass equation ~source ~target ~source_molar ~target_molar ~weighed:(mass turns)) ])) );
    ( "gas_from_mass",
      with_pair ~select:is_gas (fun pair equation source target source_molar target_molar mass ->
            each (ints 1 20) (fun turns ->
                [ ( Printf.sprintf "%s | %d" pair turns,
                    fun () -> work_gas equation ~source ~target ~source_molar ~target_molar ~molar_volume:volume_of_a_mole ~weighed:(mass turns) ) ])) );
    ( "percentage_yield",
      with_pair (fun pair equation source target source_molar target_molar mass ->
          each (by 10 1 5) (fun turns ->
              each (by 10 5 9) (fun share ->
                  let possible = with_target_mass equation ~source ~target ~source_molar ~target_molar turns in
                  let got = whole_part (times (of_int possible) (times (of_int share) per_cent)) in
                  [ ( Printf.sprintf "%s | %d | %d" pair turns share,
                      fun () -> work_yield equation ~source ~target ~source_molar ~target_molar ~weighed:(mass turns) ~got ) ]))) );
    ("limiting_product", limiting "limiting_product");
    ("excess_left", limiting "excess_left");
    ( "mass_at_yield",
      with_pair (fun pair equation source target source_molar target_molar mass ->
          each (by 10 1 5) (fun turns ->
              each (by 10 5 9) (fun share ->
                  [ ( Printf.sprintf "%s | %d | %d" pair turns share,
                      fun () -> work_at_yield equation ~source ~target ~source_molar ~target_molar ~weighed:(mass turns) ~share ) ]))) ) ]

(* How many combinations of each kind are asked and how many are turned
   away, and on how many of those asked each mistake that bears on the kind
   is listed. *)
let combinations_counted =
  [ ("molar_mass", (12, 0, [ 12 ])); ("mole_ratio", (160, 120, [ 160; 160 ])); ("volume_in_dm3", (195, 0, [ 195 ])); ("moles_from_volume", (195, 0, [ 195 ]));
    ("volume_in_cm3", (195, 0, [ 195 ])); ("reacting_mass", (280, 0, [ 160; 280 ])); ("gas_from_mass", (117, 3, [ 59; 117 ]));
    ("percentage_yield", (350, 0, [ 100; 165 ])); ("limiting_product", (532, 68, [ 532 ])); ("excess_left", (530, 70, [ 530 ]));
    ("mass_at_yield", (345, 5, [ 345; 345 ])) ]

(* The combinations of each kind that are asked, by their names. *)
let asked_combinations : (string, string list) Hashtbl.t = Hashtbl.create 16

(* The mistakes of a working that are listed with their values: those that
   bear on the numbers and do not come to the right answer. *)
let listed_of right slips = List.filter_map (fun (name, slip) -> match slip with Some slip when slip <> right -> Some (name, slip) | _ -> None) slips

(* Two mistakes that are listed with one value, if there are any. *)
let sharing right slips =
  let rec go = function
    | [] -> None
    | (name, slip) :: rest -> (
        match List.find_opt (fun (_, other) -> other = slip) rest with Some (other, _) -> Some (name, other, slip) | None -> go rest)
  in
  go (listed_of right slips)

(* Each mistake of each combination that is asked is far enough from the
   right answer, unless it is the right answer. *)
let sweep () =
  List.iter
    (fun (k, workings) ->
      let asked = ref 0 and turned = ref 0 and times_listed = ref [] and names = ref [] in
      List.iter
        (fun (name, working) ->
          match working () with
          | exception Turned_away _ -> incr turned
          | exception Failure m -> fail (Printf.sprintf "%s: a combination of its numbers fails: %s" k m)
          | right, slips ->
              incr asked;
              names := name :: !names;
              if not (positive right) then fail (Printf.sprintf "%s: a combination of its numbers has the answer %s" k (show right));
              (match sharing right slips with
               | Some (one, other, slip) -> fail (Printf.sprintf "%s: with some combination of its numbers %s and %s both give %s" k one other (show slip))
               | None -> ());
              if !times_listed = [] then times_listed := List.map (fun (name, _) -> (name, ref 0)) slips;
              List.iter
                (fun (mistake, slip) ->
                  (match List.assoc_opt mistake !times_listed with Some count -> incr count | None -> fail (k ^ ": its workings do not name the same mistakes"));
                  if not (positive slip && told_apart ~whole:(is_whole right) (worth right) (worth slip)) then
                    fail (Printf.sprintf "%s: with %s %s gives %s, too near the answer %s" k name mistake (show slip) (show right)))
                (listed_of right slips))
        workings;
      Hashtbl.replace asked_combinations k !names;
      let counts = List.map (fun (_, count) -> !count) !times_listed in
      if List.assoc_opt k combinations_counted <> Some (!asked, !turned, counts) then
        fail
          (Printf.sprintf "%s: %d combinations of its numbers are asked and %d are turned away, and its mistakes are listed on [%s] of them" k !asked !turned
             (String.concat "; " (List.map string_of_int counts))))
    (combinations ())

(* ---- The engine's answer ------------------------------------------------------ *)

(* The fraction that a value is: every answer of this grammar is a number. *)
let reading = function
  | Rhema_engine.Num n -> fraction n.Rhema_number.numerator n.Rhema_number.denominator
  | other -> failwith ("an answer of an unexpected type: " ^ Rhema_engine.describe_value other)

(* ---- The working of this file, tried on examples --------------------------- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  let turned reason work = match work () with _ -> false | exception Turned_away why -> why = reason in
  let some n = Some (of_int n) in
  List.iter (fun text -> expect ("this number should be refused: " ^ text) (refused (fun () -> integer text))) [ "01"; ""; "+3"; "-0"; "3 "; "3.0"; "x" ];
  expect "a number is read" (integer "36" = 36 && integer "0" = 0);
  expect "sameness" (same 0.0 1e-12 && same 2.4 (12.0 /. 5.0) && (not (same 100.0 100.001)) && not (same 0.0 0.001));
  (* fractions *)
  expect "fractions are in lowest terms" (fraction 6 (-4) = { top = -3; bottom = 2 } && fraction 0 5 = { top = 0; bottom = 1 });
  expect "a fraction over 0 is refused" (refused (fun () -> fraction 1 0));
  expect "the arithmetic of fractions"
    (plus (fraction 1 2) (fraction 1 3) = fraction 5 6
    && minus (fraction 1 2) (fraction 1 3) = fraction 1 6
    && times (fraction 2 3) (fraction 3 4) = fraction 1 2
    && over (fraction 2 3) (fraction 4 9) = fraction 3 2
    && smaller (fraction 1 2) (fraction 1 3) = fraction 1 3
    && smaller (fraction 1 3) (fraction 1 2) = fraction 1 3
    && positive (fraction 1 9)
    && (not (positive nothing))
    && less (fraction 1 3) (fraction 1 2)
    && (not (less (fraction 1 2) (fraction 1 2)))
    && is_whole (fraction 8 4)
    && (not (is_whole (fraction 8 3)))
    && whole_part (fraction 7 2) = 3
    && whole_part (fraction 6 2) = 3
    && worth (fraction 7 4) = 1.75
    && show (fraction 6 4) = "3/2"
    && show (fraction 6 3) = "2");
  expect "the whole numbers between two" (ints 3 6 = [ 3; 4; 5; 6 ] && ints 4 4 = [ 4 ] && by 10 5 7 = [ 50; 60; 70 ]);
  expect "something done several times" (repeated 3 (fun n -> n + 2) 1 = 7 && repeated 0 (fun n -> n + 2) 1 = 1);
  (* formulas and molar masses of the textbooks *)
  expect "formulas are read"
    (read_formula "H_2O" = [ ("H", 2); ("O", 1) ]
    && read_formula "C_6H_{12}O_6" = [ ("C", 6); ("H", 12); ("O", 6) ]
    && read_formula "Mg(OH)_2" = [ ("Mg", 1); ("O", 2); ("H", 2) ]
    && read_formula "CH_3COOH" = [ ("C", 2); ("H", 4); ("O", 2) ]
    && read_formula "Fe" = [ ("Fe", 1) ]);
  List.iter
    (fun text -> expect ("this formula should be refused: " ^ text) (refused (fun () -> read_formula text)))
    [ ""; "H_1O"; "H_{2}O"; "h_2O"; "Xx"; "H_2O)"; "Mg(OH"; "Mg(OH)"; "H__2"; "H_"; "H_{012}"; "2H"; "H O" ];
  expect "molar masses"
    (List.map (fun name -> substance_molar name) compounds = [ 18; 44; 100; 98; 17; 180; 106; 102; 160; 160; 58; 46 ]
    && refused (fun () -> read_formula "NaCl"));
  expect "molar masses with masses given" (molar_with [ ("H", 1); ("O", 16) ] [ ("H", 2); ("O", 1) ] = 18 && refused (fun () -> molar_with [ ("H", 1) ] [ ("O", 1) ]));
  expect "every substance known here has a molar mass" (List.for_all (fun (name, _, _) -> substance_molar name > 0) substances);
  (* equations *)
  let burn = read_equation magnesium_burns in
  expect "an equation is read"
    (burn = { reactants = [ { count = 2; formula = [ ("Mg", 1) ] }; { count = 1; formula = [ ("O", 2) ] } ]; products = [ { count = 2; formula = [ ("Mg", 1); ("O", 1) ] } ] });
  List.iter
    (fun text -> expect ("this equation should be refused: " ^ text) (refused (fun () -> read_equation text)))
    [ "\\mathrm{Mg} + \\mathrm{O_2} \\rightarrow \\mathrm{MgO}"; "2\\,\\mathrm{H_2} + \\mathrm{O_2} \\rightarrow \\mathrm{H_2O}";
      "1\\,\\mathrm{CaCO_3} \\rightarrow \\mathrm{CaO} + \\mathrm{CO_2}"; "\\mathrm{CaCO_3} \\rightarrow \\mathrm{CaO}"; "\\mathrm{CaCO_3} = \\mathrm{CaO} + \\mathrm{CO_2}";
      "2\\mathrm{Mg} + \\mathrm{O_2} \\rightarrow 2\\,\\mathrm{MgO}"; "\\mathrm{H_2O} \\rightarrow \\mathrm{H_2O}" ];
  expect "every equation offered is balanced and keeps the mass"
    (List.for_all (fun (w, _, _) -> let e = read_equation w in side_mass e.reactants = side_mass e.products) pairs);
  expect "a substance is found in an equation"
    ((reactant burn "oxygen").count = 1 && (product burn "magnesium oxide").count = 2 && refused (fun () -> product burn "oxygen")
    && refused (fun () -> reactant burn "magnesium oxide") && refused (fun () -> reactant burn "water") && refused (fun () -> reactant burn "gold"));
  expect "an equation one to one, and with two numbers exchanged"
    ((one_to_one burn).reactants = [ { count = 1; formula = [ ("Mg", 1) ] }; { count = 1; formula = [ ("O", 2) ] } ]
    && (exchanged burn (reactant burn "oxygen") (product burn "magnesium oxide")).reactants
       = [ { count = 2; formula = [ ("Mg", 1) ] }; { count = 2; formula = [ ("O", 2) ] } ]
    && (exchanged burn (reactant burn "oxygen") (product burn "magnesium oxide")).products = [ { count = 1; formula = [ ("Mg", 1); ("O", 1) ] } ]);
  (* the flask: 3 moles of magnesium burn to 3 moles of magnesium oxide; 4
     moles of magnesium and 1 of oxygen give 2 of the oxide and leave 2 of
     magnesium; 5 moles of hydrogen with nitrogen in excess give 10/3 of
     ammonia *)
  let mg = substance "magnesium" and o2 = substance "oxygen" and mgo = substance "magnesium oxide" in
  let three = run burn ~weighed:[ (mg, of_int 3) ] in
  expect "a reactant in a flask with the other in excess" (amount three mgo = of_int 3 && amount three mg = nothing && three.turns = fraction 3 2);
  let mixed = run burn ~weighed:[ (mg, of_int 4); (o2, one) ] in
  expect "two reactants in a flask" (amount mixed mgo = of_int 2 && amount mixed mg = of_int 2 && amount mixed o2 = nothing && mixed.turns = one);
  let haber = read_equation ammonia_made in
  expect "a part of a turn" (amount (run haber ~weighed:[ (substance "hydrogen", of_int 5) ]) (substance "ammonia") = fraction 10 3);
  expect "a flask without anything weighed out, or with what is not a reactant, is refused"
    (refused (fun () -> run burn ~weighed:[]) && refused (fun () -> run burn ~weighed:[ (mgo, one) ]));
  (* masses and the jar *)
  expect "moles and masses" (moles_in ~molar:40 (of_int 10) = fraction 1 4 && mass_of ~molar:180 (fraction 1 2) = of_int 90);
  expect "the volume of an amount of gas" (volume_of ~molar_volume:24 (of_int 2) = of_int 48 && volume_of ~molar_volume:24 (fraction 5 4) = of_int 30 && volume_of ~molar_volume:24 nothing = nothing);
  expect "the moles in a volume of gas" (moles_in_volume ~molar_volume:24 6 = fraction 1 4 && moles_in_volume ~molar_volume:24 48 = of_int 2);
  (* the forms, on questions whose answers are known *)
  expect "the molar mass of water" (work_molar ~masses:[ ("H", 1); ("O", 16) ] [ ("H", 2); ("O", 1) ] = (of_int 18, [ ("subscripts_ignored", some 17) ]));
  expect "the molar mass of magnesium hydroxide" (work_molar ~masses:atomic_masses (substance "magnesium hydroxide") = (of_int 58, [ ("subscripts_ignored", some 41) ]));
  expect "the moles of ammonia from 3 moles of hydrogen"
    (work_ratio haber ~source:(reactant haber "hydrogen") ~target:(product haber "ammonia") ~given:3 = (of_int 2, [ ("ratio_ignored", some 3); ("ratio_inverted", Some (fraction 9 2)) ]));
  expect "the moles of carbon dioxide from methane, one to one, are turned away"
    (let e = read_equation methane_burns in
     turned read_off (fun () -> work_ratio e ~source:(reactant e "methane") ~target:(product e "carbon dioxide") ~given:5));
  expect "the volume of 2 moles of gas" (work_volume_dm3 ~molar_volume:24 ~moles:2 = (of_int 48, [ ("divided_for_multiplied", Some (fraction 1 12)) ]));
  expect "the moles in 30 cubic decimetres of gas" (work_moles_from_volume ~molar_volume:24 ~volume:30 = (fraction 5 4, [ ("multiplied_for_divided", some 720) ]));
  expect "the volume of 3 moles of gas in cubic centimetres" (work_volume_cm3 ~molar_volume:24 ~cm3:1000 ~moles:3 = (of_int 72000, [ ("dm3_kept", some 72) ]));
  let lime = read_equation limestone_heated in
  let carbonate = reactant lime "calcium carbonate" in
  expect "the calcium oxide from 50 grams of calcium carbonate"
    (work_mass lime ~source:carbonate ~target:(product lime "calcium oxide") ~source_molar:100 ~target_molar:56 ~weighed:50
    = (of_int 28, [ ("ratio_ignored", some 28); ("masses_in_ratio", some 50) ]));
  expect "the magnesium oxide from 48 grams of magnesium"
    (work_mass burn ~source:(reactant burn "magnesium") ~target:(product burn "magnesium oxide") ~source_molar:24 ~target_molar:40 ~weighed:48
    = (of_int 80, [ ("ratio_ignored", some 80); ("masses_in_ratio", some 48) ]));
  expect "an answer that is the mass weighed is turned away"
    (turned read_off (fun () -> work_mass burn ~source:(reactant burn "magnesium") ~target:(product burn "magnesium oxide") ~source_molar:24 ~target_molar:24 ~weighed:48));
  expect "the carbon dioxide from 200 grams of calcium carbonate"
    (work_gas lime ~source:carbonate ~target:(product lime "carbon dioxide") ~source_molar:100 ~target_molar:44 ~molar_volume:24 ~weighed:200
    = (of_int 48, [ ("ratio_ignored", some 48); ("wrong_molar_mass", Some (fraction 1200 11)) ]));
  expect "the volume of a mole is turned away"
    (turned read_off (fun () -> work_gas lime ~source:carbonate ~target:(product lime "carbon dioxide") ~source_molar:100 ~target_molar:44 ~molar_volume:24 ~weighed:100));
  expect "the yield of 28 grams of calcium oxide from 100 grams of calcium carbonate"
    (work_yield lime ~source:carbonate ~target:(product lime "calcium oxide") ~source_molar:100 ~target_molar:56 ~weighed:100 ~got:28
    = (of_int 50, [ ("ratio_ignored", some 50); ("reactant_mass_used", some 28) ]));
  expect "a yield above 100 per cent is not listed"
    (work_yield burn ~source:(reactant burn "magnesium") ~target:(product burn "magnesium oxide") ~source_molar:24 ~target_molar:40 ~weighed:48 ~got:72
    = (of_int 90, [ ("ratio_ignored", some 90); ("reactant_mass_used", None) ]));
  let mg_t = (reactant burn "magnesium", 24) and o2_t = (reactant burn "oxygen", 32) and mgo_t = (product burn "magnesium oxide", 40) in
  expect "96 grams of magnesium and 16 grams of oxygen"
    (work_limiting "limiting_product" burn ~first:mg_t ~second:o2_t ~made:mgo_t ~first_mass:96 ~second_mass:16 = (of_int 40, [ ("excess_used", some 160) ])
    && work_limiting "excess_left" burn ~first:mg_t ~second:o2_t ~made:mgo_t ~first_mass:96 ~second_mass:16 = (of_int 72, [ ("whole_excess_given", some 96) ]));
  expect "two reactants used up together are turned away"
    (turned both_used (fun () -> work_limiting "excess_left" burn ~first:mg_t ~second:o2_t ~made:mgo_t ~first_mass:48 ~second_mass:32));
  expect "an answer that is a mass printed is turned away"
    (turned read_off (fun () -> work_limiting "limiting_product" burn ~first:mg_t ~second:o2_t ~made:mgo_t ~first_mass:96 ~second_mass:160));
  expect "the calcium oxide at a yield of 50 per cent"
    (work_at_yield lime ~source:carbonate ~target:(product lime "calcium oxide") ~source_molar:100 ~target_molar:56 ~weighed:1000 ~share:50
    = (of_int 280, [ ("yield_forgotten", some 560); ("yield_divided", some 1120) ]));
  expect "the magnesium oxide at 60 per cent, which is the mass weighed, is turned away"
    (turned read_off (fun () ->
         work_at_yield burn ~source:(reactant burn "magnesium") ~target:(product burn "magnesium oxide") ~source_molar:24 ~target_molar:40 ~weighed:480 ~share:60));
  expect "mistakes that share a value"
    (sharing one [ ("a", Some (of_int 2)); ("b", None); ("c", Some (of_int 2)) ] = Some ("a", "c", of_int 2)
    && sharing one [ ("a", Some one); ("b", Some one); ("c", Some (of_int 2)) ] = None
    && listed_of one [ ("a", Some one); ("b", None); ("c", Some (of_int 2)) ] = [ ("c", of_int 2) ]);
  (* reading *)
  expect "the fields of a sentence"
    (fields "a [`$`] & b [`#`] mole@ of &, *." "a [`x + y`] iron oxide b [`1`] mole of iron, H [`1`] and O [`16`]."
    = [ "x + y"; "iron oxide"; "1"; ""; "iron"; "H [`1`] and O [`16`]" ]);
  List.iter
    (fun prompt -> expect ("this sentence should be refused: " ^ prompt) (refused (fun () -> fields "a [`#`] & b." prompt)))
    [ "a [`3`] iron b"; "a [`3`] gold b."; "a [`x`] iron b."; " a [`3`] iron b."; "a [`-3`] iron b."; "a [`3`] iron b.." ];
  expect "the name of a substance is read whole" (fields "& and &." "magnesium oxide and magnesium." = [ "magnesium oxide"; "magnesium" ]);
  expect "a list of atomic masses"
    (read_atomic_list "H [`1`] and O [`16`]" = [ ("H", 1); ("O", 16) ]
    && read_atomic_list "Ca [`40`], C [`12`] and O [`16`]" = [ ("Ca", 40); ("C", 12); ("O", 16) ]);
  List.iter
    (fun text -> expect ("this list should be refused: " ^ text) (refused (fun () -> read_atomic_list text)))
    [ "H [`1`]"; "H [`1`], O [`16`]"; "H [`1`] and O [`16`] and C [`12`]"; "H [`1`], and O [`16`]"; "H [`01`] and O [`16`]" ];
  expect "a formula printed" (printed_formula "\\mathrm{Mg(OH)_2}" = [ ("Mg", 1); ("O", 2); ("H", 2) ] && refused (fun () -> printed_formula "Mg(OH)_2"));
  expect "one wording of several"
    (one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "b [`7`]." = ("that", [ "7" ])
    && refused (fun () -> one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "c [`7`]."));
  expect "the word mole after a number" (moles_word 1 "" = 1 && moles_word 2 "s" = 2 && refused (fun () -> moles_word 1 "s") && refused (fun () -> moles_word 2 ""));
  expect "a plural after the number 1"
    (plural_after_one "It holds [`1`] moles." && (not (plural_after_one "[`1`] mole of it, [`11`] moles")) && not (plural_after_one "nothing"));
  (* what WeBWorK tells apart *)
  expect "1% away is not enough" (not (told_apart ~whole:false 100.0 101.0));
  expect "more than 1% away is" (told_apart ~whole:false 100.0 101.1);
  expect "a whole answer and another number" (told_apart ~whole:true 100.0 100.5 && told_apart ~whole:true 238.0 237.0);
  expect "a whole answer and a number too near" (not (told_apart ~whole:true 100.0 100.1));
  expect "a large whole answer and another number" (told_apart ~whole:true 2000.0 2001.0 && not (told_apart ~whole:true 2000.0 2000.0));
  (* answers as they are written *)
  expect "numbers are read" (reading (Rhema_engine.Num (Rhema_number.make 6 2)) = of_int 3 && reading (Rhema_engine.Num (Rhema_number.make 7 2)) = fraction 7 2);
  List.iter
    (fun (name, value) -> expect (name ^ " is refused") (refused (fun () -> reading value)))
    [ ("a text", Rhema_engine.Text "3"); ("a plain number", Rhema_engine.Plain (Rhema_engine.Num (Rhema_number.of_int 3))) ]

(* ---- The questions ----------------------------------------------------------- *)

(* How many questions are generated at each budget. *)
let questions_at = function 1 -> 24000 | 2 -> 16000 | _ -> 16000
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ("subscripts_ignored", "counts each element of the formula once, leaving out the small numbers");
    ("ratio_ignored", "leaves out the numbers in front of the formulas, as if the substances reacted one to one");
    ("ratio_inverted", "turns the ratio of the equation over"); ("divided_for_multiplied", "divides by the volume of a mole, where it is to be multiplied by");
    ("multiplied_for_divided", "multiplies by the volume of a mole, where it is to be divided by"); ("dm3_kept", "leaves the volume in cubic decimetres");
    ("masses_in_ratio", "puts the masses, not the amounts in moles, in the ratio of the equation");
    ("wrong_molar_mass", "divides the mass by the molar mass of the gas, not of the substance weighed");
    ("reactant_mass_used", "divides by the mass of the reactant, not by the mass of product expected");
    ("excess_used", "works from the reactant that is in excess, not from the one that runs out");
    ("whole_excess_given", "gives the whole mass of the reactant in excess, not the mass left over"); ("yield_forgotten", "leaves out the yield");
    ("yield_divided", "divides by the yield, where it is to be multiplied by") ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* The kinds, their prices, the mistakes that bear on them, and the type of
   their answers (a whole number, or a number that is whole in some
   questions and a fraction in others). Every answer is positive. *)
type shape = Whole | Whole_or_fraction

let kinds =
  [ ("molar_mass", 1, [ "subscripts_ignored" ], Whole); ("mole_ratio", 1, [ "ratio_ignored"; "ratio_inverted" ], Whole_or_fraction);
    ("volume_in_dm3", 1, [ "divided_for_multiplied" ], Whole); ("moles_from_volume", 1, [ "multiplied_for_divided" ], Whole_or_fraction);
    ("volume_in_cm3", 1, [ "dm3_kept" ], Whole); ("reacting_mass", 2, [ "ratio_ignored"; "masses_in_ratio" ], Whole);
    ("gas_from_mass", 2, [ "ratio_ignored"; "wrong_molar_mass" ], Whole); ("percentage_yield", 2, [ "ratio_ignored"; "reactant_mass_used" ], Whole);
    ("limiting_product", 3, [ "excess_used" ], Whole); ("excess_left", 3, [ "whole_excess_given" ], Whole);
    ("mass_at_yield", 3, [ "yield_forgotten"; "yield_divided" ], Whole) ]

let lookup k = List.find_opt (fun (name, _, _, _) -> name = k) kinds

(* The members of a list that are in another, in the order of the first. *)
let those_of all some = List.filter (fun name -> List.mem name some) all

(* The mistakes that some question of a kind has listed. *)
let listed : (string * string, unit) Hashtbl.t = Hashtbl.create 64

let examine k p (q : Rhema_engine.question) =
  let bearing, shape = match lookup k with Some (_, _, bearing, shape) -> (bearing, shape) | None -> ([], Whole) in
  if plural_after_one p then fail (Printf.sprintf "%s: a unit is in the plural after the number 1, in %S" k p);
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
          if not (positive got) then fail (Printf.sprintf "%s: the answer %s is not a positive number, for %S" k (show got) p);
          match expected q with
          | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
          | want, slips ->
              if got <> want then fail (Printf.sprintf "%s: answer %s, worked out %s, for %S" k (show got) (show want) p);
              if List.map fst slips <> bearing then fail (Printf.sprintf "%s: the mistakes worked out are not those that bear on it" k);
              (match sharing want slips with
               | Some (name, other, slip) -> fail (Printf.sprintf "%s: %s and %s both give %s, for %S" k name other (show slip) p)
               | None -> ());
              List.iter (fun (name, slip) -> match slip with None -> note (k ^ ": not listed, above 100 per cent") name | Some _ -> ()) slips;
              (* a mistake that is not one for these numbers, or that comes to
                 the right answer, is not one here *)
              List.iter (fun (name, _) -> if comes_right (want, slips) name then note (k ^ ": comes to the right answer") name) slips;
              let slips = listed_of want slips in
              List.iter
                (fun (name, slip) ->
                  if not (told_apart ~whole:(is_whole want) (worth want) (worth slip)) then
                    fail (Printf.sprintf "%s: %s, worked out %s, is too near the answer %s, for %S" k name (show slip) (show want) p))
                slips;
              let due = List.map fst slips in
              let made = q.Rhema_engine.mistakes in
              let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) made in
              List.iter (fun name -> Hashtbl.replace listed (k, name) ()) names;
              if names <> due then
                fail (Printf.sprintf "%s: the mistakes listed are [%s], not [%s], for %S" k (String.concat ", " names) (String.concat ", " due) p);
              List.iter
                (fun (m : Rhema_engine.mistaken) ->
                  (match List.assoc_opt m.mistake said with
                   | Some words -> if m.description <> words then fail (Printf.sprintf "%s is described as %S, not %S" m.mistake m.description words)
                   | None -> fail ("a mistake the header does not name: " ^ m.mistake));
                  match m.mistaken_answers with
                  | Some [ value ] -> (
                      match reading value with
                      | exception Failure message -> fail (Printf.sprintf "%s: %s: %s, for %S" k m.mistake message p)
                      | given -> (
                          if not (positive given) then fail (Printf.sprintf "%s: %s gives %s, which is not positive, for %S" k m.mistake (show given) p);
                          if not (told_apart ~whole:(is_whole got) (worth got) (worth given)) then
                            fail (Printf.sprintf "%s: %s gives %s, too near the answer %s, for %S" k m.mistake (show given) (show got) p);
                          match List.assoc_opt m.mistake slips with
                          | Some slip when given <> slip -> fail (Printf.sprintf "%s: %s gives %s, worked out %s, for %S" k m.mistake (show given) (show slip) p)
                          | _ -> ()))
                  | _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                made))

let () =
  trials ();
  sweep ();
  (* the mistakes that bear on a kind are in the order of their declarations *)
  List.iter
    (fun (k, _, bearing, _) -> if those_of declared_order bearing <> bearing then fail (k ^ ": its mistakes are not in the order of the header"))
    kinds;
  if List.length said <> 13 then fail "the header speaks of thirteen mistakes";
  if List.length kinds <> 11 then fail "eleven kinds are expected";
  let base = load_file "stoichiometry.rhm" in
  let seen = Hashtbl.create 32 and generated = Hashtbl.create 4 in
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at cost - 1 do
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
          | Some (_, price, _, _) -> if price <> cost then fail (Printf.sprintf "%s at cost %d" k cost) else examine k p q)
    done
  done;
  for cost = 1 to 3 do
    let count = Option.value ~default:0 (Hashtbl.find_opt generated cost) in
    if count < questions_at cost / 2 then fail (Printf.sprintf "only %d questions at cost %d" count cost)
  done;
  List.iter (fun (k, _, _, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) kinds;
  (* each mistake is listed on some question of each kind it bears on *)
  List.iter
    (fun (k, _, bearing, _) -> List.iter (fun name -> if not (Hashtbl.mem listed (k, name)) then fail (Printf.sprintf "%s: the mistake %s is listed on no question" k name)) bearing)
    kinds;
  List.iter
    (fun name -> if not (List.exists (fun (_, _, bearing, _) -> List.mem name bearing) kinds) then fail ("a mistake that bears on no kind: " ^ name))
    declared_order;
  (* Every choice the grammar offers is taken at least once, and no other. *)
  let alone values = List.map string_of_int values in
  let asked k = Option.value ~default:[] (Hashtbl.find_opt asked_combinations k) in
  let firsts k = List.sort_uniq compare (List.map (fun name -> List.hd (Str.split_delim (Str.regexp_string " | ") name)) (asked k)) in
  let pair_names = List.map (fun (w, s, t) -> pair_name w s t) pairs in
  let gas_pairs = List.filter_map (fun (w, s, t) -> if is_gas t then Some (pair_name w s t) else None) pairs in
  let ratio_pairs = firsts "mole_ratio" in
  let pairs_of firsts seconds = List.concat_map (fun a -> List.map (fun b -> Printf.sprintf "%d and %d" a b) seconds) firsts in
  let limiting k =
    [ (k ^ ": reaction", List.map (fun (w, _, _, _) -> w) reactions);
      (k ^ ": turns of each", List.filter (fun s -> match String.split_on_char ' ' s with [ a; _; b ] -> a <> b | _ -> true) (pairs_of (ints 1 10) (ints 1 10)));
      (k ^ ": reaction and turns of each", asked k) ]
  in
  let volume k numbers = [ (k ^ ": gas", gases); (k ^ ": " ^ (if k = "moles_from_volume" then "volume" else "moles"), alone numbers) ] in
  let sorts =
    List.filter_map (fun (k, _, _, shape) -> if shape = Whole_or_fraction then Some (k ^ ": the answer is", [ "a whole number"; "a fraction" ]) else None) kinds
  in
  let choices =
    [ ("molar_mass: compound", compounds); ("mole_ratio: reaction", ratio_pairs); ("mole_ratio: moles", alone (ints 1 20));
      ("mole_ratio: reaction and moles", asked "mole_ratio") ]
    @ volume "volume_in_dm3" (ints 2 40)
    @ volume "moles_from_volume" (by 6 2 40)
    @ volume "volume_in_cm3" (ints 2 40)
    @ [ ("reacting_mass: reaction", pair_names); ("reacting_mass: turns", alone (ints 1 20)); ("reacting_mass: reaction and turns", asked "reacting_mass");
        ("reacting_mass: comes to the right answer", [ "ratio_ignored" ]); ("gas_from_mass: reaction", gas_pairs);
        ("gas_from_mass: turns", alone (ints 1 20)); ("gas_from_mass: reaction and turns", asked "gas_from_mass");
        ("gas_from_mass: comes to the right answer", [ "ratio_ignored" ]); ("percentage_yield: reaction", pair_names);
        ("percentage_yield: turns", alone (by 10 1 5)); ("percentage_yield: yield", alone (by 10 5 9));
        ("percentage_yield: reaction, turns and yield", asked "percentage_yield"); ("percentage_yield: comes to the right answer", [ "ratio_ignored" ]);
        ("percentage_yield: not listed, above 100 per cent", [ "ratio_ignored"; "reactant_mass_used" ]) ]
    @ limiting "limiting_product" @ limiting "excess_left"
    @ [ ("mass_at_yield: reaction", pair_names); ("mass_at_yield: turns", alone (by 10 1 5)); ("mass_at_yield: yield", alone (by 10 5 9));
        ("mass_at_yield: reaction, turns and yield", asked "mass_at_yield") ]
    @ sorts
  in
  (* the reactions of the ratio of moles are those whose two substances have
     different numbers in front of their formulas *)
  let differing =
    List.filter_map
      (fun (w, s, t) ->
        let e = read_equation w in
        if (reactant e s).count <> (product e t).count then Some (pair_name w s t) else None)
      pairs
  in
  if ratio_pairs <> List.sort compare differing then fail "mole_ratio: the reactions asked are not those of different numbers in front of the formulas";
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
  if !failures = 0 then print_endline "Rhema stoichiometry tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d stoichiometry test(s) failed." !failures);
    exit 1
  end
