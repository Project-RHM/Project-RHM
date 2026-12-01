(* Independent checks for polygons.rhm. Every question is matched against the
   whole sentence of its form, the numbers are read back from it, and the
   answer is found again here by drawing the polygon and measuring or
   counting, never by the formula the grammar works with. A polygon with
   angles or roots in it is drawn in floating-point coordinates, with the pi
   of this file (four times the arc tangent of 1) to place its corners on a
   circle, and what is measured must agree with the engine's exact answer to
   nine places; a polygon on points with whole coordinates is drawn and
   counted in whole numbers.

   The measuring, form by form:

     angle_sum       the regular polygon with that many sides and two convex
                     polygons with their corners at irregular places on a
                     circle are drawn; at each corner the angle between the
                     two sides is measured, and the angles are added. The
                     three sums must be one number
     interior_angle  the regular polygon is drawn (its corners at equal
                     steps round a circle) and the angle between the two
                     sides measured at every corner, which must give one
                     number
     exterior_angle  on the same polygon, the angle through which one side
                     turns into the next is measured at every corner
     diagonals       the pairs of corners that are not neighbours are listed
                     and counted; the count must not be the number of sides
                     printed, as it is for a pentagon
     sides_from_angle
                     the regular polygons with 3 to 400 sides are measured
                     as above and the one whose interior angle is the
                     printed one is searched for; there must be exactly one.
                     Its number of sides must divide 360
     similar_area    three polygons (a rectangle, a triangle and a pentagon)
                     are drawn with a first side of the printed length and
                     the printed area, both measured; each is turned, moved
                     and drawn larger in the ratio of the two printed sides,
                     every side of the copy is measured against its match,
                     and the area of the copy is taken by the shoelace sum.
                     The three must give one number
     crossings       two convex polygons with their corners at irregular
                     places on a circle are drawn, their diagonals listed,
                     and every pair of diagonals tested for a point that
                     lies inside both; the points found must all be
                     different places, which is what the question supposes
                     of its polygon. The two counts must be one number, and
                     not the number of sides printed
     sides_from_ratio
                     the same search, for the one regular polygon whose
                     measured interior angle over its measured exterior
                     angle is the printed ratio
     area_from_corners
                     the quadrilateral is cut along a diagonal into two
                     triangles, each half a cross product; the other
                     diagonal must give the same. The corners must turn left
                     at every corner (convex and anticlockwise), and lie one
                     on each side of the rectangle that holds them, in the
                     order lower, right, upper, left and not at its corners;
                     the four right triangles left in the corners of the
                     rectangle, measured too, and the quadrilateral must
                     make up the rectangle
     hexagon_from_side, octagon_area
                     the regular polygon is drawn on a circle of radius 1,
                     its side measured, and the drawing made larger until
                     the side is the printed one, which is measured again;
                     the area is the shoelace sum of its corners
     hexagon_from_width
                     the same, with the distance between two opposite sides
                     (measured from each end of a side to the line of the
                     opposite one, the two sides being parallel) in place of
                     the side
     pick_area       a polygon on points with whole coordinates is drawn,
                     (0, 0), (b - 3, 0), (i + 1, 1), (1, 2), whose points
                     inside and on the boundary are then counted one by one
                     and must be the printed numbers; its area is the
                     shoelace sum. That the area follows from the two counts
                     alone is tried first: every triangle on a grid of 25
                     points, and some rectangles, are counted and measured
                     in the same way, and no two polygons with the same two
                     counts may differ in area, these and the ones drawn for
                     the questions together
     pick_inside     the polygons of that family with the printed number of
                     points on the boundary and 0, 1, 2, ... points inside
                     are drawn, counted and measured until one has the
                     printed area; there must be exactly one, and its points
                     inside are the answer, one at least

   How an answer is written. A sum of angles, a count of diagonals, of
   crossings, of sides or of points and the area of a similar polygon are
   whole numbers; an angle of a regular polygon and an area from corners or
   from Pick's theorem are whole numbers or fractions. The area of a regular
   hexagon is a `plain` formula, one positive fraction in front of sqrt(3),
   and that of a regular octagon one in front of (1 + sqrt(2)); both are
   worth less than 1000, since WeBWorK grades a formula to one part in a
   thousand.

   The mistakes are worked out from what their descriptions say the student
   does: 180 times the number of sides; the other of the two measured
   angles; the diagonals counted at every corner they leave; 360 over the
   printed interior angle; the printed area times the ratio of the printed
   sides; the number of pairs in the list of diagonals; twice the printed
   ratio; the sum of the cross products of the shoelace formula, not halved;
   one of the triangles between the centre of the hexagon and a side,
   measured (six of them must make up the hexagon); the points inside plus
   half the points on the boundary for an area, and the area less half the
   points on the boundary for the points inside. Each form must list exactly
   its mistakes, in the order of the declarations, with these values,
   written as their kind requires, each told apart from the right answer by
   WeBWorK (more than 1% away, or, where the right answer is a whole number,
   a different number, more than 0.2% away below 1000), and each described
   word for word as the grammar declares it. The octagon lists none.

   Besides the answers: every kind comes up at its price and at no other and
   spends its budget; the grammar's own budget gives a question of price 2;
   a budget outside 1 to 3 gives no question; every question has one blank.
   What each form is asked with is pinned: every choice the grammar offers
   must come up, and nothing else. Those choices and the descriptions are
   the only things taken from the grammar. The working of this file is
   itself tried first on polygons with known measures. The weights are not
   looked at. *)

module F = Rhema_formula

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

let range first last = List.init (max 0 (last - first + 1)) (fun i -> first + i)
let real = float_of_int

(* The pi of this file. *)
let pi = 4.0 *. atan 1.0

(* All the numbers of a list must be one number, which is given. *)
let the_one what = function
  | [] -> failwith ("nothing measured for " ^ what)
  | first :: rest ->
      if not (List.for_all (near first) rest) then failwith (what ^ " does not come to one number, however the figure is drawn");
      first

(* ---- Points and polygons in the plane --------------------------------------- *)

type point = { x : float; y : float }

let ( -- ) p q = { x = p.x -. q.x; y = p.y -. q.y }
let ( ++ ) p q = { x = p.x +. q.x; y = p.y +. q.y }
let scaled s u = { x = s *. u.x; y = s *. u.y }
let dot u v = (u.x *. v.x) +. (u.y *. v.y)
let cross u v = (u.x *. v.y) -. (u.y *. v.x)
let length u = sqrt (dot u u)
let distance p q = length (p -- q)
let radians degrees = degrees *. pi /. 180.0
let in_degrees angle = angle *. 180.0 /. pi

(* The unit vector at an angle to the x-axis, and a vector turned through an
   angle. *)
let towards degrees = { x = cos (radians degrees); y = sin (radians degrees) }

let turned degrees u =
  let c = cos (radians degrees) and s = sin (radians degrees) in
  { x = (c *. u.x) -. (s *. u.y); y = (s *. u.x) +. (c *. u.y) }

(* The distance from a point to the line through two others. *)
let from_line p a b = Float.abs (cross (b -- a) (p -- a)) /. distance a b

(* A polygon is the array of its corners in order; the corner after the last
   is the first. *)
let corner polygon k =
  let n = Array.length polygon in
  polygon.(((k mod n) + n) mod n)

let at_each_corner polygon measure = List.init (Array.length polygon) measure

(* The regular polygon with n sides: its corners at equal steps round the
   circle of radius 1 about the origin. *)
let regular n =
  if n < 3 then failwith "a polygon with fewer than three sides";
  Array.init n (fun k -> towards (360.0 *. real k /. real n))

(* A convex polygon with n sides that is not regular: each corner is moved
   along the circle by up to three tenths of a step, one way or the other.
   `slant` gives different polygons. *)
let irregular slant n =
  if n < 3 then failwith "a polygon with fewer than three sides";
  Array.init n (fun k ->
      let nudge = 0.3 *. sin (real ((slant * k * k) + (3 * k) + slant)) in
      towards (360.0 *. (real k +. nudge) /. real n))

(* Whether a polygon turns left at every corner: it is convex then, and its
   corners go round anticlockwise. *)
let turns_left polygon =
  List.for_all
    (fun turn -> turn > 0.0)
    (at_each_corner polygon (fun k -> cross (corner polygon k -- corner polygon (k - 1)) (corner polygon (k + 1) -- corner polygon k)))

(* The angle inside a convex polygon at a corner, between the two sides that
   leave it, in degrees. *)
let interior_at polygon k =
  let u = corner polygon (k - 1) -- corner polygon k and v = corner polygon (k + 1) -- corner polygon k in
  in_degrees (atan2 (Float.abs (cross u v)) (dot u v))

(* The angle through which the side that arrives at a corner turns into the
   side that leaves it, in degrees. *)
let exterior_at polygon k =
  let u = corner polygon k -- corner polygon (k - 1) and v = corner polygon (k + 1) -- corner polygon k in
  in_degrees (atan2 (cross u v) (dot u v))

(* The interior angles of a convex polygon, added. *)
let interior_sum polygon =
  if not (turns_left polygon) then failwith "a polygon that is not convex";
  List.fold_left ( +. ) 0.0 (at_each_corner polygon (interior_at polygon))

(* The interior and the exterior angle of the regular polygons with 3 to
   `most_sides` sides, measured at every corner. *)
let most_sides = 400

let regular_angles =
  lazy
    (Array.init (most_sides + 1) (fun n ->
         if n < 3 then (Float.nan, Float.nan)
         else
           let polygon = regular n in
           if not (turns_left polygon) then failwith "a regular polygon that is not convex";
           ( the_one "the interior angle" (at_each_corner polygon (interior_at polygon)),
             the_one "the exterior angle" (at_each_corner polygon (exterior_at polygon)) )))

let measured n =
  if n < 3 || n > most_sides then failwith "a regular polygon that is not measured here";
  (Lazy.force regular_angles).(n)

let interior_of n = fst (measured n)
let exterior_of n = snd (measured n)

(* The one regular polygon of which something measured is a given number. *)
let sides_with what measure wanted =
  match List.filter (fun n -> near (measure n) wanted) (range 3 most_sides) with
  | [ n ] -> n
  | [] -> failwith ("no regular polygon has " ^ what)
  | _ -> failwith ("more than one regular polygon has " ^ what)

(* The area of a polygon by the shoelace formula: positive when the corners
   go round anticlockwise. *)
let area polygon = List.fold_left ( +. ) 0.0 (at_each_corner polygon (fun k -> cross (corner polygon k) (corner polygon (k + 1)))) /. 2.0

let sides_of polygon = at_each_corner polygon (fun k -> distance (corner polygon k) (corner polygon (k + 1)))

(* The side of a polygon whose sides are all equal. *)
let side_of polygon = the_one "the side" (sides_of polygon)

(* The distance between two opposite sides of a polygon with an even number
   of sides, in which it is the same for every pair: from each end of a side
   to the line of the opposite one, which must be parallel. *)
let width_of polygon =
  let n = Array.length polygon in
  if n mod 2 <> 0 then failwith "a polygon without opposite sides";
  the_one "the distance between opposite sides"
    (List.concat
       (at_each_corner polygon (fun k ->
            let a = corner polygon k and b = corner polygon (k + 1) in
            let c = corner polygon (k + (n / 2)) and d = corner polygon (k + (n / 2) + 1) in
            if Float.abs (cross (b -- a) (d -- c)) > 1e-9 *. distance a b *. distance c d then failwith "two opposite sides are not parallel";
            [ from_line c a b; from_line d a b ])))

(* The regular polygon with n sides of which a measure (its side, or the
   distance between opposite sides) is a given length: the polygon on the
   circle of radius 1 is measured and drawn larger, about the origin, and
   measured again. *)
let regular_with measure n size =
  if not (size > 0.0) then failwith "a length that is not positive";
  let model = regular n in
  let polygon = Array.map (scaled (size /. measure model)) model in
  if not (near (measure polygon) size) then failwith "the polygon drawn does not have the printed length";
  polygon

(* One of the triangles between the centre of a regular polygon about the
   origin and a side; they are all the same, and together they must make up
   the polygon. *)
let central_triangle polygon =
  let one = the_one "a triangle at the centre" (at_each_corner polygon (fun k -> cross (corner polygon k) (corner polygon (k + 1)) /. 2.0)) in
  if not (near (real (Array.length polygon) *. one) (area polygon)) then failwith "the triangles at the centre do not make up the polygon";
  one

(* The area of the second of two similar polygons, from two matching sides
   and the area of the first. Three polygons are tried. Each has its first
   side along the x-axis, 1 long; it is drawn as wide as the first side asks
   and then as high as the area asks, and side and area are measured. The
   second polygon is the first turned, moved and drawn larger in the ratio
   of the sides: all its sides are measured against their matches. *)
let similar_area ~first_side ~second_side ~first_area =
  if not (first_side > 0.0 && second_side > 0.0 && first_area > 0.0) then failwith "a side or an area that is not positive";
  let ratio = second_side /. first_side in
  the_one "the area of the second polygon"
    (List.map
       (fun model ->
         let wide = Array.map (fun p -> { p with x = first_side *. p.x }) model in
         let high = first_area /. area wide in
         let first = Array.map (fun p -> { p with y = high *. p.y }) wide in
         if not (near (distance first.(0) first.(1)) first_side && near (area first) first_area) then
           failwith "the first polygon drawn does not have the printed side and area";
         let second = Array.map (fun p -> { x = 3.0; y = -2.0 } ++ turned 37.0 (scaled ratio p)) first in
         if not (near (distance second.(0) second.(1)) second_side) then failwith "the second polygon drawn does not have the printed side";
         if not (List.for_all2 (fun long short -> near long (ratio *. short)) (sides_of second) (sides_of first)) then
           failwith "the two polygons drawn are not similar";
         area second)
       [ [| { x = 0.0; y = 0.0 }; { x = 1.0; y = 0.0 }; { x = 1.0; y = 1.0 }; { x = 0.0; y = 1.0 } |];
         [| { x = 0.0; y = 0.0 }; { x = 1.0; y = 0.0 }; { x = 0.3; y = 1.0 } |];
         [| { x = 0.0; y = 0.0 }; { x = 1.0; y = 0.0 }; { x = 1.4; y = 0.7 }; { x = 0.5; y = 1.3 }; { x = -0.3; y = 0.6 } |] ])

(* ---- Diagonals and their crossings ------------------------------------------ *)

(* Whether two corners of a polygon with n sides are the ends of one side. *)
let neighbours n i j = (i - j + n) mod n = 1 || (j - i + n) mod n = 1

(* The diagonals of a polygon with n sides: the pairs of corners that are
   not neighbours, each pair once. *)
let diagonals n =
  if n < 3 then failwith "a polygon with fewer than three sides";
  List.concat_map (fun i -> List.filter_map (fun j -> if neighbours n i j then None else Some (i, j)) (range (i + 1) (n - 1))) (range 0 (n - 1))

(* The diagonals counted at each corner they leave: every one comes up at
   both its ends. *)
let diagonals_from_both_ends n =
  List.fold_left ( + ) 0
    (List.map (fun i -> List.length (List.filter (fun j -> j <> i && not (neighbours n i j)) (range 0 (n - 1)))) (range 0 (n - 1)))

(* Whether two segments have a point inside both of them: the ends of each
   lie on either side of the line of the other. Two segments that share an
   end meet there and nowhere else, which is asked first: a cross product
   that should be nothing may come out as a last digit of either sign. *)
let cross_inside (a, b) (c, d) =
  let side p q r = cross (q -- p) (r -- p) in
  (not (a = c || a = d || b = c || b = d)) && side a b c *. side a b d < 0.0 && side c d a *. side c d b < 0.0

(* Where the lines of two segments meet. *)
let meeting_point (a, b) (c, d) =
  let u = b -- a and v = d -- c in
  a ++ scaled (cross (c -- a) v /. cross u v) u

(* The points inside a convex polygon in which its diagonals cross, and the
   number of pairs of diagonals. Every pair is tested. No two pairs may
   cross in one place: three diagonals would go through that point. *)
let crossings_of polygon =
  if not (turns_left polygon) then failwith "a polygon that is not convex";
  let segments = Array.of_list (List.map (fun (i, j) -> (polygon.(i), polygon.(j))) (diagonals (Array.length polygon))) in
  let pairs = ref 0 and points = ref [] in
  Array.iteri
    (fun s first ->
      for t = s + 1 to Array.length segments - 1 do
        incr pairs;
        if cross_inside first segments.(t) then points := meeting_point first segments.(t) :: !points
      done)
    segments;
  let points = Array.of_list !points in
  Array.iteri
    (fun s p ->
      for t = s + 1 to Array.length points - 1 do
        if distance p points.(t) < 1e-9 then failwith "three diagonals go through one point"
      done)
    points;
  (Array.length points, !pairs)

(* The same for a polygon with n sides in general position: two polygons are
   drawn, and they must agree. In these two, with up to 20 sides, no two
   crossings are nearer than 0.000006 to one another, six thousand times
   what is taken for one place above. Worked out once for each n. *)
let crossings_known : (int, int * int) Hashtbl.t = Hashtbl.create 16

let crossings n =
  match Hashtbl.find_opt crossings_known n with
  | Some counted -> counted
  | None ->
      let first = crossings_of (irregular 1 n) and second = crossings_of (irregular 5 n) in
      if first <> second then failwith "two polygons with the same number of sides differ in their crossings";
      Hashtbl.replace crossings_known n first;
      first

(* ---- Polygons on points with whole coordinates ------------------------------ *)

(* Corners are pairs of whole numbers here, and nothing is rounded. *)
let whole_cross (ax, ay) (bx, by) (cx, cy) = ((bx - ax) * (cy - ay)) - ((by - ay) * (cx - ax))

let rec pairs_round first = function
  | [] -> []
  | [ last ] -> [ (last, first) ]
  | a :: (b :: _ as rest) -> (a, b) :: pairs_round first rest

(* The sides of a polygon, each as its two ends. *)
let whole_sides corners = match corners with [] -> [] | first :: _ -> pairs_round first corners

(* The sum of the cross products of the shoelace formula: twice the area,
   positive when the corners go round anticlockwise. *)
let shoelace_sum corners = List.fold_left ( + ) 0 (List.map (fun ((ax, ay), (bx, by)) -> (ax * by) - (bx * ay)) (whole_sides corners))

let on_side p (a, b) =
  let (px, py), (ax, ay), (bx, by) = (p, a, b) in
  whole_cross a b p = 0 && min ax bx <= px && px <= max ax bx && min ay by <= py && py <= max ay by

(* Whether a point that is on no side is inside: a ray from it to the right
   crosses the boundary an odd number of times. *)
let ray_crossings (px, py) corners =
  List.length
    (List.filter
       (fun ((ax, ay), (bx, by)) ->
         ay > py <> (by > py)
         &&
         let left = (px - ax) * (by - ay) and right = (bx - ax) * (py - ay) in
         if by > ay then left < right else left > right)
       (whole_sides corners))

(* The points with whole coordinates inside a polygon and on its boundary,
   counted one by one over the rectangle that holds the polygon. *)
let lattice_points corners =
  let xs = List.map fst corners and ys = List.map snd corners in
  let least = List.fold_left min max_int and most = List.fold_left max min_int in
  let inside = ref 0 and around = ref 0 in
  List.iter
    (fun x ->
      List.iter
        (fun y ->
          if List.exists (on_side (x, y)) (whole_sides corners) then incr around
          else if ray_crossings (x, y) corners mod 2 = 1 then incr inside)
        (range (least ys) (most ys)))
    (range (least xs) (most xs));
  (!inside, !around)

(* Every polygon counted here is put down with its two counts and twice its
   area: two polygons with the same counts must have the same area, or the
   area could not be found from the counts. *)
let counted_polygons : (int * int, int) Hashtbl.t = Hashtbl.create 1024

let count_and_measure corners =
  let twice_area = abs (shoelace_sum corners) in
  if twice_area = 0 then failwith "a polygon without an area";
  let counts = lattice_points corners in
  (match Hashtbl.find_opt counted_polygons counts with
  | Some known ->
      if known <> twice_area then
        failwith
          (Printf.sprintf "two polygons with %d points inside and %d on the boundary have different areas" (fst counts) (snd counts))
  | None -> Hashtbl.replace counted_polygons counts twice_area);
  (counts, twice_area)

(* A polygon with given numbers of points inside and on its boundary: the
   lower side from (0, 0) to (around - 3, 0), then (inside + 1, 1) and
   (1, 2). The points inside are those of the row y = 1 from (1, 1) to
   (inside, 1). The counts are made, not taken on trust; twice the area is
   given. Each polygon is drawn and counted once. *)
let drawn_polygons : (int * int, int) Hashtbl.t = Hashtbl.create 1024

let twice_area_with ~inside ~around =
  if inside < 0 || around < 3 then failwith "a polygon cannot have these numbers of points";
  match Hashtbl.find_opt drawn_polygons (inside, around) with
  | Some twice_area -> twice_area
  | None ->
      let corners = ((0, 0) :: (if around = 3 then [] else [ (around - 3, 0) ])) @ [ (inside + 1, 1); (1, 2) ] in
      let counts, twice_area = count_and_measure corners in
      if counts <> (inside, around) then failwith "the polygon drawn does not have the numbers of points asked for";
      Hashtbl.replace drawn_polygons (inside, around) twice_area;
      twice_area

(* ---- How an answer is written ---------------------------------------------- *)

type written =
  | Number of bool  (* a number; whether it is whole *)
  | Root_times of float * int  (* one positive fraction in front of the root of a whole number above 1, or the root alone *)
  | One_and_root_times of float * int  (* one positive fraction in front of 1 + such a root *)
  | Other

(* An answer of the engine: what it comes to, whether it is graded with the
   functions switched off, and how it is written. *)
type given = { number : float; plain : bool; written : written }

let written_of formula =
  let positive c = Rhema_number.compare c Rhema_number.zero > 0 in
  let front c = positive c && not (Rhema_number.equal c (Rhema_number.of_int 1)) in
  let under n = Rhema_number.is_integer n && n.Rhema_number.numerator > 1 in
  match formula with
  | F.Sqrt (F.Constant n) when under n -> Root_times (1.0, n.Rhema_number.numerator)
  | F.Multiply (F.Constant c, F.Sqrt (F.Constant n)) when front c && under n -> Root_times (Rhema_number.to_float c, n.Rhema_number.numerator)
  | F.Multiply (F.Constant c, F.Add (F.Constant one, F.Sqrt (F.Constant n)))
    when front c && under n && Rhema_number.equal one (Rhema_number.of_int 1) ->
      One_and_root_times (Rhema_number.to_float c, n.Rhema_number.numerator)
  | _ -> Other

let given value =
  let inner plain = function
    | Rhema_engine.Num n -> { number = Rhema_number.to_float n; plain; written = Number (Rhema_number.is_integer n) }
    | Rhema_engine.Formula f -> { number = F.evaluate_with (fun _ -> None) f; plain; written = written_of f }
    | other -> failwith ("not a number: " ^ Rhema_engine.describe_value other)
  in
  match value with Rhema_engine.Plain value -> inner true value | value -> inner false value

(* How an answer must be written. *)
type shape =
  | Whole  (* a whole number *)
  | Rational  (* a whole number or a fraction *)
  | Times_root of int  (* a plain formula, a fraction in front of the root of this number *)
  | Times_one_and_root of int  (* a plain formula, a fraction in front of 1 + the root of this number *)

(* What is wrong with an answer of the engine that should come to `value`
   and be written in a shape; nothing when it is as it should be. *)
let objections got value shape =
  let said = ref [] in
  let say message = said := message :: !said in
  if not (near got.number value) then say (Printf.sprintf "comes to %.12g, found here %.12g" got.number value);
  (match (shape, got.written) with
  | Whole, Number true when not got.plain -> if not (near value (Float.round value)) then say "is found here as a number that is not whole"
  | Whole, _ -> say "is not a whole number"
  | Rational, Number _ when not got.plain -> ()
  | Rational, _ -> say "is not a whole number or a fraction"
  | Times_root under, Root_times (c, n) when got.plain ->
      if n <> under then say (Printf.sprintf "is not written with sqrt(%d)" under)
      else if not (near (c *. sqrt (real n)) value) then say "is not the multiple of the root it is written as"
  | Times_root under, _ -> say (Printf.sprintf "is not a plain fraction in front of sqrt(%d)" under)
  | Times_one_and_root under, One_and_root_times (c, n) when got.plain ->
      if n <> under then say (Printf.sprintf "is not written with sqrt(%d)" under)
      else if not (near (c *. (1.0 +. sqrt (real n))) value) then say "is not the multiple of 1 + the root it is written as"
  | Times_one_and_root under, _ -> say (Printf.sprintf "is not a plain fraction in front of (1 + sqrt(%d))" under));
  List.rev !said

(* Whether WeBWorK, which grades to one part in a thousand, tells a mistaken
   answer from the right one: it is more than 1% away. A right answer that
   is a whole number is graded more tightly by the engine (no other whole
   number passes), so there a different number is enough, more than 0.2%
   away below 1000. *)
let told_apart ~whole right slip =
  if whole then (not (near slip right)) && (Float.abs right >= 1000.0 || Float.abs (slip -. right) > 0.002 *. Float.abs right)
  else Float.abs (slip -. right) > 0.01 *. Float.abs right

(* ---- Reading a question ---------------------------------------------------- *)

(* The pattern of a prompt is the whole sentence, with a group wherever a
   number or one of two words stands. A number is written without a leading
   zero; a count may be 0, a coordinate may be 0 or have a sign, and a ratio
   or an area may be a fraction, written as LaTeX. *)
let words = Str.quote
let a_number = {|\([1-9][0-9]*\)|}
let a_count = {|\(0\|[1-9][0-9]*\)|}
let a_coordinate = {|\(0\|-?[1-9][0-9]*\)|}
let a_fraction = {|\([1-9][0-9]*\|\\frac{[1-9][0-9]*}{[1-9][0-9]*}\)|}
let either one other = {|\(|} ^ Str.quote one ^ {|\||} ^ Str.quote other ^ {|\)|}

let groups_of count pattern text =
  if Str.string_match (Str.regexp (pattern ^ "$")) text 0 && Str.match_end () = String.length text then
    Some (List.init count (fun n -> Str.matched_group (n + 1) text))
  else None

let rec greatest_common_divisor a b = if b = 0 then abs a else greatest_common_divisor b (a mod b)

(* A positive whole number, or a fraction in lowest terms written as
   \frac{p}{q}: the two numbers. *)
let fraction_of text =
  match int_of_string_opt text with
  | Some whole -> (whole, 1)
  | None -> (
      match groups_of 2 (words {|\frac{|} ^ a_number ^ words "}{" ^ a_number ^ words "}") text with
      | Some [ p; q ] ->
          let p = int_of_string p and q = int_of_string q in
          if q < 2 || greatest_common_divisor p q <> 1 then failwith "a fraction that is not in lowest terms";
          (p, q)
      | _ -> failwith "a number that is neither whole nor a fraction")

let sentence parts = String.concat a_number (List.map words parts)
let exact_hint = " Find its area, in square centimetres. Give the exact value, with a square root written as sqrt."

(* ---- What was generated ---------------------------------------------------- *)

(* What each form was asked with, to compare at the end with the choices the
   grammar offers: none may be missing and none may be new. *)
let noted : (string * string, unit) Hashtbl.t = Hashtbl.create 1024

let note label what = Hashtbl.replace noted (label, what) ()
let note_int label value = note label (string_of_int value)
let numbers values = String.concat " " (List.map string_of_int values)

(* ---- The answers, form by form --------------------------------------------- *)

(* The right answer found here, how it must be written, and the answer of
   each mistake of the form, in the order of the declarations. *)
type expected = { want : float; shape : shape; slips : (string * float * shape) list }

let expected (q : Rhema_engine.question) =
  let k = kind q and p = q.Rhema_engine.prompt in
  let read count pattern =
    match groups_of count pattern p with Some values -> values | None -> failwith "the wording is not the expected one"
  in
  let read_numbers count pattern = List.map int_of_string (read count pattern) in
  match k with
  | "angle_sum" -> (
      match read_numbers 1 (sentence [ "Find the sum of the interior angles of a polygon with [`"; "`] sides, in degrees." ]) with
      | [ n ] ->
          note_int (k ^ ": sides") n;
          { want = the_one "the sum of the angles" (List.map interior_sum [ regular n; irregular 1 n; irregular 5 n ]);
            shape = Whole;
            slips = [ ("two_not_removed", 180.0 *. real n, Whole) ] }
      | _ -> assert false)
  | "interior_angle" | "exterior_angle" -> (
      match
        read 2
          (String.concat ""
             [ words "Find the size of each "; either "interior" "exterior"; words " angle of a regular polygon with [`"; a_number;
               words "`] sides, in degrees." ])
      with
      | [ asked; n ] ->
          let n = int_of_string n in
          if asked ^ "_angle" <> k then failwith "the angle asked for is not the angle of the kind";
          note_int (k ^ ": sides") n;
          let inside = interior_of n and outside = exterior_of n in
          if asked = "interior" then { want = inside; shape = Rational; slips = [ ("angles_exchanged", outside, Rational) ] }
          else { want = outside; shape = Rational; slips = [ ("angles_exchanged", inside, Rational) ] }
      | _ -> assert false)
  | "diagonals" -> (
      match read_numbers 1 (sentence [ "How many diagonals does a polygon with [`"; "`] sides have?" ]) with
      | [ n ] ->
          note_int (k ^ ": sides") n;
          let counted = List.length (diagonals n) in
          if counted = n then failwith "the answer is the number printed";
          { want = real counted; shape = Whole; slips = [ ("not_halved", real (diagonals_from_both_ends n), Whole) ] }
      | _ -> assert false)
  | "sides_from_angle" -> (
      match
        read_numbers 1
          (sentence [ "Each interior angle of a regular polygon is [`"; {|^{\circ}`]. How many sides does the polygon have?|} ])
      with
      | [ inside ] ->
          note_int (k ^ ": interior angle") inside;
          let n = sides_with "the interior angle" interior_of (real inside) in
          if 360 mod n <> 0 then failwith "the number of sides does not divide 360";
          { want = real n; shape = Whole; slips = [ ("angle_not_turned", 360.0 /. real inside, Rational) ] }
      | _ -> assert false)
  | "similar_area" -> (
      match
        read_numbers 3
          (sentence
             [ "Two polygons are similar, and a side of the first is [`";
               "`] centimetres long where the matching side of the second is [`"; "`] centimetres. The area of the first is [`";
               "`] square centimetres. Find the area of the second, in square centimetres." ])
      with
      | [ first_side; second_side; first_area ] ->
          note (k ^ ": sides and area") (numbers [ first_side; second_side; first_area ]);
          { want = similar_area ~first_side:(real first_side) ~second_side:(real second_side) ~first_area:(real first_area);
            shape = Whole;
            slips = [ ("linear_scale", real first_area *. real second_side /. real first_side, Whole) ] }
      | _ -> assert false)
  | "crossings" -> (
      match
        read_numbers 1
          (sentence
             [ "No three diagonals of a convex polygon with [`";
               "`] sides go through one point inside it. In how many points inside the polygon do its diagonals cross?" ])
      with
      | [ n ] ->
          note_int (k ^ ": sides") n;
          let points, pairs = crossings n in
          if points = n then failwith "the answer is the number printed";
          { want = real points; shape = Whole; slips = [ ("every_pair_crosses", real pairs, Whole) ] }
      | _ -> assert false)
  | "sides_from_ratio" -> (
      match
        read 1
          (String.concat ""
             [ words "Each interior angle of a regular polygon is [`"; a_fraction;
               words "`] times each exterior angle. How many sides does the polygon have?" ])
      with
      | [ ratio ] ->
          let above, below = fraction_of ratio in
          note (k ^ ": ratio") (numbers [ above; below ]);
          let ratio = real above /. real below in
          let n = sides_with "the ratio of the angles" (fun n -> interior_of n /. exterior_of n) ratio in
          { want = real n; shape = Whole; slips = [ ("two_not_added", 2.0 *. ratio, Whole) ] }
      | _ -> assert false)
  | "area_from_corners" -> (
      let a_point = words "[`(" ^ a_coordinate ^ words ", " ^ a_coordinate ^ words ")`]" in
      match
        read_numbers 8
          (String.concat ""
             [ words "The corners of a quadrilateral are, in order, "; a_point; words ", "; a_point; words ", "; a_point; words " and ";
               a_point; words ". Find its area." ])
      with
      | [ x0; y0; x1; y1; x2; y2; x3; y3 ] ->
          let lower = (x0, y0) and right = (x1, y1) and upper = (x2, y2) and left = (x3, y3) in
          let corners = [ lower; right; upper; left ] in
          (* convex, and listed anticlockwise: a turn to the left at every
             corner *)
          if
            not
              (List.for_all
                 (fun (a, b, c) -> whole_cross a b c > 0)
                 [ (lower, right, upper); (right, upper, left); (upper, left, lower); (left, lower, right) ])
          then failwith "the quadrilateral is not convex with its corners in anticlockwise order";
          (* one corner on each side of the rectangle that holds them, and
             none at a corner of it *)
          let west = x3 and east = x1 and south = y0 and north = y2 in
          if not (List.for_all (fun (x, y) -> west <= x && x <= east && south <= y && y <= north) corners) then
            failwith "the corners are not on the lower, right, upper and left sides of one rectangle";
          if not (west < x0 && x0 < east && south < y1 && y1 < north && west < x2 && x2 < east && south < y3 && y3 < north) then
            failwith "a corner of the quadrilateral is at a corner of the rectangle";
          let wide = east - west and high = north - south in
          note_int (k ^ ": left") west;
          note_int (k ^ ": bottom") south;
          note (k ^ ": width and lower corner") (numbers [ wide; x0 - west ]);
          note (k ^ ": width and upper corner") (numbers [ wide; x2 - west ]);
          note (k ^ ": height and right corner") (numbers [ high; y1 - south ]);
          note (k ^ ": height and left corner") (numbers [ high; y3 - south ]);
          (* two triangles on one diagonal, and on the other *)
          let twice_area = whole_cross lower right upper + whole_cross lower upper left in
          if twice_area <> whole_cross right upper left + whole_cross right left lower then
            failwith "the two ways of cutting the quadrilateral into triangles give different areas";
          (* the rectangle is the quadrilateral and four right triangles *)
          let in_corners =
            List.fold_left ( + ) 0
              (List.map
                 (fun (a, b, c) -> abs (whole_cross a b c))
                 [ (lower, (east, south), right); (right, (east, north), upper); (upper, (west, north), left); (left, (west, south), lower) ])
          in
          if twice_area + in_corners <> 2 * wide * high then failwith "the quadrilateral and the four triangles do not make up the rectangle";
          { want = real twice_area /. 2.0; shape = Rational; slips = [ ("not_halved", real (shoelace_sum corners), Whole) ] }
      | _ -> assert false)
  | "hexagon_from_side" -> (
      match read_numbers 1 (sentence [ "Each side of a regular hexagon is [`"; "`] centimetres long." ^ exact_hint ]) with
      | [ side ] ->
          note_int (k ^ ": side") side;
          let hexagon = regular_with side_of 6 (real side) in
          { want = area hexagon; shape = Times_root 3; slips = [ ("one_triangle", central_triangle hexagon, Times_root 3) ] }
      | _ -> assert false)
  | "hexagon_from_width" -> (
      match read_numbers 1 (sentence [ "Two opposite sides of a regular hexagon are [`"; "`] centimetres apart." ^ exact_hint ]) with
      | [ width ] ->
          note_int (k ^ ": width") width;
          let hexagon = regular_with width_of 6 (real width) in
          { want = area hexagon; shape = Times_root 3; slips = [ ("one_triangle", central_triangle hexagon, Times_root 3) ] }
      | _ -> assert false)
  | "octagon_area" -> (
      match read_numbers 1 (sentence [ "Each side of a regular octagon is [`"; "`] centimetres long." ^ exact_hint ]) with
      | [ side ] ->
          note_int (k ^ ": side") side;
          { want = area (regular_with side_of 8 (real side)); shape = Times_one_and_root 2; slips = [] }
      | _ -> assert false)
  | "pick_area" -> (
      match
        read_numbers 2
          (String.concat ""
             [ words "The corners of a polygon are points with whole coordinates. There are [`"; a_count;
               words "`] points with whole coordinates inside it and [`"; a_number;
               words "`] on its boundary, the corners among them. Find its area." ])
      with
      | [ inside; around ] ->
          note_int (k ^ ": inside") inside;
          note_int (k ^ ": boundary") around;
          { want = real (twice_area_with ~inside ~around) /. 2.0;
            shape = Rational;
            slips = [ ("one_not_removed", real inside +. (real around /. 2.0), Rational) ] }
      | _ -> assert false)
  | "pick_inside" -> (
      match
        read 2
          (String.concat ""
             [ words "The corners of a polygon are points with whole coordinates. Its area is [`"; a_fraction;
               words "`], and there are [`"; a_number;
               words "`] points with whole coordinates on its boundary, the corners among them. How many such points are inside it?" ])
      with
      | [ printed; around ] ->
          let above, below = fraction_of printed and around = int_of_string around in
          if below > 2 then failwith "an area that no polygon on whole coordinates has";
          let twice_area = 2 * above / below in
          let inside =
            match List.filter (fun inside -> twice_area_with ~inside ~around = twice_area) (range 0 100) with
            | [ inside ] -> inside
            | [] -> failwith "no polygon found with this area and these points on its boundary"
            | _ -> failwith "polygons with different numbers of points inside have this area"
          in
          if inside < 1 then failwith "there is no point inside";
          note_int (k ^ ": inside") inside;
          note_int (k ^ ": boundary") around;
          { want = real inside; shape = Whole; slips = [ ("one_not_removed", (real twice_area /. 2.0) -. (real around /. 2.0), Whole) ] }
      | _ -> assert false)
  | _ -> failwith "an unknown kind"

(* ---- The working of this file, tried on polygons with known measures ------- *)

let check_working () =
  let try_number what found wanted =
    if not (near found wanted) then fail (Printf.sprintf "the working: %s is %.12g, found %.12g" what wanted found)
  in
  let try_count what found wanted = if found <> wanted then fail (Printf.sprintf "the working: %s is %d, found %d" what wanted found) in
  let refused what work =
    match work () with exception Failure _ -> () | _ -> fail ("the working: " ^ what ^ " is not refused")
  in
  try_number "the pi of this file" pi 3.14159265358979;
  (* angles *)
  try_number "the angle of a square" (interior_of 4) 90.0;
  try_number "the angle of an equilateral triangle" (interior_of 3) 60.0;
  try_number "the exterior angle of an equilateral triangle" (exterior_of 3) 120.0;
  try_number "the exterior angle of a square" (exterior_of 4) 90.0;
  try_number "the sum of the angles of a triangle" (interior_sum (irregular 1 3)) 180.0;
  try_number "the sum of the angles of a quadrilateral" (interior_sum (irregular 5 4)) 360.0;
  List.iter
    (fun n ->
      let polygon = irregular 1 n in
      try_number
        (Printf.sprintf "one turn round a polygon with %d sides" n)
        (List.fold_left ( +. ) 0.0 (at_each_corner polygon (exterior_at polygon)))
        360.0;
      if List.for_all (near (interior_at polygon 0)) (at_each_corner polygon (interior_at polygon)) then
        fail (Printf.sprintf "the working: the irregular polygon with %d sides has equal angles" n);
      if not (turns_left polygon && turns_left (irregular 5 n)) then
        fail (Printf.sprintf "the working: the irregular polygon with %d sides is not convex" n))
    [ 5; 9; 16; 30 ];
  if turns_left [| { x = 0.0; y = 0.0 }; { x = 0.0; y = 1.0 }; { x = 1.0; y = 1.0 }; { x = 1.0; y = 0.0 } |] then
    fail "the working: a clockwise square turns left";
  if turns_left [| { x = 0.0; y = 0.0 }; { x = 2.0; y = 0.0 }; { x = 0.5; y = 0.5 }; { x = 0.0; y = 2.0 } |] then
    fail "the working: a dart is convex";
  try_count "the regular polygon with an angle of 90 degrees" (sides_with "the angle" interior_of 90.0) 4;
  try_count "the regular polygon whose angles are equal" (sides_with "the ratio" (fun n -> interior_of n /. exterior_of n) 1.0) 4;
  refused "an interior angle of 100 degrees" (fun () -> sides_with "the angle" interior_of 100.0);
  refused "a polygon with two sides" (fun () -> regular 2);
  refused "the sum of the angles of a polygon that is not convex" (fun () ->
      interior_sum [| { x = 0.0; y = 0.0 }; { x = 2.0; y = 0.0 }; { x = 0.5; y = 0.5 }; { x = 0.0; y = 2.0 } |]);
  refused "numbers that are not one number" (fun () -> the_one "a trial" [ 1.0; 1.0; 1.001 ]);
  (* diagonals and crossings *)
  try_count "the diagonals of a triangle" (List.length (diagonals 3)) 0;
  try_count "the diagonals of a quadrilateral" (List.length (diagonals 4)) 2;
  try_count "the diagonals of a hexagon" (List.length (diagonals 6)) 9;
  try_count "the diagonals of a hexagon from both ends" (diagonals_from_both_ends 6) 18;
  let unit_square = [| { x = 0.0; y = 0.0 }; { x = 1.0; y = 0.0 }; { x = 1.0; y = 1.0 }; { x = 0.0; y = 1.0 } |] in
  if crossings_of unit_square <> (1, 1) then fail "the working: the diagonals of a square cross once";
  (* the five diagonals of a pentagon are a star with five crossings *)
  if crossings_of (regular 5) <> (5, 10) then fail "the working: the diagonals of a regular pentagon cross in 5 points, of 10 pairs";
  if crossings 6 <> (15, 36) then fail "the working: the diagonals of a hexagon cross in 15 points, of 36 pairs";
  (* the three long diagonals of a regular hexagon meet at its centre *)
  refused "the crossings of a regular hexagon" (fun () -> crossings_of (regular 6));
  if cross_inside (unit_square.(0), unit_square.(2)) (unit_square.(0), unit_square.(1)) then
    fail "the working: two segments from one corner cross inside";
  if cross_inside (unit_square.(0), unit_square.(1)) (unit_square.(2), unit_square.(3)) then
    fail "the working: two opposite sides of a square cross";
  (* areas *)
  try_number "the area of the square of side 1" (area unit_square) 1.0;
  try_number "the area of the triangle with legs 3 and 4" (area [| { x = 0.0; y = 0.0 }; { x = 3.0; y = 0.0 }; { x = 0.0; y = 4.0 } |]) 6.0;
  try_number "the side of the square in the circle of radius 1" (side_of (regular 4)) (sqrt 2.0);
  try_number "the width of the square in the circle of radius 1" (width_of (regular 4)) (sqrt 2.0);
  try_number "the area of the square of side 3" (area (regular_with side_of 4 3.0)) 9.0;
  try_number "the area of the square of width 3" (area (regular_with width_of 4 3.0)) 9.0;
  try_number "a quarter of the square of side 3" (central_triangle (regular_with side_of 4 3.0)) 2.25;
  (* six equilateral triangles of side 2 and height sqrt(3) *)
  try_number "the area of the regular hexagon of side 2" (area (regular_with side_of 6 2.0)) (6.0 *. sqrt 3.0);
  try_number "the width of the regular hexagon of side 2" (width_of (regular_with side_of 6 2.0)) (2.0 *. sqrt 3.0);
  (* a square of side 2 + sqrt(2) less four corners that make up a square of
     side sqrt(2) *)
  try_number "the area of the regular octagon of side 2" (area (regular_with side_of 8 2.0)) (((2.0 +. sqrt 8.0) ** 2.0) -. 4.0);
  (* the lengths the grammar stops at are the last before an area of 1000 *)
  List.iter
    (fun (what, last, next) ->
      if not (last < 1000.0 && next >= 1000.0) then fail ("the working: the largest " ^ what ^ " is not the last with an area below 1000"))
    [ ("side of a hexagon", area (regular_with side_of 6 19.0), area (regular_with side_of 6 20.0));
      ("width of a hexagon", area (regular_with width_of 6 32.0), area (regular_with width_of 6 34.0));
      ("side of an octagon", area (regular_with side_of 8 14.0), area (regular_with side_of 8 15.0)) ];
  refused "the width of a pentagon" (fun () -> width_of (regular 5));
  refused "the side of a polygon with unequal sides" (fun () -> side_of (irregular 1 5));
  refused "a regular polygon of side 0" (fun () -> regular_with side_of 6 0.0);
  try_number "a square of side 1 drawn with the side 3" (similar_area ~first_side:1.0 ~second_side:3.0 ~first_area:1.0) 9.0;
  try_number "a polygon of area 50 drawn half as large" (similar_area ~first_side:4.0 ~second_side:2.0 ~first_area:50.0) 12.5;
  (* points with whole coordinates *)
  let try_counts what corners inside around twice_area =
    if count_and_measure corners <> ((inside, around), twice_area) then fail ("the working: the points and the area of " ^ what)
  in
  try_counts "the square of side 1" [ (0, 0); (1, 0); (1, 1); (0, 1) ] 0 4 2;
  try_counts "the square of side 2" [ (0, 0); (2, 0); (2, 2); (0, 2) ] 1 8 8;
  try_counts "the square of side 2, clockwise and moved" [ (-3, 5); (-3, 7); (-1, 7); (-1, 5) ] 1 8 8;
  try_counts "the triangle with legs 4" [ (0, 0); (4, 0); (0, 4) ] 3 12 16;
  try_counts "an L of three squares" [ (0, 0); (2, 0); (2, 1); (1, 1); (1, 2); (0, 2) ] 0 8 6;
  try_counts "a dart" [ (0, 0); (4, 0); (1, 1); (0, 4) ] 0 10 8;
  (* every triangle with its corners on a grid of 25 points, and some
     rectangles: the same counts never come with two areas *)
  let grid = List.concat_map (fun x -> List.map (fun y -> (x, y)) (range 0 4)) (range 0 4) in
  (try
     List.iter
       (fun a ->
         List.iter
           (fun b -> List.iter (fun c -> if a < b && b < c && whole_cross a b c <> 0 then ignore (count_and_measure [ a; b; c ])) grid)
           grid)
       grid;
     List.iter
       (fun wide -> List.iter (fun high -> ignore (count_and_measure [ (0, 0); (wide, 0); (wide, high); (0, high) ])) (range 1 9))
       (range 1 9)
   with Failure message -> fail ("the working: " ^ message));
  if Hashtbl.length counted_polygons < 60 then fail "the working: few different polygons on whole coordinates were counted";
  try_count "twice the area of the polygon with 1 point inside and 8 around" (twice_area_with ~inside:1 ~around:8) 8;
  try_count "twice the area of the polygon with no point inside and 3 around" (twice_area_with ~inside:0 ~around:3) 1;
  refused "a polygon with two points on its boundary" (fun () -> twice_area_with ~inside:1 ~around:2);
  refused "a polygon without an area" (fun () -> count_and_measure [ (0, 0); (1, 1); (2, 2) ]);
  refused "two polygons with the same counts and different areas" (fun () ->
      Hashtbl.replace counted_polygons (0, 4) 3;
      Fun.protect
        ~finally:(fun () -> Hashtbl.replace counted_polygons (0, 4) 2)
        (fun () -> count_and_measure [ (0, 0); (1, 0); (1, 1); (0, 1) ]));
  (* how a prompt is read *)
  if fraction_of "7" <> (7, 1) || fraction_of {|\frac{25}{2}|} <> (25, 2) then fail "the working: how a fraction is read";
  refused "a fraction not in lowest terms" (fun () -> fraction_of {|\frac{4}{2}|});
  refused "a fraction over 1" (fun () -> fraction_of {|\frac{4}{1}|});
  refused "a number that is not one" (fun () -> fraction_of "x");
  (* how a formula is read *)
  let number n d = F.Constant (Rhema_number.make n d) in
  let root_of n = F.Sqrt (number n 1) in
  List.iter
    (fun (what, formula, wanted) -> if written_of formula <> wanted then fail ("the working: how " ^ what ^ " is read"))
    [ ("sqrt(3)", root_of 3, Root_times (1.0, 3));
      ("3/2 sqrt(3)", F.Multiply (number 3 2, root_of 3), Root_times (1.5, 3));
      ("1 sqrt(3)", F.Multiply (number 1 1, root_of 3), Other);
      ("-2 sqrt(3)", F.Multiply (number (-2) 1, root_of 3), Other);
      ("sqrt(3) 2", F.Multiply (root_of 3, number 2 1), Other);
      ("8 (1 + sqrt(2))", F.Multiply (number 8 1, F.Add (number 1 1, root_of 2)), One_and_root_times (8.0, 2));
      ("8 (2 + sqrt(2))", F.Multiply (number 8 1, F.Add (number 2 1, root_of 2)), Other);
      ("8 + 8 sqrt(2)", F.Add (number 8 1, F.Multiply (number 8 1, root_of 2)), Other);
      ("2 pi", F.Multiply (number 2 1, F.Pi), Other);
      ("7", number 7 1, Other) ];
  (* how an answer is compared *)
  let root3 c = { number = c *. sqrt 3.0; plain = true; written = Root_times (c, 3) } in
  List.iter
    (fun (what, got, value, shape, sound) ->
      if (objections got value shape = []) <> sound then fail ("the working: how " ^ what ^ " is compared"))
    [ ("a whole number", { number = 6.0; plain = false; written = Number true }, 6.0, Whole, true);
      ("a fraction for a whole number", { number = 6.5; plain = false; written = Number false }, 6.5, Whole, false);
      ("another whole number", { number = 6.0; plain = false; written = Number true }, 7.0, Whole, false);
      ("a plain whole number", { number = 6.0; plain = true; written = Number true }, 6.0, Whole, false);
      ("a fraction", { number = 6.5; plain = false; written = Number false }, 6.5, Rational, true);
      ("a whole number for a fraction", { number = 6.0; plain = false; written = Number true }, 6.0, Rational, true);
      ("a multiple of a root", root3 1.5, 1.5 *. sqrt 3.0, Times_root 3, true);
      ("a multiple of a root that is not plain", { (root3 1.5) with plain = false }, 1.5 *. sqrt 3.0, Times_root 3, false);
      ("a multiple of another root", root3 1.5, 1.5 *. sqrt 3.0, Times_root 2, false);
      ("a number for a multiple of a root", { number = 6.0; plain = true; written = Number true }, 6.0, Times_root 3, false);
      ( "a multiple of 1 + a root",
        { number = 8.0 *. (1.0 +. sqrt 2.0); plain = true; written = One_and_root_times (8.0, 2) },
        8.0 *. (1.0 +. sqrt 2.0),
        Times_one_and_root 2,
        true );
      ("a multiple of a root for one of 1 + a root", root3 1.5, 1.5 *. sqrt 3.0, Times_one_and_root 2, false) ];
  (* which mistaken answers WeBWorK tells from the right one *)
  List.iter
    (fun (what, whole, right, slip, sound) -> if told_apart ~whole right slip <> sound then fail ("the working: whether " ^ what ^ " is told apart"))
    [ ("28 from 30", true, 30.0, 28.0, true);
      ("the same whole number", true, 30.0, 30.0, false);
      ("501 from 500", true, 500.0, 501.0, false);
      ("5001 from 5000", true, 5000.0, 5001.0, true);
      ("a fraction 2% away", false, 40.5, 41.5, true);
      ("a fraction 0.5% away", false, 200.5, 201.5, false) ]

(* ---- The choices the grammar offers ---------------------------------------- *)

let ints = List.map string_of_int

(* The numbers of sides that divide 360, from 5 to 120. *)
let dividing_360 = [ 5; 6; 8; 9; 10; 12; 15; 18; 20; 24; 30; 36; 40; 45; 60; 72; 90; 120 ]

(* A length of 3 to 9 with a place of 1 up to one less on it. *)
let length_and_place = List.concat_map (fun size -> List.map (fun place -> numbers [ size; place ]) (range 1 (size - 1))) (range 3 9)

let offered =
  [ ("angle_sum: sides", ints (range 5 30));
    ("interior_angle: sides", ints (range 5 30));
    ("exterior_angle: sides", ints (range 5 30));
    ("diagonals: sides", ints (range 6 40));
    ("sides_from_angle: interior angle", ints (List.map (fun n -> 180 - (360 / n)) dividing_360));
    (* sides a < b without a common factor, a of 2 to 7 and b of 3 to 9, and
       the first area 1 to 6 times a^2 *)
    ( "similar_area: sides and area",
      List.concat_map
        (fun a ->
          List.concat_map
            (fun b ->
              if a < b && greatest_common_divisor a b = 1 then List.map (fun m -> numbers [ a; b; m * a * a ]) (range 1 6) else [])
            (range 3 9))
        (range 2 7) );
    ("crossings: sides", ints (range 6 20));
    (* halves from 3/2 to 14 *)
    ("sides_from_ratio: ratio", List.map (fun twice -> if twice mod 2 = 0 then numbers [ twice / 2; 1 ] else numbers [ twice; 2 ]) (range 3 28));
    ("area_from_corners: left", ints (range (-5) 5));
    ("area_from_corners: bottom", ints (range (-5) 5));
    ("area_from_corners: width and lower corner", length_and_place);
    ("area_from_corners: width and upper corner", length_and_place);
    ("area_from_corners: height and right corner", length_and_place);
    ("area_from_corners: height and left corner", length_and_place);
    (* as far as the area stays below 1000 *)
    ("hexagon_from_side: side", ints (range 2 19));
    ("hexagon_from_width: width", ints (List.map (fun half -> 2 * half) (range 2 16)));
    ("octagon_area: side", ints (range 2 14));
    ("pick_area: inside", ints (range 0 30));
    ("pick_area: boundary", ints (range 3 24));
    ("pick_inside: inside", ints (range 1 30));
    ("pick_inside: boundary", ints (range 3 24)) ]

let questions_at cost = if cost = 1 then 3000 else if cost = 2 then 12000 else 20000

let () =
  check_working ();
  let base = load_file "polygons.rhm" in
  let prices =
    [ ("angle_sum", 1); ("interior_angle", 1); ("exterior_angle", 1); ("diagonals", 1); ("sides_from_angle", 2);
      ("similar_area", 2); ("crossings", 2); ("sides_from_ratio", 2); ("area_from_corners", 3); ("hexagon_from_side", 3);
      ("hexagon_from_width", 3); ("octagon_area", 3); ("pick_area", 3); ("pick_inside", 3) ]
  in
  (* the description of each mistake, word for word, in the order of the
     declarations *)
  let described =
    [ ("two_not_removed", "multiplies 180 degrees by the number of sides itself, without taking 2 away first");
      ("angles_exchanged", "gives the exterior angle where the interior angle is asked, or the other way round");
      ( "not_halved",
        "leaves out the half: every diagonal is counted from both its ends, and the sum of the cross products is twice the area" );
      ("angle_not_turned", "divides 360 degrees by the interior angle, where the exterior angle belongs");
      ("linear_scale", "multiplies the area by the ratio of the sides, where its square belongs");
      ("every_pair_crosses", "takes every two diagonals to cross inside the polygon");
      ("two_not_added", "gives twice the ratio, without the 2 that is to be added");
      ("one_triangle", "gives the area of one of the six triangles the hexagon is made of");
      ("one_not_removed", "leaves out the 1 that Pick's theorem takes away") ]
  in
  let seen = Hashtbl.create 16 and made = Hashtbl.create 16 in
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
          let wrong what = fail (Printf.sprintf "%s: %s, for %S with the answer %s" k what p q.Rhema_engine.answer_text) in
          Hashtbl.replace seen k ();
          if List.assoc_opt k prices <> Some cost then fail (Printf.sprintf "%s at cost %d" k cost);
          if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
          match q.Rhema_engine.answers with
          | [ answer ] -> (
              match (given answer, expected q) with
              | exception Failure message -> wrong message
              | got, { want; shape; slips } ->
                  List.iter (fun objection -> wrong ("the answer " ^ objection)) (objections got want shape);
                  if not (want > 0.0) then wrong "the answer found is not a positive angle, count or area";
                  (* WeBWorK grades a formula to one part in a thousand *)
                  (match shape with
                  | Times_root _ | Times_one_and_root _ ->
                      if not (got.number < 1000.0) then wrong "an answer with a square root is worth 1000 or more"
                  | Whole | Rational -> ());
                  (* exactly the mistakes of the form, in order *)
                  let listed = q.Rhema_engine.mistakes in
                  let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) listed in
                  let expected_names = List.map (fun (name, _, _) -> name) slips in
                  if names <> expected_names then
                    wrong
                      (Printf.sprintf "the mistakes listed are [%s], not [%s]" (String.concat ", " names)
                         (String.concat ", " expected_names));
                  List.iter
                    (fun (m : Rhema_engine.mistaken) ->
                      Hashtbl.replace made (m.mistake, k) ();
                      (* each mistake is described as itself, not as another *)
                      (match List.assoc_opt m.mistake described with
                      | Some said ->
                          if m.description <> said then fail (Printf.sprintf "%s is described as %S" m.mistake m.description)
                      | None -> fail ("an unknown mistake is listed: " ^ m.mistake));
                      match (m.mistaken_answers, List.find_opt (fun (name, _, _) -> name = m.mistake) slips) with
                      | Some [ value ], Some (_, slip, slip_shape) -> (
                          match given value with
                          | exception Failure message -> wrong (m.mistake ^ ": " ^ message)
                          | mistaken ->
                              List.iter (fun objection -> wrong (m.mistake ^ " " ^ objection)) (objections mistaken slip slip_shape);
                              (* nor may a marker take it for the right
                                 answer *)
                              let whole = match got.written with Number whole -> whole | _ -> false in
                              if not (told_apart ~whole want slip) then
                                wrong (Printf.sprintf "%s gives %.12g, which is not told apart from the answer %.12g" m.mistake slip want))
                      | _, None -> ()
                      | _, Some _ -> wrong (m.mistake ^ " does not give one answer"))
                    listed)
          | _ -> wrong "the question does not have one blank")
    done
  done;
  List.iter (fun (k, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) prices;
  Hashtbl.iter (fun k () -> if not (List.mem_assoc k prices) then fail ("a kind the header does not list: " ^ k)) seen;
  List.iter
    (fun (mistake, k) -> if not (Hashtbl.mem made (mistake, k)) then fail (Printf.sprintf "%s never listed on %s" mistake k))
    [ ("two_not_removed", "angle_sum"); ("angles_exchanged", "interior_angle"); ("angles_exchanged", "exterior_angle");
      ("not_halved", "diagonals"); ("angle_not_turned", "sides_from_angle"); ("linear_scale", "similar_area");
      ("every_pair_crosses", "crossings"); ("two_not_added", "sides_from_ratio"); ("not_halved", "area_from_corners");
      ("one_triangle", "hexagon_from_side"); ("one_triangle", "hexagon_from_width"); ("one_not_removed", "pick_area");
      ("one_not_removed", "pick_inside") ];
  (* every choice the grammar offers came up, and nothing else *)
  List.iter
    (fun (label, choices) ->
      List.iter (fun what -> if not (Hashtbl.mem noted (label, what)) then fail (label ^ ": never asked with " ^ what)) choices)
    offered;
  Hashtbl.iter
    (fun (label, what) () ->
      match List.assoc_opt label offered with
      | None -> fail (Printf.sprintf "%s, which is not expected of any question: asked with %s" label what)
      | Some choices -> if not (List.mem what choices) then fail (label ^ ": asked with " ^ what))
    noted;
  if !failures = 0 then print_endline "Rhema polygons tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d polygons test(s) failed." !failures);
    exit 1
  end
