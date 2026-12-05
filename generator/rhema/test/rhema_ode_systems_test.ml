(* Independent checks for ode_systems.rhm. Nothing here uses the grammar's
   formulas, and nothing is read from the grammar's attributes but `kind`.
   Every question is matched against the whole sentence of its form, each
   number in the sentence is read from a group, and the answer is found again
   from what was read by letting the printed system run: its two right sides
   are stepped forward in time by the classical Runge-Kutta rule, in floating
   point and in small steps, and the solution is read where the question
   asks for it. No e^(k t) is written down anywhere: even the growth of a
   single eigenvalue up to the time ln 2 is the solution of u' = k u stepped
   from 1. What is not a motion (the point of rest, the constants of a
   solution) is found by solving the two linear equations by elimination and
   putting the solution back. The engine's exact answer must agree with what
   is found to one part in a thousand million. Form by form:

   - velocity: the two printed right sides are evaluated at the printed
     point. The mistake rows_as_columns gives the first equation the two
     coefficients of x and the second the two of y; where the coefficient of
     y in x' is that of x in y' this is the right answer and is not listed.
   - path_slope: the two right sides are evaluated at the point and the rate
     of y is divided by the rate of x, which must not be 0 (the promise).
     The path itself is then followed for a short time forwards and
     backwards from the point, and the line through the two places reached
     must have that slope. The mistake ratio_inverted divides the other way
     round; it cannot be worked where the rate of y is 0 and is the right
     answer where the two rates are equal or opposite. The mistake
     position_slope divides the y of the point by its x, which is the right
     answer where the velocity points along the line from the origin.
   - uncoupled_value: the system is stepped from the printed start to the
     time ln 2. The mistake exponent_as_factor multiplies each coordinate of
     the start by twice its rate; with the rates 1 and 2 only, that is the
     right answer (2 = 2^1 and 4 = 2^2).
   - rest_point: the two right sides, set to 0, are two linear equations;
     they are solved by elimination, and both right sides must vanish at the
     solution. The promise: the equations are not multiples of each other
     (the elimination would stop). The mistake sign_lost solves the
     equations with the constants on the other side as they stand.
   - starting_constants: the two printed vectors, the first of which begins
     with 1, give two linear equations for c_1 and c_2, solved by
     elimination. The promises: the two powers of e differ and are among
     -2, -1, 1, 2 and 3, and the vectors are (1, n) and (m, 1 + m n). The
     mistake vectors_as_rows solves the system with the four numbers read
     across; where the two vectors make a symmetric array nothing changes.
   - path_through: the system is stepped from the printed point until x has
     the printed value (the last step is halved until x is there), and y is
     read. The promises: the rate of y is 2, 3, -1 or -2 times that of x,
     and the x asked for is twice or three times that of the point. The
     mistake linear_assumed multiplies y by what x was multiplied by, and
     rate_as_power raises that factor to the rate of y, which changes
     nothing where the rate of x is 1.
   - coexistence_point: each bracket of the two right sides is a function of
     one coordinate that falls or rises throughout, so it is 0 at one place
     only, found by halving an interval. Both right sides must vanish at the
     point found, and among the points with whole coordinates from 1 to 60
     it must be the only one at which they do. The mistake
     coordinates_exchanged is the point read the other way round, and
     ratios_inverted takes one over each coordinate.
   - value_at_time: the system with the printed matrix is stepped from the
     printed start to the time ln 2. Apart from that, the eigenvalues are
     searched for among the whole numbers as roots of the characteristic
     polynomial, an eigenvector of each is searched for among the vectors of
     small whole numbers, the start is split into two eigenvectors by
     elimination, and each part is multiplied by the growth of its
     eigenvalue: the sum must be the place reached by stepping. The mistake
     eigenvalues_exchanged multiplies each part by the growth of the other
     eigenvalue, and start_scaled multiplies the start by the growth of the
     larger one.
   - limiting_ratio: the system is stepped far forward, the solution being
     brought back to size 1 after every step, until y / x has settled; it
     must be the slope of the eigenvector found for the larger eigenvalue.
     The mistake smaller_eigenvalue is the slope of the other eigenvector,
     which must be where y / x settles when the system is run backwards;
     start_ratio divides the printed y(0) by the printed x(0). The promise:
     x(0) is not 0.
   - turning_period: the system is stepped from (1, 0) until the solution
     is on the ray from the origin through its start again, on the same
     side of the origin; the moment is found by halving the last step, the
     solution must be back at its start there, and a solution from another
     start must take the same time. That time must be the engine's multiple
     of pi. The promises: the matrix has trace 0 and a determinant that is
     the square of a whole number from 2 to 8. The mistake root_not_taken
     divides 2 pi by the determinant, and frequency_given divides 2 pi by
     the period found.
   - fed_value: the system is stepped from the printed start to the time
     ln 2 and y is read; the split of the start into eigenvectors must give
     the same. The mistake exponent_as_factor multiplies the two parts of y
     by twice their eigenvalues, which here and there comes to the right
     answer; coupling_ignored steps y' = b y alone. The promise: the
     coefficient of x in y' is a whole number from -3 to 3, not 0, times
     the difference of the two rates, which is not 0.

   For both forms with a matrix and a start, the promises of the header are
   checked on the printed matrix: two different whole eigenvalues among -2,
   -1, 1, 2 and 3, eigenvectors (1, n) and (m, 1 + m n) with m and n among
   -2, -1, 1 and 2, and a start that is a whole multiple, not 0 and of size
   3 at most, of each.

   Besides the answers: the mistakes a form declares are listed on each of
   its questions, in the order of their declarations, each with the value
   found here, described in the words of the header's list, and far enough
   from the right answer for WeBWorK's grading (one part in a thousand) not
   to take it for right: more than 1% away, for a point in some coordinate;
   or, where the right answer is a whole number, which the engine has graded
   more tightly, a different number more than 0.2% away below 1000. A
   mistake that comes to the right answer or cannot be worked is left out,
   and only then; which mistakes are ever left out is pinned. No coordinate
   of a point reaches 1000, and the period, the one answer with pi, is
   graded with the functions switched off. Each kind appears at its price
   alone and spends its budget; a budget outside 1..3 gives no question; the
   budget the grammar sets itself is the middle price; and the numbers each
   form is asked with are exactly those the grammar offers, none missing and
   none more. The ranges and the descriptions are the only things taken from
   the grammar. The weights are not looked at.

   The working of this file is itself tried first: the stepping, the
   halving, the elimination and the searches on examples with known
   answers. *)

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

(* Two numbers that agree to one part in a thousand million, or to that much
   of a unit where they are small. *)
let same a b = Float.abs (a -. b) <= 1e-9 *. Float.max 1.0 (Float.max (Float.abs a) (Float.abs b))

(* The whole number that a number is, if it is one. *)
let whole x =
  let nearest = Float.round x in
  if Float.abs (x -. nearest) <= 1e-9 then Some (int_of_float nearest) else None

let whole_of what x = match whole x with Some n -> n | None -> failwith (Printf.sprintf "%s is %.12g, not a whole number" what x)

(* A number as it is noted: -0 is 0. *)
let show x = Printf.sprintf "%g" (x +. 0.0)

(* ---- Numerical working ---------------------------------------------------- *)

(* Where g, which has one sign at `low` and the other at `high`, is 0
   between them: by halving the interval until it cannot be halved. *)
let root g low high =
  let at_low = g low and at_high = g high in
  if at_low = 0.0 then low
  else if at_high = 0.0 then high
  else if at_low > 0.0 = (at_high > 0.0) then failwith "the sign does not change in the interval"
  else begin
    let a = ref low and b = ref high and found = ref None in
    while !found = None do
      let m = (!a +. !b) /. 2.0 in
      if m <= !a || m >= !b then found := Some !a
      else
        let at_m = g m in
        if at_m = 0.0 then found := Some m else if at_m > 0.0 = (at_low > 0.0) then a := m else b := m
    done;
    match !found with Some x -> x | None -> low
  end

(* The one solution of a x + b y = e and c x + d y = f, by elimination: a
   multiple of one equation is taken from the other, so that x goes out of
   it. The solution is put back into both equations. *)
let solve (a, b, e) (c, d, f) =
  let (a, b, e), (c, d, f) = if Float.abs a >= Float.abs c then ((a, b, e), (c, d, f)) else ((c, d, f), (a, b, e)) in
  if a = 0.0 then failwith "the two equations do not have one solution: there is no x in them";
  let times = c /. a in
  let left = d -. (times *. b) and right = f -. (times *. e) in
  if Float.abs left <= 1e-12 then failwith "the two equations do not have one solution: one side is a multiple of the other";
  let y = right /. left in
  let x = (e -. (b *. y)) /. a in
  if not (same ((a *. x) +. (b *. y)) e && same ((c *. x) +. (d *. y)) f) then failwith "the solution does not satisfy the equations";
  (x, y)

(* A system: the rates of x and of y at a place. No system here depends on
   the time. *)
type system = float -> float -> float * float

(* The system with a matrix of whole numbers. *)
let linear (a, b, c, d) : system =
  let a = float_of_int a and b = float_of_int b and c = float_of_int c and d = float_of_int d in
  fun x y -> ((a *. x) +. (b *. y), (c *. x) +. (d *. y))

(* One step of the classical Runge-Kutta rule. *)
let step (f : system) h (x, y) =
  let half = h /. 2.0 in
  let x1, y1 = f x y in
  let x2, y2 = f (x +. (half *. x1)) (y +. (half *. y1)) in
  let x3, y3 = f (x +. (half *. x2)) (y +. (half *. y2)) in
  let x4, y4 = f (x +. (h *. x3)) (y +. (h *. y3)) in
  (x +. (h *. (x1 +. (2.0 *. x2) +. (2.0 *. x3) +. x4) /. 6.0), y +. (h *. (y1 +. (2.0 *. y2) +. (2.0 *. y3) +. y4) /. 6.0))

(* The solution after a time, in a number of equal steps. *)
let flow ~steps f duration start =
  let h = duration /. float_of_int steps in
  let rec go state left = if left = 0 then state else go (step f h state) (left - 1) in
  go start steps

(* The time that the questions call ln 2: the float logarithm, nothing
   more. *)
let ln_2 = log 2.0

(* Where the solution of the system with a matrix of whole numbers is at
   the time ln 2, from a start of whole numbers. What has been stepped once
   is kept. *)
let at_ln_2 =
  let known = Hashtbl.create 4096 in
  fun matrix ((p, q) as start) ->
    match Hashtbl.find_opt known (matrix, start) with
    | Some place -> place
    | None ->
        let place = flow ~steps:1000 (linear matrix) ln_2 (float_of_int p, float_of_int q) in
        Hashtbl.replace known (matrix, start) place;
        place

(* By how much a quantity that grows at the rate k times itself has been
   multiplied at the time ln 2: u' = k u stepped from 1. *)
let growth k = fst (at_ln_2 (k, 0, 0, 0) (1, 0))

(* What y / x tends to in a system that is linear without constants: the
   solution is stepped far forward and brought back to size 1 after every
   step, which changes no ratio in such a system; the ratio must have
   settled. *)
let ratio_in_the_long_run (f : system) start =
  let h = 1.0 /. 16.0 in
  let unit_size (x, y) =
    let size = Float.max (Float.abs x) (Float.abs y) in
    if size = 0.0 then failwith "the solution is at rest" else (x /. size, y /. size)
  in
  let rec go state left = if left = 0 then state else go (unit_size (step f h state)) (left - 1) in
  let earlier = go (unit_size start) (36 * 16) in
  let later = go earlier (4 * 16) in
  let ratio (x, y) = y /. x in
  if not (same (ratio earlier) (ratio later)) then failwith "the ratio y / x does not settle";
  ratio later

(* The same system run backwards. *)
let backwards (f : system) : system =
 fun x y ->
  let x', y' = f x y in
  (-.x', -.y')

(* The least time after which a solution is back at its start: steps until
   the solution crosses the ray from the origin through its start (it is on
   the line through both, and on the side of the start), the last step
   halved until it is on the ray. The solution must then be at its start. *)
let time_of_return (f : system) (x0, y0) =
  let h = 1.0 /. 1024.0 in
  let across (x, y) = (x0 *. y) -. (y0 *. x) and along (x, y) = (x0 *. x) +. (y0 *. y) in
  let rec go state before time count =
    if count > 100000 then failwith "the solution does not come back"
    else
      let next = step f h state in
      let after = across next in
      if after = 0.0 && along next > 0.0 then (time +. h, next)
      else if before <> 0.0 && after > 0.0 <> (before > 0.0) && along next > 0.0 then
        let part = root (fun part -> across (step f part state)) 0.0 h in
        (time +. part, step f part state)
      else go next after (time +. h) (count + 1)
  in
  let time, (x, y) = go (x0, y0) 0.0 0.0 0 in
  let size = Float.max (Float.abs x0) (Float.abs y0) in
  if Float.abs (x -. x0) > 1e-8 *. size || Float.abs (y -. y0) > 1e-8 *. size then failwith "the solution is not back at its start";
  time

(* The y of a solution at the first moment at which its x has a given
   value: steps until x has passed the value, the last step halved. *)
let y_where_x_is (f : system) start target =
  let h = 1.0 /. 2048.0 in
  let short (x, _) = x -. target in
  let at_start = short start in
  if at_start = 0.0 then failwith "x has the value at the start";
  let rec go state count =
    if count > 100000 then failwith "x never has the value"
    else
      let next = step f h state in
      let after = short next in
      if after = 0.0 then next
      else if after > 0.0 <> (at_start > 0.0) then step f (root (fun part -> short (step f part state)) 0.0 h) state
      else go next (count + 1)
  in
  snd (go start 0)

(* The eigenvalues of a matrix of whole numbers that are whole numbers: the
   roots of its characteristic polynomial, searched for from 100 down to
   -100. *)
let whole_eigenvalues (a, b, c, d) =
  List.filter (fun l -> (l * l) - ((a + d) * l) + ((a * d) - (b * c)) = 0) (List.init 201 (fun n -> 100 - n))

(* An eigenvector of a whole eigenvalue: the smallest vector of whole
   numbers, not both 0, that the matrix multiplies by the eigenvalue, with a
   first entry above 0, or with the entries 0 and 1. Searched for among the
   vectors with entries up to 9 in size. *)
let eigenvector (a, b, c, d) l =
  let fits (x, y) = (a * x) + (b * y) = l * x && (c * x) + (d * y) = l * y in
  let of_size size =
    List.concat_map
      (fun x -> List.filter_map (fun n -> let y = n - size in if max x (abs y) = size && (x > 0 || y > 0) then Some (x, y) else None) (List.init ((2 * size) + 1) Fun.id))
      (List.init (size + 1) Fun.id)
  in
  let rec from size =
    if size > 9 then failwith (Printf.sprintf "no eigenvector with small whole entries for the eigenvalue %d" l)
    else match List.find_opt fits (of_size size) with Some v -> v | None -> from (size + 1)
  in
  from 1

(* A start split into an eigenvector of each of two eigenvalues: the two
   multiples, by elimination, and the two parts. *)
let split matrix (l1, l2) (p, q) =
  let x1, y1 = eigenvector matrix l1 and x2, y2 = eigenvector matrix l2 in
  let fl = float_of_int in
  let alpha, beta = solve (fl x1, fl x2, p) (fl y1, fl y2, q) in
  ((alpha, (alpha *. fl x1, alpha *. fl y1)), (beta, (beta *. fl x2, beta *. fl y2)))

(* ---- Reading a question ---------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

(* A number that multiplies a letter: 1 and -1 are written without their
   digit. *)
let factor text =
  match text with
  | "" -> 1
  | "-" -> -1
  | _ ->
      let n = integer text in
      if abs n <= 1 then failwith ("a factor that should not be written: " ^ text) else n

(* The same after a sign that stands by itself. *)
let size text =
  match text with
  | "" -> 1
  | _ ->
      let n = integer text in
      if n <= 1 then failwith ("a factor that should not be written: " ^ text) else n

let signed sign n = match sign with "+" -> n | "-" -> -n | _ -> failwith ("not a sign: " ^ sign)

let positive text =
  let n = integer text in
  if n <= 0 then failwith ("not a positive number: " ^ text) else n

let words = Str.quote
let a_whole = "\\(-?[0-9]+\\)"
let a_count = "\\([0-9]+\\)"
let a_factor = "\\(-?[0-9]*\\)"
let a_size = "\\([0-9]*\\)"
let a_sign = "\\([-+]\\)"

(* One side of an equation: three groups. *)
let a_side = a_factor ^ "x " ^ a_sign ^ " " ^ a_size ^ "y"
let side f s m = (factor f, signed s (size m))

(* A constant after a side, where there is one: one group. *)
let a_constant = "\\( [-+] [0-9]+\\)?"

let constant = function
  | None -> 0
  | Some text -> signed (String.sub text 1 1) (positive (String.sub text 3 (String.length text - 3)))

let a_point = words "\\left(" ^ a_whole ^ ", " ^ a_whole ^ words "\\right)"

let a_matrix =
  words "\\begin{pmatrix} " ^ a_whole ^ " & " ^ a_whole ^ words " \\\\ " ^ a_whole ^ " & " ^ a_whole ^ words " \\end{pmatrix}"

(* The groups of a sentence that is matched from end to end; a group in a
   part of the sentence that is not there is None. *)
let read count sentence prompt =
  if Str.string_match sentence prompt 0 && Str.match_end () = String.length prompt then
    List.init count (fun n -> match Str.matched_group (n + 1) prompt with text -> Some text | exception Not_found -> None)
  else failwith "the wording is not the expected one"

(* The groups of a sentence all of whose groups are there. *)
let texts count sentence prompt =
  List.map (function Some text -> text | None -> failwith "a number is missing") (read count sentence prompt)

(* What was generated besides the kinds: each choice the grammar offers. *)
let noted : (string, string list) Hashtbl.t = Hashtbl.create 128

let note topic choice =
  let so_far = Option.value ~default:[] (Hashtbl.find_opt noted topic) in
  if not (List.mem choice so_far) then Hashtbl.replace noted topic (choice :: so_far)

let note_number topic n = note topic (string_of_int n)

let note_sides k (a, b, c, d) =
  note_number (k ^ ": x in x'") a;
  note_number (k ^ ": y in x'") b;
  note_number (k ^ ": x in y'") c;
  note_number (k ^ ": y in y'") d

(* What an answer is worth: a number, a point of the plane, or a multiple
   of pi (the multiple itself, pi and all). *)
type worth = Number of float | Place of float * float | Pi_times of float

let show_worth = function
  | Number x -> Printf.sprintf "%.12g" x
  | Place (x, y) -> Printf.sprintf "(%.12g, %.12g)" x y
  | Pi_times x -> Printf.sprintf "%.12g, a multiple of pi" x

let same_worth left right =
  match (left, right) with
  | Number a, Number b | Pi_times a, Pi_times b -> same a b
  | Place (a, b), Place (c, d) -> same a c && same b d
  | _ -> false

(* Whether WeBWorK, which grades to one part in a thousand, tells a mistaken
   answer from the right one: it is more than 1% away, for a point in some
   coordinate. A right answer that is a whole number is graded more tightly
   by the engine (no other whole number passes), so there a different number
   is enough, more than 0.2% away below 1000. *)
let told_apart ~whole right slip =
  let far r s = Float.abs (s -. r) > 0.01 *. Float.abs r in
  match (right, slip) with
  | Number r, (Number s | Pi_times s) when whole -> (not (same s r)) && (Float.abs r >= 1000.0 || Float.abs (s -. r) > 0.002 *. Float.abs r)
  | (Number r | Pi_times r), (Number s | Pi_times s) -> far r s
  | Place (rx, ry), Place (sx, sy) -> far rx sx || far ry sy
  | _ -> false

let functions = "The functions [`x(t)`] and [`y(t)`] satisfy "

let with_matrix =
  words (functions ^ "[`\\begin{pmatrix} x' \\\\ y' \\end{pmatrix} = A \\begin{pmatrix} x \\\\ y \\end{pmatrix}`] with [`A = ") ^ a_matrix

let matrix_of a b c d = (integer a, integer b, integer c, integer d)

(* The rates that the grammar offers, in a system that grows or decays. *)
let rates_offered = [ -2; -1; 1; 2; 3 ]

(* ---- Price 1 ---------------------------------------------------------------- *)

let velocity_sentence =
  Str.regexp
    (words (functions ^ "[`x' = ") ^ a_side ^ words "`] and [`y' = " ^ a_side ^ words "`]. At a certain moment [`x = " ^ a_whole
    ^ words "`] and [`y = " ^ a_whole
    ^ words "`]. Find [`x'`] and [`y'`] at that moment. Enter them as the point [`(x', y')`].")

let examine_velocity prompt =
  match texts 8 velocity_sentence prompt with
  | [ f1; s1; m1; f2; s2; m2; p; q ] ->
      let a, b = side f1 s1 m1 and c, d = side f2 s2 m2 and p = integer p and q = integer q in
      note_sides "velocity" (a, b, c, d);
      note_number "velocity: x" p;
      note_number "velocity: y" q;
      let at matrix = linear matrix (float_of_int p) (float_of_int q) in
      let x', y' = at (a, b, c, d) in
      (* the coefficients read down the columns *)
      let down_x, down_y = at (a, c, b, d) in
      (Place (x', y'), [ ("rows_as_columns", Some (Place (down_x, down_y))) ])
  | _ -> failwith "eight fields were expected"

let slope_sentence =
  Str.regexp
    (words (functions ^ "[`x' = ") ^ a_side ^ words "`] and [`y' = " ^ a_side
    ^ words "`]. Find the slope [`\\frac{dy}{dx}`] of the path that the point [`(x, y)`] follows in the plane, where it passes through [`"
    ^ a_point ^ words "`].")

(* The slope of the line through the places that a solution reaches a short
   time after a point and the same time before it. *)
let slope_of_the_path (f : system) place =
  let h = 1e-5 in
  let x1, y1 = step f h place and x0, y0 = step f (-.h) place in
  (y1 -. y0) /. (x1 -. x0)

let examine_slope prompt =
  match texts 8 slope_sentence prompt with
  | [ f1; s1; m1; f2; s2; m2; p; q ] ->
      let a, b = side f1 s1 m1 and c, d = side f2 s2 m2 and p = integer p and q = integer q in
      note_sides "path_slope" (a, b, c, d);
      note_number "path_slope: x" p;
      note_number "path_slope: y" q;
      let f = linear (a, b, c, d) and place = (float_of_int p, float_of_int q) in
      let across, up = f (fst place) (snd place) in
      if across = 0.0 then failwith "the rate of x is 0 where the slope is asked";
      note "path_slope: the rate of y is" (if up = 0.0 then "0" else "not 0");
      let slope = up /. across in
      let followed = slope_of_the_path f place in
      if Float.abs (followed -. slope) > 1e-6 *. Float.max 1.0 (Float.abs slope) then
        failwith (Printf.sprintf "the path has the slope %.9g there, not %.9g" followed slope);
      ( Number slope,
        [ ("ratio_inverted", if up = 0.0 then None else Some (Number (across /. up)));
          ("position_slope", Some (Number (float_of_int q /. float_of_int p))) ] )
  | _ -> failwith "eight fields were expected"

let uncoupled_sentence =
  Str.regexp
    (words (functions ^ "[`x' = ") ^ a_factor ^ words "x`] and [`y' = " ^ a_factor ^ words "y`], with [`x(0) = " ^ a_whole
    ^ words "`] and [`y(0) = " ^ a_whole
    ^ words "`]. Find the point [`(x(\\ln 2), y(\\ln 2))`].")

let examine_uncoupled prompt =
  match texts 4 uncoupled_sentence prompt with
  | [ a; b; p; q ] ->
      let a = factor a and b = factor b and p = integer p and q = integer q in
      note_number "uncoupled_value: rate of x" a;
      note_number "uncoupled_value: rate of y" b;
      note_number "uncoupled_value: x(0)" p;
      note_number "uncoupled_value: y(0)" q;
      let x, y = at_ln_2 (a, 0, 0, b) (p, q) in
      (Place (x, y), [ ("exponent_as_factor", Some (Place (float_of_int (2 * a * p), float_of_int (2 * b * q)))) ])
  | _ -> failwith "four fields were expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

let rest_sentence =
  Str.regexp
    (words (functions ^ "[`x' = ") ^ a_side ^ a_constant ^ words "`] and [`y' = " ^ a_side ^ a_constant
    ^ words "`]. Find the point [`(x, y)`] at which the system is at rest: both [`x'`] and [`y'`] are [`0`] there. Enter it as a point.")

let examine_rest prompt =
  match read 8 rest_sentence prompt with
  | [ Some f1; Some s1; Some m1; e; Some f2; Some s2; Some m2; f ] ->
      let a, b = side f1 s1 m1 and c, d = side f2 s2 m2 and e = constant e and f = constant f in
      note_sides "rest_point" (a, b, c, d);
      let sign n = if n > 0 then "above 0" else if n < 0 then "below 0" else "not there" in
      note "rest_point: the constant of x' is" (sign e);
      note "rest_point: the constant of y' is" (sign f);
      let fl = float_of_int in
      (* the constants go to the other side, with their signs changed *)
      let x, y = solve (fl a, fl b, fl (-e)) (fl c, fl d, fl (-f)) in
      let x', y' = linear (a, b, c, d) x y in
      if not (same (x' +. fl e) 0.0 && same (y' +. fl f) 0.0) then failwith "the system is not at rest at the point found";
      note_number "rest_point: x at rest" (whole_of "x at the point of rest" x);
      note_number "rest_point: y at rest" (whole_of "y at the point of rest" y);
      (* and with their signs as they were *)
      let kept_x, kept_y = solve (fl a, fl b, fl e) (fl c, fl d, fl f) in
      (Place (x, y), [ ("sign_lost", Some (Place (kept_x, kept_y))) ])
  | _ -> failwith "a side of an equation is missing"

let constants_sentence =
  Str.regexp
    (words "Every solution of a certain system of differential equations is [`\\begin{pmatrix} x \\\\ y \\end{pmatrix} = c_1 e^{"
    ^ a_factor
    ^ words "t} \\begin{pmatrix} 1 \\\\ " ^ a_whole
    ^ words " \\end{pmatrix} + c_2 e^{" ^ a_factor
    ^ words "t} \\begin{pmatrix} " ^ a_whole ^ words " \\\\ " ^ a_whole
    ^ words " \\end{pmatrix}`] for some constants [`c_1`] and [`c_2`]. Find them for the solution with [`x(0) = "
    ^ a_whole ^ words "`] and [`y(0) = " ^ a_whole
    ^ words "`]. Enter them as the point [`(c_1, c_2)`].")

let examine_constants prompt =
  match texts 7 constants_sentence prompt with
  | [ k1; n; k2; m; last; p; q ] ->
      let k1 = factor k1 and k2 = factor k2 and n = integer n and m = integer m and last = integer last and p = integer p and q = integer q in
      if k1 = k2 then failwith "the two powers of e are the same";
      if not (List.mem k1 rates_offered && List.mem k2 rates_offered) then failwith "a power of e that is not among -2, -1, 1, 2 and 3";
      if last <> 1 + (m * n) then failwith "the second vector is not (m, 1 + m n)";
      note_number "starting_constants: power of e with c_1" k1;
      note_number "starting_constants: power of e with c_2" k2;
      note_number "starting_constants: second entry of the first vector" n;
      note_number "starting_constants: first entry of the second vector" m;
      let fl = float_of_int in
      (* at the time 0 both powers of e are 1 *)
      let c1, c2 = solve (1.0, fl m, fl p) (fl n, fl last, fl q) in
      note_number "starting_constants: c_1" (whole_of "c_1" c1);
      note_number "starting_constants: c_2" (whole_of "c_2" c2);
      (* the four numbers read across: the vectors (1, m) and (n, 1 + m n) *)
      let r1, r2 = solve (1.0, fl n, fl p) (fl m, fl last, fl q) in
      (Place (c1, c2), [ ("vectors_as_rows", Some (Place (r1, r2))) ])
  | _ -> failwith "seven fields were expected"

let path_sentence =
  Str.regexp
    (words (functions ^ "[`x' = ") ^ a_factor ^ words "x`] and [`y' = " ^ a_factor
    ^ words "y`]. The path of one solution in the plane passes through the point [`"
    ^ a_point
    ^ words "`]. Find [`y`] at the point of this path where [`x = "
    ^ a_whole ^ words "`].")

let examine_path prompt =
  match texts 5 path_sentence prompt with
  | [ a; b; p; q; target ] ->
      let a = factor a and b = factor b and p = integer p and q = integer q and target = integer target in
      if a <= 0 || p <= 0 then failwith "x does not grow from a positive start";
      if b mod a <> 0 then failwith "the rate of y is not a whole multiple of the rate of x";
      if target mod p <> 0 then failwith "the x asked for is not a whole multiple of the x of the point";
      note_number "path_through: rate of x" a;
      note_number "path_through: rate of y over rate of x" (b / a);
      note_number "path_through: x of the point" p;
      note_number "path_through: y of the point" q;
      note_number "path_through: x asked for over x of the point" (target / p);
      let fl = float_of_int in
      let y = y_where_x_is (linear (a, 0, 0, b)) (fl p, fl q) (fl target) in
      let stretch = fl target /. fl p in
      (Number y, [ ("linear_assumed", Some (Number (fl q *. stretch))); ("rate_as_power", Some (Number (fl q *. (stretch ** fl b)))) ])
  | _ -> failwith "five fields were expected"

let coexistence_sentence =
  Str.regexp
    (words "The numbers [`x`] of prey and [`y`] of predators, both in hundreds, satisfy [`x' = x(" ^ a_count ^ " - " ^ a_size
    ^ words "y)`] and [`y' = y(" ^ a_size ^ "x - " ^ a_count
    ^ words ")`]. Find the point [`(x, y)`], with neither number [`0`], at which both numbers stay constant. Enter it as a point.")

let examine_coexistence prompt =
  match texts 4 coexistence_sentence prompt with
  | [ births; eaten; fed; deaths ] ->
      let births = positive births and eaten = size eaten and fed = size fed and deaths = positive deaths in
      note_number "coexistence_point: y in the bracket of x'" eaten;
      note_number "coexistence_point: x in the bracket of y'" fed;
      let fl = float_of_int in
      let prey_bracket y = fl births -. (fl eaten *. y) and hunter_bracket x = (fl fed *. x) -. fl deaths in
      let f : system = fun x y -> (x *. prey_bracket y, y *. hunter_bracket x) in
      (* the first bracket falls as y grows and the second rises as x grows
         (the factors are positive), so each is 0 at one place only *)
      let y = root prey_bracket 0.0 1000.0 and x = root hunter_bracket 0.0 1000.0 in
      let x', y' = f x y in
      if not (same x' 0.0 && same y' 0.0) then failwith "the numbers do not stay constant at the point found";
      let x_whole = whole_of "the number of prey" x and y_whole = whole_of "the number of predators" y in
      note_number "coexistence_point: prey" x_whole;
      note_number "coexistence_point: predators" y_whole;
      (* among the whole points with neither number 0, it is the only one *)
      let upto = List.init 60 (fun n -> n + 1) in
      let constant_at =
        List.concat_map
          (fun u -> List.filter_map (fun v -> if u * (births - (eaten * v)) = 0 && v * ((fed * u) - deaths) = 0 then Some (u, v) else None) upto)
          upto
      in
      if constant_at <> [ (x_whole, y_whole) ] then failwith "the point found is not the only whole point at which the numbers stay constant";
      (Place (x, y), [ ("coordinates_exchanged", Some (Place (y, x))); ("ratios_inverted", Some (Place (1.0 /. x, 1.0 /. y))) ])
  | _ -> failwith "four fields were expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

(* What the header promises of a matrix that is given, and of a start: two
   different whole eigenvalues among those offered, the eigenvectors (1, n)
   and (m, 1 + m n) with m and n among -2, -1, 1 and 2, and a start that is
   a whole multiple, not 0 and of size 3 at most, of each. All of it is
   noted. Which eigenvector is (1, n) cannot always be told (with m = 1 the
   other one has a whole slope too, n + 1); where it can, the multiples of
   (1, n) and of (m, 1 + m n) themselves are noted, the second with the sign
   of m, which is that of the difference of the two slopes. The eigenvalues,
   the larger first, and the two parts of the start. *)
let promised k matrix (p, q) =
  let larger, smaller =
    match whole_eigenvalues matrix with
    | [ larger; smaller ] -> (larger, smaller)
    | _ -> failwith "the matrix does not have two different whole eigenvalues"
  in
  if not (List.mem larger rates_offered && List.mem smaller rates_offered) then failwith "an eigenvalue that is not among -2, -1, 1, 2 and 3";
  note (k ^ ": eigenvalues") (Printf.sprintf "%d and %d" larger smaller);
  let slope l =
    match eigenvector matrix l with 0, _ -> failwith "an eigenvector that stands upright" | x, y -> float_of_int y /. float_of_int x
  in
  let of_larger = slope larger and of_smaller = slope smaller in
  (* one slope is n, the other n + 1/m *)
  let small = [ -2.0; -1.0; 1.0; 2.0 ] in
  let made n other = List.mem n small && List.exists (fun m -> same other (n +. (1.0 /. m))) small in
  let larger_is_first = made of_larger of_smaller and smaller_is_first = made of_smaller of_larger in
  if not (larger_is_first || smaller_is_first) then failwith "the eigenvectors are not (1, n) and (m, 1 + m n)";
  note (k ^ ": slopes of the eigenvectors, that of the larger eigenvalue first") (Printf.sprintf "%s and %s" (show of_larger) (show of_smaller));
  let ((alpha, _) as first), ((beta, _) as second) = split matrix (larger, smaller) (p, q) in
  let multiple what x =
    let n = whole_of what x in
    if n = 0 || abs n > 3 then failwith (Printf.sprintf "%s is %d" what n) else n
  in
  let of_first = multiple "the part of the start along the eigenvector of the larger eigenvalue" alpha
  and of_second = multiple "the part of the start along the eigenvector of the smaller eigenvalue" beta in
  note_number (k ^ ": multiple of the eigenvector of the larger eigenvalue") of_first;
  note_number (k ^ ": multiple of the eigenvector of the smaller eigenvalue") of_second;
  (* the eigenvectors found have a first entry above 0: (1, n) is found as
     it is, and (m, 1 + m n) with the sign of m taken out *)
  let told ~of_one ~of_other ~slope_of_one ~slope_of_other =
    note_number (k ^ ": multiple of (1, n), where only one eigenvector can be it") of_one;
    note_number (k ^ ": multiple of (m, 1 + m n), where only one eigenvector can be it") (if slope_of_other > slope_of_one then of_other else -of_other)
  in
  (match (larger_is_first, smaller_is_first) with
   | true, false -> told ~of_one:of_first ~of_other:of_second ~slope_of_one:of_larger ~slope_of_other:of_smaller
   | false, true -> told ~of_one:of_second ~of_other:of_first ~slope_of_one:of_smaller ~slope_of_other:of_larger
   | _ -> ());
  ((larger, first), (smaller, second))

let value_sentence =
  Str.regexp
    (with_matrix ^ words "`], and [`x(0) = " ^ a_whole ^ words "`], [`y(0) = " ^ a_whole ^ words "`]. Find the point [`(x(\\ln 2), y(\\ln 2))`].")

let examine_value prompt =
  match texts 6 value_sentence prompt with
  | [ a; b; c; d; p; q ] ->
      let matrix = matrix_of a b c d and p = integer p and q = integer q in
      let x, y = at_ln_2 matrix (p, q) in
      let p = float_of_int p and q = float_of_int q in
      let (larger, (_, (x1, y1))), (smaller, (_, (x2, y2))) = promised "value_at_time" matrix (p, q) in
      let grown g1 g2 = ((g1 *. x1) +. (g2 *. x2), (g1 *. y1) +. (g2 *. y2)) in
      let by_parts_x, by_parts_y = grown (growth larger) (growth smaller) in
      if not (same by_parts_x x && same by_parts_y y) then failwith "the two parts of the start, each grown, do not make the place reached";
      let crossed_x, crossed_y = grown (growth smaller) (growth larger) in
      ( Place (x, y),
        [ ("eigenvalues_exchanged", Some (Place (crossed_x, crossed_y))); ("start_scaled", Some (Place (growth larger *. p, growth larger *. q))) ] )
  | _ -> failwith "six fields were expected"

let long_run_sentence =
  Str.regexp
    (with_matrix ^ words "`], and [`x(0) = " ^ a_whole ^ words "`], [`y(0) = " ^ a_whole
    ^ words "`]. Find the limit of [`\\frac{y(t)}{x(t)}`] as [`t \\to \\infty`].")

let examine_long_run prompt =
  match texts 6 long_run_sentence prompt with
  | [ a; b; c; d; p; q ] ->
      let matrix = matrix_of a b c d and p = float_of_int (integer p) and q = float_of_int (integer q) in
      if p = 0.0 then failwith "the solution starts on the y-axis";
      let f = linear matrix in
      let limit = ratio_in_the_long_run f (p, q) in
      let (_, (_, (x1, y1))), (_, (_, (x2, y2))) = promised "limiting_ratio" matrix (p, q) in
      if not (same limit (y1 /. x1)) then failwith "y / x does not tend to the slope of the eigenvector of the larger eigenvalue";
      let other = y2 /. x2 in
      if not (same (ratio_in_the_long_run (backwards f) (p, q)) other) then
        failwith "backwards, y / x does not tend to the slope of the eigenvector of the smaller eigenvalue";
      (Number limit, [ ("smaller_eigenvalue", Some (Number other)); ("start_ratio", Some (Number (q /. p))) ])
  | _ -> failwith "six fields were expected"

let period_sentence =
  Str.regexp
    (with_matrix
    ^ words
        "`]. Every solution comes back to its starting point again and again. Find the period: the least time after which it does. Give the exact value, with [`\\pi`] written as pi.")

let examine_period prompt =
  match texts 4 period_sentence prompt with
  | [ a; b; c; d ] ->
      let ((a, b, c, d) as matrix) = matrix_of a b c d in
      if a + d <> 0 then failwith "the trace of the matrix is not 0";
      let determinant = (a * d) - (b * c) in
      let w =
        match List.find_opt (fun w -> w * w = determinant) (List.init 7 (fun n -> n + 2)) with
        | Some w -> w
        | None -> failwith "the determinant is not the square of a whole number from 2 to 8"
      in
      note_number "turning_period: square root of the determinant" w;
      note_number "turning_period: first entry" a;
      note_number "turning_period: second entry" b;
      let f = linear matrix in
      let period = time_of_return f (1.0, 0.0) in
      if not (same (time_of_return f (-2.0, 3.0)) period) then failwith "another solution has another period";
      let turn = 2.0 *. Float.pi in
      ( Pi_times period,
        [ ("root_not_taken", Some (Pi_times (turn /. float_of_int determinant))); ("frequency_given", Some (Number (turn /. period))) ] )
  | _ -> failwith "four fields were expected"

let fed_sentence =
  Str.regexp
    (words (functions ^ "[`x' = ") ^ a_factor ^ words "x`] and [`y' = " ^ a_factor ^ "x " ^ a_sign ^ " " ^ a_size
    ^ words "y`], with [`x(0) = " ^ a_whole
    ^ words "`] and [`y(0) = " ^ a_whole
    ^ words "`]. Find [`y(\\ln 2)`].")

let examine_fed prompt =
  match texts 6 fed_sentence prompt with
  | [ a; c; s; b; p; q ] ->
      let a = factor a and c = factor c and b = signed s (size b) and p = integer p and q = integer q in
      if a = b then failwith "the two rates are the same";
      if c mod (a - b) <> 0 then failwith "the coefficient of x in y' is not a whole multiple of the difference of the rates";
      note_number "fed_value: rate of x" a;
      note_number "fed_value: rate of y" b;
      note_number "fed_value: x in y' over the difference of the rates" (c / (a - b));
      note_number "fed_value: x(0)" p;
      note_number "fed_value: y(0)" q;
      let matrix = (a, 0, c, b) in
      let _, y = at_ln_2 matrix (p, q) in
      let start = (float_of_int p, float_of_int q) in
      (* the eigenvalues, found by the search, must be the two rates *)
      let pair = match whole_eigenvalues matrix with [ l1; l2 ] -> (l1, l2) | _ -> failwith "the system does not have two different whole eigenvalues" in
      if pair <> (max a b, min a b) then failwith "the eigenvalues are not the two rates";
      let (_, (_, y1)), (_, (_, y2)) = split matrix pair start in
      if not (same ((growth (fst pair) *. y1) +. (growth (snd pair) *. y2)) y) then
        failwith "the two parts of the start, each grown, do not make the value reached";
      let doubled = (float_of_int (2 * fst pair) *. y1) +. (float_of_int (2 * snd pair) *. y2) in
      (* the second equation without its x *)
      let _, alone = at_ln_2 (a, 0, 0, b) (p, q) in
      (Number y, [ ("exponent_as_factor", Some (Number doubled)); ("coupling_ignored", Some (Number alone)) ])
  | _ -> failwith "six fields were expected"

(* The right answer of a question and what each mistake that bears on its
   form makes of it (nothing, where its working cannot be done), found again
   from the prompt. *)
let expected (q : Rhema_engine.question) =
  let prompt = q.Rhema_engine.prompt in
  match kind q with
  | "velocity" -> examine_velocity prompt
  | "path_slope" -> examine_slope prompt
  | "uncoupled_value" -> examine_uncoupled prompt
  | "rest_point" -> examine_rest prompt
  | "starting_constants" -> examine_constants prompt
  | "path_through" -> examine_path prompt
  | "coexistence_point" -> examine_coexistence prompt
  | "value_at_time" -> examine_value prompt
  | "limiting_ratio" -> examine_long_run prompt
  | "turning_period" -> examine_period prompt
  | "fed_value" -> examine_fed prompt
  | k -> failwith ("unknown kind " ^ k)

(* ---- The engine's answer ------------------------------------------------------ *)

(* An answer of the engine: what it is worth, which of its numbers are
   whole, whether it is graded with the functions switched off, and, for a
   multiple of pi, the number in front of pi. Only a positive multiple of pi
   is graded so, and nothing else is a formula. *)
type given = { worth : worth; wholes : bool list; plain : bool; front : string }

let reading value =
  let number n = Rhema_number.to_float n in
  let multiple c =
    if Rhema_number.compare c Rhema_number.zero <= 0 then failwith "a multiple of pi that is not positive";
    { worth = Pi_times (number c *. Float.pi); wholes = [ false ]; plain = true;
      front = (if Rhema_number.is_integer c then string_of_int c.Rhema_number.numerator
               else Printf.sprintf "%d/%d" c.Rhema_number.numerator c.Rhema_number.denominator) }
  in
  match value with
  | Rhema_engine.Num n -> { worth = Number (number n); wholes = [ Rhema_number.is_integer n ]; plain = false; front = "" }
  | Rhema_engine.Point [ x; y ] ->
      { worth = Place (number x, number y); wholes = [ Rhema_number.is_integer x; Rhema_number.is_integer y ]; plain = false; front = "" }
  | Rhema_engine.Plain (Rhema_engine.Formula F.Pi) -> multiple (Rhema_number.of_int 1)
  | Rhema_engine.Plain (Rhema_engine.Formula (F.Multiply (F.Constant c, F.Pi))) when not (Rhema_number.equal c (Rhema_number.of_int 1)) -> multiple c
  | other -> failwith ("an answer of an unexpected type: " ^ Rhema_engine.describe_value other)

(* ---- The working of this file, tried on examples --------------------------- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  let near (x, y) (u, v) = same x u && same y v in
  List.iter
    (fun text -> expect ("this number should be refused: " ^ text) (refused (fun () -> integer text)))
    [ "01"; ""; "+3"; "3 "; "3.0"; "x"; "-0"; "-" ];
  expect "a number is read" (integer "36" = 36 && integer "0" = 0 && integer "-7" = -7);
  expect "factors are read" (factor "" = 1 && factor "-" = -1 && factor "-3" = -3 && factor "12" = 12 && size "" = 1 && size "4" = 4);
  List.iter (fun text -> expect ("this factor should be refused: " ^ text) (refused (fun () -> factor text))) [ "1"; "-1"; "0"; "02" ];
  List.iter (fun text -> expect ("this size should be refused: " ^ text) (refused (fun () -> size text))) [ "1"; "0"; "-2" ];
  expect "signs" (signed "+" 3 = 3 && signed "-" 3 = -3 && refused (fun () -> signed "" 3));
  expect "constants are read" (constant None = 0 && constant (Some " + 11") = 11 && constant (Some " - 7") = -7 && refused (fun () -> constant (Some " + 0")));
  expect "positive numbers" (positive "12" = 12 && refused (fun () -> positive "0") && refused (fun () -> positive "-2"));
  expect "whole numbers are told from others" (whole 3.0 = Some 3 && whole 2.5 = None && whole (-4.0) = Some (-4) && whole 0.999 = None);
  expect "sameness" (same 0.0 1e-12 && same 2.4 (12.0 /. 5.0) && (not (same 100.0 100.001)) && not (same 0.0 0.001));
  expect "numbers as they are noted" (show 1.5 = "1.5" && show (-0.0) = "0" && show (-2.0) = "-2");
  (* the halving and the elimination *)
  expect "the cube root of 27" (same (root (fun x -> (x *. x *. x) -. 27.0) 0.0 10.0) 3.0);
  expect "a root at an end" (root (fun x -> x -. 2.0) 2.0 5.0 = 2.0 && root (fun x -> x -. 5.0) 2.0 5.0 = 5.0);
  expect "no change of sign is refused" (refused (fun () -> root (fun x -> (x *. x) +. 1.0) 0.0 10.0));
  expect "2x + 3y = 7 and -x + 5y = 3" (near (solve (2.0, 3.0, 7.0) (-1.0, 5.0, 3.0)) (2.0, 1.0));
  expect "3y = 6 and 2x + y = 3" (near (solve (0.0, 3.0, 6.0) (2.0, 1.0, 3.0)) (0.5, 2.0));
  expect "equations that say the same are refused" (refused (fun () -> solve (2.0, 3.0, 7.0) (4.0, 6.0, 1.0)));
  expect "equations without x are refused" (refused (fun () -> solve (0.0, 3.0, 7.0) (0.0, 6.0, 1.0)));
  (* the stepping *)
  let turning = linear (0, 1, -1, 0) in
  expect "a quarter of a turn" (near (flow ~steps:2000 turning (Float.pi /. 2.0) (1.0, 0.0)) (0.0, -1.0));
  expect "one step back undoes one step" (near (step turning (-0.001) (step turning 0.001 (3.0, 4.0))) (3.0, 4.0));
  expect "growth up to ln 2" (same (growth 1) 2.0 && same (growth (-2)) 0.25 && same (growth 3) 8.0 && same (growth 0) 1.0);
  (* x' = x + 2y, y' = 3x + 2y: the eigenvalues 4 and -1 with the
     eigenvectors (2, 3) and (1, -1); (3, 2) is the sum of the two *)
  let example = (1, 2, 3, 2) in
  expect "a system at ln 2" (near (at_ln_2 example (3, 2)) (32.5, 47.5) && near (at_ln_2 example (3, 2)) (32.5, 47.5));
  expect "its eigenvalues" (whole_eigenvalues example = [ 4; -1 ]);
  expect "its eigenvectors" (eigenvector example 4 = (2, 3) && eigenvector example (-1) = (1, -1));
  (let (alpha, first), (beta, second) = split example (4, -1) (3.0, 2.0) in
   expect "a start split" (same alpha 1.0 && near first (2.0, 3.0) && same beta 1.0 && near second (1.0, -1.0)));
  (let (alpha, first), (beta, second) = split example (4, -1) (0.0, 5.0) in
   expect "another start split" (same alpha 1.0 && near first (2.0, 3.0) && same beta (-2.0) && near second (-2.0, 2.0)));
  expect "the long run" (same (ratio_in_the_long_run (linear example) (3.0, 2.0)) 1.5);
  expect "the long run backwards" (same (ratio_in_the_long_run (backwards (linear example)) (3.0, 2.0)) (-1.0));
  expect "a ratio that does not settle is refused" (refused (fun () -> ratio_in_the_long_run turning (1.0, 0.0)));
  expect "an upright eigenvector" (eigenvector (2, 0, 5, 3) 3 = (0, 1) && eigenvector (2, 0, 5, 3) 2 = (1, -5));
  expect "eigenvalues that are not whole are not found" (whole_eigenvalues (0, 1, -4, 0) = [] && whole_eigenvalues (1, 1, 1, 0) = []);
  expect "a double eigenvalue is found once" (whole_eigenvalues (2, 1, 0, 2) = [ 2 ]);
  expect "no eigenvector for a number that is no eigenvalue" (refused (fun () -> eigenvector example 2));
  (* the return *)
  expect "x' = y, y' = -4x comes back after pi" (same (time_of_return (linear (0, 1, -4, 0)) (1.0, 0.0)) Float.pi);
  expect "a slanted turning system comes back after pi / 2"
    (same (time_of_return (linear (2, -4, 5, -2)) (1.0, 0.0)) (Float.pi /. 2.0) && same (time_of_return (linear (2, -4, 5, -2)) (-2.0, 3.0)) (Float.pi /. 2.0));
  expect "the other way round too" (same (time_of_return (linear (-4, -8, 10, 4)) (0.0, 1.0)) (Float.pi /. 4.0));
  expect "a spiral does not come back" (refused (fun () -> time_of_return (fun x y -> (y -. (0.1 *. x), -.x -. (0.1 *. y))) (1.0, 0.0)));
  expect "a system that does not turn does not come back" (refused (fun () -> time_of_return (linear (1, 0, 0, 2)) (1.0, 1.0)));
  (* the path *)
  expect "x' = x, y' = 2y from (1, 3) to x = 2" (same (y_where_x_is (linear (1, 0, 0, 2)) (1.0, 3.0) 2.0) 12.0);
  expect "x' = 3x, y' = -3y from (4, 5) to x = 12" (same (y_where_x_is (linear (3, 0, 0, -3)) (4.0, 5.0) 12.0) (5.0 /. 3.0));
  expect "a value behind the start is refused" (refused (fun () -> y_where_x_is (linear (1, 0, 0, 2)) (1.0, 3.0) (-2.0)));
  expect "a value at the start is refused" (refused (fun () -> y_where_x_is (linear (1, 0, 0, 2)) (1.0, 3.0) 1.0));
  expect "the slope of a path" (Float.abs (slope_of_the_path (linear (4, -3, 2, -3)) (2.0, 1.0) -. 0.2) < 1e-7);
  (* what WeBWorK tells apart *)
  expect "1% away is not enough" (not (told_apart ~whole:false (Number 100.0) (Number 101.0)));
  expect "more than 1% away is" (told_apart ~whole:false (Number 100.0) (Number 101.1) && told_apart ~whole:false (Number 12.5) (Number (-12.5)));
  expect "a whole answer and another number" (told_apart ~whole:true (Number 100.0) (Number 100.5) && told_apart ~whole:true (Number 0.0) (Number 3.0));
  expect "a whole answer and a number too near" (not (told_apart ~whole:true (Number 100.0) (Number 100.1)));
  expect "a whole answer and itself" (not (told_apart ~whole:true (Number 2000.0) (Number 2000.0)) && not (told_apart ~whole:true (Number 0.0) (Number 0.0)));
  expect "a large whole answer and another number" (told_apart ~whole:true (Number 2000.0) (Number 2001.0));
  expect "points apart in one coordinate" (told_apart ~whole:false (Place (3.0, 4.0)) (Place (3.0, 5.0)) && told_apart ~whole:false (Place (0.0, 4.0)) (Place (0.5, 4.0)));
  expect "points too near in both" (not (told_apart ~whole:false (Place (300.0, 400.0)) (Place (301.0, 399.0))));
  expect "a multiple of pi and a number" (told_apart ~whole:false (Pi_times 3.14) (Number 2.0) && not (told_apart ~whole:false (Pi_times 3.14) (Number 3.15)));
  expect "a point and a number are not compared" (not (told_apart ~whole:false (Place (3.0, 4.0)) (Number 7.0)));
  expect "worths of one sort only are the same"
    (same_worth (Number 2.0) (Number 2.0) && (not (same_worth (Number 2.0) (Pi_times 2.0))) && (not (same_worth (Place (1.0, 2.0)) (Place (1.0, 3.0))))
    && same_worth (Place (1.0, 2.0)) (Place (1.0, 2.0)));
  (* answers as they are written *)
  let number n d = Rhema_number.make n d in
  expect "numbers are read"
    ((reading (Rhema_engine.Num (number 6 2))).worth = Number 3.0
    && (reading (Rhema_engine.Num (number 6 2))).wholes = [ true ]
    && (reading (Rhema_engine.Num (number 7 2))).wholes = [ false ]
    && not (reading (Rhema_engine.Num (number 7 2))).plain);
  expect "points are read"
    (let point = reading (Rhema_engine.Point [ number 9 4; number (-8) 1 ]) in
     point.worth = Place (2.25, -8.0) && point.wholes = [ false; true ] && not point.plain);
  expect "multiples of pi are read"
    (let half = reading (Rhema_engine.Plain (Rhema_engine.Formula (F.Multiply (F.Constant (number 1 2), F.Pi))))
     and once = reading (Rhema_engine.Plain (Rhema_engine.Formula F.Pi)) in
     same_worth half.worth (Pi_times (Float.pi /. 2.0)) && half.plain && half.front = "1/2" && same_worth once.worth (Pi_times Float.pi) && once.front = "1");
  List.iter
    (fun (name, value) -> expect (name ^ " is refused") (refused (fun () -> reading value)))
    [ ("a text", Rhema_engine.Text "3"); ("a plain number", Rhema_engine.Plain (Rhema_engine.Num (number 3 1)));
      ("a point of space", Rhema_engine.Point [ number 1 1; number 2 1; number 3 1 ]); ("pi that is not plain", Rhema_engine.Formula F.Pi);
      ("once pi written with its 1", Rhema_engine.Plain (Rhema_engine.Formula (F.Multiply (F.Constant (number 1 1), F.Pi))));
      ("a negative multiple of pi", Rhema_engine.Plain (Rhema_engine.Formula (F.Multiply (F.Constant (number (-1) 2), F.Pi))));
      ("pi times a number the other way round", Rhema_engine.Plain (Rhema_engine.Formula (F.Multiply (F.Pi, F.Constant (number 1 2))))) ]

(* ---- The questions ----------------------------------------------------------- *)

(* How many questions are generated at each budget: more where the grammar
   turns away a rare question that only many questions bring up (at price 1
   a slope from the origin too near the slope asked for, one question in
   some 6700 of its form; at price 3 a value too near the value asked for,
   one in 1200). *)
let questions_at = function 1 -> 60000 | 3 -> 15000 | _ -> 6000
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ("rows_as_columns", "reads the coefficients down the columns instead of along the rows");
    ("ratio_inverted", "divides the rate of x by the rate of y"); ("position_slope", "gives the slope of the line from the origin to the point");
    ("exponent_as_factor", "takes e to the power k ln 2 to be 2 k");
    ("sign_lost", "moves the constants to the other side without changing their signs");
    ("vectors_as_rows", "reads the two vectors across, as rows, where they stand as columns");
    ("linear_assumed", "takes y to grow in proportion to x along the path");
    ("rate_as_power", "uses the rate of y as the power, not the ratio of the two rates"); ("coordinates_exchanged", "exchanges the two coordinates");
    ("ratios_inverted", "turns both ratios over"); ("eigenvalues_exchanged", "gives each eigenvector the growth of the other eigenvalue");
    ("start_scaled", "multiplies the whole starting point by the growth of the larger eigenvalue");
    ("smaller_eigenvalue", "follows the eigenvector of the smaller eigenvalue"); ("start_ratio", "gives the ratio at the start");
    ("root_not_taken", "divides by the determinant, without taking its square root");
    ("frequency_given", "gives the angular frequency, not the period"); ("coupling_ignored", "solves the second equation as if x were not in it") ]

(* The order in which the grammar declares its mistakes. *)
let declared_order = List.map fst said

(* What a form asks for: a point of whole numbers, a point whose
   coordinates are whole in some questions and fractions in others, a number
   of which the same is true, or a multiple of pi graded with the functions
   switched off. *)
type shape = Whole_place | Any_place | Any_number | Multiple_of_pi

(* The kinds, their prices, the mistakes that bear on them, each with
   whether it is left out of some questions (it comes to the right answer
   there, or cannot be worked), and what they ask for. *)
let kinds =
  [ ("velocity", 1, [ ("rows_as_columns", true) ], Whole_place);
    ("path_slope", 1, [ ("ratio_inverted", true); ("position_slope", true) ], Any_number);
    ("uncoupled_value", 1, [ ("exponent_as_factor", true) ], Any_place); ("rest_point", 2, [ ("sign_lost", false) ], Whole_place);
    ("starting_constants", 2, [ ("vectors_as_rows", true) ], Whole_place);
    ("path_through", 2, [ ("linear_assumed", false); ("rate_as_power", true) ], Any_number);
    ("coexistence_point", 2, [ ("coordinates_exchanged", true); ("ratios_inverted", true) ], Whole_place);
    ("value_at_time", 3, [ ("eigenvalues_exchanged", false); ("start_scaled", false) ], Any_place);
    ("limiting_ratio", 3, [ ("smaller_eigenvalue", false); ("start_ratio", false) ], Any_number);
    ("turning_period", 3, [ ("root_not_taken", false); ("frequency_given", false) ], Multiple_of_pi);
    ("fed_value", 3, [ ("exponent_as_factor", true); ("coupling_ignored", false) ], Any_number) ]

let lookup k = List.find_opt (fun (name, _, _, _) -> name = k) kinds

let sort_noted = function true -> "a whole number" | false -> "a fraction"

(* Whether an answer is what its form asks for; what varies is noted. *)
let has_shape k shape got =
  match (shape, got.worth, got.wholes) with
  | Whole_place, Place _, [ true; true ] -> not got.plain
  | Any_place, Place _, [ first; second ] ->
      note (k ^ ": x of the answer is") (sort_noted first);
      note (k ^ ": y of the answer is") (sort_noted second);
      not got.plain
  | Any_number, Number _, [ is_whole ] ->
      note (k ^ ": the answer is") (sort_noted is_whole);
      not got.plain
  | Multiple_of_pi, Pi_times _, _ ->
      note (k ^ ": pi is multiplied by") got.front;
      got.plain
  | _ -> false

let examine k p (q : Rhema_engine.question) =
  let bearing, shape = match lookup k with Some (_, _, bearing, shape) -> (bearing, shape) | None -> ([], Any_number) in
  match q.Rhema_engine.answers with
  | [] | _ :: _ :: _ -> fail (Printf.sprintf "%s: one answer was expected for %S" k p)
  | [ answer ] -> (
      match reading answer with
      | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
      | got -> (
          if q.Rhema_engine.answer <> answer then fail (Printf.sprintf "%s: the first answer is not the answer, for %S" k p);
          if Rhema_engine.attribute q.Rhema_engine.tree "answer_value" <> answer then
            fail (Printf.sprintf "%s: the blank does not hold answer_value, for %S" k p);
          if not (has_shape k shape got) then fail (Printf.sprintf "%s: the answer %s is not what the form asks for, for %S" k (show_worth got.worth) p);
          (* no coordinate of a point reaches 1000, and neither does an
             answer with pi *)
          (match got.worth with
           | Place (x, y) ->
               if not (Float.abs x < 1000.0 && Float.abs y < 1000.0) then
                 fail (Printf.sprintf "%s: a coordinate of %s reaches 1000, for %S" k (show_worth got.worth) p)
           | Pi_times x -> if not (x < 1000.0) then fail (Printf.sprintf "%s: an answer with pi is worth 1000 or more, for %S" k p)
           | Number _ -> ());
          let is_whole = got.wholes = [ true ] in
          match expected q with
          | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
          | want, slips ->
              if not (same_worth got.worth want) then
                fail (Printf.sprintf "%s: answer %s, worked out %s, for %S" k (show_worth got.worth) (show_worth want) p);
              if List.map fst slips <> List.map fst bearing then fail (Printf.sprintf "%s: the mistakes worked out are not those that bear on it" k);
              (* a mistake that cannot be worked, or comes to the right
                 answer, is not one here *)
              let slips =
                List.filter_map
                  (fun (name, slip) ->
                    match slip with
                    | Some slip when not (same_worth slip want) ->
                        note (Printf.sprintf "%s: %s is" k name) "listed";
                        Some (name, slip)
                    | _ ->
                        note (Printf.sprintf "%s: %s is" k name) "left out";
                        None)
                  slips
              in
              List.iter
                (fun (name, slip) ->
                  if not (told_apart ~whole:is_whole want slip) then
                    fail (Printf.sprintf "%s: %s, worked out %s, is too near the answer %s, for %S" k name (show_worth slip) (show_worth want) p))
                slips;
              let due = List.map fst slips in
              let made = q.Rhema_engine.mistakes in
              let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) made in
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
                          if not (told_apart ~whole:is_whole got.worth given.worth) then
                            fail
                              (Printf.sprintf "%s: %s gives %s, too near the answer %s, for %S" k m.mistake (show_worth given.worth)
                                 (show_worth got.worth) p);
                          match List.assoc_opt m.mistake slips with
                          | Some slip when not (same_worth given.worth slip) ->
                              fail
                                (Printf.sprintf "%s: %s gives %s, worked out %s, for %S" k m.mistake (show_worth given.worth) (show_worth slip) p)
                          | _ -> ()))
                  | _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                made))

let () =
  trials ();
  (* the mistakes that bear on a kind are in the order of their declarations *)
  List.iter
    (fun (k, _, bearing, _) ->
      let bearing = List.map fst bearing in
      if List.filter (fun name -> List.mem name bearing) declared_order <> bearing then fail (k ^ ": its mistakes are not in the order of the header"))
    kinds;
  let base = load_file "ode_systems.rhm" in
  let seen = Hashtbl.create 16 and generated = Hashtbl.create 4 in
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
  (* Every choice the grammar offers is taken at least once, and no other. *)
  let ints first last = List.init (last - first + 1) (fun n -> first + n) in
  let range first last = List.map string_of_int (ints first last) in
  let not_zero most = range (-most) (-1) @ range 1 most in
  let rates = List.map string_of_int rates_offered in
  let sides k = List.map (fun which -> (k ^ ": " ^ which, not_zero 5)) [ "x in x'"; "y in x'"; "x in y'"; "y in y'" ] in
  (* a matrix that is given: two of the five eigenvalues, the larger first;
     the slopes n and n + 1/m of its eigenvectors, either with the larger
     eigenvalue; the start *)
  let given_matrix k =
    let pairs = List.concat_map (fun l -> List.filter_map (fun s -> if s < l then Some (Printf.sprintf "%d and %d" l s) else None) rates_offered) rates_offered in
    let small = [ -2; -1; 1; 2 ] in
    let slopes =
      List.concat_map
        (fun n ->
          List.concat_map
            (fun m ->
              let whole_one = show (float_of_int n) and other = show (float_of_int n +. (1.0 /. float_of_int m)) in
              [ Printf.sprintf "%s and %s" whole_one other; Printf.sprintf "%s and %s" other whole_one ])
            small)
        small
    in
    [ (k ^ ": eigenvalues", pairs); (k ^ ": slopes of the eigenvectors, that of the larger eigenvalue first", List.sort_uniq compare slopes);
      (k ^ ": multiple of the eigenvector of the larger eigenvalue", not_zero 3);
      (k ^ ": multiple of the eigenvector of the smaller eigenvalue", not_zero 3);
      (k ^ ": multiple of (1, n), where only one eigenvector can be it", not_zero 3);
      (k ^ ": multiple of (m, 1 + m n), where only one eigenvector can be it", not_zero 3) ]
  in
  let left_out =
    List.concat_map
      (fun (k, _, bearing, _) ->
        List.map (fun (name, sometimes) -> (Printf.sprintf "%s: %s is" k name, if sometimes then [ "listed"; "left out" ] else [ "listed" ])) bearing)
      kinds
  in
  let sorts =
    let either = [ "a whole number"; "a fraction" ] in
    List.concat_map
      (fun (k, _, _, shape) ->
        match shape with
        | Any_number -> [ (k ^ ": the answer is", either) ]
        | Any_place -> [ (k ^ ": x of the answer is", either); (k ^ ": y of the answer is", either) ]
        | Whole_place | Multiple_of_pi -> [])
      kinds
  in
  let choices =
    sides "velocity"
    @ [ ("velocity: x", not_zero 5); ("velocity: y", not_zero 5) ]
    @ sides "path_slope"
    @ [ ("path_slope: x", not_zero 5); ("path_slope: y", not_zero 5); ("path_slope: the rate of y is", [ "0"; "not 0" ]);
        ("uncoupled_value: rate of x", rates); ("uncoupled_value: rate of y", rates); ("uncoupled_value: x(0)", not_zero 5);
        ("uncoupled_value: y(0)", not_zero 5) ]
    @ sides "rest_point"
    @ [ ("rest_point: the constant of x' is", [ "above 0"; "below 0"; "not there" ]);
        ("rest_point: the constant of y' is", [ "above 0"; "below 0"; "not there" ]); ("rest_point: x at rest", not_zero 5);
        ("rest_point: y at rest", range (-5) 5); ("starting_constants: power of e with c_1", rates);
        ("starting_constants: power of e with c_2", rates); ("starting_constants: second entry of the first vector", not_zero 2);
        ("starting_constants: first entry of the second vector", not_zero 2); ("starting_constants: c_1", not_zero 4);
        ("starting_constants: c_2", not_zero 4); ("path_through: rate of x", range 1 3);
        ("path_through: rate of y over rate of x", [ "2"; "3"; "-1"; "-2" ]); ("path_through: x of the point", range 1 4);
        ("path_through: y of the point", not_zero 6); ("path_through: x asked for over x of the point", [ "2"; "3" ]);
        ("coexistence_point: y in the bracket of x'", range 1 5); ("coexistence_point: x in the bracket of y'", range 1 5);
        ("coexistence_point: prey", range 1 9); ("coexistence_point: predators", range 1 9) ]
    @ given_matrix "value_at_time" @ given_matrix "limiting_ratio"
    @ [ ("turning_period: square root of the determinant", range 2 8); ("turning_period: first entry", range (-4) 4);
        ("turning_period: second entry", not_zero 5); ("turning_period: pi is multiplied by", [ "1"; "2/3"; "1/2"; "2/5"; "1/3"; "2/7"; "1/4" ]);
        ("fed_value: rate of x", rates); ("fed_value: rate of y", rates);
        ("fed_value: x in y' over the difference of the rates", not_zero 3); ("fed_value: x(0)", range 1 4); ("fed_value: y(0)", not_zero 5) ]
    @ left_out @ sorts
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
  if !failures = 0 then print_endline "Rhema ode_systems tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d ode_systems test(s) failed." !failures);
    exit 1
  end
