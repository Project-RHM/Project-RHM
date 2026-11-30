(* Independent checks for quadratic_forms.rhm. Nothing here uses the grammar's
   closed formulas: no a c - h^2 / 4, no lambda + k |v|^2, no t with
   t^2 < 4 a c, no c - b^2 / a, no pi N over a root. Every question is matched
   against the whole sentence of its form; the form is read back from the
   polynomial printed (a sum of terms in x^2, xy and y^2, written the one way
   the grammar writes one) or the matrix from its LaTeX, and the answer is
   found again from the definitions, in floating point, by looking at the
   values the form takes. The tool for most of it: the form is sampled round a
   circle at 3600 directions of a half turn (a form takes the same value at x
   and at -x), and the largest or smallest value sampled is refined by a
   search between its two neighbours. Form by form:

   - matrix_determinant: the determinant of a symmetric matrix is the product
     of its two eigenvalues, and those are the smallest and the largest value
     of the form on the unit circle, so the two are found by sampling and
     multiplied. As a second opinion the entries of the matrix are found from
     values of the form (q(1, 0), q(0, 1), and half of
     q(1, 1) - q(1, 0) - q(0, 1) in the two other places) and the determinant
     is taken from the entries. The mistake cross_not_halved is the same
     product for the form whose matrix holds the whole coefficient of xy in
     both places, which is the form with twice the cross coefficient.
   - form_value: the matrix and the vector are read from the LaTeX; the matrix
     must be symmetric; x^T A x is worked out as it is written, the row x^T
     times A and the result times the column x. The mistake off_diagonal_once
     adds x_i A_ij x_j over the diagonal and the one entry above it.
   - largest_value, smallest_value: the largest or smallest value sampled and
     refined on the unit circle. As a second opinion the value found must make
     the matrix less that value times I singular. The mistake diagonal_taken
     is the larger, or the smaller, of the coefficients of x^2 and y^2 read.
     The promise that both coefficients lie strictly between the two extreme
     values is checked, with which the mistake never gives the right answer.
   - positive_eigenvalues: the signs of the 3600 values sampled on the unit
     circle: all positive, the form is positive definite and both eigenvalues
     are positive; all negative, neither; both signs, one. That neither
     extreme value is 0, which the grammar promises and this count needs, is
     checked first. The mistake diagonal_signs_counted counts the positive
     ones among the coefficients of x^2 and y^2 read; it is listed exactly
     when that count is not the right one.
   - definite_bound: every whole k from -40 to 40 is tried: the form with that
     cross coefficient is positive definite when its smallest value on the
     unit circle is above 0 (a form with whole coefficients this small that
     is positive definite stays above 1/100 there). The answer is the largest
     k admitted, which must be below 40; so the form is positive definite at
     the answer and not at one more. The mistake bound_included admits the
     forms that are nowhere negative, so its answer is the largest k whose
     form has no value below 0; it is listed exactly when that is a different
     number, and then the form at one more than the answer must touch 0 and
     not go below it (the perfect square the comment speaks of).
   - completed_square: the right side a (x + r y)^2 + d y^2 is expanded to
     a x^2 + 2 a r x y + (a r^2 + d) y^2 and compared with the left side term
     by term: r from the terms in xy, then d from those in y^2. The identity
     is then checked at a few points. The number in front of the bracket must
     be the coefficient of x^2. The mistake square_not_divided takes the
     square of half the cross coefficient from the coefficient of y^2.
   - largest_on_circle, smallest_on_circle: the same sampling on the circle
     of radius sqrt(N). The mistake radius_ignored is the value sampled on
     the unit circle. The promise that the value asked for is not 0 is
     checked.
   - ellipse_area: the form must be positive on the whole unit circle; the
     region q <= N is, in polar coordinates, r^2 <= N / q(cos t, sin t), and
     its area is the integral of r^2 / 2 over a full turn, taken by a
     composite four-point Gauss-Legendre rule and divided by this file's own
     pi (4 atan 1). The mistake determinant_not_rooted is N over the
     determinant, which is found as the product of the two extreme values on
     the unit circle. The promise that this determinant is the square of a
     whole number is checked.

   The promise of the header, that a form whose extreme values are asked is
   lambda I + k v v^T for a direction v with whole entries, is checked with a
   table made here of those matrices (the outer product worked out entry by
   entry): every such form of every kind is in the table, and its extreme
   values sampled are lambda and lambda + k |v|^2.

   What WeBWorK's grading needs is pinned: a mistaken answer is more than 1%
   away from the right one, or, where the right answer is a whole number
   (which the engine writes so that no other whole number passes), a
   different number and more than 0.2% away; the area is a `plain` formula
   written as one positive fraction times pi (or pi alone) and worth less
   than 1000. The other answers are numbers, whole where the form promises a
   whole number.

   Besides the answers: the mistake a form declares is listed on each of its
   questions where it changes the answer (on every question, for the forms
   where it always does), with the value found here, more than the margin
   above away from the right answer, and described in the words of the
   header's list; each kind appears at its price alone and spends its budget;
   a budget outside 1..3 gives no question; the budget the grammar sets
   itself is the middle price; each number of each form takes exactly the
   values the grammar offers, none missing and none more; the forms made from
   eigenvalues are, over all the kinds that ask about one, exactly the 338
   offered; a form with eigenvalues of both signs comes up with a diagonal of
   one sign, of both and with a 0 on it. Those ranges and the descriptions
   are the only things taken from the grammar. The weights are not looked
   at. The working of this file is itself tried first on forms with known
   answers and on sums that are not written as they should be. *)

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

let pi = 4.0 *. atan 1.0
let close ?(within = 1e-9) a b = Float.abs (a -. b) <= within *. Float.max 1.0 (Float.abs b)

(* ---- A form and the values it takes ---------------------------------------- *)

(* The form xx x^2 + cross x y + yy y^2. *)
type form = { xx : int; cross : int; yy : int }

let value form x y =
  (float_of_int form.xx *. x *. x) +. (float_of_int form.cross *. x *. y) +. (float_of_int form.yy *. y *. y)

(* The directions of a half turn at which a form is sampled, and the points
   of the unit circle in those directions. *)
let directions = 3600
let angle i = pi *. float_of_int i /. float_of_int directions
let cosines = Array.init directions (fun i -> cos (angle i))
let sines = Array.init directions (fun i -> sin (angle i))

(* The largest value of g, a function of the angle with the period pi, given
   the direction in which the largest of its sampled values was found: a
   search between the two neighbours of that direction. *)
let refined g best =
  let a = ref (angle (best - 1)) and b = ref (angle (best + 1)) in
  for _ = 1 to 120 do
    let third = (!b -. !a) /. 3.0 in
    let u = !a +. third and v = !b -. third in
    if g u < g v then a := u else b := v
  done;
  Float.max (g (angle best)) (g ((!a +. !b) /. 2.0))

(* The smallest and the largest value of a form on the circle
   x^2 + y^2 = size: the form is sampled at the points of the circle in each
   direction, and the smallest and the largest value sampled are refined.
   What was found for a form on a circle is kept. *)
let sampled_on_circle : (form * int, float * float) Hashtbl.t = Hashtbl.create 4096

let on_circle form size =
  match Hashtbl.find_opt sampled_on_circle (form, size) with
  | Some extremes -> extremes
  | None ->
      let r = sqrt (float_of_int size) in
      let at i = value form (r *. cosines.(i)) (r *. sines.(i)) in
      let low = ref 0 and high = ref 0 in
      for i = 1 to directions - 1 do
        if at i < at !low then low := i;
        if at i > at !high then high := i
      done;
      let g t = value form (r *. cos t) (r *. sin t) in
      let extremes = (-.refined (fun t -> -.g t) !low, refined g !high) in
      Hashtbl.replace sampled_on_circle (form, size) extremes;
      extremes

(* Whether a positive value, and whether a negative one, is among those
   sampled on the unit circle. *)
let signs form =
  let positive = ref false and negative = ref false in
  for i = 0 to directions - 1 do
    let v = value form cosines.(i) sines.(i) in
    if v > 0.0 then positive := true;
    if v < 0.0 then negative := true
  done;
  (!positive, !negative)

(* The determinant of the symmetric matrix of a form: the product of its
   eigenvalues, which are the extreme values on the unit circle. *)
let determinant form =
  let low, high = on_circle form 1 in
  low *. high

(* A second opinion: the entries of the matrix from values of the form, and
   the determinant from the entries. *)
let determinant_from_entries form =
  let q = value form in
  let first = q 1.0 0.0 and last = q 0.0 1.0 in
  let other = (q 1.0 1.0 -. first -. last) /. 2.0 in
  (first *. last) -. (other *. other)

(* The largest whole k from -40 to 40 for which the form
   a x^2 + k x y + c y^2 passes a test of its smallest value on the unit
   circle. *)
let largest_admitted test a c =
  let admitted =
    List.filter (fun k -> test (fst (on_circle { xx = a; cross = k; yy = c } 1))) (List.init 81 (fun n -> n - 40))
  in
  match List.rev admitted with
  | [] -> failwith "no whole k is admitted"
  | 40 :: _ -> failwith "the largest k is not below 40"
  | most :: _ -> most

let positive_definite smallest = smallest > 1e-9
let nowhere_negative smallest = smallest > -1e-9

(* The integral of g from a to b by the four-point Gauss-Legendre rule on
   `panels` equal pieces. *)
let integral ?(panels = 400) g a b =
  let nodes = [ (-0.8611363115940526, 0.3478548451374538); (-0.3399810435848563, 0.6521451548625461);
                (0.3399810435848563, 0.6521451548625461); (0.8611363115940526, 0.3478548451374538) ] in
  let width = (b -. a) /. float_of_int panels in
  let sum = ref 0.0 in
  for i = 0 to panels - 1 do
    let middle = a +. (width *. (float_of_int i +. 0.5)) in
    List.iter (fun (t, w) -> sum := !sum +. (w *. g (middle +. (width *. t /. 2.0)))) nodes
  done;
  !sum *. width /. 2.0

(* The area of the region where a form is at most `size`: in the direction t
   the region reaches out to r with r^2 q(cos t, sin t) = size, and the area
   in polar coordinates is the integral of r^2 / 2 over a full turn. *)
let area form size =
  if not (positive_definite (fst (on_circle form 1))) then failwith "the form is not positive in every direction";
  integral (fun t -> float_of_int size /. (2.0 *. value form (cos t) (sin t))) 0.0 (2.0 *. pi)

(* ---- Reading a form --------------------------------------------------------- *)

(* A whole number, written the one way it is written. *)
let integer text =
  match int_of_string_opt text with
  | Some n when string_of_int n = text -> n
  | _ -> failwith ("not a whole number: " ^ text)

(* The number in front of letters or of a bracket: nothing for 1, a bare
   minus sign for -1. *)
let in_front text =
  match text with
  | "" -> 1
  | "-" -> -1
  | _ ->
      let n = integer text in
      if n = 0 || abs n = 1 then failwith ("a number in front that is not written as one is: " ^ text);
      n

(* A form as the grammar prints one: the terms in x^2, xy and y^2 in that
   order, a term with 0 in front left out, the first with a bare minus sign
   if it is negative, the others joined with " + " and " - "; a 1 is not
   written in front of the letters. *)
let written form =
  let terms = List.filter (fun (c, _) -> c <> 0) [ (form.xx, "x^{2}"); (form.cross, "xy"); (form.yy, "y^{2}") ] in
  String.concat ""
    (List.mapi
       (fun n (c, letters) ->
         (if n = 0 then if c < 0 then "-" else "" else if c < 0 then " - " else " + ")
         ^ (if abs c = 1 then "" else string_of_int (abs c))
         ^ letters)
       terms)

let form_pattern =
  let term letters = "\\(\\([-+ ]*\\)\\([0-9]*\\)" ^ Str.quote letters ^ "\\)?" in
  Str.regexp (term "x^{2}" ^ term "xy" ^ term "y^{2}")

let form_of text =
  if not (Str.string_match form_pattern text 0 && Str.match_end () = String.length text) then
    failwith ("not a form in x^2, xy and y^2: " ^ text);
  let coefficient n =
    match Str.matched_group ((3 * n) + 1) text with
    | exception Not_found -> 0
    | _ ->
        let sign = if String.contains (Str.matched_group ((3 * n) + 2) text) '-' then -1 else 1 in
        let digits = Str.matched_group ((3 * n) + 3) text in
        sign * if digits = "" then 1 else integer digits
  in
  let form = { xx = coefficient 0; cross = coefficient 1; yy = coefficient 2 } in
  if text = "" || written form <> text then failwith ("a form that is not written as one is: " ^ text);
  form

(* ---- Reading a question ---------------------------------------------------- *)

let words = Str.quote

let fields count pattern prompt =
  if Str.string_match (Str.regexp pattern) prompt 0 && Str.match_end () = String.length prompt then
    List.init count (fun n -> Str.matched_group (n + 1) prompt)
  else failwith "the wording is not the expected one"

let a_form = "\\([^`=]*\\)"
let a_number = "\\([0-9]+\\)"
let a_whole = "\\(-?[0-9]+\\)"

(* What was generated besides the kinds: each choice the grammar offers. *)
let noted : (string * string, unit) Hashtbl.t = Hashtbl.create 1024

let note topic choice = Hashtbl.replace noted (topic, choice) ()
let note_number topic n = note topic (string_of_int n)

(* What a question's answer is found to be. *)
type found = Number of float | Pi_times of float

let show = function Number v -> Printf.sprintf "%.12g" v | Pi_times v -> Printf.sprintf "%.12g pi" v

let same a b =
  match (a, b) with Number u, Number v | Pi_times u, Pi_times v -> close u v | _ -> false

let worth = function Number v -> v | Pi_times v -> v *. pi

(* ---- The forms made from eigenvalues ----------------------------------------- *)

(* lambda I + k v v^T for each lambda, k and direction v offered, with
   k |v|^2 at most 20: the form of that matrix, and what it was made from. *)
let directions_offered = [ (1, 1); (1, -1); (1, 2); (1, -2); (2, 1); (2, -1); (1, 3); (1, -3); (3, 1); (3, -1) ]

let stretches_offered =
  List.concat_map
    (fun k -> List.filter_map (fun (p, q) -> if k * ((p * p) + (q * q)) <= 20 then Some (k, (p, q)) else None) directions_offered)
    [ 1; 2; 3 ]

let made_from_eigenvalues =
  List.concat_map
    (fun lambda ->
      List.map
        (fun (k, (p, q)) ->
          (* the entries of lambda I + k v v^T, and the two equal ones off the
             diagonal added for the coefficient of x y *)
          let entry i j = (if i = j then lambda else 0) + (k * (if i = 0 then p else q) * if j = 0 then p else q) in
          ({ xx = entry 0 0; cross = entry 0 1 + entry 1 0; yy = entry 1 1 }, (lambda, k, (p, q))))
        stretches_offered)
    (List.init 13 (fun n -> n - 6))

let stretch_text k (p, q) = Printf.sprintf "%d, (%d, %d)" k p q

(* A form of a kind that asks about eigenvalues: it must be in the table, and
   its extreme values on the unit circle must be lambda and
   lambda + k |v|^2. They are returned. *)
let eigen_form k form =
  match List.assoc_opt form made_from_eigenvalues with
  | None -> failwith "the form is not lambda I + k v v^T for the numbers offered"
  | Some (lambda, stretch, (p, q)) ->
      let low, high = on_circle form 1 in
      if not (close low (float_of_int lambda) && close high (float_of_int (lambda + (stretch * ((p * p) + (q * q)))))) then
        failwith (Printf.sprintf "the extreme values %.12g and %.12g are not lambda and lambda + k |v|^2" low high);
      (* a second opinion: the matrix less an eigenvalue times I is singular *)
      List.iter
        (fun eigenvalue ->
          let shifted x y = value form x y -. (eigenvalue *. ((x *. x) +. (y *. y))) in
          let first = shifted 1.0 0.0 and last = shifted 0.0 1.0 in
          let other = (shifted 1.0 1.0 -. first -. last) /. 2.0 in
          if not (close ~within:1e-7 ((first *. last) -. (other *. other)) 0.0) then
            failwith "an extreme value is not an eigenvalue of the matrix")
        [ low; high ];
      note_number (k ^ ": lambda") lambda;
      note (k ^ ": k and direction") (stretch_text stretch (p, q));
      note "forms made from eigenvalues" (written form);
      (low, high)

(* ---- Price 1 ---------------------------------------------------------------- *)

let determinant_sentence =
  words "The quadratic form [`q(x, y) = " ^ a_form
  ^ words {|`] is written [`\mathbf{x}^{T} A \mathbf{x}`] with a symmetric matrix [`A`]. Find the determinant of [`A`].|}

let examine_determinant prompt =
  match fields 1 determinant_sentence prompt with
  | [ text ] ->
      let form = form_of text in
      let found = determinant form in
      if not (close found (determinant_from_entries form)) then
        failwith (Printf.sprintf "the extreme values give %.12g and the entries %.12g" found (determinant_from_entries form));
      note_number "matrix_determinant: x^2" form.xx;
      note_number "matrix_determinant: xy" form.cross;
      note_number "matrix_determinant: y^2" form.yy;
      (* the whole coefficient of x y in both places off the diagonal: the
         matrix of the form with twice that coefficient *)
      (Number found, [ ("cross_not_halved", Number (determinant { form with cross = 2 * form.cross })) ])
  | _ -> failwith "one field was expected"

let value_sentence =
  words {|Find [`\mathbf{x}^{T} A \mathbf{x}`] for [`A = \begin{pmatrix} |} ^ a_whole ^ " & " ^ a_whole ^ words {| \\ |}
  ^ a_whole ^ " & " ^ a_whole ^ words {| \end{pmatrix}`] and [`\mathbf{x} = \left(|} ^ a_whole ^ ", " ^ a_whole
  ^ words {|\right)`].|}

let examine_value prompt =
  match List.map integer (fields 6 value_sentence prompt) with
  | [ p; q; r; s; u; v ] ->
      if q <> r then failwith "the matrix is not symmetric";
      let matrix = [| [| p; q |]; [| r; s |] |] and x = [| u; v |] in
      (* the row x^T A, then times the column x *)
      let row = Array.init 2 (fun j -> (x.(0) * matrix.(0).(j)) + (x.(1) * matrix.(1).(j))) in
      let product = (row.(0) * x.(0)) + (row.(1) * x.(1)) in
      (* the diagonal and the one entry above it *)
      let once = ref 0 in
      for i = 0 to 1 do
        for j = i to 1 do
          once := !once + (x.(i) * matrix.(i).(j) * x.(j))
        done
      done;
      note_number "form_value: a" p;
      note_number "form_value: b" q;
      note_number "form_value: c" s;
      note_number "form_value: u" u;
      note_number "form_value: v" v;
      (Number (float_of_int product), [ ("off_diagonal_once", Number (float_of_int !once)) ])
  | _ -> failwith "six fields were expected"

(* ---- Prices 2 and 3: the extreme values on a circle -------------------------- *)

let circle_sentence =
  words "Find the " ^ "\\(largest\\|smallest\\)" ^ words " value of [`q(x, y) = " ^ a_form
  ^ words "`] on the circle [`x^{2} + y^{2} = " ^ a_number ^ words "`]."

let examine_extreme k ~top ~unit prompt =
  match fields 3 circle_sentence prompt with
  | [ word; text; size ] ->
      if word <> if top then "largest" else "smallest" then failwith "the value asked for is not that of the kind";
      let form = form_of text and size = integer size in
      if unit <> (size = 1) then failwith "the circle is not that of the kind";
      let low, high = eigen_form k form in
      let on_unit = if top then high else low in
      if unit then begin
        (* the promise: the diagonal lies strictly between the extremes *)
        List.iter
          (fun entry ->
            if not (low +. 1e-6 < float_of_int entry && float_of_int entry < high -. 1e-6) then
              failwith "an entry on the diagonal does not lie strictly between the extreme values")
          [ form.xx; form.yy ];
        let read = if top then max form.xx form.yy else min form.xx form.yy in
        (Number on_unit, [ ("diagonal_taken", Number (float_of_int read)) ])
      end
      else begin
        note_number (k ^ ": N") size;
        let small, large = on_circle form size in
        let asked = if top then large else small in
        if Float.abs asked < 1e-6 then failwith "the value asked for is 0";
        (Number asked, [ ("radius_ignored", Number on_unit) ])
      end
  | _ -> failwith "three fields were expected"

(* ---- Price 2 ---------------------------------------------------------------- *)

let count_sentence =
  words "How many of the two eigenvalues of the symmetric matrix of [`q(x, y) = " ^ a_form ^ words "`] are positive?"

let examine_count prompt =
  match fields 1 count_sentence prompt with
  | [ text ] ->
      let form = form_of text in
      let low, high = eigen_form "positive_eigenvalues" form in
      if Float.abs low < 1e-6 || Float.abs high < 1e-6 then failwith "an eigenvalue is 0";
      let count =
        match signs form with
        | true, false -> 2
        | true, true -> 1
        | false, true -> 0
        | false, false -> failwith "the form takes no value but 0"
      in
      let on_diagonal = (if form.xx > 0 then 1 else 0) + if form.yy > 0 then 1 else 0 in
      note "positive_eigenvalues: positive eigenvalues and positive entries on the diagonal"
        (Printf.sprintf "%d, %d" count on_diagonal);
      if count = 1 then
        note "positive_eigenvalues: the diagonal under eigenvalues of both signs"
          (if form.xx * form.yy > 0 then "of one sign" else if form.xx * form.yy < 0 then "of both signs" else "with a 0");
      (Number (float_of_int count), [ ("diagonal_signs_counted", Number (float_of_int on_diagonal)) ])
  | _ -> failwith "one field was expected"

let bound_sentence =
  words "Find the largest whole number [`k`] for which [`q(x, y) = " ^ "\\([0-9]*\\)" ^ words "x^{2} + kxy + "
  ^ "\\([0-9]*\\)" ^ words "y^{2}`] is positive definite."

let examine_bound prompt =
  match List.map in_front (fields 2 bound_sentence prompt) with
  | [ a; c ] ->
      let most = largest_admitted positive_definite a c in
      let admitted = largest_admitted nowhere_negative a c in
      (* one more than the answer: a form that goes below 0, or, where the
         mistake shows, one that touches 0 and does not go below it *)
      let beyond = fst (on_circle { xx = a; cross = most + 1; yy = c } 1) in
      if admitted = most then begin
        if not (beyond < -1e-3) then failwith "the form at one more than the answer takes no negative value"
      end
      else if not (admitted = most + 1 && Float.abs beyond < 1e-9) then
        failwith "the form at one more than the answer does not touch 0";
      note "definite_bound: a and c" (Printf.sprintf "%d, %d" a c);
      (Number (float_of_int most), [ ("bound_included", Number (float_of_int admitted)) ])
  | _ -> failwith "two fields were expected"

(* ---- Price 3 ---------------------------------------------------------------- *)

let square_sentence =
  words "[`" ^ a_form ^ " = " ^ "\\(-?[0-9]*\\)"
  ^ words {|\left(x + ry\right)^{2} + dy^{2}`] for two numbers [`r`] and [`d`]. Find [`d`].|}

let examine_square prompt =
  match fields 2 square_sentence prompt with
  | [ text; front ] ->
      let form = form_of text in
      let a = in_front front in
      if a <> form.xx then failwith "the number in front of the bracket is not the coefficient of x^2";
      (* a (x + r y)^2 + d y^2 = a x^2 + 2 a r x y + (a r^2 + d) y^2: the
         terms in x y give r, those in y^2 then give d *)
      let lead = float_of_int a in
      let r = float_of_int form.cross /. (2.0 *. lead) in
      let d = float_of_int form.yy -. (lead *. r *. r) in
      List.iter
        (fun (x, y) ->
          if not (close (value form x y) ((lead *. ((x +. (r *. y)) ** 2.0)) +. (d *. y *. y))) then
            failwith "the two sides are not the same form")
        [ (1.0, 0.0); (0.0, 1.0); (1.0, 1.0); (2.0, -3.0); (-1.5, 0.7); (0.3, 4.1) ];
      note_number "completed_square: x^2" form.xx;
      note_number "completed_square: xy" form.cross;
      note_number "completed_square: y^2" form.yy;
      (* the square of the cross term, as the form is written with 2 b x y,
         taken away undivided *)
      let half = float_of_int form.cross /. 2.0 in
      (Number d, [ ("square_not_divided", Number (float_of_int form.yy -. (half *. half))) ])
  | _ -> failwith "two fields were expected"

let ellipse_sentence =
  words "Find the area enclosed by the curve [`" ^ a_form ^ " = " ^ a_number
  ^ words {|`]. Give the exact value, with [`\pi`] written as pi.|}

let examine_ellipse prompt =
  match fields 2 ellipse_sentence prompt with
  | [ text; size ] ->
      let form = form_of text and size = integer size in
      if size < 1 then failwith "the curve is a point";
      let inside = area form size in
      (* the promise: the determinant is the square of a whole number *)
      let det = determinant form in
      let root = Float.round (sqrt det) in
      if not (root >= 1.0 && close (root *. root) det) then failwith "the determinant is not the square of a whole number";
      note "ellipse_area: form" (Printf.sprintf "%d, %d, %d" form.xx form.cross form.yy);
      note_number "ellipse_area: N" size;
      (Pi_times (inside /. pi), [ ("determinant_not_rooted", Pi_times (float_of_int size /. det)) ])
  | _ -> failwith "two fields were expected"

(* The right answer of a question and the answer of the mistake its form
   declares, found again from the prompt. *)
let expected k prompt =
  match k with
  | "matrix_determinant" -> examine_determinant prompt
  | "form_value" -> examine_value prompt
  | "largest_value" -> examine_extreme k ~top:true ~unit:true prompt
  | "smallest_value" -> examine_extreme k ~top:false ~unit:true prompt
  | "positive_eigenvalues" -> examine_count prompt
  | "definite_bound" -> examine_bound prompt
  | "completed_square" -> examine_square prompt
  | "largest_on_circle" -> examine_extreme k ~top:true ~unit:false prompt
  | "smallest_on_circle" -> examine_extreme k ~top:false ~unit:false prompt
  | "ellipse_area" -> examine_ellipse prompt
  | k -> failwith ("unknown kind " ^ k)

(* ---- The engine's answer ------------------------------------------------------ *)

module F = Rhema_formula

(* A multiple of pi is written as one positive fraction in front of pi, as
   3/5*pi, or as pi alone. *)
let pi_multiple f =
  let q =
    match f with
    | F.Pi -> 1.0
    | F.Multiply (F.Constant c, F.Pi)
      when Rhema_number.compare c Rhema_number.zero > 0 && not (Rhema_number.equal c (Rhema_number.of_int 1)) ->
        Rhema_number.to_float c
    | _ -> failwith "a formula that is not one fraction times pi"
  in
  if not (close (F.evaluate_with (fun _ -> None) f) (q *. pi)) then
    failwith "the formula does not come to the multiple of pi read from it";
  q

(* What a value is, whether it is a plain answer, and whether it is a whole
   number. *)
type given = { found : found; plain : bool; whole : bool }

let reading = function
  | Rhema_engine.Plain (Rhema_engine.Formula f) -> { found = Pi_times (pi_multiple f); plain = true; whole = false }
  | Rhema_engine.Num n -> { found = Number (Rhema_number.to_float n); plain = false; whole = Rhema_number.is_integer n }
  | other -> failwith ("an answer of an unexpected type: " ^ Rhema_engine.describe_value other)

(* ---- The working of this file, tried on examples --------------------------- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  List.iter
    (fun text -> expect ("this form should be refused: " ^ text) (refused (fun () -> form_of text)))
    [ "1x^{2}"; "0x^{2} + 2xy"; "x^{2}+ 2xy"; "x^{2} + -2xy"; "+ x^{2}"; ""; "2xy + x^{2}"; "x^{2} + 2xy + "; "02xy";
      "x^{2} - 1y^{2}"; " - 2xy"; "x^{2} + 2xy + y^{2} "; "x^{2} + 2x y"; "2x^{2} + 3"; "--x^{2}"; "x^{2} + y^{2} + xy";
      "- x^{2}"; "x^{2} +  2xy" ];
  expect "a form is read" (form_of "-x^{2} + 4xy - 7y^{2}" = { xx = -1; cross = 4; yy = -7 });
  expect "a form without x^2 is read" (form_of "-4xy + 3y^{2}" = { xx = 0; cross = -4; yy = 3 });
  expect "a form without y^2 is read" (form_of "12x^{2} - xy" = { xx = 12; cross = -1; yy = 0 });
  expect "a cross term alone is read" (form_of "2xy" = { xx = 0; cross = 2; yy = 0 });
  expect "numbers in front" (in_front "" = 1 && in_front "-" = -1 && in_front "7" = 7 && in_front "-3" = -3);
  List.iter
    (fun text -> expect ("this number in front should be refused: " ^ text) (refused (fun () -> in_front text)))
    [ "1"; "-1"; "0"; "03"; "+2" ];
  (* extreme values with known answers *)
  let extremes form size (low, high) =
    let a, b = on_circle form size in
    close a low && close b high
  in
  expect "x^2 + y^2 is 1 on the unit circle" (extremes { xx = 1; cross = 0; yy = 1 } 1 (1.0, 1.0));
  expect "2 x y lies between -1 and 1" (extremes { xx = 0; cross = 2; yy = 0 } 1 (-1.0, 1.0));
  expect "2 x^2 + 2 x y + 2 y^2 lies between 1 and 3" (extremes { xx = 2; cross = 2; yy = 2 } 1 (1.0, 3.0));
  expect "and between 4 and 12 on the circle of radius 2" (extremes { xx = 2; cross = 2; yy = 2 } 4 (4.0, 12.0));
  expect "x^2 - 3 y^2 lies between -3 and 1" (extremes { xx = 1; cross = 0; yy = -3 } 1 (-3.0, 1.0));
  expect "x^2 + x y + y^2 lies between 1/2 and 3/2" (extremes { xx = 1; cross = 1; yy = 1 } 1 (0.5, 1.5));
  expect "the signs of a positive form" (signs { xx = 2; cross = 2; yy = 2 } = (true, false));
  expect "the signs of a form of both signs" (signs { xx = 1; cross = 4; yy = 1 } = (true, true));
  expect "the signs of a negative form" (signs { xx = -2; cross = 1; yy = -1 } = (false, true));
  (* determinants: [[2, 1], [1, 2]], [[1, 2], [2, 1]], [[1, 1/2], [1/2, 3]],
     and a perfect square *)
  List.iter
    (fun (form, known) ->
      expect ("the determinant of " ^ written form) (close (determinant form) known && close (determinant_from_entries form) known))
    [ ({ xx = 2; cross = 2; yy = 2 }, 3.0); ({ xx = 1; cross = 4; yy = 1 }, -3.0); ({ xx = 1; cross = 1; yy = 3 }, 2.75);
      ({ xx = 1; cross = -2; yy = 1 }, 0.0); ({ xx = -2; cross = 0; yy = -5 }, 10.0) ];
  (* x^2 + k x y + y^2 = (x + y)^2 at k = 2; 2 x^2 + k x y + 5 y^2 at k = 6
     has 36 < 40 and at k = 7 has 49 > 40 *)
  expect "x^2 + k x y + y^2 is positive definite up to k = 1" (largest_admitted positive_definite 1 1 = 1);
  expect "and nowhere negative up to k = 2" (largest_admitted nowhere_negative 1 1 = 2);
  expect "2 x^2 + k x y + 5 y^2 is positive definite up to k = 6" (largest_admitted positive_definite 2 5 = 6);
  expect "and nowhere negative up to k = 6" (largest_admitted nowhere_negative 2 5 = 6);
  expect "a bound of 40 or more is refused" (refused (fun () -> largest_admitted positive_definite 21 21));
  (* areas: the unit disc, an ellipse with half-axes 3 and 2, and a tilted
     ellipse whose area is also taken by counting the squares of a fine grid
     that lie in it *)
  expect "the integral of x^2 from 0 to 3" (close (integral (fun x -> x *. x) 0.0 3.0) 9.0);
  expect "the unit disc" (close (area { xx = 1; cross = 0; yy = 1 } 1) pi);
  expect "an ellipse with half-axes 3 and 2" (close (area { xx = 4; cross = 0; yy = 9 } 36) (6.0 *. pi));
  expect "a hyperbola encloses no area" (refused (fun () -> area { xx = 1; cross = 4; yy = 1 } 3));
  expect "nor does a pair of lines" (refused (fun () -> area { xx = 1; cross = 2; yy = 1 } 3));
  let tilted = { xx = 5; cross = 8; yy = 5 } in
  let cells = 1200 and half_width = 3.2 in
  let side = 2.0 *. half_width /. float_of_int cells in
  let inside = ref 0 in
  for i = 0 to cells - 1 do
    for j = 0 to cells - 1 do
      let x = -.half_width +. (side *. (float_of_int i +. 0.5)) and y = -.half_width +. (side *. (float_of_int j +. 0.5)) in
      if value tilted x y <= 9.0 then incr inside
    done
  done;
  expect "a tilted ellipse, by counting squares"
    (close ~within:2e-3 (float_of_int !inside *. side *. side) (area tilted 9));
  (* the table of forms made from eigenvalues *)
  expect "338 different forms are made from eigenvalues"
    (List.length (List.sort_uniq compare (List.map fst made_from_eigenvalues)) = 338 && List.length made_from_eigenvalues = 338);
  expect "26 stretches are offered" (List.length stretches_offered = 26);
  (* one fraction times pi *)
  let fraction n d = F.Constant (Rhema_number.make n d) in
  expect "3/5 pi is read" (close (pi_multiple (F.Multiply (fraction 3 5, F.Pi))) 0.6);
  expect "pi is read" (pi_multiple F.Pi = 1.0);
  expect "3 pi / 5 is refused" (refused (fun () -> pi_multiple (F.Divide (F.Multiply (fraction 3 1, F.Pi), fraction 5 1))));
  expect "1 pi is refused" (refused (fun () -> pi_multiple (F.Multiply (fraction 1 1, F.Pi))));
  expect "a fraction alone is refused" (refused (fun () -> pi_multiple (fraction 3 5)))

(* ---- The questions ----------------------------------------------------------- *)

let questions_at_each_budget = 4000

(* Added to every seed: another number here tries the suite on other
   questions. *)
let seed_offset = 0

(* What each mistake's description says, word for word. *)
let said =
  [ ( "cross_not_halved",
      "puts the whole coefficient of x y into the matrix, where half of it belongs in each of the two places" );
    ("off_diagonal_once", "counts the cross term once, where the two entries off the diagonal both give it");
    ("diagonal_taken", "reads the largest or smallest value off the diagonal of the matrix, where an eigenvalue belongs");
    ("diagonal_signs_counted", "counts the positive entries on the diagonal for the positive eigenvalues");
    ("bound_included", "admits the value at which the determinant is 0, where the form is no longer positive definite");
    ("square_not_divided", "takes the square of the cross term away without dividing it by the coefficient of x^2");
    ("radius_ignored", "gives the value on the unit circle, without the square of the radius");
    ("determinant_not_rooted", "divides by the determinant itself, where its square root belongs") ]

(* The kinds, their prices, the mistake of each, whether that mistake changes
   the answer of every question of the kind, and the type of the answer: a
   whole number, a number that may be a fraction, or a plain multiple of
   pi. *)
type shape = Whole | Fraction | Pi_plain

let kinds =
  [ ("matrix_determinant", 1, "cross_not_halved", true, Fraction); ("form_value", 1, "off_diagonal_once", true, Whole);
    ("largest_value", 2, "diagonal_taken", true, Whole); ("smallest_value", 2, "diagonal_taken", true, Whole);
    ("positive_eigenvalues", 2, "diagonal_signs_counted", false, Whole);
    ("definite_bound", 2, "bound_included", false, Whole); ("completed_square", 3, "square_not_divided", true, Fraction);
    ("largest_on_circle", 3, "radius_ignored", true, Whole); ("smallest_on_circle", 3, "radius_ignored", true, Whole);
    ("ellipse_area", 3, "determinant_not_rooted", true, Pi_plain) ]

let of_shape shape given =
  match (shape, given.found) with
  | Whole, Number _ -> given.whole && not given.plain
  | Fraction, Number _ -> not given.plain
  | Pi_plain, Pi_times _ -> given.plain
  | _ -> false

(* Whether a marker with a tolerance of one part in a thousand tells a
   mistaken answer from the right one: more than 1% away, or, from a right
   answer that is a whole number, another number and more than 0.2% away
   while the answer is below 1000. *)
let told_apart ~whole want slip =
  let want = worth want and slip = worth slip in
  let gap = Float.abs (slip -. want) in
  if whole then gap > 1e-9 && (Float.abs want >= 1000.0 || gap > 0.002 *. Float.abs want)
  else gap > 0.01 *. Float.abs want && gap > 1e-9

let examine k p (q : Rhema_engine.question) =
  let _, _, declared, always, shape = List.find (fun (name, _, _, _, _) -> name = k) kinds in
  match q.Rhema_engine.answers with
  | [] | _ :: _ :: _ -> fail (Printf.sprintf "%s: one answer was expected for %S" k p)
  | [ answer ] -> (
      match reading answer with
      | exception Failure m -> fail (Printf.sprintf "%s: %s, for %S" k m p)
      | got -> (
          if not (of_shape shape got) then fail (Printf.sprintf "%s: the answer is not of the type expected, for %S" k p);
          (match got.found with
           | Pi_times _ when worth got.found >= 1000.0 ->
               fail (Printf.sprintf "%s: the answer %s is worth 1000 or more, for %S" k (show got.found) p)
           | _ -> ());
          match expected k p with
          | exception e -> fail (Printf.sprintf "%s: %s for %S" k (Printexc.to_string e) p)
          | want, slips ->
              if not (same got.found want) then
                fail (Printf.sprintf "%s: answer %s, worked out %s, for %S" k (show got.found) (show want) p);
              if List.map fst slips <> [ declared ] then fail (Printf.sprintf "%s: the mistake worked out is not the one declared" k);
              (* a mistake is listed where it changes the answer *)
              let changing = List.filter (fun (_, slip) -> not (same slip want)) slips in
              if always && changing = [] then fail (Printf.sprintf "%s: %s gives the right answer, for %S" k declared p);
              note (k ^ ": the mistake changes the answer") (if changing = [] then "no" else "yes");
              let made = q.Rhema_engine.mistakes in
              let names = List.map (fun (m : Rhema_engine.mistaken) -> m.mistake) made in
              if names <> List.map fst changing then
                fail
                  (Printf.sprintf "%s: the mistakes listed are [%s], not [%s], for %S" k (String.concat ", " names)
                     (String.concat ", " (List.map fst changing)) p);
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
                          if not (of_shape shape given) then
                            fail (Printf.sprintf "%s: %s is not of the answer's type, for %S" k m.mistake p);
                          if same given.found got.found then
                            fail (Printf.sprintf "%s: %s gives the right answer, for %S" k m.mistake p);
                          if not (told_apart ~whole:got.whole got.found given.found) then
                            fail
                              (Printf.sprintf "%s: %s gives %s, too near the answer %s for a marker, for %S" k m.mistake
                                 (show given.found) (show got.found) p);
                          (match given.found with
                           | Pi_times _ when worth given.found >= 1000.0 ->
                               fail (Printf.sprintf "%s: %s is worth 1000 or more, for %S" k m.mistake p)
                           | _ -> ());
                          match List.assoc_opt m.mistake slips with
                          | Some slip when not (same slip given.found) ->
                              fail
                                (Printf.sprintf "%s: %s gives %s, worked out %s, for %S" k m.mistake (show given.found)
                                   (show slip) p)
                          | _ -> ()))
                  | _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                made))

let () =
  trials ();
  let base = load_file "quadratic_forms.rhm" in
  let seen = Hashtbl.create 16 and generated = Hashtbl.create 4 in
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
          match List.find_opt (fun (name, _, _, _, _) -> name = k) kinds with
          | None -> fail ("a kind the header does not list: " ^ k)
          | Some (_, price, _, _, _) ->
              if price <> cost then fail (Printf.sprintf "%s at cost %d" k cost) else examine k p q)
    done
  done;
  for cost = 1 to 3 do
    let count = Option.value ~default:0 (Hashtbl.find_opt generated cost) in
    if count < questions_at_each_budget / 2 then fail (Printf.sprintf "only %d questions at cost %d" count cost)
  done;
  List.iter (fun (k, _, _, _, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) kinds;
  (* Every choice the grammar offers is taken at least once, and no other. *)
  let range first last = List.init (last - first + 1) (fun n -> string_of_int (first + n)) in
  let nonzero most = range (-most) (-1) @ range 1 most in
  let stretches = List.map (fun (k, v) -> stretch_text k v) stretches_offered in
  let pairs us vs = List.concat_map (fun u -> List.map (fun v -> Printf.sprintf "%d, %d" u v) vs) us in
  let ints first last = List.init (last - first + 1) (fun n -> first + n) in
  let choices =
    [ ("matrix_determinant: x^2", nonzero 6); ("matrix_determinant: xy", nonzero 8); ("matrix_determinant: y^2", nonzero 6);
      ("form_value: a", range (-5) 5); ("form_value: b", nonzero 5); ("form_value: c", range (-5) 5);
      ("form_value: u", nonzero 4); ("form_value: v", nonzero 4);
      ("largest_value: lambda", range (-6) 6); ("largest_value: k and direction", stretches);
      ("smallest_value: lambda", range (-6) 6); ("smallest_value: k and direction", stretches);
      (* neither eigenvalue is 0 *)
      ("positive_eigenvalues: lambda", nonzero 6); ("positive_eigenvalues: k and direction", stretches);
      ( "positive_eigenvalues: positive eigenvalues and positive entries on the diagonal",
        [ "0, 0"; "1, 0"; "1, 1"; "1, 2"; "2, 2" ] );
      ("positive_eigenvalues: the diagonal under eigenvalues of both signs", [ "of one sign"; "of both signs"; "with a 0" ]);
      ("definite_bound: a and c", pairs (ints 1 6) (ints 1 9));
      ("completed_square: x^2", range (-5) (-1) @ range 2 5);
      ("completed_square: xy", List.map (fun b -> string_of_int (2 * b)) (ints (-6) (-1) @ ints 1 6));
      ("completed_square: y^2", range (-9) 9);
      (* the eigenvalue asked for is not 0: the smaller one is lambda *)
      ("largest_on_circle: lambda", range (-6) 6); ("largest_on_circle: k and direction", stretches);
      ("largest_on_circle: N", [ "2"; "3"; "4"; "5"; "9" ]);
      ("smallest_on_circle: lambda", nonzero 6); ("smallest_on_circle: k and direction", stretches);
      ("smallest_on_circle: N", [ "2"; "3"; "4"; "5"; "9" ]);
      ( "ellipse_area: form",
        List.concat_map
          (fun (a, b, c) -> [ Printf.sprintf "%d, %d, %d" a (2 * b) c; Printf.sprintf "%d, %d, %d" a (-2 * b) c ])
          [ (5, 4, 5); (8, 2, 5); (5, 2, 8); (13, 6, 4); (10, 6, 10); (5, 3, 5); (8, 6, 17); (10, 8, 10) ] );
      ("ellipse_area: N", range 1 12);
      ("forms made from eigenvalues", List.map (fun (form, _) -> written form) made_from_eigenvalues) ]
    @ List.map
        (fun (k, _, _, always, _) -> (k ^ ": the mistake changes the answer", if always then [ "yes" ] else [ "yes"; "no" ]))
        kinds
  in
  List.iter
    (fun (topic, offered) ->
      List.iter
        (fun choice -> if not (Hashtbl.mem noted (topic, choice)) then fail (Printf.sprintf "never generated: %s %s" topic choice))
        offered)
    choices;
  Hashtbl.iter
    (fun (topic, choice) () ->
      match List.assoc_opt topic choices with
      | None -> fail ("nothing is said of: " ^ topic)
      | Some offered -> if not (List.mem choice offered) then fail (Printf.sprintf "not offered: %s %s" topic choice))
    noted;
  (* The grammar as it is written sets itself the budget 2 and gives a
     question of that price. *)
  for seed = 0 to 19 do
    Random.init seed;
    match Rhema_engine.generate base with
    | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "the grammar's own budget, seed %d: %s" seed m)
    | q -> (
        match List.find_opt (fun (name, _, _, _, _) -> name = kind q) kinds with
        | Some (_, 2, _, _, _) when Rhema_engine.consumption q.Rhema_engine.tree "cost" = 2 -> ()
        | _ -> fail (Printf.sprintf "the grammar's own budget gave %s, not a question of price 2" (kind q)))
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
    [ -1; 0; 4; 5; 6; 9 ];
  if !failures = 0 then print_endline "Rhema quadratic_forms tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d quadratic_forms test(s) failed." !failures);
    exit 1
  end
