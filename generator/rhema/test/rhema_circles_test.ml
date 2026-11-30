(* Independent checks for circles.rhm. Every question is matched against the
   whole sentence of its form, the numbers are read back from it, and the
   answer is found again here by drawing the circle in coordinates and
   measuring it, never by the theorem or the formula the grammar works with.
   A length or an area is measured as a float, with the pi of this file
   (four times the arc tangent of 1) wherever degrees are turned into a
   place on a circle; it must agree with the engine's exact answer to nine
   places.

   The measuring, form by form:

     arc_length      the arc is drawn about the origin and replaced by a
                     line of 8, 16, ... 256 equal chords on it; the lengths
                     of those lines, whose error is a series in even powers
                     of the number of chords, are extrapolated to the length
                     of the arc
     sector_area     the same lines, closed by the two radii: the areas of
                     the polygons (the shoelace formula, corner by corner
                     from the centre) are extrapolated in the same way. For
                     both, a diameter printed is halved first
     area_from_circumference
                     the circle of radius 1 is measured as an arc of a whole
                     turn; a circumference grows in proportion to the radius,
                     so the radius is the printed circumference over that of
                     the circle of radius 1. The circle of that radius is
                     drawn, its circumference measured again and its area
                     measured as a sector of a whole turn
     circumference_from_area
                     an area grows with the square of the radius, so the
                     radius is the square root of the printed area over the
                     measured area of the circle of radius 1; the circle is
                     drawn, its area measured again and its circumference
                     measured
     chord_length    the chord is laid on the level line at the printed
                     distance above the centre; its ends are the two points
                     of the circle on that line, found by bisection on the
                     angle of the point, and the answer is the distance
                     between them. The distance must be less than the radius
     chord_distance  one end of the chord is put on the circle and the other
                     searched for along the circle, by bisection, at the
                     printed length from it; the answer is the distance from
                     the centre to the line through the two ends. The chord
                     must be shorter than a diameter
     tangent_length  the point is put on the x-axis at the printed distance
                     from the centre and the point of contact searched for
                     on the circle, by bisection: the point at which the line
                     to the point outside and the radius make a right angle.
                     The line found must be as far from the centre as the
                     radius, and the answer is the distance between the two
                     points
     angle_at_circumference
                     the ends of the arc are put on a circle at the printed
                     angle apart, seen from the centre; the angle between
                     the lines to them is measured at three points of the
                     rest of the circle, which must give one number
     angle_at_centre the arc is searched for, by bisection on its angle:
                     the one that subtends the printed angle at the middle
                     of the rest of the circle. It must subtend it at two
                     other points of the rest too, and the answer is the
                     angle between the two radii to its ends, measured
     cyclic_opposite A and B are put on a circle and D is searched for along
                     it, by bisection, so that the angle DAB measured is the
                     printed one; C is put at three places between B and D
                     and the angle BCD measured, which must give one number;
                     all this for two places of B
     crossing_chords P is the origin, A and B lie on the x-axis on either
                     side of it at the printed distances and C at the printed
                     distance in another direction; the circle through A, B
                     and C is found (its centre where two perpendicular
                     bisectors meet, as far from all three); D is searched
                     for, by bisection, where the line from C through P
                     leaves the circle again, and the answer is its distance
                     from P. Three directions of the second chord must give
                     one number
     tangent_secant  P is the origin and A and B lie on the x-axis at the
                     printed distances; a circle through A and B has its
                     centre on the perpendicular bisector of AB, at any
                     height; for three heights the tangent from P is found
                     as for tangent_length, and the three must give one
                     number
     segment_area    the chord is laid level, its ends on the circle at half
                     the printed angle on either side of the top; the height
                     of the circle above the chord, sqrt(r^2 - x^2) less the
                     level of the chord, is integrated from one end to the
                     other by a composite four-point Gauss-Legendre rule. The
                     part measured must be less than half the circle
     ring_area       the chord is laid on the level line that touches a
                     smaller circle at its top, so that the larger radius is
                     the measured distance from the centre to an end of the
                     chord; the answer is the measured area of the larger
                     circle less that of the smaller. Three smaller radii
                     must give one number, as the grammar promises

   How an answer is written. A chord, a distance, a tangent and an angle are
   whole numbers, as the header promises of the right triangles; the fourth
   part of two crossing chords is a fraction. A length of an arc, a
   circumference and an area are `plain` formulas, one positive fraction in
   front of pi (or pi alone), and are worth less than 1000, since WeBWorK
   grades a formula to one part in a thousand. The area of a segment is a
   plain formula, such a multiple of pi less a second term: the multiple of
   pi must be the area of the sector, measured here as for sector_area, and
   the second term the area of the triangle of the chord and the two radii
   (the shoelace formula), written as a fraction for 90 degrees and as a
   fraction in front of sqrt(3) for 60 and 120.

   The mistakes are worked out from what their descriptions say the student
   does, by the same measuring: the arc, the sector or the circle drawn with
   the diameter for its radius; half the chord measured; the distance
   between the ends of two legs as long as the distance and the radius, a
   plain square root; the printed angle given back unhalved or undoubled;
   the sum of the two parts of the first chord less the printed part of the
   second; the product of the two distances along the secant; the sector
   measured, without the triangle; the ring measured with the larger radius
   reaching the end of a level line as long as the whole chord. Each form
   must list exactly its mistakes, in the order of the declarations, with
   these values, written as their kind requires, each positive and more
   than 1% away from the right answer, and each described word for word as
   the grammar declares it. An arc or a sector asked with its radius, a
   circumference from an area, the distance of a chord and the opposite
   angle of a quadrilateral list none.

   Besides the answers: every kind comes up at its price and at no other and
   spends its budget; the grammar's own budget gives a question of price 2;
   a budget outside 1 to 3 gives no question; every question has one blank.
   What each form is asked with is pinned: every choice the grammar offers
   must come up, and nothing else. For the chords and the tangents that is
   each right triangle of the grammar's list with either shorter side in
   either place, for two crossing chords every three parts that are not
   turned away, for a tangent and a secant every pair of distances. Those
   choices and the descriptions are the only things taken from the grammar.
   The promises of the header are checked on the way: an angle at the centre
   of an arc, a sector or a segment is a multiple of 15 degrees, no side of
   a right triangle is longer than 30, the radius of a segment is even. The
   working of this file is itself tried first on circles with known
   measures. The weights are not looked at. *)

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

(* The pi of this file. *)
let pi = 4.0 *. atan 1.0

(* ---- Points and lines ------------------------------------------------------ *)

type point = { x : float; y : float }

let origin = { x = 0.0; y = 0.0 }
let ( -- ) p q = { x = p.x -. q.x; y = p.y -. q.y }
let ( ++ ) p q = { x = p.x +. q.x; y = p.y +. q.y }
let scaled s u = { x = s *. u.x; y = s *. u.y }
let dot u v = (u.x *. v.x) +. (u.y *. v.y)
let cross u v = (u.x *. v.y) -. (u.y *. v.x)
let length u = sqrt (dot u u)
let distance p q = length (p -- q)
let quarter_turn u = { x = -.u.y; y = u.x }
let middle p q = scaled 0.5 (p ++ q)
let radians degrees = degrees *. pi /. 180.0
let in_degrees angle = angle *. 180.0 /. pi

(* The unit vector at an angle to the x-axis, and the point of a circle in
   that direction from its centre. *)
let towards degrees = { x = cos (radians degrees); y = sin (radians degrees) }
let on_circle centre radius degrees = centre ++ scaled radius (towards degrees)

(* The distance from a point to the line through two others. *)
let from_line p a b = Float.abs (cross (b -- a) (p -- a)) /. distance a b

(* The angle at p between the lines to q and to r, in degrees, from 0 to
   180. *)
let angle_at p q r =
  let u = q -- p and v = r -- p in
  in_degrees (atan2 (Float.abs (cross u v)) (dot u v))

(* Where the line from p along u meets the line from q along v. *)
let meet p u q v =
  let determinant = cross v u and d = q -- p in
  if Float.abs determinant <= 1e-12 *. length u *. length v then failwith "two lines that should meet are parallel";
  p ++ scaled (cross v d /. determinant) u

(* The place between two others at which a function is zero, when it has
   one sign at the first and the other at the second: by bisection. *)
let root f low high =
  let below = f low < 0.0 in
  if not (f low *. f high < 0.0) then failwith "a search between two places with no change of sign";
  let low = ref low and high = ref high in
  for _ = 1 to 100 do
    let half_way = 0.5 *. (!low +. !high) in
    if f half_way < 0.0 = below then low := half_way else high := half_way
  done;
  0.5 *. (!low +. !high)

(* All the numbers of a list must be one number, which is given. *)
let the_one what = function
  | [] -> failwith ("nothing measured for " ^ what)
  | first :: rest ->
      if not (List.for_all (near first) rest) then failwith (what ^ " does not come to one number, however the figure is drawn");
      first

(* ---- Lengths and areas ------------------------------------------------------ *)

(* A measure taken with 8, 16, ... 256 pieces, whose error is a series in
   even powers of the number of pieces, extrapolated to pieces without end
   (Richardson's scheme: each column removes one more power). *)
let extrapolated measure =
  let levels = 6 in
  let table = Array.init levels (fun level -> measure (8 lsl level)) in
  for column = 1 to levels - 1 do
    let gain = (4.0 ** float_of_int column) -. 1.0 in
    for level = levels - 1 downto column do
      table.(level) <- table.(level) +. ((table.(level) -. table.(level - 1)) /. gain)
    done
  done;
  table.(levels - 1)

(* The corners of a line of equal chords on the arc of a circle about the
   origin, from the x-axis through an angle. *)
let corners radius degrees pieces =
  Array.init (pieces + 1) (fun i -> on_circle origin radius (degrees *. float_of_int i /. float_of_int pieces))

let over_pieces corners part =
  let total = ref 0.0 in
  for i = 0 to Array.length corners - 2 do
    total := !total +. part corners.(i) corners.(i + 1)
  done;
  !total

(* The length of an arc: the lengths of the lines of chords, extrapolated. *)
let arc_length radius degrees =
  if not (radius > 0.0 && degrees > 0.0 && degrees <= 360.0) then failwith "an arc that is not one";
  extrapolated (fun pieces -> over_pieces (corners radius degrees pieces) distance)

(* The area of a sector: the areas of the polygons made of the centre and a
   line of chords, by the shoelace formula, extrapolated. *)
let sector_area radius degrees =
  if not (radius > 0.0 && degrees > 0.0 && degrees <= 360.0) then failwith "a sector that is not one";
  extrapolated (fun pieces -> over_pieces (corners radius degrees pieces) (fun p q -> cross p q /. 2.0))

let circumference radius = arc_length radius 360.0
let circle_area radius = sector_area radius 360.0

(* A composite four-point Gauss-Legendre rule. *)
let integrate f low high =
  let panels = 200 in
  let width = (high -. low) /. float_of_int panels in
  let total = ref 0.0 in
  for panel = 0 to panels - 1 do
    let centre = low +. ((float_of_int panel +. 0.5) *. width) in
    List.iter
      (fun (place, weight) ->
        let offset = 0.5 *. width *. place in
        total := !total +. (weight *. (f (centre -. offset) +. f (centre +. offset))))
      [ (0.3399810435848563, 0.6521451548625461); (0.8611363115940526, 0.3478548451374538) ]
  done;
  0.5 *. width *. !total

(* The chord that subtends an angle at the centre, laid level: its ends are
   on the circle at half the angle on either side of the top. *)
let level_chord radius degrees =
  if not (radius > 0.0 && degrees > 0.0 && degrees < 180.0) then failwith "a chord that cuts off no smaller part";
  let right = on_circle origin radius (90.0 -. (degrees /. 2.0)) and left = on_circle origin radius (90.0 +. (degrees /. 2.0)) in
  if not (near left.y right.y && near (angle_at origin left right) degrees) then
    failwith "the chord drawn is not level or does not subtend the angle";
  (left, right)

(* The part of the circle above that chord: the height of the circle above
   the level of the chord, integrated from one end to the other. *)
let segment_area radius degrees =
  let left, right = level_chord radius degrees in
  integrate (fun x -> sqrt ((radius *. radius) -. (x *. x)) -. right.y) left.x right.x

(* The triangle of that chord and the two radii to its ends. *)
let chord_triangle radius degrees =
  let left, right = level_chord radius degrees in
  Float.abs (cross right left) /. 2.0

(* The chord at a distance from the centre: its ends are the two points of
   the circle on the level line at that height. *)
let chord_at radius away =
  if not (away > 0.0 && away < radius) then failwith "a line that does not cut the circle in a chord beside the centre";
  let lift = root (fun turn -> (on_circle origin radius turn).y -. away) 0.0 90.0 in
  let right = on_circle origin radius lift and left = on_circle origin radius (180.0 -. lift) in
  if not (near left.y away && near right.y away) then failwith "the ends found are not on the line of the chord";
  distance left right

(* The distance from the centre of a chord of a given length: one end is
   put on the circle, the other searched for along the circle. *)
let distance_of_chord radius chord =
  if not (chord > 0.0 && chord < 2.0 *. radius) then failwith "a chord that is not shorter than a diameter";
  let first = on_circle origin radius 0.0 in
  let turn = root (fun turn -> distance first (on_circle origin radius turn) -. chord) 0.0 180.0 in
  from_line origin first (on_circle origin radius turn)

(* The length of a tangent from a point outside a circle: the point of
   contact is the point of the circle at which the line to the point outside
   and the radius make a right angle. It is searched for within a quarter
   turn of the point of the circle nearest the point outside. *)
let tangent_from p centre radius =
  if not (radius > 0.0 && distance p centre > radius) then failwith "a point that is not outside the circle";
  let back = in_degrees (atan2 (p.y -. centre.y) (p.x -. centre.x)) in
  let touch turn = on_circle centre radius (back +. turn) in
  let contact =
    touch
      (root
         (fun turn ->
           let t = touch turn in
           dot (t -- p) (t -- centre))
         0.0 90.0)
  in
  if not (near (from_line centre p contact) radius) then failwith "the tangent found is not as far from the centre as the radius";
  distance p contact

(* The tangent from P, the origin, to a circle that cuts the x-axis at the
   distances `first` and `second` from P: the centre of such a circle is on
   the perpendicular bisector of the two points, at any height. *)
let tangent_beside_secant first second =
  if not (first > 0.0 && first < second) then failwith "two distances along the secant that are not in order";
  let a = { x = first; y = 0.0 } and b = { x = second; y = 0.0 } in
  the_one "the tangent"
    (List.map
       (fun height ->
         let centre = { x = (first +. second) /. 2.0; y = height } in
         let radius = distance centre a in
         if not (near (distance centre b) radius) then failwith "the circle drawn does not pass through both points";
         tangent_from origin centre radius)
       [ 0.0; 0.6 *. second; (2.0 *. second) +. 1.0 ])

(* The fourth part of two chords that cross at P, the origin: A and B on
   the x-axis on either side of P, C in another direction; the circle
   through the three; D where the line from C through P leaves it again. *)
let fourth_part pa pb pc =
  if not (pa > 0.0 && pb > 0.0 && pc > 0.0) then failwith "a part of a chord that is not positive";
  let a = { x = -.pa; y = 0.0 } and b = { x = pb; y = 0.0 } in
  the_one "the fourth part"
    (List.map
       (fun turn ->
         let along = towards turn in
         let c = scaled pc along in
         let centre = meet (middle a b) (quarter_turn (b -- a)) (middle a c) (quarter_turn (c -- a)) in
         let radius = distance centre a in
         if not (near (distance centre b) radius && near (distance centre c) radius) then
           failwith "the centre found is not as far from A, B and C";
         if not (distance origin centre < radius) then failwith "the chords do not cross inside the circle";
         root (fun reach -> distance (scaled (-.reach) along) centre -. radius) 0.0 ((2.0 *. radius) +. 1.0))
       [ 50.0; 90.0; 130.0 ])

(* The angle that an arc subtends at the points of the rest of its circle.
   The ends of the arc are at the angles 0 and `arc`, seen from the centre;
   the rest of the circle runs on from there to 360. *)
let seen_from_rest arc part = angle_at (on_circle origin 1.0 (arc +. ((360.0 -. arc) *. part))) (on_circle origin 1.0 0.0) (on_circle origin 1.0 arc)

let at_circumference arc =
  if not (arc > 0.0 && arc < 360.0) then failwith "an arc that is not one";
  the_one "the angle at the circumference" (List.map (seen_from_rest arc) [ 0.2; 0.5; 0.85 ])

(* The arc that subtends a given angle at the rest of its circle, searched
   for; the answer is the angle between the radii to its ends. *)
let at_centre seen =
  if not (seen > 0.0 && seen < 90.0) then failwith "an angle at the circumference whose arc is not less than half the circle";
  let arc = root (fun arc -> seen_from_rest arc 0.5 -. seen) 1.0 359.0 in
  if not (near (at_circumference arc) seen) then failwith "the arc found does not subtend the angle at every point";
  angle_at origin (on_circle origin 1.0 0.0) (on_circle origin 1.0 arc)

(* The angle at C of a quadrilateral ABCD in a circle with a given angle at
   A. A is at the angle 0 and B a little further round; D is searched for
   beyond B so that the angle DAB is the given one; C is anywhere between B
   and D. *)
let opposite_corner corner =
  if not (corner > 0.0 && corner < 125.0) then failwith "an angle at A that the figure here cannot be drawn with";
  let at turn = on_circle origin 1.0 turn in
  the_one "the angle at C"
    (List.concat_map
       (fun b ->
         let d = root (fun d -> angle_at (at 0.0) (at b) (at d) -. corner) (b +. 1.0) 359.0 in
         List.map (fun part -> angle_at (at (b +. ((d -. b) *. part))) (at b) (at d)) [ 0.25; 0.5; 0.8 ])
       [ 40.0; 100.0 ])

(* The area between two circles with one centre, from a chord of the larger
   that touches the smaller: the chord is on the level line through the top
   of the smaller circle, and the larger circle passes through its ends, at
   `side` to the right and to the left. *)
let ring side =
  if not (side > 0.0) then failwith "a chord that is not one";
  the_one "the area between the circles"
    (List.map
       (fun inner ->
         let outer = distance origin { x = side; y = inner } in
         circle_area outer -. circle_area inner)
       [ 1.0; 2.5; 7.0 ])

(* ---- How an answer is written ---------------------------------------------- *)

type written =
  | Number of bool  (* a number; whether it is whole *)
  | Pi_times of float  (* one positive fraction in front of pi, or pi alone *)
  | Pi_less of float * float * int
      (* such a multiple of pi, less a positive fraction in front of the
         root of a whole number above 1, or less the fraction alone, when
         the last is 1 *)
  | Root of int  (* the root of a whole number above 1 *)
  | Other

(* An answer of the engine: what it comes to, whether it is graded with the
   functions switched off, and how it is written. *)
type given = { number : float; plain : bool; written : written }

let written_of formula =
  let positive c = Rhema_number.compare c Rhema_number.zero > 0 in
  let front c = positive c && not (Rhema_number.equal c (Rhema_number.of_int 1)) in
  let under n = Rhema_number.is_integer n && n.Rhema_number.numerator > 1 in
  let multiple_of_pi = function
    | F.Pi -> Some 1.0
    | F.Multiply (F.Constant c, F.Pi) when front c -> Some (Rhema_number.to_float c)
    | _ -> None
  in
  let taken_away = function
    | F.Constant c when positive c -> Some (Rhema_number.to_float c, 1)
    | F.Sqrt (F.Constant n) when under n -> Some (1.0, n.Rhema_number.numerator)
    | F.Multiply (F.Constant c, F.Sqrt (F.Constant n)) when front c && under n ->
        Some (Rhema_number.to_float c, n.Rhema_number.numerator)
    | _ -> None
  in
  match (multiple_of_pi formula, formula) with
  | Some c, _ -> Pi_times c
  | None, F.Subtract (left, right) -> (
      match (multiple_of_pi left, taken_away right) with Some c, Some (d, n) -> Pi_less (c, d, n) | _ -> Other)
  | None, F.Sqrt (F.Constant n) when under n -> Root n.Rhema_number.numerator
  | None, _ -> Other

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
  | Rational  (* a fraction *)
  | Times_pi  (* a plain formula, a fraction in front of pi *)
  | Sector_less_triangle of { sector : float; triangle : float; under : int }
      (* a plain formula: the sector, a multiple of pi, less the triangle, a
         fraction in front of the root of `under`, or alone when that is 1 *)
  | Square_root  (* a plain formula, the root of a whole number *)

(* What is wrong with an answer of the engine that should come to `value`
   and be written in a shape; nothing when it is as it should be. *)
let objections got value shape =
  let said = ref [] in
  let say message = said := message :: !said in
  if not (near got.number value) then say (Printf.sprintf "comes to %.12g, measured here %.12g" got.number value);
  (match (shape, got.written) with
  | Whole, Number true when not got.plain ->
      if not (near value (Float.round value)) then say "is measured here as a number that is not whole"
  | Whole, _ -> say "is not a whole number"
  | Rational, Number _ when not got.plain -> ()
  | Rational, _ -> say "is not a fraction"
  | Times_pi, Pi_times c when got.plain -> if not (near (c *. pi) value) then say "is not the multiple of pi it is written as"
  | Times_pi, _ -> say "is not a plain fraction in front of pi"
  | Sector_less_triangle { sector; triangle; under }, Pi_less (c, d, n) when got.plain ->
      if not (near (c *. pi) sector) then say (Printf.sprintf "does not begin with the sector, %.12g" sector);
      if n <> under then
        say (if under = 1 then "takes away a root, not a fraction" else Printf.sprintf "does not take away a fraction in front of sqrt(%d)" under)
      else if not (near (d *. sqrt (float_of_int n)) triangle) then say (Printf.sprintf "does not take away the triangle, %.12g" triangle)
  | Sector_less_triangle _, _ -> say "is not a plain multiple of pi less a fraction or a fraction in front of a root"
  | Square_root, Root _ when got.plain -> ()
  | Square_root, _ -> say "is not a plain square root of a whole number");
  List.rev !said

(* ---- Reading a question ---------------------------------------------------- *)

(* The pattern of a prompt is the whole sentence, with a group wherever a
   number or one of two words stands. A number is written without a sign
   and without a leading zero; no form prints a zero. *)
let words = Str.quote
let a_number = "\\([1-9][0-9]*\\)"
let either one other = "\\(" ^ Str.quote one ^ "\\|" ^ Str.quote other ^ "\\)"

let groups_of count pattern text =
  if Str.string_match (Str.regexp (pattern ^ "$")) text 0 && Str.match_end () = String.length text then
    Some (List.init count (fun n -> Str.matched_group (n + 1) text))
  else None

let sentence parts = String.concat a_number (List.map words parts)
let exact = {| Give the exact value, with [`\pi`] written as pi.|}

(* ---- What was generated ---------------------------------------------------- *)

(* What each form was asked with, to compare at the end with the choices the
   grammar offers: none may be missing and none may be new. *)
let noted : (string * string, unit) Hashtbl.t = Hashtbl.create 1024

let note label what = Hashtbl.replace noted (label, what) ()
let note_int label value = note label (string_of_int value)
let numbers values = String.concat " " (List.map string_of_int values)

(* ---- The answers, form by form --------------------------------------------- *)

(* The right answer measured here, how it must be written, and the answer of
   each mistake of the form, in the order of the declarations. *)
type expected = { want : float; shape : shape; slips : (string * float * shape) list }

let expected (q : Rhema_engine.question) =
  let k = kind q and p = q.Rhema_engine.prompt in
  let read count pattern =
    match groups_of count pattern p with Some values -> values | None -> failwith "the wording is not the expected one"
  in
  let read_numbers count pattern = List.map int_of_string (read count pattern) in
  let real = float_of_int in
  match k with
  | "arc_length" | "sector_area" -> (
      let asked, measure_in, measure =
        if k = "arc_length" then ("length of an arc", "centimetres.", arc_length)
        else ("area of a sector", "square centimetres.", sector_area)
      in
      match
        read 3
          (String.concat ""
             [ words "A circle has a "; either "radius" "diameter"; words " of [`"; a_number;
               words ("`] centimetres. Find the " ^ asked ^ " of the circle with an angle of [`"); a_number;
               words ({|^{\circ}`] at the centre, in |} ^ measure_in ^ exact) ])
      with
      | [ across; size; degrees ] ->
          let size = int_of_string size and degrees = int_of_string degrees in
          note_int (k ^ ": " ^ across) size;
          note_int (k ^ ": angle") degrees;
          if degrees mod 15 <> 0 then failwith "the angle at the centre is not a multiple of 15 degrees";
          let drawn radius = measure radius (real degrees) in
          if across = "radius" then { want = drawn (real size); shape = Times_pi; slips = [] }
          else
            { want = drawn (real size /. 2.0);
              shape = Times_pi;
              slips = [ ("diameter_for_radius", drawn (real size), Times_pi) ] }
      | _ -> assert false)
  | "area_from_circumference" -> (
      match
        read_numbers 1
          (sentence
             [ "The circumference of a circle is [`"; {|\pi`] centimetres. Find its area, in square centimetres.|} ^ exact ])
      with
      | [ around ] ->
          note_int (k ^ ": circumference over pi") around;
          (* a circumference grows in proportion to the radius *)
          let radius = real around *. pi /. circumference 1.0 in
          if not (near (circumference radius) (real around *. pi)) then failwith "the circle drawn does not have the circumference";
          { want = circle_area radius;
            shape = Times_pi;
            slips = [ ("diameter_for_radius", circle_area (2.0 *. radius), Times_pi) ] }
      | _ -> assert false)
  | "circumference_from_area" -> (
      match
        read_numbers 1
          (sentence [ "The area of a circle is [`"; {|\pi`] square centimetres. Find its circumference, in centimetres.|} ^ exact ])
      with
      | [ inside ] ->
          note_int (k ^ ": area over pi") inside;
          (* an area grows with the square of the radius *)
          let radius = sqrt (real inside *. pi /. circle_area 1.0) in
          if not (near (circle_area radius) (real inside *. pi)) then failwith "the circle drawn does not have the area";
          { want = circumference radius; shape = Times_pi; slips = [] }
      | _ -> assert false)
  | "chord_length" -> (
      match
        read_numbers 2
          (sentence
             [ "A chord of a circle of radius [`"; "`] centimetres is [`";
               "`] centimetres from the centre. Find the length of the chord, in centimetres." ])
      with
      | [ radius; away ] ->
          note (k ^ ": radius and distance") (numbers [ radius; away ]);
          if radius > 30 then failwith "the radius is longer than 30";
          let want = chord_at (real radius) (real away) in
          { want; shape = Whole; slips = [ ("half_chord", want /. 2.0, Whole) ] }
      | _ -> assert false)
  | "chord_distance" -> (
      match
        read_numbers 2
          (sentence
             [ "A chord [`"; "`] centimetres long is drawn in a circle of radius [`";
               "`] centimetres. Find the distance of the chord from the centre, in centimetres." ])
      with
      | [ chord; radius ] ->
          note (k ^ ": chord and radius") (numbers [ chord; radius ]);
          if radius > 30 then failwith "the radius is longer than 30";
          { want = distance_of_chord (real radius) (real chord); shape = Whole; slips = [] }
      | _ -> assert false)
  | "tangent_length" -> (
      match
        read_numbers 2
          (sentence
             [ "A point is [`"; "`] centimetres from the centre of a circle of radius [`";
               "`] centimetres. Find the length of a tangent from the point to the circle, in centimetres." ])
      with
      | [ away; radius ] ->
          note (k ^ ": distance and radius") (numbers [ away; radius ]);
          if away > 30 then failwith "the distance of the point is longer than 30";
          let outside = { x = real away; y = 0.0 } in
          (* the distance and the radius as the two legs of a right triangle *)
          let slip = distance outside { x = 0.0; y = real radius } in
          { want = tangent_from outside origin (real radius);
            shape = Whole;
            slips = [ ("pythagoras_added", slip, Square_root) ] }
      | _ -> assert false)
  | "angle_at_circumference" -> (
      match
        read_numbers 1
          (sentence
             [ "An arc of a circle subtends an angle of [`";
               {|^{\circ}`] at the centre. Find the angle it subtends at a point on the rest of the circle, in degrees.|} ])
      with
      | [ arc ] ->
          note_int (k ^ ": angle at the centre") arc;
          if arc >= 180 then failwith "the arc is not less than half the circle";
          { want = at_circumference (real arc); shape = Whole; slips = [ ("angle_not_halved", real arc, Whole) ] }
      | _ -> assert false)
  | "angle_at_centre" -> (
      match
        read_numbers 1
          (sentence
             [ "An arc of a circle subtends an angle of [`";
               {|^{\circ}`] at a point on the rest of the circle. Find the angle it subtends at the centre, in degrees.|} ])
      with
      | [ seen ] ->
          note_int (k ^ ": angle at the circumference") seen;
          { want = at_centre (real seen); shape = Whole; slips = [ ("angle_not_halved", real seen, Whole) ] }
      | _ -> assert false)
  | "cyclic_opposite" -> (
      match
        read_numbers 1
          (sentence
             [ "The four corners of the quadrilateral [`ABCD`] lie on a circle, and its angle at [`A`] is [`";
               {|^{\circ}`]. Find its angle at [`C`], in degrees.|} ])
      with
      | [ corner ] ->
          note_int (k ^ ": angle at A") corner;
          let want = opposite_corner (real corner) in
          if near want (real corner) then failwith "the angle asked for is the angle printed";
          { want; shape = Whole; slips = [] }
      | _ -> assert false)
  | "crossing_chords" -> (
      match
        read_numbers 3
          (sentence
             [ "Two chords [`AB`] and [`CD`] of a circle cross at [`P`], with [`PA = "; "`], [`PB = "; "`] and [`PC = ";
               "`], in centimetres. Find [`PD`], in centimetres." ])
      with
      | [ pa; pb; pc ] ->
          note (k ^ ": parts") (numbers [ pa; pb; pc ]);
          let want = fourth_part (real pa) (real pb) (real pc) in
          if List.exists (fun printed -> near want (real printed)) [ pa; pb ] then
            failwith "the part asked for is a part of the other chord, which is printed";
          { want; shape = Rational; slips = [ ("sums_equal", real (pa + pb - pc), Whole) ] }
      | _ -> assert false)
  | "tangent_secant" -> (
      match
        read_numbers 2
          (sentence
             [ "A line through a point [`P`] outside a circle cuts the circle at [`A`] and [`B`], with [`PA = "; "`] and [`PB = ";
               "`], in centimetres. Find the length of a tangent from [`P`] to the circle, in centimetres." ])
      with
      | [ first; second ] ->
          note (k ^ ": distances") (numbers [ first; second ]);
          { want = tangent_beside_secant (real first) (real second);
            shape = Whole;
            slips = [ ("root_forgotten", real (first * second), Whole) ] }
      | _ -> assert false)
  | "segment_area" -> (
      match
        read_numbers 2
          (sentence
             [ "A chord of a circle of radius [`"; "`] centimetres subtends an angle of [`";
               {|^{\circ}`] at the centre. Find the area of the smaller of the two parts into which the chord cuts the circle, in square centimetres.|}
               ^ {| Give the exact value, with [`\pi`] written as pi and a square root written as sqrt.|} ])
      with
      | [ radius; degrees ] ->
          note (k ^ ": radius and angle") (numbers [ radius; degrees ]);
          if radius mod 2 <> 0 then failwith "the radius is not even";
          if degrees mod 15 <> 0 then failwith "the angle at the centre is not a multiple of 15 degrees";
          let want = segment_area (real radius) (real degrees) in
          let sector = sector_area (real radius) (real degrees) and triangle = chord_triangle (real radius) (real degrees) in
          if not (want < circle_area (real radius) /. 2.0) then failwith "the part measured is not the smaller of the two";
          { want;
            shape = Sector_less_triangle { sector; triangle; under = (if degrees = 90 then 1 else 3) };
            slips = [ ("triangle_not_removed", sector, Times_pi) ] }
      | _ -> assert false)
  | "ring_area" -> (
      match
        read_numbers 1
          (sentence
             [ "Two circles have the same centre. A chord of the larger circle touches the smaller circle and is [`";
               "`] centimetres long. Find the area between the two circles, in square centimetres." ^ exact ])
      with
      | [ chord ] ->
          note_int (k ^ ": chord") chord;
          { want = ring (real chord /. 2.0); shape = Times_pi; slips = [ ("whole_chord_squared", ring (real chord), Times_pi) ] }
      | _ -> assert false)
  | _ -> failwith "an unknown kind"

(* ---- The working of this file, tried on circles with known measures -------- *)

let check_working () =
  let try_number what found wanted =
    if not (near found wanted) then fail (Printf.sprintf "the working: %s is %.12g, found %.12g" what wanted found)
  in
  let refused what work =
    match work () with exception Failure _ -> () | _ -> fail ("the working: " ^ what ^ " is not refused")
  in
  try_number "the pi of this file" pi 3.14159265358979;
  try_number "the circumference of the circle of radius 1" (circumference 1.0) (2.0 *. pi);
  try_number "the area of the circle of radius 1" (circle_area 1.0) pi;
  try_number "a quarter of the circumference of radius 6" (arc_length 6.0 90.0) (3.0 *. pi);
  try_number "three quarters of the circle of radius 2" (sector_area 2.0 270.0) (3.0 *. pi);
  try_number "the area of the circle of radius 7" (circle_area 7.0) (49.0 *. pi);
  try_number "the integral of x^2 from 0 to 3" (integrate (fun x -> x *. x) 0.0 3.0) 9.0;
  try_number "the integral of sqrt(x) from 1 to 4" (integrate sqrt 1.0 4.0) (14.0 /. 3.0);
  (* a quarter of a circle is a segment and a right triangle with two legs
     as long as the radius *)
  try_number "the triangle of a chord of 90 degrees, radius 2" (chord_triangle 2.0 90.0) 2.0;
  try_number "the segment of 90 degrees, radius 2" (segment_area 2.0 90.0) (pi -. 2.0);
  List.iter
    (fun degrees ->
      try_number
        (Printf.sprintf "the segment and the triangle of %g degrees, radius 5" degrees)
        (segment_area 5.0 degrees +. chord_triangle 5.0 degrees)
        (sector_area 5.0 degrees))
    [ 30.0; 60.0; 120.0; 165.0 ];
  try_number "the chord 3 from the centre, radius 5" (chord_at 5.0 3.0) 8.0;
  try_number "the chord 12 from the centre, radius 13" (chord_at 13.0 12.0) 10.0;
  try_number "the distance of the chord 8, radius 5" (distance_of_chord 5.0 8.0) 3.0;
  try_number "the distance of the chord 24, radius 13" (distance_of_chord 13.0 24.0) 5.0;
  try_number "the tangent from 5 away, radius 3" (tangent_from { x = 5.0; y = 0.0 } origin 3.0) 4.0;
  try_number "the tangent from 13 away, radius 5" (tangent_from { x = -5.0; y = -12.0 } origin 5.0) 12.0;
  (* the circle about (3, 4) of radius 3 touches the y-axis at (0, 4) *)
  try_number "the tangent from the origin to a circle that touches an axis" (tangent_from origin { x = 3.0; y = 4.0 } 3.0) 4.0;
  (* the circle about (5, 0) of radius 3 has the tangent 4 from the origin *)
  try_number "the tangent beside a secant through the centre" (tangent_beside_secant 2.0 8.0) 4.0;
  (* in the circle of radius 5, the chord through (3, 0) across the diameter
     on the x-axis has two parts of 4, and the diameter the parts 8 and 2 *)
  try_number "the fourth part of a chord across a diameter" (fourth_part 8.0 2.0 4.0) 4.0;
  try_number "the fourth part of two diameters" (fourth_part 5.0 5.0 5.0) 5.0;
  (* the angle in a half circle is a right angle; a side of a square in a
     circle is seen from the other corners under 45 degrees *)
  try_number "the angle in a half circle" (at_circumference 180.0) 90.0;
  try_number "the angle over a quarter circle" (at_circumference 90.0) 45.0;
  try_number "the arc seen under 45 degrees" (at_centre 45.0) 90.0;
  (* a rectangle and a kite of two triangles with angles 30, 60, 90 *)
  try_number "the opposite corner of a right angle" (opposite_corner 90.0) 90.0;
  try_number "the opposite corner of 60 degrees" (opposite_corner 60.0) 120.0;
  (* the circles of radius 4 and 5: the chord of the larger that touches the
     smaller is 6 long *)
  try_number "the ring of the radii 4 and 5" (ring 3.0) (9.0 *. pi);
  refused "a search with no change of sign" (fun () -> root (fun x -> (x *. x) +. 1.0) 0.0 1.0);
  refused "a chord as far from the centre as the radius" (fun () -> chord_at 5.0 5.0);
  refused "a chord further from the centre than the radius" (fun () -> chord_at 5.0 7.0);
  refused "a chord as long as a diameter" (fun () -> distance_of_chord 5.0 10.0);
  refused "a tangent from a point on the circle" (fun () -> tangent_from { x = 3.0; y = 0.0 } origin 3.0);
  refused "a tangent from a point inside the circle" (fun () -> tangent_from { x = 1.0; y = 1.0 } origin 3.0);
  refused "a secant with its distances out of order" (fun () -> tangent_beside_secant 8.0 2.0);
  refused "a segment of half a circle" (fun () -> segment_area 2.0 180.0);
  refused "an angle at the circumference of 90 degrees" (fun () -> at_centre 90.0);
  refused "numbers that are not one number" (fun () -> the_one "a trial" [ 1.0; 1.0; 1.001 ]);
  (* how a formula is read *)
  let number n d = F.Constant (Rhema_number.make n d) in
  let root_of n = F.Sqrt (number n 1) in
  List.iter
    (fun (what, formula, wanted) -> if written_of formula <> wanted then fail ("the working: how " ^ what ^ " is read"))
    [ ("pi", F.Pi, Pi_times 1.0);
      ("3/4 pi", F.Multiply (number 3 4, F.Pi), Pi_times 0.75);
      ("1 pi", F.Multiply (number 1 1, F.Pi), Other);
      ("pi 3", F.Multiply (F.Pi, number 3 1), Other);
      ("-3 pi", F.Multiply (number (-3) 1, F.Pi), Other);
      ("3 pi / 4", F.Divide (F.Multiply (number 3 1, F.Pi), number 4 1), Other);
      ("6 pi - 9 sqrt(3)", F.Subtract (F.Multiply (number 6 1, F.Pi), F.Multiply (number 9 1, root_of 3)), Pi_less (6.0, 9.0, 3));
      ("2/3 pi - sqrt(3)", F.Subtract (F.Multiply (number 2 3, F.Pi), root_of 3), Pi_less (2.0 /. 3.0, 1.0, 3));
      ("pi - 2", F.Subtract (F.Pi, number 2 1), Pi_less (1.0, 2.0, 1));
      ("6 pi + 9 sqrt(3)", F.Add (F.Multiply (number 6 1, F.Pi), F.Multiply (number 9 1, root_of 3)), Other);
      ("9 sqrt(3) - 6 pi", F.Subtract (F.Multiply (number 9 1, root_of 3), F.Multiply (number 6 1, F.Pi)), Other);
      ("sqrt(34)", root_of 34, Root 34);
      ("2 sqrt(34)", F.Multiply (number 2 1, root_of 34), Other);
      ("7", number 7 1, Other) ];
  (* how an answer is compared *)
  let plain_pi c = { number = c *. pi; plain = true; written = Pi_times c } in
  List.iter
    (fun (what, got, value, shape, sound) ->
      if (objections got value shape = []) <> sound then fail ("the working: how " ^ what ^ " is compared"))
    [ ("a whole number", { number = 6.0; plain = false; written = Number true }, 6.0, Whole, true);
      ("a fraction for a whole number", { number = 6.5; plain = false; written = Number false }, 6.5, Whole, false);
      ("another whole number", { number = 6.0; plain = false; written = Number true }, 7.0, Whole, false);
      ("a fraction", { number = 6.5; plain = false; written = Number false }, 6.5, Rational, true);
      ("a multiple of pi", plain_pi 1.5, 1.5 *. pi, Times_pi, true);
      ("a multiple of pi that is not plain", { (plain_pi 1.5) with plain = false }, 1.5 *. pi, Times_pi, false);
      ("a number for a multiple of pi", { number = 6.0; plain = true; written = Number true }, 6.0, Times_pi, false);
      ( "a segment",
        { number = (6.0 *. pi) -. (9.0 *. sqrt 3.0); plain = true; written = Pi_less (6.0, 9.0, 3) },
        (6.0 *. pi) -. (9.0 *. sqrt 3.0),
        Sector_less_triangle { sector = 6.0 *. pi; triangle = 9.0 *. sqrt 3.0; under = 3 },
        true );
      ( "a segment with another root",
        { number = (6.0 *. pi) -. (9.0 *. sqrt 3.0); plain = true; written = Pi_less (6.0, 9.0 *. sqrt 3.0 /. sqrt 2.0, 2) },
        (6.0 *. pi) -. (9.0 *. sqrt 3.0),
        Sector_less_triangle { sector = 6.0 *. pi; triangle = 9.0 *. sqrt 3.0; under = 3 },
        false );
      ("a square root", { number = sqrt 34.0; plain = true; written = Root 34 }, sqrt 34.0, Square_root, true);
      ("a number for a square root", { number = 6.0; plain = true; written = Number true }, 6.0, Square_root, false) ]

(* ---- The choices the grammar offers ---------------------------------------- *)

(* The right triangles of the grammar: the two shorter sides and the
   longest. *)
let right_triangles =
  [ (3, 4, 5); (6, 8, 10); (9, 12, 15); (12, 16, 20); (15, 20, 25); (18, 24, 30); (5, 12, 13); (10, 24, 26); (8, 15, 17);
    (7, 24, 25); (20, 21, 29) ]

(* The longest side with either of the shorter ones. *)
let longest_and_shorter = List.concat_map (fun (short, long, longest) -> [ numbers [ longest; short ]; numbers [ longest; long ] ]) right_triangles

(* The three printed parts of two crossing chords: two of 2 to 9 and one of
   2 to 12 that is neither of them, less than their sum, and leaves the
   mistaken fourth part more than 1% from the right one (which, as whole
   numbers go, every such choice does). *)
let crossing_parts =
  List.concat_map
    (fun pa ->
      List.concat_map
        (fun pb ->
          List.filter_map
            (fun pc ->
              if pc <> pa && pc <> pb && pa + pb - pc > 0 && abs (((pa + pb - pc) * pc) - (pa * pb)) * 100 > pa * pb then
                Some (numbers [ pa; pb; pc ])
              else None)
            (range 2 12))
        (range 2 9))
    (range 2 9)

(* The two distances along a secant: m u^2 and m v^2 for m of 1 to 3 and
   u < v, u of 1 to 4 and v of 2 to 5, the nearer at least 2. *)
let secant_distances =
  List.concat_map
    (fun m ->
      List.concat_map
        (fun u ->
          List.filter_map
            (fun v -> if u < v && m * u * u >= 2 then Some (numbers [ m * u * u; m * v * v ]) else None)
            (range 2 5))
        (range 1 4))
    (range 1 3)

let ints = List.map string_of_int
let multiples_of_15 = List.map (fun t -> 15 * t) (range 2 22)

let offered =
  List.concat_map
    (fun k ->
      [ (k ^ ": radius", ints (range 2 12));
        (k ^ ": diameter", ints (List.map (fun r -> 2 * r) (range 2 12)));
        (k ^ ": angle", ints multiples_of_15) ])
    [ "arc_length"; "sector_area" ]
  @ [ ("area_from_circumference: circumference over pi", ints (List.map (fun r -> 2 * r) (range 2 17)));
      ("circumference_from_area: area over pi", ints (List.map (fun r -> r * r) (range 2 17)));
      ("chord_length: radius and distance", longest_and_shorter);
      ( "chord_distance: chord and radius",
        List.concat_map (fun (short, long, longest) -> [ numbers [ 2 * long; longest ]; numbers [ 2 * short; longest ] ]) right_triangles );
      ("tangent_length: distance and radius", longest_and_shorter);
      ("angle_at_circumference: angle at the centre", ints (List.map (fun half -> 2 * half) (range 10 85)));
      ("angle_at_centre: angle at the circumference", ints (range 10 85));
      ("cyclic_opposite: angle at A", ints (List.filter (fun corner -> corner <> 90) (range 45 120)));
      ("crossing_chords: parts", crossing_parts);
      ("tangent_secant: distances", secant_distances);
      ( "segment_area: radius and angle",
        List.concat_map (fun half -> List.map (fun degrees -> numbers [ 2 * half; degrees ]) [ 60; 90; 120 ]) (range 1 6) );
      ("ring_area: chord", ints (List.map (fun half -> 2 * half) (range 2 17))) ]

let questions_at cost = if cost = 1 then 3000 else 20000

let () =
  check_working ();
  let base = load_file "circles.rhm" in
  let prices =
    [ ("arc_length", 1); ("sector_area", 1); ("area_from_circumference", 1); ("circumference_from_area", 1);
      ("chord_length", 2); ("chord_distance", 2); ("tangent_length", 2); ("angle_at_circumference", 2);
      ("angle_at_centre", 2); ("cyclic_opposite", 2); ("crossing_chords", 3); ("tangent_secant", 3);
      ("segment_area", 3); ("ring_area", 3) ]
  in
  (* the description of each mistake, word for word, in the order of the
     declarations *)
  let described =
    [ ("diameter_for_radius", "uses the diameter where the radius belongs");
      ("half_chord", "gives half the chord, the side of the right triangle, where the whole chord is asked");
      ( "pythagoras_added",
        "adds the squares of the distance and the radius, where the tangent is a shorter side of the right triangle" );
      ("angle_not_halved", "takes the angle at the circumference to be equal to the angle at the centre");
      ("sums_equal", "takes the sums of the two parts of the chords to be equal, where their products are");
      ("root_forgotten", "gives the product of the two distances along the secant, without its square root");
      ("triangle_not_removed", "gives the area of the sector, without taking the triangle away");
      ("whole_chord_squared", "squares the whole chord, where half of it is the side of the right triangle") ]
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
                  if not (want > 0.0) then wrong "the answer measured is not a positive length, area or angle";
                  (* WeBWorK grades a formula to one part in a thousand *)
                  (match shape with
                  | Times_pi | Sector_less_triangle _ | Square_root ->
                      if not (got.number < 1000.0) then wrong "an answer with pi is worth 1000 or more"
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
                              if not (slip > 0.0) then wrong (m.mistake ^ " does not give a positive length, area or angle");
                              (* nor may a marker with a tolerance of one part
                                 in a thousand take it for the right answer *)
                              if not (Float.abs (slip -. want) > 0.01 *. Float.abs want) then
                                wrong (Printf.sprintf "%s gives %.12g, within 1%% of the answer %.12g" m.mistake slip want))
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
    [ ("diameter_for_radius", "arc_length"); ("diameter_for_radius", "sector_area");
      ("diameter_for_radius", "area_from_circumference"); ("half_chord", "chord_length");
      ("pythagoras_added", "tangent_length"); ("angle_not_halved", "angle_at_circumference");
      ("angle_not_halved", "angle_at_centre"); ("sums_equal", "crossing_chords"); ("root_forgotten", "tangent_secant");
      ("triangle_not_removed", "segment_area"); ("whole_chord_squared", "ring_area") ];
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
  if !failures = 0 then print_endline "Rhema circles tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d circles test(s) failed." !failures);
    exit 1
  end
