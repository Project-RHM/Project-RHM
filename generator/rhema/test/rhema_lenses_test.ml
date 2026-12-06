(* Independent checks for lenses.rhm. Nothing here uses the grammar's
   formulas, and in particular not the lens formula 1 / u + 1 / v = 1 / f.
   Every question is matched against the whole sentence of its form, each
   number in the sentence is read from its place, and the answer is found
   again by tracing rays on paper, in exact fractions. The axis of the lens
   is the x axis, light travels from left to right, and a ray is a straight
   line: a point and a slope. What a lens is, is said by its focus alone:

   - a ray through the centre of a thin lens goes straight on;
   - a ray that arrives parallel to the axis leaves through the far focus;
   - a ray that arrives through the near focus leaves parallel to the axis.

   The image of a point off the axis is where the first two meet, the third
   must pass through the same point, and the distance and the height of the
   image are read off that point. An object point of another height must
   give the same distance and the same magnification. Where several lenses
   stand one behind the other (or in one place) the rays are carried from
   lens to lens: a thin lens turns every ray that meets it at the height y
   by the slope y / f towards the axis, which is what the three rays above
   say (a diverging lens turns it away from the axis); this rule is tried
   against the three rays first. A concave mirror is said by its centre of
   curvature: in the paraxial sense a ray that meets the mirror at a height
   y is turned over about the normal there, the line to the centre, so the
   ray through the centre comes back on itself and the ray parallel to the
   axis comes back through a point half way to the centre; both are checked
   on every question, and the image is where the reflected rays meet. The
   engine's answer must be the very fraction found. Form by form:

   - image_distance: the image of a point of the object is drawn by the
     three rays, for two heights of the point; it is real and stands on its
     head. The mistake distances_subtracted gives the object's distance
     less the focal length, reciprocals_added turns over the sum of the two
     reciprocals, and not_inverted gives the difference of the reciprocals
     as it stands. The promises: the object is beyond the focus; an object
     whose distance beyond the focus is within 1% of the distance of the
     image is not asked (four pairs of numbers, found here by tracing all of
     them), and every pair that is between 1% and 5% away is asked; nor is
     an object at twice the focal length, whose image is as far from the
     lens as the object itself.
   - focal_length: the central ray from a point of the object fixes the
     image point on the screen; the ray that arrives parallel to the axis
     must go from the lens to that point, and where it crosses the axis is
     the focus. A lens of that focal length is then seen to put the image on
     the screen, and a slightly weaker or stronger one to put it behind or
     before the screen, so the lens is the only one. The mistakes give the
     sum of the two reciprocals as it stands, the sum of the two distances,
     and their mean. The promise: the two distances are different.
   - lens_power, focal_from_power: centimetres are changed into metres by
     dividing by the hundred centimetres of a metre, and the power is 1 over
     the metres; the other way round the metres are 1 over the power and are
     changed back. What is found is put through the other conversion and
     must give the printed number. The mistake centimetres_kept leaves the
     change out. The promises: the printed number is one of eight, and the
     answer is never the printed number.
   - image_height: the image of the top of the object is drawn; its depth
     below the axis is the height. The mistake ratio_inverted multiplies
     the height by the object's distance over the image's distance (the
     ratio the right way up is the image's over the object's), and
     focal_ratio by the focal length over the object's distance. The
     promises: the object is beyond the focus, and never at twice the focal
     length, where the image would be of the printed height.
   - lenses_in_contact: a ray parallel to the axis is carried through the
     two lenses in one place, and where it then crosses the axis is the
     focus of the two together (the same for two heights). The mistake
     not_inverted gives the sum of the reciprocals as it stands (their
     difference with a diverging lens), focal_lengths_added the sum of the
     two focal lengths, listed where both lenses converge and nowhere else,
     and sign_ignored carries the ray through two converging lenses, listed
     where the second lens diverges and nowhere else. The promises: the two
     focal lengths are different, and the diverging lens is the weaker (its
     focal length the longer), so that the two together still converge.
   - mirror_image: the ray parallel to the axis and the ray to the vertex
     are reflected and meet in the image; the ray through the centre of
     curvature, where there is one, comes back on itself through the same
     point. The mistake distances_subtracted gives the object's distance
     less half the radius, and radius_as_focal reflects the rays in a mirror
     whose focus is where this mirror's centre is (a mirror of twice the
     radius); it is listed exactly where that still gives an image in front
     of the mirror, which is where the object is beyond the centre. The
     promises are those of the first form: the object is never at the
     centre, where its image is, and so the mistaken mirror always gives an
     image, in front of it or behind it.
   - object_for_size: the ray that arrives parallel leaves through the
     focus, and the image point is where it is the stated number of times as
     far below the axis as it was above; the central ray through that point
     is followed back to the height of the object, which is where the object
     stands. That object is then seen to give this image, the image is seen
     to shrink steadily as the object moves away, and to be larger a little
     nearer and smaller a little further, so there is one place. The mistake
     image_distance_given gives the distance of the image point, and
     same_side_assumed does the construction with an upright image, which
     is listed exactly where that image is on the object's side of the lens:
     where the image is to be larger than the object.
   - nearer_place: the lens is tried at every half centimetre between the
     object and the screen (beyond its focal length from the object), the
     image is drawn each time, and the places where it falls on the screen
     are kept; between two neighbouring places it must not pass the screen
     unseen. There are to be exactly two places, as far from the two ends,
     and the answer is the smaller. The mistakes give the printed focal
     length and half the printed distance. The promise: the twelve pairs of
     a distance and a focal length.
   - two_lenses: three rays from a point of the object are carried through
     the first lens, across the gap and through the second, and the final
     image is where they meet; it must also be the image, drawn by the three
     rays of the second lens, of the image drawn by the three rays of the
     first. The mistake separation_ignored draws the image by the second
     lens of an object as far in front of it as the first image is beyond
     the first lens; it is listed where that image is real and is not the
     right answer (it is the right answer where the first image happens to
     be as far from the first lens as from the second, it is nowhere where
     that distance is the second focal length, and on the object's side
     where it is less). The mistake lenses_combined carries the rays
     through both lenses in the place of the first. The promises: the
     object is 3/2, 2 or 3 focal lengths from the first lens, and the first
     image is 2 to 12 centimetres beyond the near focus of the second lens.

   Every answer is a positive whole number or fraction, of both sorts in
   every kind but nearer_place, which is whole.

   Besides the answers: the mistakes that bear on a question are listed, in
   the order of their declarations, each with the value found here,
   described in the words of the header's list, and far enough from the
   right answer for WeBWorK's grading (one part in a thousand) not to take
   it for right: more than 1% away, or, where the right answer is a whole
   number, which the engine has graded more tightly, a different number
   more than 0.2% away below 1000; a mistake that comes to the right answer
   or that leads to nothing a student would enter is left out, and no
   other; each of the seventeen mistakes is listed on some question of each
   kind it bears on. Each kind appears at its price alone and spends its
   budget; a budget outside 1..3 gives no question; the budget the grammar
   sets itself is the middle price; and the numbers each form is asked with
   are exactly those the grammar offers, none missing and none more. The
   ranges and the descriptions are the only things taken from the grammar.
   The weights are not looked at.

   The working of this file is itself tried first: the fractions, the
   lines, the reading of a sentence, and the lenses and the mirror against
   textbook exercises whose answers are known. *)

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
let opposite a = minus nothing a
let positive a = a.top > 0
let less a b = positive (minus b a)
let size_of a = if a.top < 0 then opposite a else a
let is_whole a = a.bottom = 1
let worth a = float_of_int a.top /. float_of_int a.bottom
let show a = if a.bottom = 1 then string_of_int a.top else Printf.sprintf "%d/%d" a.top a.bottom

(* The whole number that a fraction is. *)
let whole_of what a = if is_whole a then a.top else failwith (Printf.sprintf "%s is %s, not a whole number" what (show a))

(* ---- Rays -------------------------------------------------------------------- *)

(* A point by its place along the axis and its height above it, and a ray:
   the straight line through a point that rises by its slope for each
   centimetre along the axis. No ray of a lens stands across the axis. *)
type point = { x : fraction; y : fraction }
type ray = { from : point; slope : fraction }

let on_axis x = { x; y = nothing }
let level_through from = { from; slope = nothing }

let ray_through p q =
  if p.x = q.x then failwith "a ray across the axis";
  { from = p; slope = over (minus q.y p.y) (minus q.x p.x) }

let height_at ray x = plus ray.from.y (times ray.slope (minus x ray.from.x))
let passes ray p = height_at ray p.x = p.y

(* Where a ray has a given height, and where it crosses the axis. *)
let place_of_height ray y =
  if ray.slope = nothing then failwith "a ray parallel to the axis keeps its height";
  plus ray.from.x (over (minus y ray.from.y) ray.slope)

let crossing ray = place_of_height ray nothing

(* Where two rays meet, if they do. *)
let meet a b =
  if a.slope = b.slope then None
  else begin
    let at_origin ray = height_at ray nothing in
    let x = over (minus (at_origin b) (at_origin a)) (minus a.slope b.slope) in
    let found = { x; y = height_at a x } in
    if not (passes b found) then failwith "the meeting point is not on both rays";
    Some found
  end

(* What is made of a point: an image that light really goes through, one
   that the rays only seem to come from, or none (the rays leave parallel). *)
type 'a formed = Real of 'a | Virtual of 'a | Nowhere

let real what = function
  | Real found -> found
  | Virtual _ -> failwith (what ^ " is not real")
  | Nowhere -> failwith (what ^ " is nowhere")

(* ---- Thin lenses --------------------------------------------------------------- *)

(* A thin lens across the axis at a place; its focal length is counted as
   negative where it diverges. *)
type lens = { place : fraction; focal : fraction }

let converging ?(place = nothing) focal =
  if not (positive focal) then failwith "a focal length that is not positive";
  { place; focal }

let diverging ?(place = nothing) focal = { (converging ~place focal) with focal = opposite focal }

(* The image that a converging lens makes of a point to its left, by the
   three rays of its focus: the central ray goes straight on, the ray that
   arrives parallel leaves through the far focus, and the ray that arrives
   through the near focus leaves parallel. *)
let image_by_lens lens p =
  if not (positive lens.focal) then failwith "the three rays are drawn for a converging lens";
  if not (less p.x lens.place) then failwith "the object is not in front of the lens";
  if p.y = nothing then failwith "a point on the axis sends every ray along it";
  let centre = on_axis lens.place in
  let central = ray_through p centre in
  let parallel = ray_through { x = lens.place; y = p.y } (on_axis (plus lens.place lens.focal)) in
  match meet central parallel with
  | None -> Nowhere
  | Some image ->
      let to_focus = ray_through p (on_axis (minus lens.place lens.focal)) in
      let leaves = level_through { x = lens.place; y = height_at to_focus lens.place } in
      if not (passes leaves image) then failwith "the three rays of the lens do not meet in one point";
      if less lens.place image.x then Real image else Virtual image

(* The image of an object that stands so far in front of a converging lens:
   how far beyond the lens it is and how many times as high as the object,
   counted as positive for an image that stands on its head. Two points of
   the object, at different heights, must say the same. *)
let lens_image ~focal ~distance =
  let lens = converging focal in
  let of_height h =
    let described image = (minus image.x lens.place, over (opposite image.y) h) in
    match image_by_lens lens { x = opposite distance; y = h } with
    | Real image -> Real (described image)
    | Virtual image -> Virtual (described image)
    | Nowhere -> Nowhere
  in
  let found = of_height one in
  if of_height (fraction 5 2) <> found then failwith "the image depends on the height of the object point";
  (match found with Real (_, size) when not (positive size) -> failwith "a real image that is upright" | _ -> ());
  found

(* What a thin lens does to any ray: it turns it, where it meets the lens at
   the height y, by the slope y / f towards the axis. *)
let through_lens lens ray =
  let y = height_at ray lens.place in
  { from = { x = lens.place; y }; slope = minus ray.slope (over y lens.focal) }

(* A ray carried through lenses in turn, from left to right. *)
let carried lenses ray =
  ignore
    (List.fold_left
       (fun before lens ->
         if less lens.place before then failwith "the lenses are not in their order along the axis";
         lens.place)
       (match lenses with first :: _ -> first.place | [] -> failwith "no lens")
       lenses);
  List.fold_left (fun ray lens -> through_lens lens ray) ray lenses

(* The image that lenses in turn make of a point to their left: where the
   ray that arrives parallel and the ray to the centre of the first lens
   meet after the last lens; a third ray, to the point of the first lens as
   far below the axis as the object point is above it, must pass there too. *)
let image_by_lenses lenses p =
  let first = List.hd lenses and last = List.nth lenses (List.length lenses - 1) in
  if not (less p.x first.place) then failwith "the object is not in front of the lenses";
  if p.y = nothing then failwith "a point on the axis sends every ray along it";
  let after towards = carried lenses (ray_through p towards) in
  let parallel = carried lenses (level_through p) and central = after (on_axis first.place) in
  match meet parallel central with
  | None -> Nowhere
  | Some image ->
      if not (passes (after { x = first.place; y = opposite p.y }) image) then failwith "the three rays through the lenses do not meet in one point";
      if less last.place image.x then Real image else Virtual image

(* The same of an object so far in front of the first lens: how far beyond
   the last lens the image is, and how many times as high as the object,
   counted as positive for an upright image. *)
let system_image lenses ~distance =
  let first = List.hd lenses and last = List.nth lenses (List.length lenses - 1) in
  let of_height h =
    let described image = (minus image.x last.place, over image.y h) in
    match image_by_lenses lenses { x = minus first.place distance; y = h } with
    | Real image -> Real (described image)
    | Virtual image -> Virtual (described image)
    | Nowhere -> Nowhere
  in
  let found = of_height one in
  if of_height (fraction 5 2) <> found then failwith "the image depends on the height of the object point";
  found

(* The focus of lenses that stand in one place: where a ray that arrives
   parallel to the axis crosses it afterwards, as a distance beyond the
   lenses; none where it leaves parallel. Two heights must say the same. *)
let focus_of lenses =
  let place = (List.hd lenses).place in
  if List.exists (fun lens -> lens.place <> place) lenses then failwith "the lenses are not in one place";
  let with_height h =
    let after = carried lenses (level_through { x = minus place one; y = h }) in
    if after.slope = nothing then None else Some (minus (crossing after) place)
  in
  let found = with_height one in
  if with_height (fraction 3 2) <> found then failwith "the focus depends on the height of the ray";
  found

(* The focal length of the lens that throws a sharp image of an object, so
   far in front of it, on a screen so far behind it. The central ray from a
   point of the object fixes the image point on the screen; the ray that
   arrives parallel must go from the lens to that point, and crosses the
   axis at the focus. The lens found is then seen to put the image on the
   screen, a slightly weaker one behind it and a slightly stronger one
   before it. *)
let focal_for ~distance ~screen =
  let with_height h =
    let top = { x = opposite distance; y = h } in
    let central = ray_through top (on_axis nothing) in
    let image = { x = screen; y = height_at central screen } in
    crossing (ray_through { x = nothing; y = h } image)
  in
  let focal = with_height one in
  if with_height (fraction 5 2) <> focal then failwith "the focal length depends on the height of the object point";
  (match lens_image ~focal ~distance with
   | Real (v, _) when v = screen -> ()
   | _ -> failwith "the lens found does not put the image on the screen");
  let step = fraction 1 11 in
  (match (lens_image ~focal:(plus focal step) ~distance, lens_image ~focal:(minus focal step) ~distance) with
   | Real (weaker, _), Real (stronger, _) when less screen weaker && less stronger screen -> ()
   | _ -> failwith "another lens puts the image on the screen as well");
  focal

(* ---- A concave mirror ----------------------------------------------------------- *)

(* The mirror stands across the axis at 0 and looks to the left; its centre
   of curvature is its radius in front of it. A ray that meets it at a
   height is turned over about the normal there, the line to the centre: in
   the paraxial sense its slope becomes twice the normal's less its own. *)
let reflected ~radius ray =
  if not (positive radius) then failwith "a radius that is not positive";
  let met = { x = nothing; y = height_at ray nothing } in
  let normal = ray_through (on_axis (opposite radius)) met in
  { from = met; slope = minus (plus normal.slope normal.slope) ray.slope }

(* The image that the mirror makes of a point in front of it: where the
   reflected ray that arrived parallel and the reflected ray to the vertex
   meet. The first must cross the axis half way to the centre; and the ray
   through the centre, where the point is not above it, must come back on
   itself and pass through the image. *)
let image_by_mirror ~radius p =
  if not (less p.x nothing) then failwith "the object is not in front of the mirror";
  if p.y = nothing then failwith "a point on the axis sends every ray along it";
  let parallel = reflected ~radius (level_through p) in
  let by_vertex = reflected ~radius (ray_through p (on_axis nothing)) in
  if plus (crossing parallel) (crossing parallel) <> opposite radius then failwith "the parallel ray does not come back half way to the centre";
  match meet parallel by_vertex with
  | None -> Nowhere
  | Some image ->
      let centre = on_axis (opposite radius) in
      if p.x <> centre.x then begin
        let towards = ray_through p centre in
        let back = reflected ~radius towards in
        if back.slope <> towards.slope || not (passes towards back.from) then failwith "the ray through the centre does not come back on itself";
        if not (passes back image) then failwith "the three reflected rays do not meet in one point"
      end;
      if less image.x nothing then Real image else Virtual image

(* The image of an object so far in front of the mirror: how far in front
   of the mirror it is, and how many times as high, counted as positive for
   an image that stands on its head. *)
let mirror_image ~radius ~distance =
  let of_height h =
    let described image = (opposite image.x, over (opposite image.y) h) in
    match image_by_mirror ~radius { x = opposite distance; y = h } with
    | Real image -> Real (described image)
    | Virtual image -> Virtual (described image)
    | Nowhere -> Nowhere
  in
  let found = of_height one in
  if of_height (fraction 5 2) <> found then failwith "the image depends on the height of the object point";
  (match found with Real (_, size) when not (positive size) -> failwith "a real image that is upright" | _ -> ());
  found

(* ---- Searching ------------------------------------------------------------------ *)

(* The places of a grid, after one end and before the other, at which a
   quantity is exactly nothing. Between two neighbouring places of the grid
   it must not change its sign unseen. *)
let zeros_on_grid quantity ~after ~before ~step =
  if not (positive step) then failwith "a step that is not positive";
  let rec go x previous found =
    if not (less x before) then List.rev found
    else begin
      let sign = compare (quantity x).top 0 in
      (match previous with Some earlier when earlier * sign < 0 -> failwith "the quantity passes nothing between two places of the grid" | _ -> ());
      go (plus x step) (Some sign) (if sign = 0 then x :: found else found)
    end
  in
  go (plus after step) None []

(* ---- Units ----------------------------------------------------------------------- *)

let centimetres_in_a_metre = of_int 100
let metres_of_centimetres centimetres = over centimetres centimetres_in_a_metre
let centimetres_of_metres metres = times metres centimetres_in_a_metre

(* The power of a lens in dioptres is 1 over its focal length in metres. *)
let dioptres_of_metres metres = over one metres
let metres_of_dioptres dioptres = over one dioptres

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when n >= 0 && string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

(* A number as LaTeX writes it: a whole number, or \frac{n}{d} in lowest
   terms with a denominator that is not 1. *)
let latex_number =
  let pattern = Str.regexp "\\\\frac{\\([0-9]+\\)}{\\([0-9]+\\)}" in
  fun text ->
    if Str.string_match pattern text 0 && Str.match_end () = String.length text then begin
      let n = integer (Str.matched_group 1 text) and d = integer (Str.matched_group 2 text) in
      if d < 2 || gcd n d <> 1 then failwith ("a fraction that is not in lowest terms: " ^ text);
      fraction n d
    end
    else of_int (integer text)

(* A sentence is written here with # where a whole number stands and with @
   where a number stands as LaTeX writes it. The fields of a prompt that is
   the sentence from end to end, as they are written. *)
let read sentence prompt =
  let buffer = Buffer.create 256 and fields = ref 0 in
  let literal = Buffer.create 64 in
  let flush () =
    Buffer.add_string buffer (Str.quote (Buffer.contents literal));
    Buffer.clear literal
  in
  String.iter
    (fun c ->
      match c with
      | '#' ->
          flush ();
          incr fields;
          Buffer.add_string buffer "\\([0-9]+\\)"
      | '@' ->
          flush ();
          incr fields;
          Buffer.add_string buffer "\\([0-9]+\\|\\\\frac{[0-9]+}{[0-9]+}\\)"
      | c -> Buffer.add_char literal c)
    sentence;
  flush ();
  if Str.string_match (Str.regexp (Buffer.contents buffer)) prompt 0 && Str.match_end () = String.length prompt then
    List.init !fields (fun n -> Str.matched_group (n + 1) prompt)
  else failwith "the wording is not the expected one"

(* The whole numbers of a prompt. *)
let numbers sentence prompt = List.map integer (read sentence prompt)

(* The one of several wordings that a prompt has, by its name, and its
   whole numbers. *)
let one_wording wordings prompt =
  match
    List.filter_map (fun (name, sentence) -> match numbers sentence prompt with found -> Some (name, found) | exception Failure _ -> None) wordings
  with
  | [ found ] -> found
  | _ -> failwith "the wording is not one of those expected"

(* Whether a text has a 1 before a unit that is in the plural. *)
let one_before_a_unit =
  let pattern = Str.regexp (Str.quote "[`1`] " ^ "\\(centimetres\\|dioptres\\|times\\)") in
  fun text -> match Str.search_forward pattern text 0 with _ -> true | exception Not_found -> false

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

let ints first last = List.init (last - first + 1) (fun n -> first + n)

(* ---- An image nearly as far as the object is beyond the focus ----------------- *)

(* By what part of itself the distance of an image differs from the distance
   of the object beyond the focus. Within one hundredth the grammar turns
   the question away, since taking the focal length from the distance of the
   object would pass for right; up to one twentieth the question is close
   to that, and is looked for by name. *)
let nearness ~image ~beyond = over (size_of (minus image beyond)) image

let turned_away part = not (less (fraction 1 100) part)
let close_by part = (not (turned_away part)) && not (less (fraction 1 20) part)
let pair_name focal beyond = Printf.sprintf "%d and %d" focal beyond

(* The focal lengths and the distances beyond the focus that the lens and
   the mirror are asked with. *)
let focal_lengths_offered = ints 5 20
let distances_beyond_offered = ints 2 30

(* The pairs of a focal length and a distance beyond the focus that pass a
   test, the image being found by a way of tracing it. *)
let pairs_where test image_of =
  List.concat_map
    (fun focal ->
      List.filter_map
        (fun beyond -> if test (nearness ~image:(image_of ~focal ~beyond) ~beyond:(of_int beyond)) then Some (pair_name focal beyond) else None)
        distances_beyond_offered)
    focal_lengths_offered

let image_of_lens ~focal ~beyond = fst (real "the image" (lens_image ~focal:(of_int focal) ~distance:(of_int (focal + beyond))))
let image_of_mirror ~focal ~beyond = fst (real "the image" (mirror_image ~radius:(of_int (2 * focal)) ~distance:(of_int (focal + beyond))))

(* A question of the lens or of the mirror is looked at for this. *)
let note_nearness k ~image ~focal ~beyond =
  let part = nearness ~image ~beyond:(of_int beyond) in
  if turned_away part then failwith "the image is within one per cent of the object's distance beyond the focus";
  if close_by part then note (k ^ ": the image is within five per cent of the distance beyond the focus with") (pair_name focal beyond)

(* ---- Price 1 ---------------------------------------------------------------- *)

let image_sentence =
  "An object stands [`#`] centimetres from a thin converging lens of focal length [`#`] centimetres. How far from the lens is its image formed, in centimetres?"

let reciprocal n = fraction 1 n

let examine_image prompt =
  match numbers image_sentence prompt with
  | [ u; f ] ->
      let beyond = u - f in
      if beyond <= 0 then failwith "the object is not beyond the focus";
      if u = 2 * f then failwith "the object stands at twice the focal length, and its image is as far from the lens";
      note_number "image_distance: focal length" f;
      note_number "image_distance: distance beyond the focus" beyond;
      let v, _ = real "the image" (lens_image ~focal:(of_int f) ~distance:(of_int u)) in
      if v = of_int u then failwith "the image is as far from the lens as the object";
      note_nearness "image_distance" ~image:v ~focal:f ~beyond;
      ( v,
        [ ("distances_subtracted", Some (minus (of_int u) (of_int f)));
          (* the two reciprocals added, and the sum turned over *)
          ("reciprocals_added", Some (over one (plus (reciprocal u) (reciprocal f))));
          (* one reciprocal taken from the other, and left as it is *)
          ("not_inverted", Some (minus (reciprocal f) (reciprocal u))) ] )
  | _ -> failwith "two fields were expected"

let focal_sentence =
  "An object stands [`#`] centimetres from a thin converging lens, and its image is sharp on a screen [`#`] centimetres from the lens on the other side. Find the focal length of the lens, in centimetres."

let examine_focal prompt =
  match numbers focal_sentence prompt with
  | [ u; v ] ->
      if u = v then failwith "the object and the screen are equally far from the lens";
      note_number "focal_length: distance of the object" u;
      note_number "focal_length: distance of the screen" v;
      ( focal_for ~distance:(of_int u) ~screen:(of_int v),
        [ ("not_inverted", Some (plus (reciprocal u) (reciprocal v))); ("distances_added", Some (of_int (u + v)));
          ("mean_taken", Some (over (of_int (u + v)) (of_int 2))) ] )
  | _ -> failwith "two fields were expected"

let power_said = "The power of a lens in dioptres is [`1`] over its focal length in metres. "

let power_sentences =
  [ ("lens_power", power_said ^ "Find the power, in dioptres, of a converging lens of focal length [`#`] centimetres.");
    ("focal_from_power", power_said ^ "Find the focal length, in centimetres, of a converging lens of power [`#`] dioptres.") ]

let examine_power k prompt =
  match one_wording power_sentences prompt with
  | asked, [ n ] ->
      if asked <> k then failwith "the wording is that of the other kind";
      let printed = of_int n in
      if k = "lens_power" then begin
        note_number "lens_power: focal length" n;
        let right = dioptres_of_metres (metres_of_centimetres printed) in
        if centimetres_of_metres (metres_of_dioptres right) <> printed then failwith "the power found does not give the printed focal length back";
        if right = printed then failwith "the power is the printed number";
        (* 1 over the centimetres as they stand *)
        (right, [ ("centimetres_kept", Some (dioptres_of_metres printed)) ])
      end
      else begin
        note_number "focal_from_power: power" n;
        let metres = metres_of_dioptres printed in
        let right = centimetres_of_metres metres in
        if dioptres_of_metres (metres_of_centimetres right) <> printed then failwith "the focal length found does not give the printed power back";
        if right = printed then failwith "the focal length is the printed number";
        (* the metres given for centimetres *)
        (right, [ ("centimetres_kept", Some metres) ])
      end
  | _ -> failwith "one field was expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

let height_sentence =
  "An object [`#`] centimetres high stands [`#`] centimetres from a thin converging lens of focal length [`#`] centimetres. Find the height of its image, in centimetres."

let examine_height prompt =
  match numbers height_sentence prompt with
  | [ h; u; f ] ->
      let beyond = u - f in
      if beyond <= 0 then failwith "the object is not beyond the focus";
      if u = 2 * f then failwith "the object stands at twice the focal length, and the image is of its height";
      note_number "image_height: focal length" f;
      note_number "image_height: distance beyond the focus" beyond;
      note_number "image_height: height of the object" h;
      let height = of_int h in
      (* the image of the top of the object, which is below the axis *)
      let top = real "the image" (image_by_lens (converging (of_int f)) { x = of_int (-u); y = height }) in
      let right = opposite top.y in
      let v, size = real "the image" (lens_image ~focal:(of_int f) ~distance:(of_int u)) in
      if top.x <> v || times height size <> right then failwith "the top of the object is not imaged as the rest of it";
      if right = height then failwith "the image is of the height of the object";
      ( right,
        [ (* the ratio the right way up is the image's distance over the object's *)
          ("ratio_inverted", Some (times height (over (of_int u) v))); ("focal_ratio", Some (times height (fraction f u))) ] )
  | _ -> failwith "three fields were expected"

let contact_sentences =
  List.map
    (fun second ->
      ( second,
        "A thin converging lens of focal length [`#`] centimetres is put in contact with a thin " ^ second
        ^ " lens of focal length [`#`] centimetres. Find the focal length of the two together, in centimetres." ))
    [ "converging"; "diverging" ]

let examine_contact prompt =
  match one_wording contact_sentences prompt with
  | second, [ a; b ] ->
      if a = b then failwith "the two focal lengths are equal";
      let diverges = second = "diverging" in
      if diverges && b <= a then failwith "the diverging lens is not the weaker of the two";
      note "lenses_in_contact: second lens" second;
      note_number (Printf.sprintf "lenses_in_contact: focal length of the first lens with a %s one" second) a;
      note_number (Printf.sprintf "lenses_in_contact: focal length of the %s second lens" second) b;
      if diverges then note "lenses_in_contact: the diverging lens has the longer focal length by" (if b = a + 1 then "1 centimetre" else "more");
      let first = converging (of_int a) in
      let other = if diverges then diverging (of_int b) else converging (of_int b) in
      let right = match focus_of [ first; other ] with Some focus -> focus | None -> failwith "the two lenses together have no focus" in
      if not (positive right) then failwith "the two lenses together diverge";
      (* the reciprocals added, or one taken from the other, and left so *)
      let left_so = if diverges then minus (reciprocal a) (reciprocal b) else plus (reciprocal a) (reciprocal b) in
      ( right,
        [ ("not_inverted", Some left_so); ("focal_lengths_added", if diverges then None else Some (of_int (a + b)));
          ("sign_ignored", if diverges then focus_of [ first; converging (of_int b) ] else None) ] )
  | _ -> failwith "two fields were expected"

let mirror_sentence =
  "An object stands [`#`] centimetres in front of a concave mirror whose radius of curvature is [`#`] centimetres. How far from the mirror is its image formed, in centimetres?"

let examine_mirror prompt =
  match numbers mirror_sentence prompt with
  | [ u; r ] ->
      if r mod 2 <> 0 then failwith "the radius is not an even number of centimetres";
      let f = r / 2 in
      let beyond = u - f in
      if beyond <= 0 then failwith "the object is not beyond the focus";
      if u = r then failwith "the object stands at the centre of curvature, and its image is there too";
      note_number "mirror_image: half the radius" f;
      note_number "mirror_image: distance beyond the focus" beyond;
      let radius = of_int r and distance = of_int u in
      let v, _ = real "the image" (mirror_image ~radius ~distance) in
      if v = distance then failwith "the image is as far from the mirror as the object";
      note_nearness "mirror_image" ~image:v ~focal:f ~beyond;
      (* a mirror whose focus is where the centre of this one is: one of
         twice the radius; an object at its focus, which would have no image,
         is one at the centre of this mirror, and is not asked *)
      let with_radius =
        match mirror_image ~radius:(plus radius radius) ~distance with
        | Real (image, _) ->
            note "mirror_image: with the radius for the focal length there is" "an image in front of the mirror";
            Some image
        | Nowhere ->
            note "mirror_image: with the radius for the focal length there is" "no image";
            None
        | Virtual _ ->
            note "mirror_image: with the radius for the focal length there is" "an image behind the mirror";
            None
      in
      if (with_radius <> None) <> (u > r) then failwith "the radius taken for the focal length gives a real image elsewhere than beyond the centre";
      (v, [ ("distances_subtracted", Some (minus distance (over radius (of_int 2)))); ("radius_as_focal", with_radius) ])
  | _ -> failwith "two fields were expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

let size_sentence =
  "A thin converging lens of focal length [`#`] centimetres is to throw on a screen a sharp image that is [`@`] times as high as the object. How far from the lens must the object stand, in centimetres?"

(* Where an object must stand for a lens at 0 to give an image so many times
   as high, which stands on its head or, if so asked, upright. The ray that
   arrives parallel at the height 1 leaves through the focus; the image
   point is where it has the height of the image; and the central ray
   through that point is followed back to the height 1, where the object
   is. The place of the image along the axis, and the distance of the
   object from the lens. *)
let object_for ~focal ~times_as_high ~upright =
  let parallel = ray_through { x = nothing; y = one } (on_axis focal) in
  let height = if upright then times_as_high else opposite times_as_high in
  let image = { x = place_of_height parallel height; y = height } in
  let central = ray_through image (on_axis nothing) in
  (image, opposite (place_of_height central one))

let examine_size prompt =
  match read size_sentence prompt with
  | [ f; m ] ->
      let f = integer f and m = latex_number m in
      note_number "object_for_size: focal length" f;
      note "object_for_size: times as high" (show m);
      if m = one then failwith "the image is to be of the size of the object";
      let focal = of_int f in
      let image, right = object_for ~focal ~times_as_high:m ~upright:false in
      (* the object found gives this image, and no other place does: the
         image shrinks steadily as the object moves away *)
      let size_from distance = snd (real "the image" (lens_image ~focal ~distance)) in
      if lens_image ~focal ~distance:right <> Real (image.x, m) then failwith "the object found does not give the image asked for";
      let step = fraction 1 9 in
      if not (less m (size_from (minus right step)) && less (size_from (plus right step)) m) then failwith "the image is not larger nearer and smaller further";
      ignore
        (List.fold_left
           (fun before eighths ->
             let now = size_from (plus focal (times focal (fraction eighths 8))) in
             if not (less now before) then failwith "the image does not shrink steadily as the object moves away";
             now)
           (size_from (plus focal (fraction 1 100)))
           (ints 1 40));
      (* the same with an upright image, which is one on the object's side
         where it is to the left of the lens *)
      let upright, nearer = object_for ~focal ~times_as_high:m ~upright:true in
      let on_the_side_of_the_object = less upright.x nothing in
      if on_the_side_of_the_object <> less one m then failwith "an upright image is on the object's side elsewhere than where it is the larger";
      if on_the_side_of_the_object && image_by_lens (converging focal) { x = opposite nearer; y = one } <> Virtual upright then
        failwith "the nearer object does not give the upright image";
      (right, [ ("image_distance_given", Some image.x); ("same_side_assumed", if on_the_side_of_the_object then Some nearer else None) ])
  | _ -> failwith "two fields were expected"

let places_sentence =
  "An object and a screen are [`#`] centimetres apart. A thin converging lens of focal length [`#`] centimetres between them throws a sharp image of the object on the screen in two places. How far from the object is the lens in the place nearer to the object, in centimetres?"

(* The places of a lens between an object and a screen, so far apart, at
   which the image is on the screen: the lens is tried every half centimetre
   from the object, beyond its focal length, where the image is real. *)
let places_of_lens ~focal ~apart =
  let short_of_screen from_object =
    match lens_image ~focal ~distance:from_object with
    | Real (v, _) -> minus (plus from_object v) apart
    | _ -> failwith "no real image"
  in
  zeros_on_grid short_of_screen ~after:focal ~before:apart ~step:(fraction 1 2)

let examine_places prompt =
  match numbers places_sentence prompt with
  | [ d; f ] -> (
      note "nearer_place: distance apart and focal length" (pair_name d f);
      let apart = of_int d and focal = of_int f in
      match places_of_lens ~focal ~apart with
      | [ nearer; further ] ->
          if plus nearer further <> apart then failwith "the two places are not as far from the two ends";
          if not (less nearer further) then failwith "the two places are one";
          (nearer, [ ("focal_given", Some focal); ("half_distance", Some (over apart (of_int 2))) ])
      | places -> failwith (Printf.sprintf "the image is sharp in %d places, not in two" (List.length places)))
  | _ -> failwith "two fields were expected"

let pair_sentence =
  "An object stands [`#`] centimetres from a thin converging lens of focal length [`#`] centimetres. A second thin converging lens, of focal length [`#`] centimetres, stands [`#`] centimetres beyond the first, on the same axis. How far beyond the second lens is the final image formed, in centimetres?"

let examine_pair prompt =
  match numbers pair_sentence prompt with
  | [ u; p; q; d ] ->
      let distance = of_int u and gap = of_int d in
      let first = converging (of_int p) and second = converging ~place:gap (of_int q) in
      (* the image by the first lens alone, and how far it is in front of
         the near focus of the second *)
      let first_image, _ = real "the first image" (lens_image ~focal:first.focal ~distance) in
      let short_of_focus = minus (minus gap first_image) second.focal in
      if not (positive short_of_focus) then failwith "the first image is not beyond the focus of the second lens";
      note "two_lenses: first focal length and the object's distance in focal lengths" (Printf.sprintf "%d and %s" p (show (fraction u p)));
      note_number "two_lenses: second focal length" q;
      note_number "two_lenses: first image beyond the focus of the second lens" (whole_of "the distance of the first image beyond the second focus" short_of_focus);
      (* three rays carried through both lenses *)
      let right, size = real "the final image" (system_image [ first; second ] ~distance) in
      if not (positive size) then failwith "the final image is not upright";
      (* the image by the second lens of the image by the first *)
      let top = { x = opposite distance; y = one } in
      let between = real "the first image" (image_by_lens first top) in
      (match image_by_lens second between with
       | Real final when minus final.x gap = right && final.y = size -> ()
       | _ -> failwith "the image of the first image is not where the rays through both lenses meet");
      (* the first image taken to be as far in front of the second lens as
         it is beyond the first *)
      let without_gap =
        match lens_image ~focal:second.focal ~distance:first_image with
        | Real (image, _) ->
            note "two_lenses: forgetting the distance between the lenses gives" (if image = right then "the right answer" else "a real image elsewhere");
            if (image = right) <> (plus first_image first_image = gap) then
              failwith "forgetting the distance gives the right answer elsewhere than where the first image is half way between the lenses";
            Some image
        | Nowhere ->
            note "two_lenses: forgetting the distance between the lenses gives" "no image";
            None
        | Virtual _ ->
            note "two_lenses: forgetting the distance between the lenses gives" "an image on the object's side";
            None
      in
      (* both lenses in the place of the first *)
      let together, _ = real "the image by the two lenses together" (system_image [ first; converging second.focal ] ~distance) in
      (right, [ ("separation_ignored", without_gap); ("lenses_combined", Some together) ])
  | _ -> failwith "four fields were expected"

(* The right answer of a question and what each mistake that bears on it
   makes of it (nothing, where it leads to no answer that a student would
   enter), found again from the prompt. *)
let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match kind q with
  | "image_distance" -> examine_image prompt
  | "focal_length" -> examine_focal prompt
  | ("lens_power" | "focal_from_power") as k -> examine_power k prompt
  | "image_height" -> examine_height prompt
  | "lenses_in_contact" -> examine_contact prompt
  | "mirror_image" -> examine_mirror prompt
  | "object_for_size" -> examine_size prompt
  | "nearer_place" -> examine_places prompt
  | "two_lenses" -> examine_pair prompt
  | k -> failwith ("unknown kind " ^ k)

(* ---- The engine's answer ------------------------------------------------------ *)

(* The fraction that a value is: every answer of this grammar is a number. *)
let reading = function
  | Rhema_engine.Num n -> fraction n.Rhema_number.numerator n.Rhema_number.denominator
  | other -> failwith ("an answer of an unexpected type: " ^ Rhema_engine.describe_value other)

(* ---- The working of this file, tried on examples --------------------------- *)

(* The pairs of a focal length and a distance beyond the focus that the
   grammar turns away, for the lens and for the mirror. *)
let pairs_turned_away = [ "8 and 13"; "13 and 21"; "16 and 26"; "18 and 29" ]

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  List.iter
    (fun text -> expect ("this number should be refused: " ^ text) (refused (fun () -> integer text)))
    [ "01"; ""; "+3"; "-3"; "3 "; "3.0"; "x" ];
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
    && opposite (fraction 2 3) = fraction (-2) 3
    && size_of (fraction (-2) 3) = fraction 2 3
    && size_of (fraction 2 3) = fraction 2 3
    && positive (fraction 1 9)
    && (not (positive nothing))
    && (not (positive (fraction (-1) 9)))
    && less (fraction 1 3) (fraction 1 2)
    && (not (less (fraction 1 2) (fraction 1 2)))
    && is_whole (fraction 8 4)
    && (not (is_whole (fraction 8 3)))
    && worth (fraction 7 4) = 1.75
    && show (fraction 6 4) = "3/2"
    && show (fraction 6 3) = "2"
    && reciprocal 4 = fraction 1 4);
  expect "whole numbers are told from others" (whole_of "it" (fraction 8 4) = 2 && refused (fun () -> whole_of "it" (fraction 8 3)));
  (* rays *)
  let at x y = { x = of_int x; y = of_int y } in
  (let rising = ray_through (at 0 1) (at 2 5) in
   expect "a ray through two points"
     (rising.slope = of_int 2 && height_at rising (of_int 3) = of_int 7 && passes rising (at (-1) (-1)) && not (passes rising (at 1 4)));
   expect "where a ray has a height" (place_of_height rising (of_int 9) = of_int 4 && crossing rising = fraction (-1) 2);
   expect "two rays meet" (meet rising (ray_through (at 0 4) (at 4 0)) = Some (at 1 3));
   expect "parallel rays do not meet" (meet rising (ray_through (at 0 0) (at 1 2)) = None);
   expect "a level ray keeps its height" (height_at (level_through (at 3 4)) (of_int 99) = of_int 4 && refused (fun () -> crossing (level_through (at 3 4))));
   expect "a ray across the axis is refused" (refused (fun () -> ray_through (at 1 0) (at 1 5))));
  (* a lens of 10 centimetres, in a textbook *)
  let ten = of_int 10 in
  let seen distance = lens_image ~focal:ten ~distance:(of_int distance) in
  expect "an object 30 centimetres from a lens of 10" (seen 30 = Real (of_int 15, fraction 1 2));
  expect "an object 15 centimetres from a lens of 10" (seen 15 = Real (of_int 30, of_int 2));
  expect "an object at twice the focal length" (seen 20 = Real (of_int 20, one));
  expect "an object at the focus" (seen 10 = Nowhere);
  expect "an object inside the focus, as under a magnifying glass" (seen 5 = Virtual (of_int (-10), of_int (-2)));
  expect "the image of a point" (image_by_lens (converging ~place:(of_int 4) ten) (at (-11) 3) = Real (at 34 (-6)));
  expect "an object behind the lens is refused" (refused (fun () -> image_by_lens (converging ten) (at 3 1)));
  expect "an object point on the axis is refused" (refused (fun () -> image_by_lens (converging ten) (at (-30) 0)));
  expect "a lens without a focal length is refused" (refused (fun () -> converging nothing) && refused (fun () -> diverging (of_int (-3))));
  expect "an image that is asked to be real" (real "it" (seen 30) = (of_int 15, fraction 1 2) && refused (fun () -> real "it" (seen 10)) && refused (fun () -> real "it" (seen 5)));
  (* the rule for any ray, against the three rays *)
  (let lens = converging ten in
   let parallel = through_lens lens (level_through (at (-30) 2)) in
   let central = through_lens lens (ray_through (at (-30) 2) (at 0 0)) in
   let by_focus = through_lens lens (ray_through (at (-30) 2) (at (-10) 0)) in
   expect "a parallel ray is sent through the far focus" (crossing parallel = ten && parallel.from = at 0 2);
   expect "a central ray goes straight on" (central.slope = fraction (-1) 15 && central.from = at 0 0);
   expect "a ray through the near focus leaves parallel" (by_focus.slope = nothing && by_focus.from = at 0 (-1));
   expect "the three meet where the image is" (meet parallel central = Some (at 15 (-1)) && passes by_focus (at 15 (-1)));
   let spread = through_lens (diverging ten) (level_through (at (-30) 2)) in
   expect "a diverging lens sends a parallel ray away, as from its near focus" (spread.slope = fraction 1 5 && crossing spread = of_int (-10)));
  List.iter
    (fun distance ->
      let single = system_image [ converging ten ] ~distance:(of_int distance) in
      let same_image =
        match (single, seen distance) with
        | Real (x, upright), Real (v, on_its_head) | Virtual (x, upright), Virtual (v, on_its_head) -> x = v && upright = opposite on_its_head
        | Nowhere, Nowhere -> true
        | _ -> false
      in
      expect (Printf.sprintf "the rays carried through one lens meet where the three rays do, from %d centimetres" distance) same_image)
    [ 30; 15; 20; 10; 5; 12; 47 ];
  (* lenses in one place *)
  expect "lenses of 10 and 15 centimetres in contact" (focus_of [ converging ten; converging (of_int 15) ] = Some (of_int 6));
  expect "a converging lens of 10 and a diverging one of 15" (focus_of [ converging ten; diverging (of_int 15) ] = Some (of_int 30));
  expect "a converging lens of 10 and a diverging one of 10" (focus_of [ converging ten; diverging ten ] = None);
  expect "a converging lens of 10 and a diverging one of 5" (focus_of [ converging ten; diverging (of_int 5) ] = Some (of_int (-10)));
  expect "lenses apart have no one focus here" (refused (fun () -> focus_of [ converging ten; converging ~place:(of_int 3) ten ]));
  expect "lenses out of their order are refused" (refused (fun () -> carried [ converging ~place:(of_int 3) ten; converging ten ] (level_through (at (-5) 1))));
  (* two lenses apart: the first image is 30 beyond the first lens, 10 in
     front of the second, whose focal length is 5 *)
  expect "lenses of 10 and 5 centimetres, 40 apart, and an object 15 from the first"
    (system_image [ converging ten; converging ~place:(of_int 40) (of_int 5) ] ~distance:(of_int 15) = Real (ten, of_int 2));
  expect "the same lenses 32 apart: the second is a magnifying glass"
    (match system_image [ converging ten; converging ~place:(of_int 32) (of_int 5) ] ~distance:(of_int 15) with Virtual _ -> true | _ -> false);
  expect "the same lenses 35 apart: no image" (system_image [ converging ten; converging ~place:(of_int 35) (of_int 5) ] ~distance:(of_int 15) = Nowhere);
  (* the focal length from an object and its image *)
  expect "an object at 30 and a screen at 15" (focal_for ~distance:(of_int 30) ~screen:(of_int 15) = ten);
  expect "an object at 10 and a screen at 40" (focal_for ~distance:ten ~screen:(of_int 40) = of_int 8);
  expect "an object at 2 and a screen at 3" (focal_for ~distance:(of_int 2) ~screen:(of_int 3) = fraction 6 5);
  (* a mirror of radius 20 centimetres *)
  let twenty = of_int 20 in
  let shown distance = mirror_image ~radius:twenty ~distance:(of_int distance) in
  expect "an object 30 centimetres from a mirror of radius 20" (shown 30 = Real (of_int 15, fraction 1 2));
  expect "an object 15 centimetres from it" (shown 15 = Real (of_int 30, of_int 2));
  expect "an object at the centre of the mirror" (shown 20 = Real (twenty, one));
  expect "an object at the focus of the mirror" (shown 10 = Nowhere);
  expect "an object inside the focus of the mirror, as in a shaving mirror" (shown 5 = Virtual (of_int (-10), of_int (-2)));
  (let back = reflected ~radius:twenty (level_through (at (-30) 2)) in
   expect "a parallel ray comes back through the focus of the mirror" (crossing back = of_int (-10) && back.from = at 0 2);
   let by_vertex = reflected ~radius:twenty (ray_through (at (-30) 3) (at 0 0)) in
   expect "a ray to the vertex comes back as steep on the other side" (by_vertex.slope = fraction 1 10 && by_vertex.from = at 0 0);
   let by_centre = ray_through (at (-30) 2) (at (-20) 0) in
   expect "a ray through the centre comes back on itself" (reflected ~radius:twenty by_centre = { from = at 0 (-4); slope = by_centre.slope }));
  expect "an object behind the mirror is refused" (refused (fun () -> image_by_mirror ~radius:twenty (at 3 1)));
  expect "a mirror without a radius is refused" (refused (fun () -> reflected ~radius:nothing (level_through (at (-3) 1))));
  (* the object for an image of a size *)
  expect "an image twice as high by a lens of 10"
    (object_for ~focal:ten ~times_as_high:(of_int 2) ~upright:false = (at 30 (-2), of_int 15)
    && object_for ~focal:ten ~times_as_high:(of_int 2) ~upright:true = (at (-10) 2, of_int 5));
  expect "an image half as high by a lens of 10" (object_for ~focal:ten ~times_as_high:(fraction 1 2) ~upright:false = ({ x = of_int 15; y = fraction (-1) 2 }, of_int 30));
  (* searching *)
  (let product x = times (minus x (of_int 2)) (minus x (of_int 5)) in
   expect "the places where a quantity is nothing" (zeros_on_grid product ~after:nothing ~before:ten ~step:(fraction 1 2) = [ of_int 2; of_int 5 ]);
   expect "the ends are not places" (zeros_on_grid product ~after:(of_int 2) ~before:(of_int 5) ~step:(fraction 1 2) = []);
   expect "a place between those of the grid is refused" (refused (fun () -> zeros_on_grid (fun x -> minus x (fraction 7 3)) ~after:nothing ~before:ten ~step:(fraction 1 2)));
   expect "a step that is nothing is refused" (refused (fun () -> zeros_on_grid product ~after:nothing ~before:ten ~step:nothing)));
  expect "a lens of 10 between an object and a screen 45 apart" (places_of_lens ~focal:ten ~apart:(of_int 45) = [ of_int 15; of_int 30 ]);
  expect "a lens of 10 between an object and a screen 40 apart" (places_of_lens ~focal:ten ~apart:(of_int 40) = [ of_int 20 ]);
  expect "a lens of 10 between an object and a screen 39 apart" (places_of_lens ~focal:ten ~apart:(of_int 39) = []);
  expect "places that are not at half centimetres are refused" (refused (fun () -> places_of_lens ~focal:ten ~apart:(of_int 47)));
  (* units *)
  expect "a lens of 25 centimetres is one of 4 dioptres"
    (dioptres_of_metres (metres_of_centimetres (of_int 25)) = of_int 4 && centimetres_of_metres (metres_of_dioptres (of_int 4)) = of_int 25);
  expect "a lens of 8 dioptres" (centimetres_of_metres (metres_of_dioptres (of_int 8)) = fraction 25 2);
  (* an image nearly as far as the object is beyond the focus *)
  expect "the nearness of an image" (nearness ~image:(of_int 100) ~beyond:(of_int 97) = fraction 3 100 && nearness ~image:(of_int 100) ~beyond:(of_int 103) = fraction 3 100);
  expect "what is turned away" (turned_away (fraction 1 100) && turned_away (fraction 1 101) && not (turned_away (fraction 1 99)));
  expect "what is close" (close_by (fraction 1 20) && close_by (fraction 1 99) && (not (close_by (fraction 1 19))) && not (close_by (fraction 1 100)));
  expect "the pairs that the lens is not asked with" (pairs_where turned_away image_of_lens = pairs_turned_away);
  expect "the pairs that the mirror is not asked with" (pairs_where turned_away image_of_mirror = pairs_turned_away);
  expect "the pairs that are close" (pairs_where close_by image_of_lens = pairs_where close_by image_of_mirror && List.mem "5 and 8" (pairs_where close_by image_of_lens));
  (* reading *)
  expect "a sentence is read" (read "a [`#`] b [`@`] c [`@`]." "a [`3`] b [`12`] c [`\\frac{1}{2}`]." = [ "3"; "12"; "\\frac{1}{2}" ]);
  expect "the numbers of a sentence" (numbers "a [`#`] b [`#`]?" "a [`3`] b [`12`]?" = [ 3; 12 ]);
  List.iter
    (fun prompt -> expect ("this sentence should be refused: " ^ prompt) (refused (fun () -> numbers "a [`#`] b [`#`] c." prompt)))
    [ "a [`3`] b [`1`] c"; "a [`3`] b [`2`] c.."; "a [`3`] b [`02`] c."; "a [`3`] b [`x`] c."; " a [`3`] b [`2`] c."; "a [`3`] b [`\\frac{1}{2}`] c."; "a [`3`] b [`2`] cx" ];
  expect "a number in LaTeX" (latex_number "4" = of_int 4 && latex_number "\\frac{1}{3}" = fraction 1 3 && latex_number "\\frac{7}{2}" = fraction 7 2);
  List.iter
    (fun text -> expect ("this number in LaTeX should be refused: " ^ text) (refused (fun () -> latex_number text)))
    [ "\\frac{2}{4}"; "\\frac{3}{1}"; "\\frac{01}{2}"; "-\\frac{1}{2}"; "1/2"; "\\frac{1}{2} "; "0.5" ];
  expect "one wording of several"
    (one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "b [`7`]." = ("that", [ 7 ])
    && refused (fun () -> one_wording [ ("this", "a [`#`]."); ("that", "b [`#`].") ] "c [`7`].")
    && refused (fun () -> one_wording [ ("this", "a [`#`]."); ("that", "a [`#`].") ] "a [`7`]."));
  expect "a 1 before a unit in the plural is seen"
    (one_before_a_unit "of focal length [`1`] centimetres." && one_before_a_unit "of power [`1`] dioptres" && one_before_a_unit "that is [`1`] times as high"
    && (not (one_before_a_unit "is [`1`] over its focal length"))
    && not (one_before_a_unit "of [`11`] centimetres and [`21`] dioptres"));
  expect "the whole numbers between two" (ints 3 6 = [ 3; 4; 5; 6 ] && ints 4 4 = [ 4 ]);
  (* what WeBWorK tells apart *)
  expect "1% away is not enough" (not (told_apart ~whole:false 100.0 101.0));
  expect "more than 1% away is" (told_apart ~whole:false 100.0 101.1 && told_apart ~whole:false 12.5 (-12.5));
  expect "a whole answer and another number" (told_apart ~whole:true 100.0 100.5 && told_apart ~whole:true 0.0 3.0);
  expect "a whole answer and a number too near" (not (told_apart ~whole:true 100.0 100.1));
  expect "a whole answer and itself" ((not (told_apart ~whole:true 2000.0 2000.0)) && not (told_apart ~whole:true 0.0 0.0));
  expect "a large whole answer and another number" (told_apart ~whole:true 2000.0 2001.0);
  (* answers as they are written *)
  expect "numbers are read"
    (reading (Rhema_engine.Num (Rhema_number.make 6 2)) = of_int 3 && reading (Rhema_engine.Num (Rhema_number.make 7 2)) = fraction 7 2);
  List.iter
    (fun (name, value) -> expect (name ^ " is refused") (refused (fun () -> reading value)))
    [ ("a text", Rhema_engine.Text "3"); ("a plain number", Rhema_engine.Plain (Rhema_engine.Num (Rhema_number.of_int 3))) ]

(* ---- The questions ----------------------------------------------------------- *)

(* How many questions are generated at each budget: enough at the first two
   for every pair of numbers that is looked for by name to come up. *)
let questions_at = function 1 -> 14000 | 2 -> 16000 | _ -> 6000
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ("distances_subtracted", "takes the focal length from the distance of the object");
    ("reciprocals_added", "adds the reciprocals of the distance of the object and of the focal length, where one is to be taken from the other");
    ("not_inverted", "adds or subtracts the reciprocals and does not turn the result over"); ("distances_added", "adds the two distances");
    ("mean_taken", "takes the mean of the two distances"); ("centimetres_kept", "leaves out the factor 100 between centimetres and metres");
    ("ratio_inverted", "turns the ratio over");
    ("focal_ratio", "divides the focal length by the distance of the object, not by the distance of the object beyond the focus");
    ("focal_lengths_added", "adds the two focal lengths"); ("sign_ignored", "treats the diverging lens as a converging one");
    ("radius_as_focal", "takes the radius of the mirror for its focal length"); ("image_distance_given", "gives the distance of the image");
    ("same_side_assumed", "takes the image to be on the same side as the object, as for a magnifying glass"); ("focal_given", "gives the focal length");
    ("half_distance", "puts the lens half way between the object and the screen");
    ("separation_ignored", "takes the first image at its distance from the first lens, and forgets the distance between the lenses");
    ("lenses_combined", "puts the two lenses together as if they touched") ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* The kinds, their prices, the mistakes that bear on them, and the type of
   their answers (a whole number, or a number that is whole in some
   questions and a fraction in others). Every answer is positive. *)
type shape = Whole | Whole_or_fraction

let kinds =
  [ ("image_distance", 1, [ "distances_subtracted"; "reciprocals_added"; "not_inverted" ], Whole_or_fraction);
    ("focal_length", 1, [ "not_inverted"; "distances_added"; "mean_taken" ], Whole_or_fraction); ("lens_power", 1, [ "centimetres_kept" ], Whole_or_fraction);
    ("focal_from_power", 1, [ "centimetres_kept" ], Whole_or_fraction); ("image_height", 2, [ "ratio_inverted"; "focal_ratio" ], Whole_or_fraction);
    ("lenses_in_contact", 2, [ "not_inverted"; "focal_lengths_added"; "sign_ignored" ], Whole_or_fraction);
    ("mirror_image", 2, [ "distances_subtracted"; "radius_as_focal" ], Whole_or_fraction);
    ("object_for_size", 3, [ "image_distance_given"; "same_side_assumed" ], Whole_or_fraction); ("nearer_place", 3, [ "focal_given"; "half_distance" ], Whole);
    ("two_lenses", 3, [ "separation_ignored"; "lenses_combined" ], Whole_or_fraction) ]

let lookup k = List.find_opt (fun (name, _, _, _) -> name = k) kinds

(* The members of a list that are in another, in the order of the first. *)
let those_of all some = List.filter (fun name -> List.mem name some) all

(* The mistakes that some question of a kind has listed. *)
let listed : (string * string, unit) Hashtbl.t = Hashtbl.create 64

let examine k p (q : Rhema_engine.question) =
  let bearing, shape = match lookup k with Some (_, _, bearing, shape) -> (bearing, shape) | None -> ([], Whole) in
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
              (* a mistake that leads to nothing, or that comes to the right
                 answer, is not one here *)
              let slips = List.filter_map (fun (name, slip) -> match slip with Some slip when slip <> want -> Some (name, slip) | _ -> None) slips in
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
                fail
                  (Printf.sprintf "%s: the mistakes listed are [%s], not [%s], for %S" k (String.concat ", " names)
                     (String.concat ", " due) p);
              List.iter
                (fun (m : Rhema_engine.mistaken) ->
                  (match List.assoc_opt m.mistake said with
                   | Some words ->
                       if m.description <> words then
                         fail (Printf.sprintf "%s is described as %S, not %S" m.mistake m.description words)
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
                          | Some slip when given <> slip ->
                              fail (Printf.sprintf "%s: %s gives %s, worked out %s, for %S" k m.mistake (show given) (show slip) p)
                          | _ -> ()))
                  | _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                made))

let () =
  trials ();
  (* the mistakes that bear on a kind are in the order of their declarations *)
  List.iter
    (fun (k, _, bearing, _) -> if those_of declared_order bearing <> bearing then fail (k ^ ": its mistakes are not in the order of the header"))
    kinds;
  if List.length said <> 17 then fail "the header speaks of seventeen mistakes";
  let base = load_file "lenses.rhm" in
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
          if one_before_a_unit p then fail (Printf.sprintf "%s: a unit in the plural after 1, for %S" k p);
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
    (fun (k, _, bearing, _) ->
      List.iter (fun name -> if not (Hashtbl.mem listed (k, name)) then fail (Printf.sprintf "%s: no question lists the mistake %s" k name)) bearing)
    kinds;
  List.iter
    (fun name -> if not (List.exists (fun (_, _, bearing, _) -> List.mem name bearing) kinds) then fail ("a mistake that bears on no kind: " ^ name))
    declared_order;
  (* Every choice the grammar offers is taken at least once, and no other. *)
  let range first last = List.map string_of_int (ints first last) in
  let numbers = List.map string_of_int in
  (* the eight numbers of the power form *)
  let powers = numbers [ 4; 5; 8; 16; 20; 25; 40; 50 ] in
  (* a lens or a mirror with an object beyond its focus *)
  let beyond_focus k focal image_of =
    [ (Printf.sprintf "%s: %s" k focal, numbers focal_lengths_offered); (k ^ ": distance beyond the focus", numbers distances_beyond_offered);
      (k ^ ": the image is within five per cent of the distance beyond the focus with", pairs_where close_by image_of) ]
  in
  let contact second lowest =
    [ (Printf.sprintf "lenses_in_contact: focal length of the first lens with a %s one" second, range 5 30);
      (Printf.sprintf "lenses_in_contact: focal length of the %s second lens" second, range lowest 60) ]
  in
  (* A diverging lens of 6 to 9 centimetres goes with one to four converging
     lenses only, the shorter ones: it is offered, and need not come up. *)
  let seldom = [ ("lenses_in_contact: focal length of the diverging second lens", range 6 9) ] in
  (* the twelve places of a lens between an object and a screen, by the
     distance apart and the focal length *)
  let places =
    List.map
      (fun (apart, focal) -> pair_name apart focal)
      [ (25, 6); (36, 8); (45, 10); (48, 9); (49, 12); (50, 8); (50, 12); (54, 12); (64, 15); (75, 12); (80, 15); (90, 20) ]
  in
  let first_lenses = List.concat_map (fun focal -> List.map (fun lengths -> Printf.sprintf "%d and %s" focal lengths) [ "3/2"; "2"; "3" ]) [ 6; 8; 10; 12; 20 ] in
  let sorts =
    List.filter_map
      (fun (k, _, _, shape) -> if shape = Whole_or_fraction then Some (k ^ ": the answer is", [ "a whole number"; "a fraction" ]) else None)
      kinds
  in
  let choices =
    beyond_focus "image_distance" "focal length" image_of_lens
    @ [ ("focal_length: distance of the object", range 10 60);
        ("focal_length: distance of the screen", range 10 60); ("lens_power: focal length", powers); ("focal_from_power: power", powers);
        ("image_height: focal length", range 5 20); ("image_height: distance beyond the focus", range 2 30);
        ("image_height: height of the object", range 2 9); ("lenses_in_contact: second lens", [ "converging"; "diverging" ]) ]
    @ contact "converging" 5 @ contact "diverging" 10
    @ [ ("lenses_in_contact: the diverging lens has the longer focal length by", [ "1 centimetre"; "more" ]) ]
    @ beyond_focus "mirror_image" "half the radius" image_of_mirror
    @ [ ("mirror_image: with the radius for the focal length there is", [ "an image in front of the mirror"; "an image behind the mirror" ]);
        ("object_for_size: focal length", range 6 30); ("object_for_size: times as high", [ "2"; "3"; "4"; "5"; "1/2"; "1/3" ]);
        ("nearer_place: distance apart and focal length", places);
        ("two_lenses: first focal length and the object's distance in focal lengths", first_lenses); ("two_lenses: second focal length", range 4 12);
        ("two_lenses: first image beyond the focus of the second lens", range 2 12);
        ( "two_lenses: forgetting the distance between the lenses gives",
          [ "a real image elsewhere"; "the right answer"; "no image"; "an image on the object's side" ] ) ]
    @ sorts
  in
  List.iter
    (fun (topic, offered) ->
      let met = Option.value ~default:[] (Hashtbl.find_opt noted topic) in
      List.iter (fun choice -> if not (List.mem choice met) then fail (Printf.sprintf "never generated: %s %s" topic choice)) offered;
      let offered = offered @ Option.value ~default:[] (List.assoc_opt topic seldom) in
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
  if !failures = 0 then print_endline "Rhema lenses tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d lenses test(s) failed." !failures);
    exit 1
  end
