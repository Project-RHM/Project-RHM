(* Independent checks for game_theory.rhm. Every question is matched against
   the whole sentence of its form, the payoff matrix is read back from its
   LaTeX, and the answer is found again from the matrix alone, never by the
   formulas (d - c) / D, (d - b) / D and (a d - b c) / D that the grammar
   itself uses for a 2 by 2 game.

   The test has its own exact solver for a zero-sum matrix game of any shape,
   on fractions. The row player looks for probabilities x and a number v
   with x_1 + ... + x_m = 1, every x_i at least 0 and every column paying at
   least v against x, and wants the largest v. The corners of this set are
   gone through one by one: for every set of rows that may be played and
   every set of as many columns that pay exactly v, the equations are solved
   by Cramer's rule with whole determinants (expansion along the first row),
   and the solution is kept where no probability is negative and no column
   pays less than v. The largest v of a corner is the value of the game, and
   the corners that have it are the row player's best strategies: there is
   one best strategy exactly where there is one such corner. The column
   player's are found by the same search on the game with rows and columns
   exchanged and every sign changed, whose value must be the value with its
   sign changed (the minimax theorem, which the solver is held to on every
   game it solves), and the value must not be below the largest row minimum
   or above the smallest column maximum.

   lower_value,           the smallest entry of each row is what that row is
   upper_value            sure of, and the largest of these is the answer;
                          or the largest entry of each column and the
                          smallest of these. The two are the same exactly
                          where some entry is the smallest of its row and the
                          largest of its column.
   saddle_value           the solver's value of the 3 by 3 game. An entry
                          that is the smallest of its row and the largest of
                          its column exists, and every such entry is the
                          value.
   row_probability,       the solver's one best strategy of the row player,
   column_probability,    or of the column player, or its value. No entry of
   game_value             the game is the smallest of its row and the largest
                          of its column, and each player has one best
                          strategy only.
   expected_payoff        the sum over the four outcomes of the probability
                          of the row times the probability of the column
                          times the entry, with the printed probabilities.
   dominance_value        the solver's value of the whole 3 by 3 game. One
                          row is below another entry by entry and one column
                          above another; with these two struck out, the
                          solver gives the game left the same value.
   three_columns_value,   the solver's value of the game with two rows and
   three_columns_row      three columns, or the one best strategy of its row
                          player. Against that strategy two columns pay the
                          value and one pays more; the two give a 2 by 2
                          game with the same value.

   The mistakes are worked out from their descriptions. players_swapped is
   the smallest column maximum where the largest row minimum is asked for,
   and the other way round. rows_for_columns is the other player's one best
   probability, from the solver. average_taken is a quarter of the sum of the
   four entries. column_ignored is the same sum over the four outcomes with
   one half for either column. saddle_assumed is the largest row minimum of
   the printed game. By the rules of the language a mistake that comes to the
   right answer is not listed: so the engine must list exactly the mistakes
   of the form whose answer is not the right one, in the order of the
   header, with these values and these descriptions, and none on
   saddle_value and three_columns_row. Each is listed on some question of
   each of its forms; players_swapped, rows_for_columns, average_taken and
   column_ignored also come to the right answer on some. WeBWorK compares
   with a tolerance of one part in a thousand, so a mistaken answer must be
   more than 1% away from the right one; a right answer that is a whole
   number is written so that no other whole number passes for it, so there
   the mistake must be another number and more than 0.2% away.

   For every question: the prompt is the text of the question, there is one
   blank and it holds answer_value, the context is Numeric, the answer is a
   whole number at price 1, a probability is a fraction strictly between 0
   and 1, and a value or a payoff is now a whole number and now a fraction.
   Each kind appears at its price and at no other, no other kind appears,
   the budget is spent, the grammar's own budget gives a question of price
   2, and a budget outside 1..3 gives no question.

   The promises of the grammar's comments:
   - a game "which has no saddle point" has none, and its two larger entries
     are on one diagonal; nor has a game of price 3 one;
   - a game "which has a saddle point" is built round one: the other two
     entries of its row are 0 to 4 above it and the other two of its column
     0 to 4 below it;
   - the 3 by 3 game of dominance_value has exactly one row that is below
     another entry by entry and exactly one column that is above another;
     going on from them (the row after, the column after, round the matrix)
     the game left is (a, b; c, d) with a and d the larger entries, the row
     struck out is (a - e1, b - e2, b) and the column (b + f1, d + f2, b)
     with e1, e2, f1, f2 from 1 to 3, and the largest row minimum of the
     whole game is the larger of b and c;
   - in a game with three columns the column that pays more than the value
     is not larger entry by entry than either of the others, and the two
     that are left, taken in order after it, have their larger entries on
     the main diagonal.

   The ranges are pinned by what is noted of each question: each of the
   numbers it is drawn from, as the test reads them back from the matrix,
   and each two of them, with their values. The same is worked out for the
   questions the grammar may ask, in the test's own way, each with the share
   of the questions of its kind that it is expected in, and the two
   collections are compared: nothing may be generated that the grammar does
   not offer, and everything it offers must come up that is expected thirty
   times or more in this run (all of it but some 4%: pairs of values that few
   games with three columns have).
   - lower_value, upper_value: the nine entries, each from -9 to 9.
   - saddle_value, where the game has one saddle point only: where it stands
     (nine places), its value from -5 to 5, the four differences from 0 to
     4, and the four other entries from -9 to 9. Games with several saddle
     points come up too.
   - the 2 by 2 game without a saddle point is read as b and c from -6 to 6
     and a and d from 1 to 6 above the larger of them, with the columns in
     that order or exchanged. The test goes through all 12168 of these games
     for each of the three kinds, solves each, and leaves out for game_value
     those whose mean of the entries is within 1% of the value without being
     the value: 11880 are left. Such games do come up where a probability is
     asked for.
   - expected_payoff: the four entries from -9 to 9 and the two
     probabilities, each 1/2, 1/3, 2/3, 1/4 or 3/4 as printed.
   - dominance_value: b, c and the leads of a and d as above, over the games
     whose largest row minimum is more than 1% away from the value, which all
     6084 are; e1, e2, f1, f2 from 1 to 3 and the three places of the row and
     of the column struck out.
   - three_columns_*: b, c, the two leads, and g and h from -6 to 12, over
     every such game in which the third column pays more than the value
     against the row player's best strategy for the other two and is not
     larger than either entry by entry: 204098 games, in all of which the
     largest row minimum is more than 1% away from the value; and the three
     places of the third column.
   A mistake is kept away from the answer by 1% and no more: on game_value,
   expected_payoff, dominance_value and three_columns_value, mistakes within
   3% of the answer come up.

   50000 questions are generated at prices 1 and 2 and 30000 at price 3,
   where the engine has to draw several times for a question. The grammar
   declares the five mistakes in the order given here. The weights of the
   forms are not tested. *)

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

let between first last = List.init (max 0 (last - first + 1)) (fun i -> first + i)

(* ---- Exact fractions -------------------------------------------------- *)

(* Fractions on OCaml integers, in lowest terms with a positive denominator,
   so that two equal fractions are equal as records. The numbers of these
   questions are small. *)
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
let ( +: ) a b = fraction ((a.top * b.bottom) + (b.top * a.bottom)) (a.bottom * b.bottom)
let ( -: ) a b = fraction ((a.top * b.bottom) - (b.top * a.bottom)) (a.bottom * b.bottom)
let ( *: ) a b = fraction (a.top * b.top) (a.bottom * b.bottom)
let less a b = a.top * b.bottom < b.top * a.bottom
let absolute a = { a with top = abs a.top }
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom

(* A marker with a tolerance of one part in a thousand must not take the
   mistaken answer for the right one: it is more than 1% away. A right answer
   that is a whole number is written so that no other whole number passes for
   it: there the mistake is to be another number and, below 1000, more than
   0.2% away. *)
let apart wrong good =
  if good.bottom = 1 then
    wrong <> good && (less (whole 999) (absolute good) || less (absolute good) (whole 500 *: absolute (wrong -: good)))
  else less (absolute good) (whole 100 *: absolute (wrong -: good))

(* ---- Games ------------------------------------------------------------- *)

(* A game is the list of the rows of its matrix, of whole numbers: what the
   column player pays the row player. *)
let columns rows =
  match rows with
  | [] -> []
  | first :: _ -> List.mapi (fun place _ -> List.map (fun row -> List.nth row place) rows) first

let smallest = function [] -> failwith "nothing to choose from" | first :: rest -> List.fold_left min first rest
let largest = function [] -> failwith "nothing to choose from" | first :: rest -> List.fold_left max first rest
let entry game i j = List.nth (List.nth game i) j

(* With one row the row player is sure of the smallest entry of that row, and
   takes the row where this is largest. With one column the column player is
   sure not to pay more than its largest entry, and takes the column where
   this is smallest. *)
let largest_row_minimum game = largest (List.map smallest game)
let smallest_column_maximum game = smallest (List.map largest (columns game))

(* The places of the entries that are the smallest of their row and the
   largest of their column. *)
let saddle_points game =
  let across = columns game in
  List.concat
    (List.mapi
       (fun i row ->
         List.concat (List.mapi (fun j x -> if x = smallest row && x = largest (List.nth across j) then [ (i, j) ] else []) row))
       game)

(* What each column pays against the probabilities x of the rows. *)
let against game x =
  List.map (fun column -> List.fold_left2 (fun sum share payoff -> sum +: (share *: whole payoff)) zero x column) (columns game)

(* The expected payoff when the rows are played with their probabilities and
   the columns with theirs, each without knowing of the other: the outcome
   (row, column) has the product of the two probabilities, and the payoffs
   of all the outcomes are weighted with these and added. *)
let expected_payoff game of_rows of_columns =
  List.fold_left ( +: ) zero
    (List.concat (List.map2 (fun row p -> List.map2 (fun payoff q -> p *: q *: whole payoff) row of_columns) game of_rows))

(* ---- The test's own solver --------------------------------------------- *)

(* The determinant of a square table of whole numbers, by expansion along the
   first row; for two and for three rows the expansion is written out. *)
let rec determinant rows =
  match rows with
  | [] -> 1
  | [ [ a; b ]; [ c; d ] ] -> (a * d) - (b * c)
  | [ [ a; b; c ]; [ d; e; f ]; [ g; h; i ] ] -> (a * ((e * i) - (f * h))) - (b * ((d * i) - (f * g))) + (c * ((d * h) - (e * g)))
  | first :: rest ->
      let without place = List.map (List.filteri (fun column _ -> column <> place)) rest in
      snd
        (List.fold_left
           (fun (place, sum) x ->
             let term = if x = 0 then 0 else x * determinant (without place) in
             (place + 1, if place mod 2 = 0 then sum + term else sum - term))
           (0, 0) first)

(* The one solution of as many equations as unknowns, by Cramer's rule. An
   equation is its coefficients and its right side, all whole numbers. The
   solution is given as whole numbers over one positive denominator. None
   where the equations do not have exactly one solution. *)
let solved equations =
  let table = List.map fst equations and right = List.map snd equations in
  let below = determinant table in
  if below = 0 then None
  else
    let sign = if below < 0 then -1 else 1 in
    Some
      ( List.mapi
          (fun place _ ->
            sign
            * determinant
                (List.map2 (fun row side -> List.mapi (fun column x -> if column = place then side else x) row) table right))
          table,
        sign * below )

(* Every way of choosing so many of the items, in their order. *)
let rec chosen count items =
  if count = 0 then [ [] ]
  else
    match items with
    | [] -> []
    | first :: rest -> List.map (fun others -> first :: others) (chosen (count - 1) rest) @ chosen count rest

(* The row player's side of a game: the largest v that some probabilities of
   the rows are sure of against every column, and all the corners that reach
   it. A corner plays the rows of [support] only, and the columns of [tight]
   pay exactly v against it. *)
let for_the_rows game =
  let m = List.length game and across = columns game in
  let n = List.length across in
  let corners = ref [] in
  for size = 1 to min m n do
    List.iter
      (fun support ->
        List.iter
          (fun tight ->
            (* the unknowns are the probabilities of the rows of the support, and v *)
            let adding_up = (List.map (fun _ -> 1) support @ [ 0 ], 1) in
            let paying_v = List.map (fun j -> (List.map (fun i -> entry game i j) support @ [ -1 ], 0)) tight in
            match solved (adding_up :: paying_v) with
            | None -> ()
            | Some (tops, below) ->
                (* x and v, over the one denominator, which is positive *)
                let v = List.nth tops size in
                let x =
                  List.init m (fun i ->
                      let rec place at = function
                        | [] -> 0
                        | row :: rest -> if row = i then List.nth tops at else place (at + 1) rest
                      in
                      place 0 support)
                in
                (* no probability is negative, and no column pays less than v *)
                if
                  List.for_all (fun top -> top >= 0) x
                  && List.for_all
                       (fun column -> List.fold_left2 (fun sum top payoff -> sum + (top * payoff)) 0 x column >= v)
                       across
                then begin
                  if List.fold_left ( + ) 0 x <> below then failwith "the test's own probabilities do not add up to 1";
                  corners := (fraction v below, List.map (fun top -> fraction top below) x) :: !corners
                end)
          (chosen size (between 0 (n - 1))))
      (chosen size (between 0 (m - 1)))
  done;
  match !corners with
  | [] -> failwith "the test's own solver found no strategy at all"
  | (first, _) :: _ ->
      let value = List.fold_left (fun best (v, _) -> if less best v then v else best) first !corners in
      (value, List.sort_uniq compare (List.filter_map (fun (v, x) -> if v = value then Some x else None) !corners))

(* The value of a game, and the best strategies of either player that are
   corners: a player has one best strategy exactly where one is listed. *)
type solution = { value : fraction; of_rows : fraction list list; of_columns : fraction list list }

let solutions = Hashtbl.create 4096

let solve game =
  match Hashtbl.find_opt solutions game with
  | Some found -> found
  | None ->
      let value, of_rows = for_the_rows game in
      (* the column player is the row player of the game turned round *)
      let turned, of_columns = for_the_rows (List.map (List.map (fun x -> -x)) (columns game)) in
      if zero -: turned <> value then failwith "the test's own solver: the two players do not come to the same value";
      if less value (whole (largest_row_minimum game)) || less (whole (smallest_column_maximum game)) value then
        failwith "the test's own solver: the value is not between what the two players are sure of";
      let found = { value; of_rows; of_columns } in
      Hashtbl.replace solutions game found;
      found

(* ---- How the games are drawn ------------------------------------------- *)

(* A 2 by 2 game (a, b; c, d) whose larger entries a and d are on the main
   diagonal, as the numbers it is drawn from: b, c, and how far a and d are
   above the larger of the two. *)
let drawn_from = function
  | [ [ a; b ]; [ c; d ] ] when min a d > max b c -> Some [ b; c; a - max b c; d - max b c ]
  | _ -> None

let built b c lead_of_a lead_of_d = [ [ max b c + lead_of_a; b ]; [ c; max b c + lead_of_d ] ]

(* The same game with its two columns in the other order. *)
let exchanged = List.map List.rev

(* ---- What is noted of a question --------------------------------------- *)

(* The numbers a question of each kind is drawn from, as the test reads them
   back, each with the lowest value it may take. The two probabilities of
   expected_payoff are counted by their place in the list of the five that
   may be printed. *)
let entries_named count = List.init count (fun place -> (Printf.sprintf "entry %d" (place + 1), -9))
let core = [ ("b", -6); ("c", -6); ("the lead of a", 1); ("the lead of d", 1) ]
let without_saddle = core @ [ ("the columns exchanged", 0) ]
let with_three_columns = core @ [ ("g", -6); ("h", -6); ("the place of the third column", 0) ]
let probabilities = [ "1/2"; "1/3"; "2/3"; "1/4"; "3/4" ]

let drawn_numbers =
  [ ("lower_value", entries_named 9); ("upper_value", entries_named 9);
    ( "saddle_value",
      [ ("the value", -5); ("right 1", 0); ("right 2", 0); ("below 1", 0); ("below 2", 0); ("other 1", -9); ("other 2", -9);
        ("other 3", -9); ("other 4", -9); ("the row of the saddle point", 0); ("the column of the saddle point", 0) ] );
    ("row_probability", without_saddle); ("column_probability", without_saddle); ("game_value", without_saddle);
    ("expected_payoff", entries_named 4 @ [ ("p", 0); ("q", 0) ]);
    ( "dominance_value",
      core @ [ ("e1", 1); ("e2", 1); ("f1", 1); ("f2", 1); ("the row struck out", 0); ("the column struck out", 0) ] );
    ("three_columns_value", with_three_columns); ("three_columns_row", with_three_columns) ]

let kind_number k =
  let rec place at = function
    | [] -> failwith ("unknown kind " ^ k)
    | (name, _) :: rest -> if name = k then at else place (at + 1) rest
  in
  place 0 drawn_numbers

let lows = Array.of_list (List.map (fun (_, numbers) -> Array.of_list (List.map snd numbers)) drawn_numbers)

(* One thing noted: that the number i of a question of this kind is x above
   its lowest value (then j = i and y = 0), or that the numbers i and j, with
   i before j, are x and y above theirs. At most 12 numbers, and a value at
   most 31 above the lowest. *)
let code kind i j x y = (((((((kind * 12) + i) * 12) + j) * 32) + x) * 32) + y

let describe at =
  let y = at mod 32 and at = at / 32 in
  let x = at mod 32 and at = at / 32 in
  let j = at mod 12 and at = at / 12 in
  let i = at mod 12 and kind = at / 12 in
  let k, numbers = List.nth drawn_numbers kind in
  let shown i x =
    let name, low = List.nth numbers i in
    name ^ " = "
    ^ if name = "p" || name = "q" then Option.value ~default:"?" (List.nth_opt probabilities x) else string_of_int (low + x)
  in
  if i = j then k ^ ": " ^ shown i x else k ^ ": " ^ shown i x ^ " and " ^ shown j y

(* The same is noted of a question that was generated and of the questions
   the test finds the grammar may ask. *)
let noted = Bytes.make (List.length drawn_numbers * 12 * 12 * 32 * 32) '\000'
let offered = Hashtbl.create 65536

(* Of a question of kind k: its numbers from the one in place [first] on.
   Each of them is noted, and each two of them. *)
let noting k first values =
  let kind = kind_number k in
  let above = Array.of_list (List.mapi (fun place value -> value - lows.(kind).(first + place)) values) in
  if Array.exists (fun x -> x < 0 || x > 31) above then
    List.iteri
      (fun place value ->
        if above.(place) < 0 || above.(place) > 31 then
          let name = fst (List.nth (List.assoc k drawn_numbers) (first + place)) in
          fail (Printf.sprintf "not a choice of the grammar: %s: %s = %d" k name value))
      values
  else
    Array.iteri
      (fun i x ->
        Bytes.set noted (code kind (first + i) (first + i) x 0) '\001';
        for j = i + 1 to Array.length above - 1 do
          Bytes.set noted (code kind (first + i) (first + j) x above.(j)) '\001'
        done)
      above

(* What the grammar offers, with the tally it is a share of and how large a
   share of it this is expected to be. *)
let offer at base share = Hashtbl.replace offered at (base, share)

(* How often something was generated. *)
let tallies = Hashtbl.create 64
let tally what = Hashtbl.replace tallies what (1 + Option.value ~default:0 (Hashtbl.find_opt tallies what))
let tallied what = Option.value ~default:0 (Hashtbl.find_opt tallies what)

(* Numbers that are drawn one apart from the other, each value as often as
   any other: each takes each of its values, and each two of them take each
   two of their values. The numbers are those of kind k from the one in
   place [first] on, and each is given by how many values it takes from its
   lowest on. *)
let offer_all k base first choices =
  let kind = kind_number k in
  List.iteri
    (fun i values ->
      for x = 0 to values - 1 do
        offer (code kind (first + i) (first + i) x 0) base (1. /. float_of_int values)
      done;
      List.iteri
        (fun j others ->
          if j > i then
            for x = 0 to values - 1 do
              for y = 0 to others - 1 do
                offer (code kind (first + i) (first + j) x y) base (1. /. float_of_int (values * others))
              done
            done)
        choices)
    choices

(* Numbers that are not drawn apart, because some questions are turned away:
   how often each of them takes each value, and each two of them each two
   values, over the questions that are kept. *)
type counter = { alone : int array; cells : int array; mutable kept : int }

let counter () = { alone = Array.make (12 * 32) 0; cells = Array.make (12 * 12 * 32 * 32) 0; kept = 0 }

(* The numbers of a question that is kept, each by how far it is above its
   lowest value. *)
let count counter (above : int array) =
  counter.kept <- counter.kept + 1;
  for i = 0 to Array.length above - 1 do
    counter.alone.((i * 32) + above.(i)) <- counter.alone.((i * 32) + above.(i)) + 1;
    for j = i + 1 to Array.length above - 1 do
      let at = code 0 i j above.(i) above.(j) in
      counter.cells.(at) <- counter.cells.(at) + 1
    done
  done

(* What was counted is offered for kind k, whose first numbers these are. *)
let offer_counted k size counter =
  let kind = kind_number k in
  let share times = float_of_int times /. float_of_int counter.kept in
  for i = 0 to size - 1 do
    for x = 0 to 31 do
      let times = counter.alone.((i * 32) + x) in
      if times > 0 then offer (code kind i i x 0) k (share times);
      for j = i + 1 to size - 1 do
        for y = 0 to 31 do
          let times = counter.cells.(code 0 i j x y) in
          if times > 0 then offer (code kind i j x y) k (share times)
        done
      done
    done
  done

(* How many questions of each kind the test finds the grammar may ask, where
   it goes through them one by one. *)
let found_possible = Hashtbl.create 8

(* Every question the grammar may ask, found in the test's own way, and what
   is to be noted of it. *)
let offer_everything () =
  let small = between (-6) 6 and leads = between 1 6 in
  let cores =
    List.concat_map
      (fun b -> List.concat_map (fun c -> List.concat_map (fun x -> List.map (fun y -> (b, c, x, y)) leads) leads) small)
      small
  in
  (* a matrix with nothing said of it: nine entries *)
  List.iter (fun k -> offer_all k k 0 (List.init 9 (fun _ -> 19))) [ "lower_value"; "upper_value" ];
  (* a game with one saddle point: its value, the four differences, the four
     other entries, and its row and its column *)
  offer_all "saddle_value" "saddle_value with one saddle point" 0 [ 11; 5; 5; 5; 5; 19; 19; 19; 19; 3; 3 ];
  (* a 2 by 2 game without a saddle point, with its columns in either order *)
  List.iter
    (fun k ->
      let counted = counter () in
      List.iter
        (fun (b, c, x, y) ->
          List.iter
            (fun other_order ->
              let game = if other_order = 0 then built b c x y else exchanged (built b c x y) in
              let kept =
                k <> "game_value"
                ||
                let mean = fraction (List.fold_left ( + ) 0 (List.concat game)) 4 and v = (solve game).value in
                mean = v || apart mean v
              in
              if kept then count counted [| b + 6; c + 6; x - 1; y - 1; other_order |])
            [ 0; 1 ])
        cores;
      Hashtbl.replace found_possible k counted.kept;
      offer_counted k 5 counted)
    [ "row_probability"; "column_probability"; "game_value" ];
  (* the payoff of two given strategies *)
  offer_all "expected_payoff" "expected_payoff" 0 [ 19; 19; 19; 19; 5; 5 ];
  (* a 3 by 3 game with a row and a column to strike out *)
  let counted = counter () in
  List.iter
    (fun (b, c, x, y) ->
      let left = built b c x y in
      if apart (whole (largest_row_minimum left)) (solve left).value then count counted [| b + 6; c + 6; x - 1; y - 1 |])
    cores;
  Hashtbl.replace found_possible "dominance_value" counted.kept;
  offer_counted "dominance_value" 4 counted;
  offer_all "dominance_value" "dominance_value" 4 [ 3; 3; 3; 3; 3; 3 ];
  (* two rows and three columns: the third column (g, h) pays more than the
     value against the row player's best strategy for the first two, and is
     not larger entry by entry than either of them *)
  let for_value = counter () and for_row = counter () in
  let wide = between (-6) 12 in
  List.iter
    (fun (b, c, x, y) ->
      let left = built b c x y in
      let a = entry left 0 0 and d = entry left 1 1 in
      let found = solve left in
      match found.of_rows with
      | [ [ p; rest ] ] ->
          let v = found.value in
          if p.bottom <> rest.bottom then failwith "the test's own two probabilities do not have one denominator";
          List.iter
            (fun g ->
              List.iter
                (fun h ->
                  (* p g + (1 - p) h > v, in whole numbers *)
                  if
                    ((p.top * g) + (rest.top * h)) * v.bottom > v.top * p.bottom
                    && (not (g >= a && h >= c))
                    && not (g >= b && h >= d)
                  then begin
                    let drawn = [| b + 6; c + 6; x - 1; y - 1; g + 6; h + 6 |] in
                    count for_row drawn;
                    if apart (whole (largest_row_minimum [ [ a; b; g ]; [ c; d; h ] ])) v then count for_value drawn
                  end)
                wide)
            wide
      | _ -> failwith "the test's own 2 by 2 game has more than one best strategy")
    cores;
  List.iter
    (fun (k, counted) ->
      Hashtbl.replace found_possible k counted.kept;
      offer_counted k 6 counted;
      offer_all k k 6 [ 3 ])
    [ ("three_columns_value", for_value); ("three_columns_row", for_row) ]

(* ---- Reading the question ----------------------------------------------- *)

(* The fields of a prompt: the pattern is the whole sentence, with a group
   wherever a number of the question stands. *)
let words = Str.quote
let a_whole = "\\(0\\|-?[1-9][0-9]*\\)"

let a_matrix rows across =
  words "\\begin{pmatrix} "
  ^ String.concat (words " \\\\ ") (List.init rows (fun _ -> String.concat " & " (List.init across (fun _ -> a_whole))))
  ^ words " \\end{pmatrix}"

(* A fraction as number_latex writes it. *)
let a_fraction = words "\\frac{" ^ "\\([1-9][0-9]*\\)" ^ words "}{" ^ "\\([1-9][0-9]*\\)" ^ words "}"

let fields count sentence prompt =
  if Str.string_match sentence prompt 0 && Str.match_end () = String.length prompt then
    List.init count (fun n -> Str.matched_group (n + 1) prompt)
  else failwith "the wording is not the expected one"

let the_game =
  words
    "In a two-person zero-sum game the row player chooses a row and the column player a column of the matrix [`M`], and the \
     entry there is what the column player pays the row player. Here [`M = "

(* The shape of the matrix of each kind, and the whole sentence, made of the
   opening, the matrix and what follows it. *)
let asked =
  List.map
    (fun (k, (rows, across, ending)) -> (k, (rows, across, Str.regexp (the_game ^ a_matrix rows across ^ words ending))))
    [ ("lower_value", (3, 3, "`]. What is the largest payoff the row player can be sure of by keeping to one row?"));
      ( "upper_value",
        (3, 3, "`]. What is the smallest payment the column player can be sure not to go over by keeping to one column?") );
      ("saddle_value", (3, 3, "`], which has a saddle point. Find the value of the game."));
      ( "row_probability",
        (2, 2, "`], which has no saddle point. With what probability should the row player play the first row?") );
      ( "column_probability",
        (2, 2, "`], which has no saddle point. With what probability should the column player play the first column?") );
      ("game_value", (2, 2, "`], which has no saddle point. Find the value of the game."));
      ("dominance_value", (3, 3, "`]. Find the value of the game."));
      ("three_columns_value", (2, 3, "`]. Find the value of the game."));
      ("three_columns_row", (2, 3, "`]. With what probability should the row player play the first row?")) ]

(* The whole sentence of expected_payoff. *)
let with_strategies =
  Str.regexp
    (the_game ^ a_matrix 2 2
    ^ words "`]. The row player plays the first row with probability [`"
    ^ a_fraction
    ^ words "`] and the column player the first column with probability [`"
    ^ a_fraction
    ^ words "`], each without knowing what the other does. Find the expected payoff to the row player.")

(* The numbers in rows of so many. *)
let in_rows across values =
  List.init (List.length values / across) (fun row -> List.filteri (fun place _ -> place / across = row) values)

(* The matrix of a question of one of the kinds of [asked]. *)
let matrix_of k prompt =
  let rows, across, sentence = List.assoc k asked in
  in_rows across (List.map int_of_string (fields (rows * across) sentence prompt))

(* The right answer is tested here by what defines it. The result is the
   answer of each mistake the form is open to, worked out from the printed
   question, in the order of the header. *)
let check (q : Rhema_engine.question) got =
  let p = q.Rhema_engine.prompt and k = kind q in
  let wrong what = fail (Printf.sprintf "%s: %s, answer %s, for %S" k what (show got) p) in
  let noting = noting k in
  let is found = if got <> found then wrong ("the test finds " ^ show found) in
  let no_saddle_point game = if saddle_points game <> [] then wrong "the game has a saddle point" in
  match k with
  | "lower_value" | "upper_value" ->
      let game = matrix_of k p in
      let lower = largest_row_minimum game and upper = smallest_column_maximum game in
      if upper < lower then failwith "the row player is sure of more than the column player is sure not to go over";
      if lower = upper = (saddle_points game = []) then
        failwith "the test's own saddle points do not go with what the two players are sure of";
      is (whole (if k = "lower_value" then lower else upper));
      noting 0 (List.concat game);
      [ ("players_swapped", whole (if k = "lower_value" then upper else lower)) ]
  | "saddle_value" ->
      let game = matrix_of k p in
      let points = saddle_points game in
      if points = [] then wrong "no entry is the smallest of its row and the largest of its column";
      let found = solve game in
      is found.value;
      List.iter (fun (i, j) -> if whole (entry game i j) <> found.value then wrong "a saddle point is not the value") points;
      (* what the game is built from round a saddle point: its value, how far
         the two other entries of its row are above it and those of its
         column below it, and the four other entries; rows and columns are
         counted on from the saddle point, round the matrix *)
      let round (i, j) =
        let at down right = entry game ((i + down) mod 3) ((j + right) mod 3) in
        let v = at 0 0 in
        [ v; at 0 1 - v; at 0 2 - v; v - at 1 0; v - at 2 0; at 1 1; at 1 2; at 2 1; at 2 2; i; j ]
      in
      let as_built point =
        match round point with
        | v :: right_1 :: right_2 :: below_1 :: below_2 :: others ->
            abs v <= 5
            && List.for_all (fun difference -> 0 <= difference && difference <= 4) [ right_1; right_2; below_1; below_2 ]
            && List.for_all (fun x -> abs x <= 9) others
        | _ -> false
      in
      if not (List.exists as_built points) then wrong "the game is not built round a saddle point as the grammar says";
      (match points with
      | [ only ] ->
          tally "saddle_value with one saddle point";
          noting 0 (round only)
      | _ -> tally "saddle_value with several saddle points");
      []
  | "row_probability" | "column_probability" | "game_value" -> (
      let game = matrix_of k p in
      no_saddle_point game;
      let drawn =
        match (drawn_from game, drawn_from (exchanged game)) with
        | Some numbers, None -> numbers @ [ 0 ]
        | None, Some numbers -> numbers @ [ 1 ]
        | _ -> failwith "the two larger entries are not on one diagonal"
      in
      let found = solve game in
      match (found.of_rows, found.of_columns) with
      | [ [ of_first_row; _ ] ], [ [ of_first_column; _ ] ] ->
          noting 0 drawn;
          let mean = fraction (List.fold_left ( + ) 0 (List.concat game)) 4 in
          if mean <> found.value && not (apart mean found.value) then
            tally (k ^ ": the mean of the entries is within 1% of the value");
          if k = "row_probability" then begin
            is of_first_row;
            [ ("rows_for_columns", of_first_column) ]
          end
          else if k = "column_probability" then begin
            is of_first_column;
            [ ("rows_for_columns", of_first_row) ]
          end
          else begin
            is found.value;
            [ ("average_taken", mean) ]
          end
      | _ -> failwith "a player has more than one best strategy")
  | "expected_payoff" -> (
      match fields 8 with_strategies p with
      | [ m11; m12; m21; m22; p_top; p_bottom; q_top; q_bottom ] ->
          let shown = List.map int_of_string [ m11; m12; m21; m22 ] in
          let game = in_rows 2 shown in
          let of_first_row = fraction (int_of_string p_top) (int_of_string p_bottom) in
          let of_first_column = fraction (int_of_string q_top) (int_of_string q_bottom) in
          let of_rows = [ of_first_row; one -: of_first_row ] in
          is (expected_payoff game of_rows [ of_first_column; one -: of_first_column ]);
          (* the place of a printed probability among the five: 5 for another *)
          let printed top bottom =
            let rec place at = function
              | [] -> at
              | first :: rest -> if first = top ^ "/" ^ bottom then at else place (at + 1) rest
            in
            place 0 probabilities
          in
          noting 0 (shown @ [ printed p_top p_bottom; printed q_top q_bottom ]);
          let half = fraction 1 2 in
          [ ("column_ignored", expected_payoff game of_rows [ half; half ]) ]
      | _ -> failwith "eight fields were expected")
  | "dominance_value" -> (
      let game = matrix_of k p in
      no_saddle_point game;
      (* a row that is nowhere above another row, and a column that is
         nowhere below another column *)
      let nowhere_above rows =
        List.filter
          (fun i ->
            List.exists (fun other -> other <> i && List.for_all2 ( <= ) (List.nth rows i) (List.nth rows other)) [ 0; 1; 2 ])
          [ 0; 1; 2 ]
      in
      let negated = List.map (List.map (fun x -> -x)) in
      match (nowhere_above game, nowhere_above (negated (columns game))) with
      | [ i ], [ j ] -> (
          (* the game left, counted on from the row and the column struck out *)
          let at down right = entry game ((i + 1 + down) mod 3) ((j + 1 + right) mod 3) in
          let left = [ [ at 0 0; at 0 1 ]; [ at 1 0; at 1 1 ] ] in
          match drawn_from left with
          | Some ([ b; _; _; _ ] as drawn) ->
              let a = at 0 0 and d = at 1 1 in
              let found = solve game in
              is found.value;
              if (solve left).value <> found.value then wrong "the game left after striking out does not have the same value";
              if at 2 2 <> b then wrong "the row and the column struck out do not meet in b";
              let lower = largest_row_minimum game in
              if lower <> largest_row_minimum left then wrong "the largest row minimum is not the larger of b and c";
              noting 0 drawn;
              noting 4 [ a - at 2 0; b - at 2 1; at 0 2 - b; at 1 2 - d; i; j ];
              [ ("saddle_assumed", whole lower) ]
          | _ -> failwith "the game left does not have its larger entries on the main diagonal")
      | _ -> failwith "not exactly one row below another and one column above another")
  | "three_columns_value" | "three_columns_row" -> (
      let game = matrix_of k p in
      no_saddle_point game;
      let found = solve game in
      match found.of_rows with
      | [ ([ of_first_row; _ ] as best) ] -> (
          (* against the best strategy two columns pay the value and one more *)
          let paid = against game best in
          match List.filter (fun j -> less found.value (List.nth paid j)) [ 0; 1; 2 ] with
          | [ j ] -> (
              let at row right = entry game row ((j + 1 + right) mod 3) in
              let left = [ [ at 0 0; at 0 1 ]; [ at 1 0; at 1 1 ] ] in
              let g = at 0 2 and h = at 1 2 in
              match drawn_from left with
              | Some drawn ->
                  if (solve left).value <> found.value then wrong "the two columns that are played do not give the value";
                  if (g >= at 0 0 && h >= at 1 0) || (g >= at 0 1 && h >= at 1 1) then
                    wrong "the third column is larger than another entry by entry";
                  noting 0 (drawn @ [ g; h ]);
                  noting 6 [ j ];
                  if k = "three_columns_value" then begin
                    is found.value;
                    [ ("saddle_assumed", whole (largest_row_minimum game)) ]
                  end
                  else begin
                    is of_first_row;
                    []
                  end
              | None -> failwith "the two columns that are played do not have their larger entries on the main diagonal")
          | _ -> failwith "not exactly one column pays more than the value against the best strategy")
      | _ -> failwith "the row player has more than one best strategy")
  | k -> failwith ("unknown kind " ^ k)

(* The mistakes as the grammar's header describes them, in the order it
   declares them. *)
let described =
  [ ( "players_swapped",
      "gives what the other player can be sure of: the smallest of the column maxima for the largest of the row minima, or the \
       other way" );
    ("rows_for_columns", "works with the rows where the columns belong, and gives the other player's probability");
    ("average_taken", "takes the mean of the four entries for the value of the game");
    ("column_ignored", "takes the column player to play the two columns equally often");
    ("saddle_assumed", "gives the largest of the row minima, as if the game had a saddle point") ]

let () =
  let base = load_file "game_theory.rhm" in
  (* The grammar declares these mistakes, in this order, and no other. *)
  if base.Rhema_check.mistakes <> described then fail "the mistakes declared are not the five of the header, in its order";
  let prices =
    [ ("lower_value", 1); ("upper_value", 1); ("saddle_value", 1); ("row_probability", 2); ("column_probability", 2);
      ("game_value", 2); ("expected_payoff", 2); ("dominance_value", 3); ("three_columns_value", 3); ("three_columns_row", 3) ]
  in
  let probability_kinds = [ "row_probability"; "column_probability"; "three_columns_row" ] in
  let seen = Hashtbl.create 16 and generated = Hashtbl.create 4 in
  let one spec cost seed =
    Random.init (seed + (100000 * cost));
    match Rhema_engine.generate spec with
    | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "cost %d seed %d: %s" cost seed m)
    | q -> (
        let k = kind q and p = q.Rhema_engine.prompt in
        Hashtbl.replace seen k ();
        tally k;
        Hashtbl.replace generated cost (1 + Option.value ~default:0 (Hashtbl.find_opt generated cost));
        if List.assoc_opt k prices <> Some cost then fail (Printf.sprintf "%s at cost %d" k cost);
        if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
        (match Rhema_engine.attribute q.Rhema_engine.tree "text" with
        | Rhema_engine.Text t when t = p -> ()
        | _ -> fail (Printf.sprintf "%s: the prompt is not the text of the question, for %S" k p));
        if q.Rhema_engine.context <> "Numeric" then fail (Printf.sprintf "%s in context %s" k q.Rhema_engine.context);
        let number = function
          | Rhema_engine.Num n -> fraction n.Rhema_number.numerator n.Rhema_number.denominator
          | other -> failwith ("not a number: " ^ Rhema_engine.describe_value other)
        in
        match q.Rhema_engine.answers with
        | [ only ] -> (
            match
              let got = number only in
              (got, check q got)
            with
            | exception e -> fail (Printf.sprintf "%s: %s for %S" k (Printexc.to_string e) p)
            | got, slips ->
                (match number q.Rhema_engine.answer with
                | first when first = got -> ()
                | _ | (exception Failure _) -> fail (Printf.sprintf "%s: the answer is not the answer of the blank, for %S" k p));
                (match Rhema_engine.attribute q.Rhema_engine.tree "answer_value" with
                | value when (try number value = got with Failure _ -> false) -> ()
                | _ -> fail (Printf.sprintf "%s: the blank does not hold answer_value, for %S" k p));
                (* a whole number at price 1; a probability is strictly
                   between 0 and 1 *)
                tally (k ^ (if got.bottom = 1 then ": a whole number" else ": a fraction"));
                if cost = 1 && got.bottom <> 1 then
                  fail (Printf.sprintf "%s: the answer %s is not a whole number, for %S" k (show got) p);
                if List.mem k probability_kinds && not (less zero got && less got one) then
                  fail (Printf.sprintf "%s: the answer %s is not a probability between 0 and 1, for %S" k (show got) p);
                (* a mistake that comes to the right answer is not listed; one
                   that does not is not to be so near it that a marker with a
                   tolerance of one part in a thousand could take it for the
                   right answer *)
                let slips =
                  List.filter
                    (fun (name, slip) ->
                      tally (Printf.sprintf "%s on %s: %s" name k (if slip = got then "the right answer" else "another answer"));
                      slip <> got)
                    slips
                in
                List.iter
                  (fun (name, slip) ->
                    if not (apart slip got) then
                      fail (Printf.sprintf "%s: %s gives %s, too near the answer %s, for %S" k name (show slip) (show got) p)
                    else if not (less (whole 3 *: absolute got) (whole 100 *: absolute (slip -: got))) then
                      tally
                        (Printf.sprintf "%s on %s: within 3%% %s the answer" name k (if less slip got then "below" else "above")))
                  slips;
                let listed = q.Rhema_engine.mistakes in
                let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) listed in
                if names <> List.map fst slips then
                  fail
                    (Printf.sprintf "%s: the mistakes listed are [%s], not [%s], for %S" k (String.concat ", " names)
                       (String.concat ", " (List.map fst slips))
                       p);
                List.iter
                  (fun (m : Rhema_engine.mistaken) ->
                    (match List.assoc_opt m.mistake described with
                    | None -> fail ("a mistake the grammar does not declare in its header: " ^ m.mistake)
                    | Some description ->
                        if m.description <> description then
                          fail (Printf.sprintf "%s is described as %S, not as %S" m.mistake m.description description));
                    match (m.mistaken_answers, List.assoc_opt m.mistake slips) with
                    | Some [ value ], Some slip -> (
                        match number value with
                        | exception Failure message -> fail (Printf.sprintf "%s: %s gives %s, for %S" k m.mistake message p)
                        | mistaken ->
                            if mistaken <> slip then
                              fail
                                (Printf.sprintf "%s: %s gives %s, worked out %s, for %S" k m.mistake (show mistaken) (show slip)
                                   p);
                            if mistaken = got then fail (Printf.sprintf "%s: %s gives the right answer, for %S" k m.mistake p))
                    | _, None -> ()
                    | _, Some _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                  listed)
        | answers -> fail (Printf.sprintf "%s: %d blanks, one was expected, for %S" k (List.length answers) p))
  in
  (* The forms of price 3 turn most of what they draw away, and take the
     engine several times as long as the others. *)
  let questions_at cost = if cost = 3 then 30000 else 50000 in
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at cost - 1 do
      one spec cost seed
    done
  done;
  for cost = 1 to 3 do
    let count = Option.value ~default:0 (Hashtbl.find_opt generated cost) in
    if count < questions_at cost then fail (Printf.sprintf "only %d questions at cost %d" count cost)
  done;
  List.iter (fun (k, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) prices;
  Hashtbl.iter (fun k () -> if not (List.mem_assoc k prices) then fail ("a kind the header does not list: " ^ k)) seen;
  (* What must come up, and what must not. *)
  let comes_up what = if tallied what = 0 then fail ("never generated: " ^ what) in
  let never what = if tallied what > 0 then fail ("generated, and should not be: " ^ what) in
  List.iter
    (fun (k, cost) ->
      comes_up (k ^ (if List.mem k probability_kinds then ": a fraction" else ": a whole number"));
      if cost > 1 && not (List.mem k probability_kinds) then comes_up (k ^ ": a fraction"))
    prices;
  comes_up "saddle_value with one saddle point";
  comes_up "saddle_value with several saddle points";
  List.iter
    (fun (name, k, may_be_right) ->
      comes_up (Printf.sprintf "%s on %s: another answer" name k);
      (if may_be_right then comes_up else never) (Printf.sprintf "%s on %s: the right answer" name k))
    [ ("players_swapped", "lower_value", true); ("players_swapped", "upper_value", true);
      ("rows_for_columns", "row_probability", true); ("rows_for_columns", "column_probability", true);
      ("average_taken", "game_value", true); ("column_ignored", "expected_payoff", true);
      ("saddle_assumed", "dominance_value", false); ("saddle_assumed", "three_columns_value", false) ];
  (* A mistake is kept away from the answer by 1% and no more: mistakes
     within 3% of it come up, on either side of it where the mistake may
     fall on either side. The largest row minimum is always below the value. *)
  List.iter comes_up
    [ "average_taken on game_value: within 3% below the answer"; "average_taken on game_value: within 3% above the answer";
      "column_ignored on expected_payoff: within 3% below the answer";
      "column_ignored on expected_payoff: within 3% above the answer";
      "saddle_assumed on dominance_value: within 3% below the answer";
      "saddle_assumed on three_columns_value: within 3% below the answer" ];
  List.iter never
    [ "saddle_assumed on dominance_value: within 3% above the answer";
      "saddle_assumed on three_columns_value: within 3% above the answer" ];
  (* Only where the value is asked for is a game turned away for its mean:
     the probabilities are asked of games whose mean is within 1% of the
     value too. *)
  List.iter
    (fun k -> comes_up (k ^ ": the mean of the entries is within 1% of the value"))
    [ "row_probability"; "column_probability" ];
  (* Everything the grammar may ask comes up, where it is expected thirty
     times or more in a run of this length, and nothing else comes up. The
     test's own lists are as long as they were found to be. *)
  offer_everything ();
  List.iter
    (fun (k, count) ->
      if Hashtbl.find_opt found_possible k <> Some count then
        fail
          (Printf.sprintf "the test's own list for %s holds %d questions, not %d" k
             (Option.value ~default:0 (Hashtbl.find_opt found_possible k))
             count))
    [ ("row_probability", 12168); ("column_probability", 12168); ("game_value", 11880); ("dominance_value", 6084);
      ("three_columns_value", 204098); ("three_columns_row", 204098) ];
  Hashtbl.iter
    (fun at (base, share) ->
      if float_of_int (tallied base) *. share >= 30. && Bytes.get noted at = '\000' then fail ("never generated: " ^ describe at))
    offered;
  Bytes.iteri
    (fun at mark -> if mark <> '\000' && not (Hashtbl.mem offered at) then fail ("not a choice of the grammar: " ^ describe at))
    noted;
  (* The grammar as it is written, with the budget it sets itself, gives a
     question of price 2. *)
  for seed = 0 to 19 do
    Random.init seed;
    match Rhema_engine.generate base with
    | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "the grammar's own budget, seed %d: %s" seed m)
    | q ->
        if List.assoc_opt (kind q) prices <> Some 2 || Rhema_engine.consumption q.Rhema_engine.tree "cost" <> 2 then
          fail (Printf.sprintf "the grammar's own budget gave a question that is not of price 2: %s" (kind q))
  done;
  (* A budget that no form is priced at gives no question. *)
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
    [ -1; 0; 4; 5; 6 ];
  if !failures = 0 then print_endline "Rhema game_theory tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d game_theory test(s) failed." !failures);
    exit 1
  end
