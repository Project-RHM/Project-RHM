(* Independent checks for transformations.rhm. Every question is matched
   against the whole sentence of its form, the numbers are read back from it,
   and the answer is found again by geometry of the test's own, in exact
   fractions: lines are kept as two of their points, a perpendicular is
   dropped by solving the two conditions that define its foot, and a
   transformation is what its definition says. The grammar's coordinate
   formulas, (x + u, y + v), 2 c - x, (-y, x) and (y, -x), k^2 times the area,
   (y - c, x + c) and (c - y, c - x), the centre and the turned arrow,
   C + k d, twice d - c, (A' - k A) / (1 - k), F - t (m, -1), and
   (p - q) / 2 and (p + q) / 2, are never used, and the numbers a question
   is built from are known only as far as the prompt and the test's own
   working give them back:

   translation        the image X is the fourth corner of the parallelogram
                      on A, A' and the point: the middle of A and X is the
                      middle of A' and the point. It is found by solving
                      that, and the arrow from the point to it is confirmed
                      to be the arrow from A to A'.
   mirror_line,       the perpendicular is dropped from the point on the
   mirror_diagonal,   line (its foot is on the line, and the point is seen
   mirror_sloping     from it at a right angle to the line), and the point is
                      taken as far again beyond the foot. The line is then
                      confirmed to be the perpendicular bisector of the
                      point and its image: two of its points are each as far
                      from the one as from the other, and the image is the
                      point itself only for a point of the line. The point
                      is never on the line. For mirror_sloping the foot has
                      whole coordinates and the point is the foot and a
                      whole number of arrows (m, -1), as the grammar says.
   turn_about_origin, a quarter turn is made of two reflections, by the
   turn_about_point   routine above, in two lines through the centre that
                      make half a right angle: the level line and then the
                      rising diagonal for a turn anticlockwise, the other
                      order for a turn clockwise; a half turn is two quarter
                      turns. The image is then confirmed from the
                      definition: it is as far from the centre as the point,
                      the two are seen from the centre at a right angle, the
                      cross product of the two arrows has the sign of the
                      sense, and for a half turn the centre is the middle of
                      the two.
   enlargement        the image is found by solving the two conditions that
                      define it: it lies on the line through the centre and
                      the point (a cross product is 0), and its arrow from
                      the centre, measured along the arrow of the point, is
                      k times as long (a dot product). The signed ratio is
                      confirmed coordinate by coordinate.
   area_scaled        a figure of the kind named, with the area given, is
                      drawn with coordinates (a triangle, a rectangle, or a
                      rectangle with a roof for the pentagon), its area is
                      measured by the shoelace formula, every corner is
                      enlarged from a centre by the routine above, and the
                      image is measured by the shoelace formula. A second
                      centre gives the same area.
   parallel_mirrors,  the one-reflection routine is applied twice, in the
   crossed_mirrors    order of the text. For parallel mirrors the point has
                      moved by twice the arrow from the first mirror
                      straight across to the second; for crossed mirrors the
                      point where they meet is the middle of the point and
                      the answer, and the other order ends at the same
                      place.
   centre_of_enlargement, the image of the point under the enlargement, or
   centre_of_rotation     the turn, about a centre C goes evenly with C, so
                      the test works it out for three centres (and for a
                      fourth, to see that it does go evenly), solves the two
                      linear equations for the centre that sends the point
                      to the image given, and confirms that it does: there
                      is exactly one. For the turn, the centre of the
                      turn the other way is the mirror image of this one in
                      the line through the point and its image.
   turn_then_shift    the two steps are applied to a candidate, the turn by
                      the routine above and then the shift; where the
                      candidate ends, less the candidate, goes evenly with
                      it, and the one candidate for which this is nothing is
                      found by solving and confirmed to end where it began.
                      It is not the origin, and neither part of the shift is
                      0, as the grammar says.

   The mistakes are worked out from their descriptions with the same
   routines. vector_reversed is the point that the translation takes to the
   point given. axis_assumed reflects in the axis parallel to each mirror.
   other_coordinate reflects in the line with the same number for the other
   letter. direction_reversed is the turn with the other sense, and for a
   centre the centre found for the other sense. coordinates_only_exchanged
   is the reflection in the rising diagonal through the origin, which
   exchanges the coordinates. factor_not_squared stretches the figure one
   way only, which multiplies its area by the size of the factor, and
   measures it. shift_forgotten reflects in the line of the same slope
   through the origin, other_diagonal in the line of the other slope with
   the same number. centre_forgotten turns or enlarges about the origin.
   centre_not_restored turns the arrow from the centre to the point about
   the origin, and gives it as a point. sign_dropped enlarges with the size
   of the factor; with the factor -1, and with no other, that leaves the
   point where it is, and the mistake is not looked for there, as the
   grammar says. order_reversed takes the two reflections, or the shift and
   the turn, in the other order. single_distance moves the point by the
   arrow from the first mirror straight across to the second. one_mirror_only
   reflects once. midpoint_taken is the middle of the point and its image.
   object_image_exchanged is the centre of the enlargement, with the same
   factor, that takes the image to the point. foot_given is the foot of the
   perpendicular. straight_across finds where the level line through the
   point meets the mirror and reflects the point in the upright line through
   that place. shift_halved is half the shift, as a point.

   A mistake that comes to the right answer concerns no question, and the
   engine must not list it there: turning a half turn the other way ends at
   the same place, a factor that is positive has no sign to drop, and
   crossed mirrors may be taken in either order (so order_reversed is never
   listed on crossed_mirrors). A half turn exchanges no coordinates, so
   coordinates_only_exchanged is not looked for on it. Every other mistake
   changes the answer on every question of its forms. The engine must list
   exactly these mistakes on these forms, in the order they are declared,
   with these values and these descriptions.

   WeBWorK compares with a tolerance of one part in a thousand, so a mistaken
   answer must not pass for the right one: a mistaken point is more than 1%
   away in some coordinate; and where the right answer is a whole number
   (the area), which the engine writes so that no other whole number passes,
   the mistaken one is another number and, below 1000, more than 0.2% away.
   No coordinate of a point that is asked for reaches 1000: none is beyond
   33, and none of a mistaken point beyond 42.

   For every question: the prompt is the text of the question, there is one
   blank and it holds answer_value, the context is "Numeric" (a point carries
   its own), and the answer is what its form asks for: a point with whole
   coordinates, or a whole number for the area. Each kind appears at its
   price and at no other, no other kind appears, the budget is spent, the
   grammar's own budget gives a question of price 2, and a budget outside 1
   to 3 gives no question.

   What each form is asked with is pinned, from the ranges the grammar's
   comments and productions describe: every choice must come up, and nothing
   else. Where a form has too many questions for each to come up, the
   choices are pinned a few numbers at a time, each number in at least one
   group. Among these: the two coordinates of a point turned about the
   origin are not 0 and not of the same size; an area is a multiple of 36
   up to 180 and the factors are 2, 3, 4, -2, -3, 1/2, 1/3 and 3/2; the
   centre of a turn is not on the y-axis and that of an enlargement not the
   origin; the arrow from the centre of an enlargement has even parts and
   the factor is 2, 3, -1, -2, 1/2 or -1/2 (2, 3, -2, -3 or 1/2 where the
   centre is asked); two mirrors are never one line, and crossed mirrors
   are no axes and do not pass through the point; a sloping mirror has the
   slope 2, 3, -2 or -3. The weights of the forms are not pinned. *)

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

(* ---- Exact fractions ------------------------------------------------------ *)

(* A fraction in lowest terms with a positive denominator, so that two
   fractions are the same number exactly when they are the same record. *)
type fraction = { top : int; bottom : int }

let rec common a b = if b = 0 then abs a else common b (a mod b)

let fraction top bottom =
  if bottom = 0 then failwith "a division by 0"
  else
    let shared = common top bottom in
    let shared = if bottom < 0 then -shared else shared in
    { top = top / shared; bottom = bottom / shared }

let whole n = { top = n; bottom = 1 }
let ( +: ) a b = fraction ((a.top * b.bottom) + (b.top * a.bottom)) (a.bottom * b.bottom)
let ( -: ) a b = fraction ((a.top * b.bottom) - (b.top * a.bottom)) (a.bottom * b.bottom)
let ( *: ) a b = fraction (a.top * b.top) (a.bottom * b.bottom)
let ( /: ) a b = fraction (a.top * b.bottom) (a.bottom * b.top)
let times n a = fraction (n * a.top) a.bottom
let absolute a = { a with top = abs a.top }
let less a b = a.top * b.bottom < b.top * a.bottom
let is_whole a = a.bottom = 1
let zero = whole 0
let half = fraction 1 2
let show a = if is_whole a then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom
let of_number (n : Rhema_number.t) = fraction n.Rhema_number.numerator n.Rhema_number.denominator

(* The whole number a fraction is, where it is one. *)
let whole_of what a = if is_whole a then a.top else failwith (Printf.sprintf "%s is %s, not a whole number" what (show a))

(* The one pair (s, t) with a s + b t = e and c s + d t = f. *)
let solve what (a, b, e) (c, d, f) =
  let determinant = (a *: d) -: (b *: c) in
  if determinant = zero then failwith (what ^ ": there is not exactly one solution");
  (((e *: d) -: (b *: f)) /: determinant, ((a *: f) -: (e *: c)) /: determinant)

(* ---- The plane ------------------------------------------------------------ *)

(* A point of the plane, or an arrow from one point to another. *)
type point = { x : fraction; y : fraction }

let at x y = { x = whole x; y = whole y }
let origin = at 0 0
let plus p arrow = { x = p.x +: arrow.x; y = p.y +: arrow.y }

(* The arrow to p from q. *)
let minus p q = { x = p.x -: q.x; y = p.y -: q.y }
let scaled t arrow = { x = t *: arrow.x; y = t *: arrow.y }
let dot u v = (u.x *: v.x) +: (u.y *: v.y)
let cross u v = (u.x *: v.y) -: (u.y *: v.x)
let square v = dot v v
let midpoint p q = scaled half (plus p q)
let show_point p = Printf.sprintf "(%s, %s)" (show p.x) (show p.y)

(* A line: two different points of it. *)
type line = { first : point; second : point }

let line_through first second = if first = second then failwith "one point does not make a line" else { first; second }
let along l = minus l.second l.first
let lies_on l p = cross (along l) (minus p l.first) = zero

(* x = c, y = c and y = m x + c *)
let upright c = line_through { x = c; y = zero } { x = c; y = whole 1 }
let level c = line_through { x = zero; y = c } { x = whole 1; y = c }
let sloping m c = line_through (at 0 c) (at 1 (m + c))

(* The foot of the perpendicular from a point on a line: the point of the
   line from which the point is seen at a right angle to the line. *)
let foot l p =
  let d = along l in
  let x, y = solve "the foot of a perpendicular" (zero -: d.y, d.x, cross d l.first) (d.x, d.y, dot d p) in
  { x; y }

(* The point where two lines meet. *)
let meeting one other =
  let d = along one and e = along other in
  let x, y = solve "the point where two lines meet" (zero -: d.y, d.x, cross d one.first) (zero -: e.y, e.x, cross e other.first) in
  { x; y }

(* The mirror image of a point in a line: as far beyond the foot of the
   perpendicular as the point is before it. The line is then the
   perpendicular bisector of the two: each of its points is as far from the
   one as from the other, and the two are one point only on the line. *)
let reflected l p =
  let f = foot l p in
  let image = plus f (minus f p) in
  let apart_from q = (square (minus q p), square (minus q image)) in
  List.iter
    (fun q ->
      let near, far = apart_from q in
      if near <> far then failwith "a mirror is not the perpendicular bisector of a point and its image")
    [ l.first; l.second ];
  if (image = p) <> lies_on l p then failwith "a point and its image are one point off the mirror, or two on it";
  image

(* A quarter turn about a centre, as two reflections in lines through the
   centre that make half a right angle: in the level line and then in the
   rising diagonal for a turn anticlockwise, the other way round for a turn
   clockwise. By the definition the image is as far from the centre as the
   point, the two are seen from the centre at a right angle, and the turn
   from the one arrow to the other has the sense asked for. *)
let quarter_turned anticlockwise centre p =
  let flat = line_through centre (plus centre (at 1 0)) and rising = line_through centre (plus centre (at 1 1)) in
  let image = if anticlockwise then reflected rising (reflected flat p) else reflected flat (reflected rising p) in
  let before = minus p centre and after = minus image centre in
  if square before <> square after then failwith "a turn changed the distance from its centre";
  if dot before after <> zero then failwith "a quarter turn is not seen at a right angle from its centre";
  if p <> centre && less zero (cross before after) <> anticlockwise then failwith "a quarter turn went the wrong way";
  image

(* A turn of so many quarter turns: anticlockwise for a positive number,
   clockwise for a negative one. A half turn is two of them, and its centre
   is the middle of a point and its image. *)
let turned quarters centre p =
  let rec go left p =
    if left = 0 then p else if left > 0 then go (left - 1) (quarter_turned true centre p) else go (left + 1) (quarter_turned false centre p)
  in
  let image = go quarters p in
  if abs quarters = 2 && midpoint p image <> centre then failwith "the centre of a half turn is not the middle of a point and its image";
  image

(* The image under an enlargement: the point on the line through the centre
   and the point given whose arrow from the centre, measured along that of
   the point given, is k times as long. *)
let enlarged k centre p =
  if p = centre then centre
  else
    let d = minus p centre in
    let x, y = solve "the image under an enlargement" (zero -: d.y, d.x, zero) (d.x, d.y, k *: square d) in
    let e = { x; y } in
    let ratio_holds part image_part = if part = zero then image_part = zero else image_part /: part = k in
    if not (ratio_holds d.x e.x && ratio_holds d.y e.y) then failwith "an enlargement has not the signed ratio of its factor";
    plus centre e

(* The one point that a working takes to a target, for a working that goes
   evenly over the plane (it takes the points of a line, evenly spaced, to
   points of a line, evenly spaced). The working is done for three points,
   the two linear equations are solved, and the point found is confirmed. *)
let the_point_where what working target =
  let o = working origin and i = working (at 1 0) and j = working (at 0 1) in
  let across = minus i o and up = minus j o in
  let said s t = plus (plus o (scaled (whole s) across)) (scaled (whole t) up) in
  if working (at (-3) 5) <> said (-3) 5 then failwith (what ^ ": the working does not go evenly over the plane");
  let need = minus target o in
  let x, y = solve what (across.x, up.x, need.x) (across.y, up.y, need.y) in
  let found = { x; y } in
  if working found <> target then failwith (what ^ ": the point found does not fit");
  found

(* The image under the translation that takes a to its image: the fourth
   corner of the parallelogram, in which the middle of a and the corner is
   the middle of the image of a and the point. *)
let translated a image_of_a p =
  let image = the_point_where "the image under a translation" (fun corner -> midpoint a corner) (midpoint image_of_a p) in
  if minus image p <> minus image_of_a a then failwith "a translation moved two points by different arrows";
  image

(* The area of a figure, from its corners in order, by the shoelace formula. *)
let area_of corners =
  let rec go sum = function a :: (b :: _ as rest) -> go (sum +: cross a b) rest | _ -> sum in
  match corners with [] -> zero | first :: _ -> absolute (half *: go zero (corners @ [ first ]))

(* ---- Answers -------------------------------------------------------------- *)

(* An answer: a number, or a point of the plane. *)
type answer = Number of fraction | Place of point

let show_answer = function Number x -> show x | Place p -> show_point p

let read = function
  | Rhema_engine.Num n -> Number (of_number n)
  | Rhema_engine.Point [ x; y ] -> Place { x = of_number x; y = of_number y }
  | other -> failwith ("neither a number nor a point of the plane: " ^ Rhema_engine.describe_value other)

(* Whether `wrong` is more than one part in `parts` of `right` away from it. *)
let beyond parts wrong right = less (absolute right) (times parts (absolute (wrong -: right)))

(* A marker with a tolerance of one part in a thousand must not take the
   mistaken answer for the right one. A point is more than 1% away in some
   coordinate. A right answer that is a whole number is written by the
   engine so that no other whole number passes: the mistaken answer is then
   another number, and below 1000 more than 0.2% away. *)
let apart wrong right =
  match (wrong, right) with
  | Number w, Number r when is_whole r -> w <> r && ((not (less (absolute r) (whole 1000))) || beyond 500 w r)
  | Number w, Number r -> beyond 100 w r
  | Place w, Place r -> beyond 100 w.x r.x || beyond 100 w.y r.y
  | _ -> true

(* What a form asks for. *)
type shape = Whole_number | Whole_point

let shape_of = function "area_scaled" -> Whole_number | _ -> Whole_point

let has_shape shape answer =
  match (shape, answer) with
  | Whole_number, Number x -> is_whole x
  | Whole_point, Place p -> is_whole p.x && is_whole p.y
  | _ -> false

(* The largest size of a coordinate, for a point. *)
let reach = function
  | Place p -> if less (absolute p.x) (absolute p.y) then absolute p.y else absolute p.x
  | Number _ -> zero

(* ---- Reading a question --------------------------------------------------- *)

let range first last = List.init (max 0 (last - first + 1)) (fun i -> first + i)
let size = List.length

(* The pattern of a prompt is the whole sentence, with a group wherever a
   number, a letter or a word that changes stands. *)
let words = Str.quote
let a_nonzero = "\\(-?[1-9][0-9]*\\)"
let a_whole = "\\(0\\|-?[1-9][0-9]*\\)"

(* A term added or taken away, and the same or nothing where it is 0. *)
let a_term = "\\( [-+] [1-9][0-9]*\\)"
let a_tail = "\\(\\| [-+] [1-9][0-9]*\\)"

(* A point with whole coordinates: two groups. *)
let a_point = words "[`\\left(" ^ a_whole ^ ", " ^ a_whole ^ words "\\right)`]"

(* A scale factor: a whole number or a fraction, with its sign. *)
let a_factor = "\\(-?[1-9][0-9]*\\|-?" ^ words "\\frac{" ^ "[1-9][0-9]*" ^ words "}{" ^ "[1-9][0-9]*" ^ words "}" ^ "\\)"
let a_turn = "\\(quarter turn anticlockwise\\|quarter turn clockwise\\|half turn\\)"
let a_sense = "\\(anticlockwise\\|clockwise\\)"
let image_of_point = words "Find the image of the point " ^ a_point ^ " under "
let as_point = words " Enter it as a point."

(* Each pattern is compiled once. *)
let compiled : (string, Str.regexp) Hashtbl.t = Hashtbl.create 16

let fields_of count pattern text =
  let regexp =
    match Hashtbl.find_opt compiled pattern with
    | Some regexp -> regexp
    | None ->
        let regexp = Str.regexp pattern in
        Hashtbl.replace compiled pattern regexp;
        regexp
  in
  if Str.string_match regexp text 0 && Str.match_end () = String.length text then
    List.init count (fun n -> Str.matched_group (n + 1) text)
  else failwith "the wording is not the expected one"

let number = int_of_string
let sign_of = function " + " -> 1 | " - " -> -1 | other -> failwith ("not a sign: " ^ other)

let tail_of text =
  if text = "" then 0 else sign_of (String.sub text 0 3) * number (String.sub text 3 (String.length text - 3))

(* The scale factor printed: a fraction is in lowest terms and is not a
   whole number. *)
let factor_of text =
  let negative = text <> "" && text.[0] = '-' in
  let body = if negative then String.sub text 1 (String.length text - 1) else text in
  let value =
    if String.length body > 6 && String.sub body 0 6 = "\\frac{" then
      match String.split_on_char '}' (String.sub body 6 (String.length body - 6)) with
      | [ top; under; "" ] when String.length under > 1 && under.[0] = '{' ->
          let top = number top and bottom = number (String.sub under 1 (String.length under - 1)) in
          if bottom < 2 || common top bottom <> 1 then failwith "a factor is printed as a fraction that is not in lowest terms";
          fraction top bottom
      | _ -> failwith "a factor is not printed as a fraction"
    else whole (number body)
  in
  if negative then zero -: value else value

(* So many quarter turns: anticlockwise counts up, and a half turn is two. *)
let quarters_of = function
  | "quarter turn anticlockwise" | "anticlockwise" -> 1
  | "quarter turn clockwise" | "clockwise" -> -1
  | "half turn" -> 2
  | other -> failwith ("not a turn: " ^ other)

(* The mirror x = c or y = c, the axis parallel to it, and the line with the
   same number for the other letter. *)
let mirror_of letter c =
  match letter with
  | "x" -> (upright (whole c), upright zero, level (whole c))
  | "y" -> (level (whole c), level zero, upright (whole c))
  | other -> failwith ("not a letter of a line: " ^ other)

(* ---- What each form was asked with ---------------------------------------- *)

let asked : (string * string, unit) Hashtbl.t = Hashtbl.create 4096
let note label values = Hashtbl.replace asked (label, String.concat " " (List.map string_of_int values)) ()

(* The scale factors, each as its two numbers. *)
let factors list = List.map (fun (top, bottom) -> [ top; bottom ]) list

(* Every choice the grammar offers, form by form. *)
let offered =
  let nonzero first last = List.filter (fun n -> n <> 0) (range first last) in
  let tuples lists =
    List.fold_right (fun values rest -> List.concat_map (fun x -> List.map (fun others -> x :: others) rest) values) lists [ [] ]
  in
  let written tuples = List.sort_uniq compare (List.map (fun tuple -> String.concat " " (List.map string_of_int tuple)) tuples) in
  let all lists = written (tuples lists) in
  let those fits lists = written (List.filter fits (tuples lists)) in
  (* each tuple of the first lists with each group of numbers of the second *)
  let with_each groups lists = written (List.concat_map (fun tuple -> List.map (fun group -> tuple @ group) groups) (tuples lists)) in
  let not_both_zero = function a :: b :: _ -> a <> 0 || b <> 0 | _ -> false in
  let different = function [ a; b ] -> a <> b | _ -> false in
  let coordinate = range (-9) 9 and small = range (-6) 6 and either = [ 0; 1 ] in
  let even = [ -8; -6; -4; -2; 0; 2; 4; 6; 8 ] in
  let even_arrows = List.filter not_both_zero (tuples [ even; even ]) in
  let turns = [ 1; -1; 2 ] and senses = [ 1; -1 ] in
  let slopes = [ 2; 3; -2; -3 ] in
  [ ("translation: A", all [ coordinate; coordinate ]);
    ("translation: arrow", all [ nonzero (-8) 8; nonzero (-8) 8 ]);
    ("translation: point", all [ coordinate; coordinate ]);
    ("translation: across", all [ coordinate; coordinate ]);
    ("translation: up", all [ coordinate; coordinate ]);
    (* the letter of the line is 0 for x and 1 for y; the point is not on
       the line, and its second coordinate is not 0 *)
    ("mirror_line: letter, point", all [ either; coordinate; nonzero (-9) 9 ]);
    ( "mirror_line: line, coordinate across",
      those (function [ letter; c; z ] -> z <> c && (letter = 0 || z <> 0) | _ -> false) [ either; nonzero (-6) 6; coordinate ] );
    ( "mirror_line: line, coordinate along",
      those (function [ letter; _; z ] -> letter = 1 || z <> 0 | _ -> false) [ either; nonzero (-6) 6; coordinate ] );
    ( "turn_about_origin",
      those (function [ x; y; _ ] -> abs x <> abs y | _ -> false) [ nonzero (-9) 9; nonzero (-9) 9; turns ] );
    ( "area_scaled",
      with_each (factors [ (2, 1); (3, 1); (4, 1); (-2, 1); (-3, 1); (1, 2); (1, 3); (3, 2) ]) [ [ 3; 4; 5 ]; [ 36; 72; 108; 144; 180 ] ] );
    ("mirror_diagonal: point", all [ coordinate; coordinate ]);
    ("mirror_diagonal: line, x", all [ senses; nonzero (-6) 6; coordinate ]);
    ("mirror_diagonal: line, y", all [ senses; nonzero (-6) 6; coordinate ]);
    ("turn_about_point: centre", all [ nonzero (-6) 6; small ]);
    ("turn_about_point: arrow, turn", those not_both_zero [ small; small; turns ]);
    ("turn_about_point: across", all [ nonzero (-6) 6; small ]);
    ("turn_about_point: up", all [ small; small ]);
    ("enlargement: centre", those not_both_zero [ small; small ]);
    ( "enlargement: arrow, factor",
      written
        (List.concat_map
           (fun arrow -> List.map (fun factor -> arrow @ factor) (factors [ (2, 1); (3, 1); (-1, 1); (-2, 1); (1, 2); (-1, 2) ]))
           even_arrows) );
    ("enlargement: across", all [ small; even ]);
    ("enlargement: up", all [ small; even ]);
    (* the letter of the two lines, and their two numbers *)
    ("parallel_mirrors: lines", those (function [ _; c; d ] -> c <> d | _ -> false) [ either; small; small ]);
    ("parallel_mirrors: point", all [ coordinate; coordinate ]);
    ("parallel_mirrors: first line, coordinate across", all [ either; small; coordinate ]);
    ("parallel_mirrors: second line, coordinate across", all [ either; small; coordinate ]);
    ("crossed_mirrors: lines", those different [ nonzero (-6) 6; nonzero (-6) 6 ]);
    ("crossed_mirrors: upright line, x", those different [ nonzero (-6) 6; coordinate ]);
    ("crossed_mirrors: level line, y", those different [ nonzero (-6) 6; coordinate ]);
    ("crossed_mirrors: x, y", all [ coordinate; coordinate ]);
    ("centre_of_enlargement: centre", all [ small; small ]);
    ( "centre_of_enlargement: arrow, factor",
      written
        (List.concat_map
           (fun arrow -> List.map (fun factor -> arrow @ factor) (factors [ (2, 1); (3, 1); (-2, 1); (-3, 1); (1, 2) ]))
           even_arrows) );
    ("centre_of_enlargement: across", all [ small; even ]);
    ("centre_of_enlargement: up", all [ small; even ]);
    ("centre_of_rotation: centre", all [ small; small ]);
    ("centre_of_rotation: arrow, sense", those not_both_zero [ small; small; senses ]);
    ("centre_of_rotation: across", all [ small; small ]);
    ("centre_of_rotation: up", all [ small; small ]);
    (* the foot of the perpendicular is at x = f, and the point is the foot
       and t arrows (m, -1) *)
    ("mirror_sloping: slope, f, t", all [ slopes; range (-3) 3; nonzero (-3) 3 ]);
    ("mirror_sloping: line, f", all [ slopes; range (-5) 5; range (-3) 3 ]);
    ("mirror_sloping: constant, t", all [ range (-5) 5; nonzero (-3) 3 ]);
    ( "turn_then_shift",
      those (function [ x; y; _ ] -> abs x <> abs y | _ -> false) [ range (-7) 7; range (-7) 7; senses ] ) ]

(* ---- The answer of each form, found again --------------------------------- *)

let coordinates_of what p = [ whole_of (what ^ ", across") p.x; whole_of (what ^ ", up") p.y ]

(* The right answer of a question, and what each mistake its form is open to
   comes to, found again from the prompt: nothing where the mistake is not
   looked for, and with whether the mistake may come to the right answer. *)
let expected (q : Rhema_engine.question) =
  let p = q.Rhema_engine.prompt in
  let a_place point = Some (Place point) in
  match kind q with
  | "translation" -> (
      match
        fields_of 6
          (words "A translation takes the point " ^ a_point ^ " to " ^ a_point ^ words ". Find the image of the point " ^ a_point
         ^ words " under it." ^ as_point)
          p
      with
      | [ ax; ay; bx; by; x; y ] ->
          let ax = number ax and ay = number ay and x = number x and y = number y in
          let a = at ax ay and image_of_a = at (number bx) (number by) and point = at x y in
          if point = a then failwith "the point is the one whose image is given";
          note "translation: A" [ ax; ay ];
          note "translation: arrow" (coordinates_of "the arrow" (minus image_of_a a));
          note "translation: point" [ x; y ];
          note "translation: across" [ ax; x ];
          note "translation: up" [ ay; y ];
          let translation = translated a image_of_a in
          (* the point that the translation takes to the point given *)
          let against = the_point_where "the point taken to the point given" translation point in
          (Place (translation point), [ ("vector_reversed", a_place against, false) ])
      | _ -> failwith "six fields were expected")
  | "mirror_line" -> (
      match
        fields_of 4 (image_of_point ^ words "a reflection in the line [`" ^ "\\([xy]\\)" ^ " = " ^ a_nonzero ^ words "`]." ^ as_point) p
      with
      | [ x; y; letter; c ] ->
          let x = number x and y = number y and c = number c in
          let point = at x y in
          let mirror, axis, other = mirror_of letter c in
          if lies_on mirror point then failwith "the point is on the line";
          let which = if letter = "x" then 0 else 1 in
          note "mirror_line: letter, point" [ which; x; y ];
          note "mirror_line: line, coordinate across" [ which; c; (if which = 0 then x else y) ];
          note "mirror_line: line, coordinate along" [ which; c; (if which = 0 then y else x) ];
          ( Place (reflected mirror point),
            [ ("axis_assumed", a_place (reflected axis point), false); ("other_coordinate", a_place (reflected other point), false) ] )
      | _ -> failwith "four fields were expected")
  | "turn_about_origin" -> (
      match fields_of 3 (image_of_point ^ "a " ^ a_turn ^ words " about the origin." ^ as_point) p with
      | [ x; y; turn ] ->
          let x = number x and y = number y and quarters = quarters_of turn in
          let point = at x y in
          if abs x = abs y then failwith "the two coordinates are of the same size";
          note "turn_about_origin" [ x; y; quarters ];
          let quarter = abs quarters = 1 in
          ( Place (turned quarters origin point),
            [ ("direction_reversed", a_place (turned (-quarters) origin point), not quarter);
              (* a half turn exchanges nothing *)
              ("coordinates_only_exchanged", (if quarter then a_place (reflected (sloping 1 0) point) else None), false) ] )
      | _ -> failwith "three fields were expected")
  | "area_scaled" -> (
      match
        fields_of 3
          (words "A " ^ "\\(triangle\\|rectangle\\|pentagon\\)" ^ words " of area [`" ^ a_nonzero
         ^ words "`] square centimetres is enlarged with the scale factor [`" ^ a_factor
         ^ words "`]. Find the area of its image, in square centimetres.")
          p
      with
      | [ name; area; k ] ->
          let area = number area and k = factor_of k in
          if area < 1 then failwith "a figure without area";
          let given = whole area in
          (* a figure of the kind named, with the area given *)
          let corners, figure =
            match name with
            | "triangle" ->
                let height = given /: whole 4 in
                (3, [ origin; at 8 0; { x = whole 3; y = height } ])
            | "rectangle" ->
                let height = given /: whole 9 in
                (4, [ origin; at 9 0; { x = whole 9; y = height }; { x = zero; y = height } ])
            | _ ->
                let height = (given -: whole 6) /: whole 6 in
                if not (less zero height) then failwith "the area is too small for the pentagon of the test";
                ( 5,
                  [ origin; at 6 0; { x = whole 6; y = height }; { x = whole 3; y = height +: whole 2 }; { x = zero; y = height } ] )
          in
          let figure = List.map (fun corner -> plus corner (at 2 (-1))) figure in
          if size figure <> corners || area_of figure <> given then failwith "the figure of the test has not the area given";
          note "area_scaled" [ corners; area; k.top; k.bottom ];
          let image_from centre = area_of (List.map (enlarged k centre) figure) in
          let image = image_from (at 5 (-3)) in
          if image_from (at (-7) 2) <> image then failwith "the area of the image depends on the centre";
          (* the figure stretched one way only, from the line x = 5 *)
          let stretched = area_of (List.map (fun corner -> { corner with x = (enlarged k (at 5 0) { corner with y = zero }).x }) figure) in
          (Number image, [ ("factor_not_squared", Some (Number stretched), false) ])
      | _ -> failwith "three fields were expected")
  | "mirror_diagonal" -> (
      match
        fields_of 4 (image_of_point ^ words "a reflection in the line [`y = " ^ "\\(-?\\)" ^ "x" ^ a_term ^ words "`]." ^ as_point) p
      with
      | [ x; y; sign; c ] ->
          let x = number x and y = number y and m = if sign = "-" then -1 else 1 and c = tail_of c in
          let point = at x y in
          let mirror = sloping m c in
          if lies_on mirror point then failwith "the point is on the line";
          note "mirror_diagonal: point" [ x; y ];
          note "mirror_diagonal: line, x" [ m; c; x ];
          note "mirror_diagonal: line, y" [ m; c; y ];
          ( Place (reflected mirror point),
            [ ("shift_forgotten", a_place (reflected (sloping m 0) point), false);
              ("other_diagonal", a_place (reflected (sloping (-m) c) point), false) ] )
      | _ -> failwith "four fields were expected")
  | "turn_about_point" -> (
      match fields_of 5 (image_of_point ^ "a " ^ a_turn ^ words " about the point " ^ a_point ^ "\\." ^ as_point) p with
      | [ x; y; turn; a; b ] ->
          let x = number x and y = number y and quarters = quarters_of turn and a = number a and b = number b in
          let point = at x y and centre = at a b in
          if centre = origin then failwith "the centre is the origin";
          if point = centre then failwith "the point is the centre";
          note "turn_about_point: centre" [ a; b ];
          note "turn_about_point: arrow, turn" [ x - a; y - b; quarters ];
          note "turn_about_point: across" [ a; x - a ];
          note "turn_about_point: up" [ b; y - b ];
          let arrow = plus origin (minus point centre) in
          ( Place (turned quarters centre point),
            [ ("direction_reversed", a_place (turned (-quarters) centre point), abs quarters = 2);
              ("centre_forgotten", a_place (turned quarters origin point), false);
              ("centre_not_restored", a_place (turned quarters origin arrow), false) ] )
      | _ -> failwith "five fields were expected")
  | "enlargement" -> (
      match
        fields_of 5
          (image_of_point ^ words "an enlargement with centre " ^ a_point ^ words " and scale factor [`" ^ a_factor ^ words "`]."
         ^ as_point)
          p
      with
      | [ x; y; a; b; k ] ->
          let x = number x and y = number y and a = number a and b = number b and k = factor_of k in
          let point = at x y and centre = at a b in
          note "enlargement: centre" [ a; b ];
          note "enlargement: arrow, factor" [ x - a; y - b; k.top; k.bottom ];
          note "enlargement: across" [ a; x - a ];
          note "enlargement: up" [ b; y - b ];
          (* with the sign of the factor dropped: for the factor -1, and for
             no other, that leaves the point where it is, and the mistake is
             not looked for *)
          let unsigned = enlarged (absolute k) centre point in
          if (unsigned = point) <> (k = whole (-1)) then failwith "the factor without its sign leaves the point in place, or -1 does not";
          ( Place (enlarged k centre point),
            [ ("centre_forgotten", a_place (enlarged k origin point), false);
              ("sign_dropped", (if unsigned = point then None else a_place unsigned), less zero k) ] )
      | _ -> failwith "five fields were expected")
  | ("parallel_mirrors" | "crossed_mirrors") as k -> (
      match
        fields_of 6
          (words "The point " ^ a_point ^ words " is reflected in the line [`" ^ "\\([xy]\\)" ^ " = " ^ a_whole
         ^ words "`], and its image is then reflected in the line [`" ^ "\\([xy]\\)" ^ " = " ^ a_whole
         ^ words "`]. Find the point that it ends at." ^ as_point)
          p
      with
      | [ x; y; first_letter; c; second_letter; d ] ->
          let x = number x and y = number y and c = number c and d = number d in
          let point = at x y in
          let first, first_axis, _ = mirror_of first_letter c and second, second_axis, _ = mirror_of second_letter d in
          let ends = reflected second (reflected first point) in
          let other_order = reflected first (reflected second point) in
          if first_letter = second_letter then begin
            if k <> "parallel_mirrors" then failwith "two mirrors with one letter are not called crossed";
            if c = d then failwith "the two mirrors are one line";
            let which = if first_letter = "x" then 0 else 1 in
            let across = if which = 0 then x else y in
            note "parallel_mirrors: lines" [ which; c; d ];
            note "parallel_mirrors: point" [ x; y ];
            note "parallel_mirrors: first line, coordinate across" [ which; c; across ];
            note "parallel_mirrors: second line, coordinate across" [ which; d; across ];
            (* the arrow from the first mirror straight across to the second *)
            let gap = minus (foot second first.first) first.first in
            if minus ends point <> scaled (whole 2) gap then failwith "the point has not moved by twice the arrow between the mirrors";
            ( Place ends,
              [ ("order_reversed", a_place other_order, false); ("single_distance", a_place (plus point gap), false) ] )
          end
          else begin
            if k <> "crossed_mirrors" then failwith "two mirrors with different letters are not called parallel";
            if first_letter <> "x" then failwith "the level mirror comes first";
            note "crossed_mirrors: lines" [ c; d ];
            note "crossed_mirrors: upright line, x" [ c; x ];
            note "crossed_mirrors: level line, y" [ d; y ];
            note "crossed_mirrors: x, y" [ x; y ];
            (* a half turn about the point where the mirrors meet, whatever
               the order *)
            let centre = meeting first second in
            if midpoint point ends <> centre || turned 2 centre point <> ends then
              failwith "the two reflections are not a half turn about the point where the mirrors meet";
            if other_order <> ends then failwith "crossed mirrors in the other order end elsewhere";
            ( Place ends,
              [ ("axis_assumed", a_place (reflected second_axis (reflected first_axis point)), false);
                ("one_mirror_only", a_place (reflected first point), false) ] )
          end
      | _ -> failwith "six fields were expected")
  | "centre_of_enlargement" -> (
      match
        fields_of 5
          (words "An enlargement with scale factor [`" ^ a_factor ^ words "`] takes the point " ^ a_point ^ " to " ^ a_point
         ^ words ". Find its centre." ^ as_point)
          p
      with
      | [ k; x; y; u; v ] ->
          let k = factor_of k and x = number x and y = number y in
          let point = at x y and image = at (number u) (number v) in
          let centre = the_point_where "the centre of the enlargement" (fun centre -> enlarged k centre point) image in
          (match coordinates_of "the centre" centre with
          | [ a; b ] ->
              note "centre_of_enlargement: centre" [ a; b ];
              note "centre_of_enlargement: arrow, factor" [ x - a; y - b; k.top; k.bottom ];
              note "centre_of_enlargement: across" [ a; x - a ];
              note "centre_of_enlargement: up" [ b; y - b ]
          | _ -> ());
          (* the enlargement that takes the image to the point *)
          let exchanged = the_point_where "the centre with the two exchanged" (fun centre -> enlarged k centre image) point in
          ( Place centre,
            [ ("midpoint_taken", a_place (midpoint point image), false); ("object_image_exchanged", a_place exchanged, false) ] )
      | _ -> failwith "five fields were expected")
  | "centre_of_rotation" -> (
      match
        fields_of 5
          (words "A quarter turn " ^ a_sense ^ words " about a certain point takes the point " ^ a_point ^ " to " ^ a_point
         ^ words ". Find the centre of the turn." ^ as_point)
          p
      with
      | [ sense; x; y; u; v ] ->
          let quarters = quarters_of sense and x = number x and y = number y in
          let point = at x y and image = at (number u) (number v) in
          let centre_for quarters = the_point_where "the centre of the turn" (fun centre -> turned quarters centre point) image in
          let centre = centre_for quarters and other = centre_for (-quarters) in
          if other <> reflected (line_through point image) centre then
            failwith "the centre for the other sense is not the mirror image in the line through the two points";
          (match coordinates_of "the centre" centre with
          | [ a; b ] ->
              note "centre_of_rotation: centre" [ a; b ];
              note "centre_of_rotation: arrow, sense" [ x - a; y - b; quarters ];
              note "centre_of_rotation: across" [ a; x - a ];
              note "centre_of_rotation: up" [ b; y - b ]
          | _ -> ());
          ( Place centre,
            [ ("direction_reversed", a_place other, false); ("midpoint_taken", a_place (midpoint point image), false) ] )
      | _ -> failwith "five fields were expected")
  | "mirror_sloping" -> (
      match
        fields_of 4 (image_of_point ^ words "a reflection in the line [`y = " ^ a_nonzero ^ "x" ^ a_tail ^ words "`]." ^ as_point) p
      with
      | [ x; y; m; c ] ->
          let x = number x and y = number y and m = number m and c = tail_of c in
          let point = at x y in
          let mirror = sloping m c in
          if lies_on mirror point then failwith "the point is on the line";
          (* the foot has whole coordinates, and the point is the foot and a
             whole number of arrows (m, -1) *)
          let base = foot mirror point in
          let f = whole_of "the foot, across" base.x in
          let t = whole_of "the step from the foot" (base.y -: point.y) in
          if point <> plus base (scaled (whole t) (at m (-1))) then failwith "the point is not the foot and so many arrows (m, -1)";
          note "mirror_sloping: slope, f, t" [ m; f; t ];
          note "mirror_sloping: line, f" [ m; c; f ];
          note "mirror_sloping: constant, t" [ c; t ];
          (* where the level line through the point meets the mirror, and
             the point as far again on the other side of that place *)
          let crossing = meeting mirror (level point.y) in
          ( Place (reflected mirror point),
            [ ("foot_given", a_place base, false); ("straight_across", a_place (reflected (upright crossing.x) point), false) ] )
      | _ -> failwith "four fields were expected")
  | "turn_then_shift" -> (
      match
        fields_of 3
          (words "The plane is given a quarter turn " ^ a_sense ^ words " about the origin and is then shifted by the vector [`\\langle "
         ^ a_whole ^ ", " ^ a_whole ^ words " \\rangle`]. Find the point that ends where it began." ^ as_point)
          p
      with
      | [ sense; u; v ] ->
          let quarters = quarters_of sense and shift = at (number u) (number v) in
          if shift.x = zero || shift.y = zero then failwith "a part of the shift is 0";
          let turn_first candidate = plus (turned quarters origin candidate) shift in
          let shift_first candidate = turned quarters origin (plus candidate shift) in
          (* the candidate that a working moves by nothing *)
          let left_in_place what working = the_point_where what (fun candidate -> minus (working candidate) candidate) origin in
          let fixed = left_in_place "the point left in place" turn_first in
          if turn_first fixed <> fixed then failwith "the point found does not end where it began";
          if fixed = origin then failwith "the origin is left in place";
          (match coordinates_of "the point left in place" fixed with
          | [ x; y ] -> note "turn_then_shift" [ x; y; quarters ]
          | _ -> ());
          ( Place fixed,
            [ ("order_reversed", a_place (left_in_place "the point left in place by the other order" shift_first), false);
              ("shift_halved", a_place (scaled half shift), false) ] )
      | _ -> failwith "three fields were expected")
  | k -> failwith ("unknown kind " ^ k)

let questions_at cost = if cost = 1 then 60000 else if cost = 2 then 80000 else 40000

(* The mistakes the grammar declares, in its order, each described word for
   word. *)
let described =
  [ ("vector_reversed", "moves the point against the translation");
    ("axis_assumed", "reflects in the axis instead of the line that is given");
    ("other_coordinate", "changes the other coordinate");
    ("direction_reversed", "turns the other way");
    ("coordinates_only_exchanged", "exchanges the two coordinates and changes no sign");
    ("factor_not_squared", "multiplies the area by the scale factor, not by its square");
    ("shift_forgotten", "reflects in the diagonal through the origin, as if the line were not moved");
    ("other_diagonal", "reflects in the diagonal of the other slope");
    ("centre_forgotten", "works from the origin instead of the centre");
    ("centre_not_restored", "turns the arrow from the centre to the point, and does not put it back at the centre");
    ("sign_dropped", "takes a negative scale factor to be positive");
    ("order_reversed", "takes the two steps in the other order");
    ("single_distance", "moves the point by the distance between the two mirrors, not by twice that distance");
    ("one_mirror_only", "reflects in the first mirror alone");
    ("midpoint_taken", "gives the midpoint of the point and its image");
    ("object_image_exchanged", "takes the image for the point and the point for the image");
    ("foot_given", "stops at the foot of the perpendicular on the line");
    ("straight_across", "moves the point straight across, at the same height, to the other side of the line");
    ("shift_halved", "gives half the shift") ]

(* Where a mistake stands among those declared. *)
let place_of name =
  let rec go n = function [] -> max_int | (other, _) :: rest -> if other = name then n else go (n + 1) rest in
  go 0 described

let () =
  let base = load_file "transformations.rhm" in
  if base.Rhema_check.mistakes <> described then fail "the mistakes declared are not the nineteen of the header, in its order";
  let prices =
    [ ("translation", 1); ("mirror_line", 1); ("turn_about_origin", 1); ("area_scaled", 1); ("mirror_diagonal", 2);
      ("turn_about_point", 2); ("enlargement", 2); ("parallel_mirrors", 2); ("crossed_mirrors", 2);
      ("centre_of_enlargement", 3); ("centre_of_rotation", 3); ("mirror_sloping", 3); ("turn_then_shift", 3) ]
  in
  let seen = Hashtbl.create 16 and made = Hashtbl.create 32 and spared = Hashtbl.create 32 in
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
          Hashtbl.replace seen k ();
          if List.assoc_opt k prices <> Some cost then fail (Printf.sprintf "%s at cost %d" k cost);
          if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
          (match Rhema_engine.attribute q.Rhema_engine.tree "text" with
          | Rhema_engine.Text t when t = p -> ()
          | _ -> fail (Printf.sprintf "%s: the prompt is not the text of the question, for %S" k p));
          (* a point carries its own context, so every form stays in the
             default one *)
          if q.Rhema_engine.context <> "Numeric" then fail (Printf.sprintf "%s in context %s" k q.Rhema_engine.context);
          match q.Rhema_engine.answers with
          | [ only ] -> (
              match
                let got = read only in
                (got, expected q)
              with
              | exception e -> fail (Printf.sprintf "%s: %s for %S" k (Printexc.to_string e) p)
              | got, (want, slips) ->
                  (match read q.Rhema_engine.answer with
                  | first when first = got -> ()
                  | _ | (exception Failure _) -> fail (Printf.sprintf "%s: the answer is not the answer of the blank, for %S" k p));
                  (match Rhema_engine.attribute q.Rhema_engine.tree "answer_value" with
                  | value when (try read value = got with Failure _ -> false) -> ()
                  | _ -> fail (Printf.sprintf "%s: the blank does not hold answer_value, for %S" k p));
                  if not (has_shape (shape_of k) got) then
                    fail (Printf.sprintf "%s: the answer %s is not what the form asks for, for %S" k (show_answer got) p);
                  if got <> want then
                    fail (Printf.sprintf "%s: answer %s, found again %s, for %S" k (show_answer got) (show_answer want) p);
                  (* no coordinate of a point comes near 1000 *)
                  if less (whole 33) (reach got) then
                    fail (Printf.sprintf "%s: a coordinate of %s is beyond 33, for %S" k (show_answer got) p);
                  (* a mistake that must change the answer and does not *)
                  List.iter
                    (fun (name, slip, may_coincide) ->
                      match slip with
                      | Some slip when slip = want ->
                          if may_coincide then Hashtbl.replace spared (name, k) ()
                          else fail (Printf.sprintf "%s: %s gives the right answer %s, for %S" k name (show_answer want) p)
                      | Some _ ->
                          if may_coincide then fail (Printf.sprintf "%s: %s changes the answer where it should not, for %S" k name p)
                      | None -> Hashtbl.replace spared (name, k) ())
                    slips;
                  (* a mistake that is not looked for, or leaves the answer
                     as it is, concerns no question; any other must not pass
                     for the right answer with a marker of one part in a
                     thousand. They are listed in the order of their
                     declarations. *)
                  let slips =
                    List.filter_map
                      (fun (name, slip, _) -> match slip with Some slip when slip <> want -> Some (name, slip) | _ -> None)
                      slips
                  in
                  let slips = List.stable_sort (fun (one, _) (other, _) -> compare (place_of one) (place_of other)) slips in
                  List.iter
                    (fun (name, slip) ->
                      if not (apart slip want) then
                        fail
                          (Printf.sprintf "%s: %s gives %s, too near the answer %s for a marker to tell apart, for %S" k name
                             (show_answer slip) (show_answer want) p);
                      if less (whole 42) (reach slip) then
                        fail (Printf.sprintf "%s: %s gives %s, with a coordinate beyond 42, for %S" k name (show_answer slip) p))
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
                      Hashtbl.replace made (m.mistake, k) ();
                      (* each mistake is described as itself, not as another *)
                      (match List.assoc_opt m.mistake described with
                      | Some description ->
                          if m.description <> description then
                            fail (Printf.sprintf "%s is described as %S" m.mistake m.description)
                      | None -> fail ("an unknown mistake is listed: " ^ m.mistake));
                      match (m.mistaken_answers, List.assoc_opt m.mistake slips) with
                      | Some [ value ], Some slip -> (
                          match read value with
                          | exception Failure message -> fail (Printf.sprintf "%s: %s gives %s, for %S" k m.mistake message p)
                          | wrong ->
                              if wrong <> slip then
                                fail
                                  (Printf.sprintf "%s: %s gives %s, found again %s, for %S" k m.mistake (show_answer wrong)
                                     (show_answer slip) p);
                              if wrong = got then fail (Printf.sprintf "%s: %s gives the right answer, for %S" k m.mistake p))
                      | _, None -> ()
                      | _, Some _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                    listed)
          | answers -> fail (Printf.sprintf "%s: %d blanks, one was expected, for %S" k (size answers) p))
    done
  done;
  List.iter (fun (k, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) prices;
  Hashtbl.iter (fun k () -> if not (List.mem_assoc k prices) then fail ("a kind the header does not list: " ^ k)) seen;
  (* each mistake is listed on its forms, and on no other *)
  let forms =
    [ ("vector_reversed", "translation"); ("axis_assumed", "mirror_line"); ("other_coordinate", "mirror_line");
      ("direction_reversed", "turn_about_origin"); ("coordinates_only_exchanged", "turn_about_origin");
      ("factor_not_squared", "area_scaled"); ("shift_forgotten", "mirror_diagonal"); ("other_diagonal", "mirror_diagonal");
      ("direction_reversed", "turn_about_point"); ("centre_forgotten", "turn_about_point");
      ("centre_not_restored", "turn_about_point"); ("centre_forgotten", "enlargement"); ("sign_dropped", "enlargement");
      ("order_reversed", "parallel_mirrors"); ("single_distance", "parallel_mirrors"); ("axis_assumed", "crossed_mirrors");
      ("one_mirror_only", "crossed_mirrors"); ("midpoint_taken", "centre_of_enlargement");
      ("object_image_exchanged", "centre_of_enlargement"); ("direction_reversed", "centre_of_rotation");
      ("midpoint_taken", "centre_of_rotation"); ("foot_given", "mirror_sloping"); ("straight_across", "mirror_sloping");
      ("order_reversed", "turn_then_shift"); ("shift_halved", "turn_then_shift") ]
  in
  List.iter
    (fun (mistake, k) -> if not (Hashtbl.mem made (mistake, k)) then fail (Printf.sprintf "%s never listed on %s" mistake k))
    forms;
  Hashtbl.iter
    (fun (mistake, k) () -> if not (List.mem (mistake, k) forms) then fail (Printf.sprintf "%s is listed on %s" mistake k))
    made;
  (* the questions on which a mistake comes to the right answer, or is not
     looked for, are asked all the same: the half turns, and the factors
     that are positive or -1 *)
  let sometimes_spared =
    [ ("direction_reversed", "turn_about_origin"); ("coordinates_only_exchanged", "turn_about_origin");
      ("direction_reversed", "turn_about_point"); ("sign_dropped", "enlargement") ]
  in
  List.iter
    (fun (mistake, k) ->
      if not (Hashtbl.mem spared (mistake, k)) then
        fail (Printf.sprintf "%s: no question on which %s comes to the right answer or is not looked for" k mistake))
    sometimes_spared;
  Hashtbl.iter
    (fun (mistake, k) () ->
      if not (List.mem (mistake, k) sometimes_spared) then fail (Printf.sprintf "%s: %s is spared on some question" k mistake))
    spared;
  (* every choice the grammar offers came up, and nothing else *)
  List.iter
    (fun (label, choices) ->
      if choices = [] then fail ("nothing is offered for " ^ label);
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
  if !failures = 0 then print_endline "Rhema transformations tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d transformations test(s) failed." !failures);
    exit 1
  end
