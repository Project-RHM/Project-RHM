(* Independent checks for solid_geometry.rhm. Nothing here uses the grammar's
   mensuration formulas. Every question is matched against the whole sentence
   of its form; each number in the sentence is read from a group, and the
   answer is found again from the numbers read by measuring the solid, in
   floating point: a volume is the integral over the height of the area of
   the cross-section there (a composite four-point Gauss-Legendre rule, which
   never evaluates at the ends of an interval), a flat face is cut into
   triangles whose corners are given coordinates and whose areas come from
   cross products, and a curved surface is the integral of the circumference
   of its circles along the line that sweeps it out. The value of pi is this
   file's own: half the perimeter of a polygon of a great many sides in a
   circle of radius 1, by Archimedes' doubling. Form by form:

   - box_volume: the area of the floor (two triangles) is integrated over the
     height; as a second opinion, the cubes of side 1 that fill the box are
     counted.
   - box_surface: the eight corners are given coordinates and the areas of
     the six rectangles added. The mistake faces_once adds the three that
     meet at one corner, one of each pair.
   - box_diagonal: the distance from the corner at the origin to the corner
     opposite, which must be whole, as the header promises.
   - cylinder_volume, cylinder_curved, cylinder_surface: the cross-section is
     the same disc at every height, and its area is integrated; the curved
     surface is the circumference integrated along the axis, and the whole
     surface has the two discs as well. The radius is half the diameter
     where the diameter is printed, and there the mistake
     diameter_for_radius measures the cylinder whose radius is the number
     printed.
   - cone_volume: the radius of the cross-section falls in a straight line
     from the printed radius at the base to nothing at the top; the area of
     the disc is integrated over the height. The mistake third_forgotten is
     the cylinder on the same base, whose cross-section does not shrink.
   - cone_curved, cone_surface: the slant height is the distance from the
     top to a point of the rim, in coordinates, and must be whole; the circle
     at the distance s from the top along the slant has radius r s / l, and
     its circumference is integrated along the slant; as a second opinion,
     the triangles of a pyramid of 4000 sides inscribed in the cone are
     added. The whole surface has the disc of the base as well. The mistake
     height_for_slant sweeps the same circles along a line as long as the
     height.
   - sphere_volume: the cross-section at the height z above the centre is a
     disc of radius sqrt(r^2 - z^2), integrated from -r to r.
     sphere_surface: the band at the angle t from the axis is a circle of
     radius r sin t and is r dt wide; its area is integrated from 0 to pi.
     The mistake diameter_for_radius, where the diameter is printed, measures
     the sphere whose radius is the number printed.
   - pyramid_volume: the cross-section at the height z is a square whose side
     falls in a straight line from the side of the base to nothing, and is
     integrated; as a second opinion, the pyramid is cut into two tetrahedra
     whose volumes come from triple products. The mistake third_forgotten is
     the prism on the same base.
   - pyramid_sides, pyramid_surface: the four corners of the base and the
     top above its centre are given coordinates; each triangular face comes
     from a cross product, and the base from two triangles. The slant height,
     from the top to the middle of a side of the base, must be whole. The
     mistake height_for_slant gives each face half its base times the height
     of the pyramid.
   - similar_volume, similar_surface: two cones (radius half the height) and
     two boxes (twice as long and a third as wide as they are high) are
     built with the two printed heights; their volumes and surfaces are
     measured as above, the ratio of the larger to the smaller must be the
     same for the cones and for the boxes, and the printed value is
     multiplied by it. The mistake scale_not_raised multiplies by the ratio
     of the heights. The promises: the first height is the smaller, the
     printed value is a multiple of the power of the smaller height in
     lowest terms, and the answer is whole.
   - frustum: the radius of the cross-section goes in a straight line from
     one printed radius to the other; the area of the disc is integrated.
     The mistake mean_radius is the cylinder whose radius is the mean of the
     two. The promise: the larger radius is printed first.
   - silo: the cross-section is the disc of the cylinder up to its height,
     and above it a disc of radius sqrt(r^2 - z^2) at z above the top of the
     cylinder, up to r. The mistake whole_sphere adds the cylinder and a
     whole sphere, measured as for sphere_volume.
   - recast: the volume of the sphere as for sphere_volume, shared out over
     the disc of the cylinder; the cylinder of that height is then measured
     and must hold what the sphere held. The mistake diameter_for_radius,
     where the diameter of the sphere is printed, takes the sphere whose
     radius is the number printed.

   An answer with pi must be a `plain` formula written as one positive
   fraction times pi, at most 300 pi (so worth less than 1000: WeBWorK
   grades a formula to one part in a thousand, which would let a larger one
   be off by one), the numerator of the fraction below 1000; it is compared
   as a number with what was measured. The other answers must be numbers as
   they are, not `plain`: whole numbers, but for the height of the recast
   cylinder, which may be a fraction. Every answer is a positive number.
   Every number printed stands before a unit in the plural and is at least
   2, but for the value given for the smaller of two similar solids, which
   the grammar still lets be 1 (see similar_value_may_be_one).

   Besides the answers: the mistakes of a form are listed on each of its
   questions (diameter_for_radius where the diameter is printed, and not
   where the radius is), in the order of their declarations, each with the
   value found here, described in the words of the header's list, and far
   enough from the right answer for WeBWorK's grading not to take it for
   right: more than 1% away, or, where the right answer is a whole number
   that is not a formula, which the engine has graded more tightly, a
   different number more than 0.2% away below 1000; a form without mistakes
   lists none. Each kind appears at its price alone and spends its budget; a
   budget outside 1..3 gives no question; the budget the grammar sets itself
   is the middle price; and the numbers each form is asked with are exactly
   those the grammar offers, none missing and none more: the cylinders,
   cones, frustums and silos are those of the ranges whose answer, measured
   here, is at most 300 pi, and the frustums besides those whose mistake,
   measured here, is more than 1% away. The ranges, the lists of triangles
   and boxes with whole sides, the cap and the descriptions are the only
   things taken from the grammar. The weights are not looked at.

   The working of this file is itself tried first: pi, the integral, the
   areas and the volumes on figures whose measures are known from tables,
   and the reading of answers that are not written as they should be. *)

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

let near ?(within = 1e-9) a b = Float.abs (a -. b) <= within *. Float.max 1.0 (Float.abs b)

(* ---- Measuring --------------------------------------------------------------- *)

(* Half the perimeter of a polygon of 6 * 2^30 sides inscribed in a circle
   of radius 1. The side of the hexagon is 1; doubling the number of sides
   turns a side s into s / sqrt(2 + sqrt(4 - s^2)). *)
let pi =
  let side = ref 1.0 and sides = ref 6.0 in
  for _ = 1 to 30 do
    side := !side /. sqrt (2.0 +. sqrt (4.0 -. (!side *. !side)));
    sides := 2.0 *. !sides
  done;
  !sides *. !side /. 2.0

(* The integral of g from a to b by the four-point Gauss-Legendre rule on
   `panels` equal pieces. The ends of the interval are never evaluated. *)
let integral ?(panels = 200) g a b =
  let nodes = [ (-0.8611363115940526, 0.3478548451374538); (-0.3399810435848563, 0.6521451548625461);
                (0.3399810435848563, 0.6521451548625461); (0.8611363115940526, 0.3478548451374538) ] in
  let width = (b -. a) /. float_of_int panels in
  let sum = ref 0.0 in
  for i = 0 to panels - 1 do
    let middle = a +. (width *. (float_of_int i +. 0.5)) in
    List.iter (fun (t, w) -> sum := !sum +. (w *. g (middle +. (width *. t /. 2.0)))) nodes
  done;
  !sum *. width /. 2.0

(* Points and arrows in space. *)
let minus (a, b, c) (d, e, f) = (a -. d, b -. e, c -. f)
let cross (a, b, c) (d, e, f) = ((b *. f) -. (c *. e), (c *. d) -. (a *. f), (a *. e) -. (b *. d))
let dot (a, b, c) (d, e, f) = (a *. d) +. (b *. e) +. (c *. f)
let long arrow = sqrt (dot arrow arrow)
let distance p q = long (minus p q)
let middle (a, b, c) (d, e, f) = ((a +. d) /. 2.0, (b +. e) /. 2.0, (c +. f) /. 2.0)

(* The area of a triangle, the area of a flat figure of four corners named
   in order round it, and the volume of a tetrahedron. *)
let triangle a b c = long (cross (minus b a) (minus c a)) /. 2.0
let four_sided a b c d = triangle a b c +. triangle a c d
let tetrahedron a b c d = Float.abs (dot (minus b a) (cross (minus c a) (minus d a))) /. 6.0

(* The circumference of a circle and the area of a disc. *)
let circle radius = 2.0 *. pi *. radius
let disc radius = pi *. radius *. radius

(* A length that must be a whole number. *)
let whole what x =
  let n = Float.round x in
  if not (near x n) then failwith (Printf.sprintf "%s is %.12g, not a whole number" what x);
  int_of_float n

(* A box with one corner at the origin: its three pairs of opposite faces,
   as (floor, ceiling), (front, back) and (left, right). *)
let box_faces l w h =
  let o = 0.0 in
  [ (four_sided (o, o, o) (l, o, o) (l, w, o) (o, w, o), four_sided (o, o, h) (l, o, h) (l, w, h) (o, w, h));
    (four_sided (o, o, o) (l, o, o) (l, o, h) (o, o, h), four_sided (o, w, o) (l, w, o) (l, w, h) (o, w, h));
    (four_sided (o, o, o) (o, w, o) (o, w, h) (o, o, h), four_sided (l, o, o) (l, w, o) (l, w, h) (l, o, h)) ]

let box_surface l w h = List.fold_left (fun sum (one, other) -> sum +. one +. other) 0.0 (box_faces l w h)
let box_one_of_each l w h = List.fold_left (fun sum (one, _) -> sum +. one) 0.0 (box_faces l w h)

let box_volume l w h =
  let floor = fst (List.hd (box_faces l w h)) in
  integral (fun _ -> floor) 0.0 h

(* A cylinder: the same disc at every height; the circumference along the
   axis. *)
let cylinder_volume r h = integral (fun _ -> disc r) 0.0 h
let cylinder_curved r h = integral (fun _ -> circle r) 0.0 h
let cylinder_surface r h = cylinder_curved r h +. (2.0 *. disc r)

(* A cone: the radius of the cross-section falls in a straight line to the
   top. The slant height runs from the top to the rim. The curved surface is
   swept by circles along a line from the top, `along` long, the circle at
   the end of it being the rim. *)
let cone_volume r h = integral (fun z -> disc (r *. (1.0 -. (z /. h)))) 0.0 h
let cone_slant r h = distance (0.0, 0.0, h) (r, 0.0, 0.0)
let swept_cone r along = integral (fun s -> circle (r *. s /. along)) 0.0 along
let cone_curved r h = swept_cone r (cone_slant r h)
let cone_surface r h = cone_curved r h +. disc r

(* The triangular faces of a pyramid of many sides inscribed in the cone. *)
let inscribed_faces ?(sides = 4000) r h =
  let top = (0.0, 0.0, h) in
  let rim i =
    let angle = 2.0 *. pi *. float_of_int i /. float_of_int sides in
    (r *. cos angle, r *. sin angle, 0.0)
  in
  let sum = ref 0.0 in
  for i = 0 to sides - 1 do
    sum := !sum +. triangle top (rim i) (rim (i + 1))
  done;
  !sum

(* A sphere: discs from the bottom to the top, or over the upper half
   alone; bands from one pole to the other. *)
let sphere_slice r z = disc (sqrt ((r *. r) -. (z *. z)))
let sphere_volume r = integral (sphere_slice r) (-.r) r
let half_sphere_volume r = integral (sphere_slice r) 0.0 r
let sphere_surface r = integral (fun t -> circle (r *. sin t) *. r) 0.0 pi

(* A pyramid on a square base of side a with its top h above the centre:
   the corners of the base in order, and the top. *)
let pyramid_corners a h =
  let s = a /. 2.0 in
  ([ (s, s, 0.0); (-.s, s, 0.0); (-.s, -.s, 0.0); (s, -.s, 0.0) ], (0.0, 0.0, h))

let pyramid_base a h =
  match pyramid_corners a h with [ p; q; r; s ], _ -> four_sided p q r s | _ -> assert false

let pyramid_sides a h =
  match pyramid_corners a h with
  | [ p; q; r; s ], top -> triangle top p q +. triangle top q r +. triangle top r s +. triangle top s p
  | _ -> assert false

let pyramid_slant a h =
  match pyramid_corners a h with p :: q :: _, top -> distance top (middle p q) | _ -> assert false

let pyramid_volume a h =
  integral
    (fun z ->
      let side = a *. (1.0 -. (z /. h)) in
      side *. side)
    0.0 h

let pyramid_by_tetrahedra a h =
  match pyramid_corners a h with
  | [ p; q; r; s ], top -> tetrahedron p q r top +. tetrahedron p r s top
  | _ -> assert false

(* A frustum: the radius goes in a straight line from one end to the other. *)
let frustum_volume first last h = integral (fun z -> disc (first +. ((last -. first) *. z /. h))) 0.0 h

(* ---- Reading a question ---------------------------------------------------- *)

let words = Str.quote

let fields count pattern prompt =
  if Str.string_match (Str.regexp pattern) prompt 0 && Str.match_end () = String.length prompt then
    List.init count (fun n -> Str.matched_group (n + 1) prompt)
  else failwith "the wording is not the expected one"

let a_number = "\\([0-9]+\\)"
let radius_or_diameter = "\\(radius\\|diameter\\)"
let exact = words " Give the exact value, with [`\\pi`] written as pi."

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

(* A number printed before a unit in the plural: at least 2. *)
let measure text =
  let n = integer text in
  if n < 2 then failwith (Printf.sprintf "%d is printed before a unit in the plural" n);
  n

let rec gcd a b = if b = 0 then a else gcd b (a mod b)

(* What was generated besides the kinds: each choice the grammar offers. *)
let noted : (string, string list) Hashtbl.t = Hashtbl.create 64

let note topic choice =
  let so_far = Option.value ~default:[] (Hashtbl.find_opt noted topic) in
  if not (List.mem choice so_far) then Hashtbl.replace noted topic (choice :: so_far)

let note_number topic n = note topic (string_of_int n)

(* The radius of a round solid from the number printed, which is the radius
   or the diameter, and the radius a student uses who takes the diameter for
   it. *)
let radius_from given n =
  match given with
  | "radius" -> (float_of_int n, None)
  | "diameter" -> (float_of_int n /. 2.0, Some (float_of_int n))
  | _ -> failwith "neither the radius nor the diameter is given"

(* The radius as it is noted: whole, or a number of halves. *)
let radius_text given n = if given = "diameter" && n mod 2 <> 0 then Printf.sprintf "%d/2" n else string_of_int (if given = "diameter" then n / 2 else n)

(* ---- Price 1 ---------------------------------------------------------------- *)

let box_sentence asked =
  words "A box is [`" ^ a_number ^ words "`] centimetres long, [`" ^ a_number ^ words "`] centimetres wide and [`" ^ a_number
  ^ words "`] centimetres high. " ^ words asked

(* The cubes of side 1 that fill a box with whole sides. *)
let cubes_in l w h =
  let count = ref 0 in
  for _ = 1 to l do
    for _ = 1 to w do
      for _ = 1 to h do
        incr count
      done
    done
  done;
  !count

let examine_box k prompt =
  let asked = if k = "box_volume" then "Find its volume, in cubic centimetres." else "Find its surface area, in square centimetres." in
  match List.map measure (fields 3 (box_sentence asked) prompt) with
  | [ length; width; height ] ->
      let l = float_of_int length and w = float_of_int width and h = float_of_int height in
      note_number (k ^ ": length") length;
      note_number (k ^ ": width") width;
      note_number (k ^ ": height") height;
      if k = "box_volume" then begin
        let volume = box_volume l w h in
        if not (near volume (float_of_int (cubes_in length width height))) then
          failwith (Printf.sprintf "the integral gives %.12g, and %d cubes fill the box" volume (cubes_in length width height));
        (volume, [])
      end
      else (box_surface l w h, [ ("faces_once", box_one_of_each l w h) ])
  | _ -> failwith "three fields were expected"

let examine_box_diagonal prompt =
  let asked = "Find the length, in centimetres, of the diagonal that joins two opposite corners through the inside of the box." in
  match List.map measure (fields 3 (box_sentence asked) prompt) with
  | [ length; width; height ] ->
      let diagonal = distance (0.0, 0.0, 0.0) (float_of_int length, float_of_int width, float_of_int height) in
      ignore (whole "the diagonal of the box" diagonal);
      note "box_diagonal: sides" (Printf.sprintf "%d, %d, %d" length width height);
      (diagonal, [])
  | _ -> failwith "three fields were expected"

let cylinder_sentence asked =
  words "A cylinder has " ^ radius_or_diameter ^ words " [`" ^ a_number ^ words "`] centimetres and height [`" ^ a_number
  ^ words "`] centimetres. Find " ^ words asked ^ exact

let cylinder_measures =
  [ ("cylinder_volume", ("its volume, in cubic centimetres.", cylinder_volume));
    ("cylinder_curved", ("the area of its curved surface, in square centimetres.", cylinder_curved));
    ("cylinder_surface", ("the area of its whole surface, the two ends included, in square centimetres.", cylinder_surface)) ]

let examine_cylinder k prompt =
  let asked, measured = List.assoc k cylinder_measures in
  match fields 3 (cylinder_sentence asked) prompt with
  | [ given; across; tall ] ->
      let across = measure across and tall = measure tall in
      let r, taken = radius_from given across and h = float_of_int tall in
      note (k ^ ": given") given;
      note (k ^ ": radius and height") (Printf.sprintf "%s, %d" (radius_text given across) tall);
      (measured r h, match taken with Some d -> [ ("diameter_for_radius", measured d h) ] | None -> [])
  | _ -> failwith "three fields were expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

let cone_sentence asked =
  words "A cone has radius [`" ^ a_number ^ words "`] centimetres and height [`" ^ a_number ^ words "`] centimetres. Find "
  ^ words asked ^ exact

(* The curved surface of a cone, by circles along the slant and by the faces
   of a pyramid of many sides, which must agree. *)
let cone_curved_twice r h =
  let swept = cone_curved r h and faces = inscribed_faces r h in
  if not (near ~within:1e-6 swept faces) then
    failwith (Printf.sprintf "the circles give %.12g and the pyramid of many sides %.12g" swept faces);
  swept

let examine_cone k prompt =
  let asked =
    match k with
    | "cone_volume" -> "its volume, in cubic centimetres."
    | "cone_curved" -> "the area of its curved surface, in square centimetres."
    | _ -> "the area of its whole surface, the base included, in square centimetres."
  in
  match List.map measure (fields 2 (cone_sentence asked) prompt) with
  | [ radius; tall ] ->
      let r = float_of_int radius and h = float_of_int tall in
      (* the promise: the slant height is whole *)
      ignore (whole "the slant height of the cone" (cone_slant r h));
      note (k ^ ": radius and height") (Printf.sprintf "%d, %d" radius tall);
      (match k with
       | "cone_volume" -> (cone_volume r h, [ ("third_forgotten", cylinder_volume r h) ])
       | "cone_curved" -> (cone_curved_twice r h, [ ("height_for_slant", swept_cone r h) ])
       | _ -> (cone_curved_twice r h +. disc r, [ ("height_for_slant", swept_cone r h +. disc r) ]))
  | _ -> failwith "two fields were expected"

let sphere_sentence asked =
  words "A sphere has " ^ radius_or_diameter ^ words " [`" ^ a_number ^ words "`] centimetres. Find its " ^ words asked ^ exact

let examine_sphere k prompt =
  let asked, measured =
    if k = "sphere_volume" then ("volume, in cubic centimetres.", sphere_volume)
    else ("surface area, in square centimetres.", sphere_surface)
  in
  match fields 2 (sphere_sentence asked) prompt with
  | [ given; across ] ->
      let across = measure across in
      let r, taken = radius_from given across in
      note (k ^ ": given and radius") (Printf.sprintf "%s, %s" given (radius_text given across));
      (measured r, match taken with Some d -> [ ("diameter_for_radius", measured d) ] | None -> [])
  | _ -> failwith "two fields were expected"

let pyramid_sentence asked =
  words "A pyramid stands on a square base of side [`" ^ a_number ^ words "`] centimetres, and its top is [`" ^ a_number
  ^ words "`] centimetres above the centre of the base. Find " ^ words asked

let examine_pyramid k prompt =
  let asked =
    match k with
    | "pyramid_volume" -> "its volume, in cubic centimetres."
    | "pyramid_sides" -> "the area of its four triangular faces together, in square centimetres."
    | _ -> "the area of its whole surface, the base included, in square centimetres."
  in
  match List.map measure (fields 2 (pyramid_sentence asked) prompt) with
  | [ side; tall ] ->
      let a = float_of_int side and h = float_of_int tall in
      (* the promise: the slant height is whole *)
      ignore (whole "the slant height of the pyramid" (pyramid_slant a h));
      note (k ^ ": side and height") (Printf.sprintf "%d, %d" side tall);
      let base = pyramid_base a h in
      (* a face whose height is taken to be the height of the pyramid *)
      let flat_faces = 4.0 *. (a *. h /. 2.0) in
      (match k with
       | "pyramid_volume" ->
           let volume = pyramid_volume a h and pieces = pyramid_by_tetrahedra a h in
           if not (near volume pieces) then
             failwith (Printf.sprintf "the integral gives %.12g and the tetrahedra %.12g" volume pieces);
           (volume, [ ("third_forgotten", integral (fun _ -> base) 0.0 h) ])
       | "pyramid_sides" -> (pyramid_sides a h, [ ("height_for_slant", flat_faces) ])
       | _ -> (base +. pyramid_sides a h, [ ("height_for_slant", base +. flat_faces) ]))
  | _ -> failwith "two fields were expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

let similar_sentence volume =
  let what, power = if volume then ("volume", "cubic") else ("surface area", "square") in
  words "Two solids have the same shape. One is [`" ^ a_number ^ words "`] centimetres high and the other [`" ^ a_number
  ^ words ("`] centimetres high. The smaller has a " ^ what ^ " of [`")
  ^ a_number
  ^ words ("`] " ^ power ^ " centimetres. Find the " ^ what ^ " of the larger, in " ^ power ^ " centimetres.")

(* How many times the volume, or the surface, of a solid a solid of the same
   shape has that is `high` high where the first is `low` high: measured on
   two cones whose radius is half their height and on two boxes twice as
   long and a third as wide as they are high, which must agree. *)
let ratio_of_similar ~volume low high =
  let cone h = if volume then cone_volume (h /. 2.0) h else cone_surface (h /. 2.0) h in
  let box h = if volume then box_volume (2.0 *. h) (h /. 3.0) h else box_surface (2.0 *. h) (h /. 3.0) h in
  let by_cones = cone high /. cone low and by_boxes = box high /. box low in
  if not (near by_cones by_boxes) then
    failwith (Printf.sprintf "the cones are as 1 to %.12g and the boxes as 1 to %.12g" by_cones by_boxes);
  by_cones

(* As the grammar stands, the value given for the smaller solid may be 1,
   printed before a unit in the plural ("a volume of 1 cubic centimetres").
   Once the grammar turns that away, set this to false: the value is then
   held to be at least 2 like every other number printed, and the choice of
   1 is no longer expected. *)
let similar_value_may_be_one = false

let examine_similar k prompt =
  let volume = k = "similar_volume" in
  match fields 3 (similar_sentence volume) prompt with
  | [ low; high; given ] ->
      let low = measure low and high = measure high in
      let given = if similar_value_may_be_one then integer given else measure given in
      if not (low < high) then failwith "the solid named first is not the smaller";
      let ratio = ratio_of_similar ~volume (float_of_int low) (float_of_int high) in
      (* the promise: the value given is a multiple of the power of the
         smaller height in lowest terms *)
      let p = low / gcd low high in
      let power = if volume then p * p * p else p * p in
      if given mod power <> 0 then failwith "the value given is not a multiple of the power of the smaller height in lowest terms";
      note (k ^ ": heights") (Printf.sprintf "%d, %d" low high);
      note (k ^ ": smaller height in lowest terms and multiple") (Printf.sprintf "%d, %d" p (given / power));
      ( float_of_int given *. ratio,
        [ ("scale_not_raised", float_of_int given *. (float_of_int high /. float_of_int low)) ] )
  | _ -> failwith "three fields were expected"

let frustum_sentence =
  words "A frustum of a cone, the part of a cone between its base and a cut parallel to the base, has end radii [`" ^ a_number
  ^ words "`] and [`" ^ a_number ^ words "`] centimetres and height [`" ^ a_number
  ^ words "`] centimetres. Find its volume, in cubic centimetres." ^ exact

(* The volume of a frustum and that of the cylinder of the mean radius. *)
let frustum_values large small h = (frustum_volume large small h, cylinder_volume ((large +. small) /. 2.0) h)

let examine_frustum prompt =
  match List.map measure (fields 3 frustum_sentence prompt) with
  | [ large; small; tall ] ->
      if not (large > small) then failwith "the radius of the base is not the larger";
      note "frustum: radii and height" (Printf.sprintf "%d, %d, %d" large small tall);
      let volume, cylinder = frustum_values (float_of_int large) (float_of_int small) (float_of_int tall) in
      (volume, [ ("mean_radius", cylinder) ])
  | _ -> failwith "three fields were expected"

let silo_sentence =
  words "A silo is a cylinder of radius [`" ^ a_number ^ words "`] metres and height [`" ^ a_number
  ^ words "`] metres with half a sphere of the same radius on top. Find its volume, in cubic metres." ^ exact

(* The silo cut level: the disc of the cylinder up to h, and above it the
   disc of the sphere whose centre is on the top of the cylinder. *)
let silo_volume r h = integral (fun _ -> disc r) 0.0 h +. integral (fun z -> sphere_slice r (z -. h)) h (h +. r)

let examine_silo prompt =
  match List.map measure (fields 2 silo_sentence prompt) with
  | [ radius; tall ] ->
      let r = float_of_int radius and h = float_of_int tall in
      note "silo: radius and height" (Printf.sprintf "%d, %d" radius tall);
      let volume = silo_volume r h in
      if not (near volume (cylinder_volume r h +. half_sphere_volume r)) then failwith "the silo is not its cylinder and its half sphere";
      (volume, [ ("whole_sphere", cylinder_volume r h +. sphere_volume r) ])
  | _ -> failwith "two fields were expected"

let recast_sentence =
  words "A metal sphere of " ^ radius_or_diameter ^ words " [`" ^ a_number
  ^ words "`] centimetres is melted down and cast into a cylinder of radius [`" ^ a_number
  ^ words "`] centimetres, with no metal lost. Find the height of the cylinder, in centimetres."

(* The height of the cylinder of radius r that holds what a sphere of the
   radius `ball` holds. *)
let recast_height ball r =
  let metal = sphere_volume ball in
  let height = metal /. disc r in
  if not (near (cylinder_volume r height) metal) then failwith "the cylinder does not hold the metal of the sphere";
  height

let examine_recast prompt =
  match fields 3 recast_sentence prompt with
  | [ given; across; radius ] ->
      let across = measure across and radius = measure radius in
      let ball, taken = radius_from given across and r = float_of_int radius in
      note "recast: given and sphere" (Printf.sprintf "%s, %s" given (radius_text given across));
      note "recast: sphere and cylinder" (Printf.sprintf "%s, %d" (radius_text given across) radius);
      (recast_height ball r, match taken with Some d -> [ ("diameter_for_radius", recast_height d r) ] | None -> [])
  | _ -> failwith "three fields were expected"

(* The right answer of a question and the answer of each mistake that
   changes its working, found again from the prompt. A prompt met before is
   not measured again. *)
let measured : (string, (float * (string * float) list, string) result) Hashtbl.t = Hashtbl.create 1024

let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  let found =
    match Hashtbl.find_opt measured prompt with
    | Some found -> found
    | None ->
        let found =
          match
            match kind q with
            | ("box_volume" | "box_surface") as k -> examine_box k prompt
            | "box_diagonal" -> examine_box_diagonal prompt
            | ("cylinder_volume" | "cylinder_curved" | "cylinder_surface") as k -> examine_cylinder k prompt
            | ("cone_volume" | "cone_curved" | "cone_surface") as k -> examine_cone k prompt
            | ("sphere_volume" | "sphere_surface") as k -> examine_sphere k prompt
            | ("pyramid_volume" | "pyramid_sides" | "pyramid_surface") as k -> examine_pyramid k prompt
            | ("similar_volume" | "similar_surface") as k -> examine_similar k prompt
            | "frustum" -> examine_frustum prompt
            | "silo" -> examine_silo prompt
            | "recast" -> examine_recast prompt
            | k -> failwith ("unknown kind " ^ k)
          with
          | result -> Ok result
          | exception Failure m -> Error m
          | exception Not_found -> Error "a kind that is not measured"
        in
        Hashtbl.replace measured prompt found;
        found
  in
  match found with Ok result -> result | Error m -> failwith m

(* ---- The engine's answer ------------------------------------------------------ *)

module F = Rhema_formula

(* How an answer is written: a whole number, a fraction that is not one, or
   a `plain` formula that is one positive fraction times pi. *)
type written = Whole_number | Broken_number | Times_pi of Rhema_number.t

(* What a value is worth, and how it is written. A multiple of pi is worth
   what the engine's own evaluation of the formula says, which must be the
   fraction read from it times the pi of this file. *)
let reading = function
  | Rhema_engine.Plain (Rhema_engine.Formula (F.Multiply (F.Constant c, F.Pi) as f))
    when Rhema_number.compare c Rhema_number.zero > 0 && not (Rhema_number.equal c (Rhema_number.of_int 1)) ->
      let worth = F.evaluate_with (fun _ -> None) f in
      if not (near worth (Rhema_number.to_float c *. pi)) then failwith "the formula does not come to the multiple of pi read from it";
      (worth, Times_pi c)
  | Rhema_engine.Plain (Rhema_engine.Formula _) | Rhema_engine.Formula _ -> failwith "a formula that is not a plain fraction times pi"
  | Rhema_engine.Num n -> (Rhema_number.to_float n, if Rhema_number.is_integer n then Whole_number else Broken_number)
  | Rhema_engine.Plain (Rhema_engine.Num _) -> failwith "a number that is a plain answer"
  | other -> failwith ("an answer of an unexpected type: " ^ Rhema_engine.describe_value other)

let show (worth, written) =
  match written with
  | Times_pi c -> Printf.sprintf "%s pi (%.12g)" (Rhema_number.to_string c) worth
  | Whole_number | Broken_number -> Printf.sprintf "%.12g" worth

(* Whether WeBWorK, which grades to one part in a thousand, tells a mistaken
   answer from the right one: it is more than 1% away. A right answer that
   is a whole number, not a formula, is graded more tightly by the engine
   (no other whole number passes), so there a different number is enough,
   more than 0.2% away below 1000. *)
let told_apart ~whole right slip =
  if whole then slip <> right && (Float.abs right >= 1000.0 || Float.abs (slip -. right) > 0.002 *. Float.abs right)
  else Float.abs (slip -. right) > 0.01 *. Float.abs right

(* ---- The working of this file, tried on examples --------------------------- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  (* pi and the integral *)
  expect "pi to twelve places" (near ~within:1e-12 pi 3.141592653589793);
  expect "pi is four times the angle whose tangent is 1" (near ~within:1e-12 pi (4.0 *. atan 1.0));
  expect "the integral of x^2 from 0 to 3" (near (integral (fun x -> x *. x) 0.0 3.0) 9.0);
  expect "the integral of x^7 from 0 to 2" (near (integral (fun x -> x ** 7.0) 0.0 2.0) 32.0);
  expect "the integral of 1 / x from 1 to e" (near (integral (fun x -> 1.0 /. x) 1.0 (exp 1.0)) 1.0);
  (* flat figures and lengths *)
  expect "the triangle with sides 3, 4 and 5" (near (triangle (0.0, 0.0, 0.0) (3.0, 0.0, 0.0) (0.0, 4.0, 0.0)) 6.0);
  expect "a rectangle in space" (near (four_sided (0.0, 0.0, 1.0) (3.0, 0.0, 1.0) (3.0, 0.0, 6.0) (0.0, 0.0, 6.0)) 15.0);
  expect "the distance from (1, 2, 3) to (3, 5, 9)" (near (distance (1.0, 2.0, 3.0) (3.0, 5.0, 9.0)) 7.0);
  expect "a tetrahedron on three edges of a cube" (near (tetrahedron (0.0, 0.0, 0.0) (1.0, 0.0, 0.0) (0.0, 1.0, 0.0) (0.0, 0.0, 1.0)) (1.0 /. 6.0));
  expect "7 is whole" (whole "7" 7.0000000000001 = 7);
  expect "the root of 2 is not whole" (refused (fun () -> whole "the root of 2" (sqrt 2.0)));
  (* the disc as a polygon of many sides, cut into triangles from its centre *)
  let polygon sides r =
    let corner i =
      let angle = 2.0 *. pi *. float_of_int i /. float_of_int sides in
      (r *. cos angle, r *. sin angle, 0.0)
    in
    let area = ref 0.0 and round = ref 0.0 in
    for i = 0 to sides - 1 do
      area := !area +. triangle (0.0, 0.0, 0.0) (corner i) (corner (i + 1));
      round := !round +. distance (corner i) (corner (i + 1))
    done;
    (!area, !round)
  in
  let area, round = polygon 20000 3.0 in
  expect "a disc is a polygon of many sides" (near ~within:1e-6 (disc 3.0) area);
  expect "a circle is a polygon of many sides" (near ~within:1e-6 (circle 3.0) round);
  (* solids whose measures are in the tables, to ten figures *)
  let table = near ~within:1e-9 in
  expect "the cube of side 2" (near (box_volume 2.0 2.0 2.0) 8.0 && near (box_surface 2.0 2.0 2.0) 24.0);
  expect "a box of 2 by 3 by 4" (near (box_volume 2.0 3.0 4.0) 24.0 && near (box_surface 2.0 3.0 4.0) 52.0 && cubes_in 2 3 4 = 24);
  expect "one of each pair of faces of a box of 2 by 3 by 4" (near (box_one_of_each 2.0 3.0 4.0) 26.0);
  expect "the sphere of radius 1" (table (sphere_volume 1.0) 4.188790204786391 && table (sphere_surface 1.0) 12.56637061435917);
  expect "the sphere of radius 3" (table (sphere_volume 3.0) 113.0973355292326 && table (sphere_surface 3.0) 113.0973355292326);
  expect "half the sphere of radius 3" (table (half_sphere_volume 3.0) 56.54866776461628);
  expect "the cylinder of radius 2 and height 5"
    (table (cylinder_volume 2.0 5.0) 62.83185307179586 && table (cylinder_curved 2.0 5.0) 62.83185307179586
    && table (cylinder_surface 2.0 5.0) 87.96459430051421);
  expect "the cone of radius 3 and height 4"
    (table (cone_volume 3.0 4.0) 37.69911184307752 && near (cone_slant 3.0 4.0) 5.0 && table (cone_curved 3.0 4.0) 47.12388980384690
    && table (cone_surface 3.0 4.0) 75.39822368615503);
  expect "the cone as a pyramid of many sides" (near ~within:1e-6 (inscribed_faces 3.0 4.0) 47.12388980384690);
  expect "a pyramid of few sides is not the cone" (refused (fun () -> if not (near ~within:1e-6 (inscribed_faces ~sides:40 3.0 4.0) (cone_curved 3.0 4.0)) then failwith "apart"));
  expect "the pyramid of side 6 and height 4"
    (near (pyramid_volume 6.0 4.0) 48.0 && near (pyramid_by_tetrahedra 6.0 4.0) 48.0 && near (pyramid_slant 6.0 4.0) 5.0
    && near (pyramid_sides 6.0 4.0) 60.0 && near (pyramid_base 6.0 4.0) 36.0);
  expect "the frustum of radii 4 and 1 and height 3" (table (frustum_volume 4.0 1.0 3.0) 65.97344572538566);
  expect "a frustum either way up" (near (frustum_volume 4.0 1.0 3.0) (frustum_volume 1.0 4.0 3.0));
  expect "a frustum with equal ends is a cylinder" (near (frustum_volume 2.0 2.0 5.0) (cylinder_volume 2.0 5.0));
  expect "a frustum that comes to a point is a cone" (near (frustum_volume 3.0 0.0 4.0) (cone_volume 3.0 4.0));
  expect "the silo of radius 3 and height 5" (table (silo_volume 3.0 5.0) 197.9203371761570);
  expect "a sphere of radius 3 as a cylinder of radius 3" (near (recast_height 3.0 3.0) 4.0);
  expect "solids twice as high" (near (ratio_of_similar ~volume:true 3.0 6.0) 8.0 && near (ratio_of_similar ~volume:false 3.0 6.0) 4.0);
  (* the reading of a prompt *)
  expect "a number is read" (integer "12" = 12 && measure "2" = 2);
  List.iter (fun text -> expect ("this number should be refused: " ^ text) (refused (fun () -> measure text))) [ "1"; "0"; "02"; "+3"; ""; "2.0" ];
  expect "a radius is read" (radius_from "radius" 4 = (4.0, None) && radius_from "diameter" 4 = (2.0, Some 4.0));
  expect "a radius is noted" (radius_text "radius" 4 = "4" && radius_text "diameter" 4 = "2" && radius_text "diameter" 5 = "5/2");
  (* answers as they are written *)
  let fraction n d = F.Constant (Rhema_number.make n d) in
  let plain f = Rhema_engine.Plain (Rhema_engine.Formula f) in
  (match reading (plain (F.Multiply (fraction 3 5, F.Pi))) with
   | worth, Times_pi c -> expect "3/5 pi is read" (near worth 1.884955592153876 && Rhema_number.equal c (Rhema_number.make 3 5))
   | _ -> expect "3/5 pi is a multiple of pi" false);
  expect "numbers are read"
    (reading (Rhema_engine.Num (Rhema_number.make 6 2)) = (3.0, Whole_number)
    && reading (Rhema_engine.Num (Rhema_number.make 7 2)) = (3.5, Broken_number));
  List.iter
    (fun (name, value) -> expect (name ^ " is refused") (refused (fun () -> reading value)))
    [ ("3 pi / 5", plain (F.Divide (F.Multiply (fraction 3 1, F.Pi), fraction 5 1))); ("1 pi", plain (F.Multiply (fraction 1 1, F.Pi)));
      ("pi alone", plain F.Pi); ("-2 pi", plain (F.Multiply (fraction (-2) 1, F.Pi))); ("pi 3", plain (F.Multiply (F.Pi, fraction 3 1)));
      ("a number that is plain", Rhema_engine.Plain (Rhema_engine.Num (Rhema_number.of_int 3)));
      ("a formula that is not plain", Rhema_engine.Formula (F.Multiply (fraction 3 1, F.Pi))); ("a text", Rhema_engine.Text "3") ];
  (* the telling apart *)
  expect "441 is told from 440" (told_apart ~whole:true 440.0 441.0);
  expect "501 is not told from 500 below 1000" (not (told_apart ~whole:true 500.0 501.0));
  expect "1001 is told from 1000" (told_apart ~whole:true 1000.0 1001.0);
  expect "a number is not told from itself" (not (told_apart ~whole:true 1200.0 1200.0));
  expect "1% is not enough" (not (told_apart ~whole:false 200.0 202.0) && told_apart ~whole:false 200.0 202.1)

(* ---- The questions ----------------------------------------------------------- *)

let questions_at_each_budget = 6000
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ("faces_once", "counts each of the three kinds of face of a box once, where there are two of each");
    ("diameter_for_radius", "uses the diameter where the radius belongs");
    ("third_forgotten", "leaves out the 1/3 in the volume of a cone or a pyramid");
    ("height_for_slant", "uses the height where the slant height belongs");
    ("scale_not_raised", "multiplies by the ratio of the lengths itself, where its square belongs for a surface and its cube for a volume");
    ("mean_radius", "takes the frustum for a cylinder whose radius is the mean of the two radii");
    ("whole_sphere", "adds the volume of a whole sphere, where half a sphere is there") ]

(* The kinds, their prices, their mistakes in order, and the type of their
   answers: a whole number, a whole number or a fraction, or a multiple of
   pi. *)
type shape = Whole | Any_number | Pi_multiple

let kinds =
  [ ("box_volume", 1, [], Whole); ("box_surface", 1, [ "faces_once" ], Whole); ("box_diagonal", 1, [], Whole);
    ("cylinder_volume", 1, [ "diameter_for_radius" ], Pi_multiple); ("cylinder_curved", 1, [ "diameter_for_radius" ], Pi_multiple);
    ("cylinder_surface", 1, [ "diameter_for_radius" ], Pi_multiple); ("cone_volume", 2, [ "third_forgotten" ], Pi_multiple);
    ("cone_curved", 2, [ "height_for_slant" ], Pi_multiple); ("cone_surface", 2, [ "height_for_slant" ], Pi_multiple);
    ("sphere_volume", 2, [ "diameter_for_radius" ], Pi_multiple); ("sphere_surface", 2, [ "diameter_for_radius" ], Pi_multiple);
    ("pyramid_volume", 2, [ "third_forgotten" ], Whole); ("pyramid_sides", 2, [ "height_for_slant" ], Whole);
    ("pyramid_surface", 2, [ "height_for_slant" ], Whole); ("similar_volume", 3, [ "scale_not_raised" ], Whole);
    ("similar_surface", 3, [ "scale_not_raised" ], Whole); ("frustum", 3, [ "mean_radius" ], Pi_multiple);
    ("silo", 3, [ "whole_sphere" ], Pi_multiple); ("recast", 3, [ "diameter_for_radius" ], Any_number) ]

(* The forms that print the radius in some questions and the diameter in the
   others: their mistake is made where the diameter is printed alone. *)
let either_given = [ "cylinder_volume"; "cylinder_curved"; "cylinder_surface"; "sphere_volume"; "sphere_surface"; "recast" ]

let of_shape shape written =
  match (shape, written) with
  | Whole, Whole_number | Any_number, (Whole_number | Broken_number) | Pi_multiple, Times_pi _ -> true
  | _ -> false

(* A mistaken answer is of the family of the right one: a number of any
   kind for a number, a multiple of pi for a multiple of pi. *)
let of_family shape written =
  match shape with Whole | Any_number -> of_shape Any_number written | Pi_multiple -> of_shape Pi_multiple written

(* How often each mistake was listed with each kind, and how often each kind
   came without a mistake. *)
let listed : (string * string, unit) Hashtbl.t = Hashtbl.create 32

let examine k p (q : Rhema_engine.question) =
  let _, _, declared, shape = List.find (fun (name, _, _, _) -> name = k) kinds in
  match q.Rhema_engine.answers with
  | [] | _ :: _ :: _ -> fail (Printf.sprintf "%s: one answer was expected for %S" k p)
  | [ answer ] -> (
      match reading answer with
      | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
      | (got, written) as read -> (
          if not (of_shape shape written) then fail (Printf.sprintf "%s: the answer %s is not of the type expected, for %S" k (show read) p);
          let whole = written = Whole_number in
          (match written with
           | Times_pi c ->
               if Rhema_number.compare c (Rhema_number.of_int 300) > 0 then
                 fail (Printf.sprintf "%s: the answer %s is more than 300 pi, for %S" k (show read) p);
               if got >= 1000.0 then fail (Printf.sprintf "%s: the answer %s is worth 1000 or more, for %S" k (show read) p);
               if c.Rhema_number.numerator >= 1000 then
                 fail (Printf.sprintf "%s: the answer %s has a numerator of 1000 or more, for %S" k (show read) p)
           | Whole_number | Broken_number -> ());
          if not (got > 0.0) then fail (Printf.sprintf "%s: the answer %s is not a positive number, for %S" k (show read) p);
          match expected q with
          | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
          | want, slips ->
              if not (near got want) then fail (Printf.sprintf "%s: answer %s, worked out %.12g, for %S" k (show read) want p);
              let due = List.map fst slips in
              if not (due = declared || (due = [] && List.mem k either_given)) then
                fail (Printf.sprintf "%s: the mistakes worked out are not those declared" k);
              if due = [] then Hashtbl.replace listed (k, "") ();
              List.iter
                (fun (name, slip) ->
                  if not (told_apart ~whole want slip) then
                    fail (Printf.sprintf "%s: %s, worked out %.12g, is too near the answer %.12g, for %S" k name slip want p))
                slips;
              let made = q.Rhema_engine.mistakes in
              let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) made in
              if names <> due then
                fail
                  (Printf.sprintf "%s: the mistakes listed are [%s], not [%s], for %S" k (String.concat ", " names)
                     (String.concat ", " due) p);
              List.iter
                (fun (m : Rhema_engine.mistaken) ->
                  Hashtbl.replace listed (k, m.mistake) ();
                  (match List.assoc_opt m.mistake said with
                   | Some words ->
                       if m.description <> words then
                         fail (Printf.sprintf "%s is described as %S, not %S" m.mistake m.description words)
                   | None -> fail ("a mistake the header does not name: " ^ m.mistake));
                  match m.mistaken_answers with
                  | Some [ value ] -> (
                      match reading value with
                      | exception Failure message -> fail (Printf.sprintf "%s: %s: %s, for %S" k m.mistake message p)
                      | (given, given_written) as given_read -> (
                          if not (of_family shape given_written) then
                            fail
                              (Printf.sprintf "%s: %s gives %s, which is not of the answer's type, for %S" k m.mistake (show given_read) p);
                          if not (told_apart ~whole got given) then
                            fail
                              (Printf.sprintf "%s: %s gives %s, too near the answer %s, for %S" k m.mistake (show given_read) (show read) p);
                          match List.assoc_opt m.mistake slips with
                          | Some slip when not (near given slip) ->
                              fail (Printf.sprintf "%s: %s gives %s, worked out %.12g, for %S" k m.mistake (show given_read) slip p)
                          | _ -> ()))
                  | _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                made))

let () =
  trials ();
  let base = load_file "solid_geometry.rhm" in
  let seen = Hashtbl.create 32 and generated = Hashtbl.create 4 in
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at_each_budget - 1 do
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
          match List.find_opt (fun (name, _, _, _) -> name = k) kinds with
          | None -> fail ("a kind the header does not list: " ^ k)
          | Some (_, price, _, _) ->
              if price <> cost then fail (Printf.sprintf "%s at cost %d" k cost) else examine k p q)
    done
  done;
  for cost = 1 to 3 do
    let count = Option.value ~default:0 (Hashtbl.find_opt generated cost) in
    if count < questions_at_each_budget / 2 then fail (Printf.sprintf "only %d questions at cost %d" count cost)
  done;
  List.iter (fun (k, _, _, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) kinds;
  (* Each mistake of each form was listed, and each form that prints the
     radius or the diameter came without its mistake too. *)
  List.iter
    (fun (k, _, declared, _) ->
      List.iter (fun name -> if not (Hashtbl.mem listed (k, name)) then fail (Printf.sprintf "%s: %s was never listed" k name)) declared;
      if (declared = [] || List.mem k either_given) <> Hashtbl.mem listed (k, "") then
        fail (Printf.sprintf "%s: questions without a mistake are not where they are expected" k))
    kinds;
  List.iter
    (fun (name, _) ->
      if not (List.exists (fun (_, _, declared, _) -> List.mem name declared) kinds) then fail ("a mistake no form makes: " ^ name))
    said;
  (* Every choice the grammar offers is taken at least once, and no other. *)
  let ints first last = List.init (last - first + 1) (fun n -> first + n) in
  let range first last = List.map string_of_int (ints first last) in
  let pairs us vs = List.concat_map (fun u -> List.map (fun v -> (u, v)) vs) us in
  let cap = (300.0 *. pi) +. 1e-6 in
  let two (u, v) = Printf.sprintf "%d, %d" u v in
  let boxes = List.concat_map (fun k -> [ (k ^ ": length", range 2 9); (k ^ ": width", range 2 9); (k ^ ": height", range 2 9) ]) [ "box_volume"; "box_surface" ] in
  (* The boxes with a whole diagonal: six of them, once or twice over, when
     the shortest side is at least 2; the longest side is named first. *)
  let diagonals =
    List.filter_map
      (fun ((a, b, c), times) -> if a * times >= 2 then Some (Printf.sprintf "%d, %d, %d" (c * times) (b * times) (a * times)) else None)
      (pairs [ (1, 2, 2); (2, 3, 6); (1, 4, 8); (4, 4, 7); (2, 6, 9); (3, 4, 12) ] [ 1; 2 ])
  in
  (* The cylinders: radius 2 to 6 and height 2 to 9, when what is asked for,
     measured here, is at most 300 pi. *)
  let cylinders =
    List.concat_map
      (fun (k, (_, measured)) ->
        [ (k ^ ": given", [ "radius"; "diameter" ]);
          ( k ^ ": radius and height",
            List.filter_map
              (fun (r, h) -> if measured (float_of_int r) (float_of_int h) <= cap then Some (two (r, h)) else None)
              (pairs (ints 2 6) (ints 2 9)) ) ])
      cylinder_measures
  in
  (* The right triangles with whole sides: 3-4-5, 5-12-13 and 8-15-17, once
     or twice over, when the longer of the two short sides is at most 16,
     with the short sides in either order. *)
  let triangles =
    List.concat_map
      (fun ((a, b), times) -> if b * times <= 16 then [ (a * times, b * times); (b * times, a * times) ] else [])
      (pairs [ (3, 4); (5, 12); (8, 15) ] [ 1; 2 ])
  in
  let cones =
    List.map
      (fun (k, measured) ->
        ( k ^ ": radius and height",
          List.filter_map (fun (r, h) -> if measured (float_of_int r) (float_of_int h) <= cap then Some (two (r, h)) else None) triangles ))
      [ ("cone_volume", cone_volume); ("cone_curved", cone_curved); ("cone_surface", cone_surface) ]
  in
  let spheres =
    List.map
      (fun k -> (k ^ ": given and radius", List.concat_map (fun r -> [ Printf.sprintf "radius, %d" r; Printf.sprintf "diameter, %d" r ]) (ints 2 6)))
      [ "sphere_volume"; "sphere_surface" ]
  in
  (* The pyramids: half the side and the height are the short sides of one
     of the triangles. *)
  let pyramids =
    List.map
      (fun k -> (k ^ ": side and height", List.map (fun (m, h) -> two (2 * m, h)) triangles))
      [ "pyramid_volume"; "pyramid_sides"; "pyramid_surface" ]
  in
  (* The similar solids: heights p u and q u with p from 1 to 4 below q from
     2 to 5, sharing no factor, and u from 2 to 6; the value given is 1 to 6
     times the power of p (see similar_value_may_be_one for the value 1). *)
  let similar =
    List.concat_map
      (fun k ->
        [ ( k ^ ": heights",
            List.concat_map
              (fun (p, q) -> if p < q && gcd p q = 1 then List.map (fun u -> two (p * u, q * u)) (ints 2 6) else [])
              (pairs (ints 1 4) (ints 2 5)) );
          ( k ^ ": smaller height in lowest terms and multiple",
            List.filter_map (fun (p, m) -> if (p, m) = (1, 1) && not similar_value_may_be_one then None else Some (two (p, m))) (pairs (ints 1 4) (ints 1 6)) ) ])
      [ "similar_volume"; "similar_surface" ]
  in
  (* The frustums: a smaller radius of 2 to 5, a larger one 1 to 4 more, and
     a height of 2 to 9, when the volume, measured here, is at most 300 pi
     and the cylinder of the mean radius is more than 1% away from it. *)
  let frustums =
    List.concat_map
      (fun (small, more) ->
        List.filter_map
          (fun h ->
            let volume, cylinder = frustum_values (float_of_int (small + more)) (float_of_int small) (float_of_int h) in
            if volume <= cap && told_apart ~whole:false volume cylinder then Some (Printf.sprintf "%d, %d, %d" (small + more) small h) else None)
          (ints 2 9))
      (pairs (ints 2 5) (ints 1 4))
  in
  let silos =
    List.filter_map (fun (r, h) -> if silo_volume (float_of_int r) (float_of_int h) <= cap then Some (two (r, h)) else None) (pairs (ints 2 5) (ints 2 9))
  in
  let choices =
    boxes @ cylinders @ cones @ spheres @ pyramids @ similar
    @ [ ("box_diagonal: sides", diagonals); ("frustum: radii and height", frustums); ("silo: radius and height", silos);
        ("recast: given and sphere", List.concat_map (fun r -> [ Printf.sprintf "radius, %d" r; Printf.sprintf "diameter, %d" r ]) (ints 2 6));
        ("recast: sphere and cylinder", List.map two (pairs (ints 2 6) (ints 2 6))) ]
  in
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
        match List.find_opt (fun (name, _, _, _) -> name = kind q) kinds with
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
  if !failures = 0 then print_endline "Rhema solid_geometry tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d solid_geometry test(s) failed." !failures);
    exit 1
  end
