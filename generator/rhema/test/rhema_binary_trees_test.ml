(* Independent checks for binary_trees.rhm. Every question is matched against
   the whole sentence of its form, the numbers and the keys are read back
   from it as they are printed, and the answer is found again by really
   building the tree or the heap the question speaks of and looking at it,
   never with the powers of 2, the halves, the comparisons of products, the
   tables of positions or the tables of balanced trees that the grammar
   uses:

   perfect_nodes, perfect_leaves
                    the tree is built node by node, a full row under every
                    row, and its nodes, or those without children, are
                    counted.
   heap_child, heap_parent
                    a complete tree is built with a queue: each new key is
                    hung under the first key that still has room, on its
                    left first, and every key keeps the number of its parent
                    and of its two children. The answer is the link read off.
   full_tree_leaves, full_tree_nodes
                    trees in which every node has two children or none are
                    grown from one node, a leaf getting two children at each
                    step, until the tree has the nodes (or the leaves) that
                    the question states; four trees of different shapes are
                    grown, and the leaves (or the nodes) counted on each
                    must agree.
   heap_leaves      the complete tree of that many keys is built with the
                    queue, and the keys with no child are counted.
   least_height     heights are tried from 0: the first whose perfect tree,
                    built and counted, has room for the nodes. The complete
                    tree of that many nodes, built with the queue, must have
                    that height.
   lowest_level     the complete tree is built with the queue, and the keys
                    as far from the root as the last one are counted.
   preorder_visit, inorder_visit, postorder_visit
                    who is whose left and right child is read from the
                    sentence, the tree is built from the root down, and it is
                    walked by a recursive function in the order asked; the
                    key at the step asked is taken from the list of visits.
   search_tree_comparisons
                    the six keys are put one by one into a real binary search
                    tree (smaller keys to the left), and the keys that a
                    search for the last one passes are listed and counted.
   heap_insert      the new key is put at the end of the array and exchanged
                    with the key above it while that one is smaller; the
                    array is then searched for it.
   search_tree_parent
                    the search for the last key in the tree built: the key
                    looked at just before it.
   search_tree_height
                    the longest way down in the tree built.
   search_tree_total
                    each of the six keys is searched for in the tree built,
                    and the keys looked at are counted.
   heap_remove      the last key is put at the root of the array, one
                    shorter now, and exchanged with the larger of its
                    children while that one is larger; the array is then
                    searched for it.
   balanced_fewest, balanced_tallest
                    the numbers of nodes that a balanced tree of each height
                    can have are found height by height, from the numbers of
                    the two subtrees (of heights that differ by at most 1);
                    the fewest nodes is the smallest number of the height,
                    and the greatest height is the last height that has the
                    number of nodes. A tree with that height and that many
                    nodes is then really built, and its nodes, its height and
                    its balance at every node are checked on it.

   At start-up the working is tried: every shape of a binary tree with up to
   11 nodes is written out, and so is every balanced shape of height up to 4
   (more than a hundred thousand trees), and the heights and the numbers of
   nodes found on them must be those of the height-by-height tables, with and
   without balance; every tree whose nodes have two children or none, up to
   11 nodes, has one leaf more than it has other nodes; every one of the 720
   orders of six keys is put into a search tree, which gives the answers that
   can come up and the promises of the grammar's comments (an earlier key is
   above a later one exactly when no key put in before it lies between the
   two; the parent of the last key is the nearest earlier key below it or the
   nearest above it); the sift of the heap is tried on arrays written by
   hand, and every key of a heap of every size up to 40 is added and taken
   out, the array staying a heap.

   The mistakes are found again by doing what their descriptions say.
   one_not_taken doubles 1 once for each level and takes nothing away
   (perfect_nodes), or takes the leaves twice (full_tree_nodes).
   level_miscounted counts on the perfect tree of one level more.
   internal_counted counts the nodes that have a child, on the tree built.
   zero_based takes the key at position i to be the one after it, reads the
   link, and counts the position found from 0 as well. rounded_up halves the
   position of a key and rounds the half up. lowest_level_only counts the
   keys of the lowest level of the heap. levels_counted counts the levels of
   the tree built: of the complete tree along the last key's way up to the
   root, of the search tree and of the tallest balanced tree row by row.
   level_full counts the row of the perfect tree at the depth of the
   lowest level. power_for_full_levels takes from the keys the power of 2
   that the full levels are thought to hold; where that leaves no key at
   all, the grammar does not list it. orders_exchanged walks the tree in
   postorder where preorder is asked and in preorder otherwise, and
   level_order reads it row by row. edges_counted counts the steps down of
   each search. list_searched looks for each key along the list as printed.
   not_sifted makes no exchange, one_swap_only at most one. sorted_assumed
   sorts the eight keys from the largest down and gives the place of the new
   one. wrong_neighbour finds the nearest earlier keys below and above the
   last key and gives the one that is not its parent, where there is one.
   previous_key is the fifth key. balanced_assumed is the least height that
   the table without balance has for six nodes. smaller_child sinks the key
   by the smaller of its children. root_forgotten runs the sum of the two
   smaller trees up from the trees of heights 0 and 1, without the root.
   balance_ignored reads the fewest nodes, or the greatest height, from the
   table of the trees without balance, and least_height_given the least
   height from the same table. A mistake is listed exactly where its value
   is not the right answer, in the order of the declarations, described word
   for word as the grammar declares it.

   The promises of the comments are pinned: the keys of a search tree, of a
   heap and of a walk are all different; in the printed array of a heap every
   key is smaller than the one above it, and the last key is smaller than
   both keys of the second level; the tens of the seven keys of a walk are a
   rearrangement of 1 to 7; six keys allow a height of 2 at least; the
   heights of least_height (2 to 8) and of balanced_tallest (3 to 9) are
   drawn evenly, each coming up between half and one and a half times as
   often as its share.

   Every answer is a whole number, and the engine writes a whole number so
   that WeBWorK takes no other whole number for it; so a mistaken answer need
   only be another number and, below 1000, more than 0.2% away. That is why
   the nodes of a perfect tree are not asked with 9 levels (512 for 511) nor
   its leaves with 10 (511 for 512).

   For every question: there is one blank, the context is Numeric, the answer
   is one whole number. Every kind must come up at its price and at no other,
   the budget must be spent, the grammar's own budget must give a question of
   price 2, and a budget outside 1 to 3 must give no question.

   What each form is asked with is pinned: every choice must come up, and
   nothing else. A perfect tree has 3 to 10 levels (but for the two cases
   above); a position in a heap is 2 to 60, with either child or the parent;
   a tree whose nodes have two children or none has 4 to 50 leaves; a heap
   has 10 to 120 keys; a balanced tree is asked with heights 3 to 9 and with
   7 to 231 nodes; each of the six keys of a search tree is 10 to 99; the
   root of a heap is 80 to 98, its children 50 to 79, the four keys below 10
   to 49 and the key added 11 to 99; a walk is asked for its second to sixth
   visit, and its keys come from a family of two numbers for the tens and two
   for the units, every pair of which must come up. The numbers of nodes of
   least_height, 4 to 511, are too many to wait for each of them: every one
   up to 63 must come up, and more than half of those of each height above,
   some of the lowest and some of the highest eighth among them.
   The answers that can come up for the search trees and the heaps must all
   come up. The weights of the forms are not pinned. *)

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

let whole = function
  | Rhema_engine.Num n when Rhema_number.is_integer n -> Some n.Rhema_number.numerator
  | _ -> None

let range first last = List.init (max 0 (last - first + 1)) (fun i -> first + i)
let size = List.length
let count_if f list = size (List.filter f list)
let total = List.fold_left ( + ) 0
let largest = List.fold_left max min_int
let smallest = List.fold_left min max_int
let all_different list = size (List.sort_uniq compare list) = size list

(* A piece of work is done once for each thing it is asked of, and kept. *)
let remembered work =
  let known = Hashtbl.create 64 in
  fun key ->
    match Hashtbl.find_opt known key with
    | Some result -> result
    | None ->
        let result = work key in
        Hashtbl.replace known key result;
        result

(* Whether WeBWorK tells a mistaken answer from a right answer that is a
   whole number: the engine writes such an answer so that no other whole
   number passes for it, with a relative tolerance below 1000; so the mistake
   is another number and, below 1000, more than 0.2% away. *)
let told_apart right slip =
  slip <> right && (abs right >= 1000 || float_of_int (abs (slip - right)) > 0.002 *. float_of_int (abs right))

(* 1 doubled a number of times. *)
let rec doubled times = if times <= 0 then 1 else 2 * doubled (times - 1)

(* ---- Reading a question ---- *)

(* The pattern of a prompt is the whole sentence, with a group wherever a
   number stands. A number is written without a sign and without a leading
   zero; no form prints a zero. *)
let words = Str.quote
let a_number = "\\([1-9][0-9]*\\)"
let listed count = String.concat (words ", ") (List.init count (fun _ -> a_number))

let fields count pattern text =
  if Str.string_match (Str.regexp pattern) text 0 && Str.match_end () = String.length text then
    List.init count (fun n -> Str.matched_group (n + 1) text)
  else failwith "the wording is not the expected one"

let numbers_of count pattern text = List.map int_of_string (fields count pattern text)

let step_of_word = function
  | "second" -> 2
  | "third" -> 3
  | "fourth" -> 4
  | "fifth" -> 5
  | "sixth" -> 6
  | word -> failwith ("not a step written as a word: " ^ word)

(* ---- Trees ---- *)

(* A binary tree: nothing, or a key with a tree on its left and one on its
   right. Where only the shape matters the keys are 0. *)
type tree = Empty | Node of tree * int * tree

let leaf key = Node (Empty, key, Empty)
let rec nodes = function Empty -> 0 | Node (l, _, r) -> 1 + nodes l + nodes r
let rec leaves = function Empty -> 0 | Node (Empty, _, Empty) -> 1 | Node (l, _, r) -> leaves l + leaves r

(* The nodes that have a child. *)
let rec with_children = function
  | Empty | Node (Empty, _, Empty) -> 0
  | Node (l, _, r) -> 1 + with_children l + with_children r

(* The edges on the longest way down from the root; nothing has height -1. *)
let rec height = function Empty -> -1 | Node (l, _, r) -> 1 + max (height l) (height r)

(* The rows of a tree, from the root down, each from left to right. *)
let rows tree =
  let below = function Empty -> [] | Node (l, _, r) -> List.filter (fun child -> child <> Empty) [ l; r ] in
  let rec down row = if row = [] then [] else row :: down (List.concat_map below row) in
  down (List.filter (fun root -> root <> Empty) [ tree ])

let levels tree = size (rows tree)
let key_of = function Node (_, key, _) -> key | Empty -> failwith "nothing has no key"
let level_order tree = List.concat_map (List.map key_of) (rows tree)
let rec preorder = function Empty -> [] | Node (l, key, r) -> (key :: preorder l) @ preorder r
let rec inorder = function Empty -> [] | Node (l, key, r) -> inorder l @ (key :: inorder r)
let rec postorder = function Empty -> [] | Node (l, key, r) -> postorder l @ postorder r @ [ key ]

(* Whether the heights of the two subtrees differ by at most 1 at every
   node. *)
let rec balanced = function
  | Empty -> true
  | Node (l, _, r) -> abs (height l - height r) <= 1 && balanced l && balanced r

(* Whether every node has two children or none. *)
let rec two_or_none = function
  | Empty | Node (Empty, _, Empty) -> true
  | Node (Empty, _, _) | Node (_, _, Empty) -> false
  | Node (l, _, r) -> two_or_none l && two_or_none r

(* The perfect tree of a number of levels, built node by node: a full row
   under every row. *)
let perfect =
  remembered (fun levels ->
      if levels < 0 || levels > 12 then failwith "a perfect tree out of reach";
      let rec build levels = if levels = 0 then Empty else Node (build (levels - 1), 0, build (levels - 1)) in
      build levels)

(* ---- Trees whose nodes have two children or none ---- *)

(* The leaf that stands at a place among the leaves, counted from the left
   from 0, gets two children. The second result is the number of leaves
   still to pass, or -1 when it is done. *)
let rec split tree place =
  match tree with
  | Empty -> failwith "nothing has no leaf"
  | Node (Empty, key, Empty) -> if place = 0 then (Node (leaf 0, key, leaf 0), -1) else (tree, place - 1)
  | Node (l, key, r) ->
      let l', left = split l place in
      if left < 0 then (Node (l', key, r), -1)
      else
        let r', left = split r left in
        (Node (l, key, r'), left)

(* A tree grown from one node, a leaf getting two children at each step,
   until it is large enough. The leaf is chosen from the step and from the
   number of leaves. *)
let grown ~choose ~enough =
  let rec grow tree step =
    if enough tree then tree
    else if step > 400 then failwith "a tree out of reach"
    else grow (fst (split tree (choose step (leaves tree)))) (step + 1)
  in
  grow (leaf 0) 0

(* Four ways of choosing the leaf: always the first, always the last, the
   one in the middle, and a jump that depends on the step. *)
let choices =
  [ (fun _ _ -> 0); (fun _ count -> count - 1); (fun _ count -> count / 2); (fun step count -> ((7 * step) + 3) mod count) ]

(* Four trees whose nodes have two children or none, of different shapes,
   with a number of nodes (or of leaves). *)
let grown_trees =
  remembered (fun (by_nodes, wanted) ->
      let measure = if by_nodes then nodes else leaves in
      if wanted < 1 || wanted > 400 then failwith "a tree out of reach";
      List.map
        (fun choose ->
          let tree = grown ~choose ~enough:(fun tree -> measure tree >= wanted) in
          if measure tree <> wanted then failwith "no tree whose nodes have two children or none is of that size";
          if not (two_or_none tree) then failwith "a node of the tree grown has one child";
          tree)
        choices)

(* What is counted on trees of different shapes must not depend on the
   shape. *)
let agreed measure trees =
  match List.sort_uniq compare (List.map measure trees) with
  | [ count ] -> count
  | _ -> failwith "the count depends on the shape of the tree"

(* ---- Complete trees, with the links of a heap ---- *)

(* A complete tree of a number of keys, the keys numbered from 1 in the order
   of the array. Every key keeps the number of the key above it and of its
   left and right child, 0 where there is none. *)
type shape = { count : int; above : int array; left : int array; right : int array }

(* Each new key is hung under the first key that still has room, on its left
   first. *)
let complete =
  remembered (fun count ->
      if count < 1 || count > 1100 then failwith "a heap out of reach";
      let above = Array.make (count + 1) 0 and left = Array.make (count + 1) 0 and right = Array.make (count + 1) 0 in
      let waiting = Queue.create () in
      Queue.add 1 waiting;
      for key = 2 to count do
        let parent = Queue.peek waiting in
        if left.(parent) = 0 then left.(parent) <- key
        else begin
          right.(parent) <- key;
          ignore (Queue.pop waiting)
        end;
        above.(key) <- parent;
        Queue.add key waiting
      done;
      { count; above; left; right })

let places shape = range 1 shape.count
let rec depth shape key = if shape.above.(key) = 0 then 0 else 1 + depth shape shape.above.(key)
let shape_leaves shape = count_if (fun key -> shape.left.(key) = 0 && shape.right.(key) = 0) (places shape)
let shape_parents shape = count_if (fun key -> shape.left.(key) <> 0 || shape.right.(key) <> 0) (places shape)
let shape_height shape = largest (List.map (depth shape) (places shape))

(* The keys of the lowest level. *)
let lowest_row shape =
  let lowest = shape_height shape in
  count_if (fun key -> depth shape key = lowest) (places shape)

(* The link of a key that a question asks for. *)
let link shape relative key =
  if key < 1 || key > shape.count then failwith "no such key in the heap";
  let found =
    match relative with
    | "left child" -> shape.left.(key)
    | "right child" -> shape.right.(key)
    | "parent" -> shape.above.(key)
    | other -> failwith ("not a link: " ^ other)
  in
  if found = 0 then failwith "the key has no such neighbour";
  found

(* What a complete tree of a number of keys shows: its leaves, its keys with
   a child, the keys of its lowest level, its height. *)
let complete_counts =
  remembered (fun count ->
      let shape = complete count in
      (shape_leaves shape, shape_parents shape, lowest_row shape, shape_height shape))

(* The least height of a tree with a number of nodes: heights are tried from
   0, and the first whose perfect tree has room for the nodes is taken. *)
let least_height =
  remembered (fun count ->
      if count < 1 || count > 1100 then failwith "a tree out of reach";
      let rec attempt height = if nodes (perfect (height + 1)) >= count then height else attempt (height + 1) in
      attempt 0)

(* ---- Heaps in arrays ---- *)

(* A heap is an array whose first key is at place 1 (place 0 is not used),
   with the links of the complete tree of its size. *)
let exchange heap a b =
  let kept = heap.(a) in
  heap.(a) <- heap.(b);
  heap.(b) <- kept

let is_heap shape heap = List.for_all (fun key -> shape.above.(key) = 0 || heap.(shape.above.(key)) > heap.(key)) (places shape)

(* The key at a place climbs while the key above it is smaller, for at most
   a number of exchanges. *)
let sift_up ?(exchanges = max_int) shape heap place =
  let place = ref place and made = ref 0 in
  while shape.above.(!place) <> 0 && !made < exchanges && heap.(shape.above.(!place)) < heap.(!place) do
    exchange heap !place shape.above.(!place);
    place := shape.above.(!place);
    incr made
  done

(* The key at a place sinks: it is exchanged with the larger of its children
   (or, for the mistake, with the smaller) while that child is larger than
   it, for at most a number of exchanges. *)
let sift_down ?(exchanges = max_int) ?(smaller = false) shape heap place =
  let place = ref place and made = ref 0 and moving = ref true in
  while !moving do
    match List.filter (fun child -> child <> 0) [ shape.left.(!place); shape.right.(!place) ] with
    | [] -> moving := false
    | first :: others ->
        let better a b = if smaller then heap.(a) < heap.(b) else heap.(a) > heap.(b) in
        let child = List.fold_left (fun best other -> if better other best then other else best) first others in
        if heap.(child) > heap.(!place) && !made < exchanges then begin
          exchange heap !place child;
          place := child;
          incr made
        end
        else moving := false
  done

let place_of key heap count =
  match List.filter (fun place -> heap.(place) = key) (range 1 count) with
  | [ place ] -> place
  | _ -> failwith "the key does not stand once in the array"

(* A key is added to a heap: the array after it, and where the key rests. *)
let added ?exchanges keys key =
  let count = size keys + 1 in
  let heap = Array.of_list ((0 :: keys) @ [ key ]) in
  sift_up ?exchanges (complete count) heap count;
  (heap, place_of key heap count)

(* The largest key is taken from a heap: the last key is put at the root of
   the array, one shorter now, and sinks. The array after it, and where that
   key rests. *)
let removed ?exchanges ?smaller keys =
  let count = size keys - 1 in
  if count < 1 then failwith "a heap too small";
  let all = Array.of_list (0 :: keys) in
  let last = all.(count + 1) in
  let heap = Array.sub all 0 (count + 1) in
  heap.(1) <- last;
  sift_down ?exchanges ?smaller (complete count) heap 1;
  (heap, place_of last heap count)

(* ---- Binary search trees ---- *)

let rec planted key = function
  | Empty -> leaf key
  | Node (l, other, r) ->
      if key < other then Node (planted key l, other, r)
      else if key > other then Node (l, other, planted key r)
      else failwith "the key is in the tree already"

(* The keys put one by one, in their order, into an empty tree. *)
let search_tree keys = List.fold_left (fun tree key -> planted key tree) Empty keys

(* The keys that a search looks at, the key found being the last. *)
let rec visited key = function
  | Empty -> failwith "the key is not in the tree"
  | Node (l, other, r) -> if key = other then [ key ] else other :: visited key (if key < other then l else r)

(* The steps down that a search takes. *)
let rec steps_down key = function
  | Empty -> failwith "the key is not in the tree"
  | Node (l, other, r) -> if key = other then 0 else 1 + steps_down key (if key < other then l else r)

(* The key looked at just before the one found. *)
let parent_of key tree =
  match List.rev (visited key tree) with
  | _ :: parent :: _ -> parent
  | _ -> failwith "the key is the root"

(* The keys that a search along the list looks at. *)
let rec place_in_list key = function
  | [] -> failwith "the key is not in the list"
  | other :: rest -> if other = key then 1 else 1 + place_in_list key rest

(* ---- The numbers of nodes of the trees of each height ---- *)

(* The numbers of nodes, up to `reach`, that a tree of each height can have,
   found height by height: a tree of height h is a root, a subtree of height
   h - 1 and another that is not higher, and with `balance` not more than 1
   lower. The row at place h + 1 is that of height h, the first being that of
   nothing, with no node. The rows stop before the first height that needs
   more than `reach` nodes: no greater height can do with fewer, since a tree
   of that height has a subtree of every height below. *)
let reach = 240

let sizes_by_height ~balance =
  let nothing = Array.make (reach + 1) false in
  nothing.(0) <- true;
  let join a b = Array.init (reach + 1) (fun n -> a.(n) || b.(n)) in
  (* `rows` holds the heights so far, the greatest first; `under` is every
     number of nodes of the heights below the greatest *)
  let rec extend rows under =
    match rows with
    | [] -> failwith "the rows begin with the row of nothing"
    | taller :: lower ->
        let other = if balance then (match lower with second :: _ -> join taller second | [] -> taller) else join taller under in
        let row = Array.make (reach + 1) false in
        for a = 0 to reach do
          if taller.(a) then
            for b = 0 to reach - 1 - a do
              if other.(b) then row.(1 + a + b) <- true
            done
        done;
        if Array.exists (fun there -> there) row then extend (row :: rows) (join taller under) else List.rev rows
  in
  Array.of_list (extend [ nothing ] (Array.make (reach + 1) false))

let balanced_sizes = sizes_by_height ~balance:true
let free_sizes = sizes_by_height ~balance:false

(* The heights of the trees with a number of nodes. *)
let heights_with table count =
  if count < 1 || count > reach then failwith "a number of nodes out of reach";
  match List.filter (fun height -> table.(height + 1).(count)) (range 0 (Array.length table - 2)) with
  | [] -> failwith "no tree has that many nodes"
  | heights -> heights

(* The fewest nodes of a tree of a height. *)
let fewest_nodes table height =
  if height < 0 || height + 1 >= Array.length table then failwith "a height out of reach";
  match List.filter (fun count -> table.(height + 1).(count)) (range 0 reach) with
  | fewest :: _ -> fewest
  | [] -> failwith "no tree has that height"

(* A balanced tree of a height with a number of nodes, really built: the
   table says which numbers of nodes the two subtrees can have. *)
let balanced_tree =
  let known = Hashtbl.create 512 in
  let rec build tall count =
    if tall = -1 then if count = 0 then Empty else failwith "nothing has no node"
    else
      match Hashtbl.find_opt known (tall, count) with
      | Some tree -> tree
      | None ->
          let has other n = other >= -1 && n >= 0 && n <= reach && balanced_sizes.(other + 1).(n) in
          let found = ref None in
          List.iter
            (fun other ->
              for a = 0 to count - 1 do
                if !found = None && has (tall - 1) a && has other (count - 1 - a) then found := Some (other, a)
              done)
            [ tall - 1; tall - 2 ];
          let tree =
            match !found with
            | None -> failwith "no balanced tree of that height has that many nodes"
            | Some (other, a) -> Node (build (tall - 1) a, 0, build other (count - 1 - a))
          in
          Hashtbl.replace known (tall, count) tree;
          tree
  in
  fun tall count ->
    if tall < 0 || tall + 1 >= Array.length balanced_sizes || count < 1 || count > reach then
      failwith "a balanced tree out of reach";
    let tree = build tall count in
    if nodes tree <> count || height tree <> tall || not (balanced tree) then
      failwith "the tree built is not the balanced tree wanted";
    tree

(* The mistake that forgets the root: the fewest nodes of the two smaller
   trees are added, and nothing for the node that joins them, from the trees
   of heights 0 and 1 as they are. *)
let rec without_root tall =
  if tall <= 1 then fewest_nodes balanced_sizes tall else without_root (tall - 1) + without_root (tall - 2)

(* ---- Every shape written out, for the trials ---- *)

(* Every shape of a tree with a number of nodes. *)
let shapes =
  let known = Hashtbl.create 16 in
  let rec all count =
    match Hashtbl.find_opt known count with
    | Some list -> list
    | None ->
        let list =
          if count = 0 then [ Empty ]
          else
            List.concat_map
              (fun on_left ->
                let rights = all (count - 1 - on_left) in
                List.concat_map (fun l -> List.map (fun r -> Node (l, 0, r)) rights) (all on_left))
              (range 0 (count - 1))
        in
        Hashtbl.replace known count list;
        list
  in
  all

(* Every balanced shape of a height: the two subtrees are balanced shapes of
   one height less, or one of them of two less. *)
let balanced_shapes =
  let known = Hashtbl.create 16 in
  let rec all height =
    if height < -1 then []
    else
      match Hashtbl.find_opt known height with
      | Some list -> list
      | None ->
          let list =
            if height = -1 then [ Empty ]
            else begin
              let tall = all (height - 1) and low = all (height - 2) in
              let pairs ls rs = List.concat_map (fun l -> List.map (fun r -> Node (l, 0, r)) rs) ls in
              pairs tall tall @ pairs tall low @ pairs low tall
            end
          in
          Hashtbl.replace known height list;
          list
  in
  all

(* Every order of the items of a list, which are all different. *)
let rec orders = function
  | [] -> [ [] ]
  | list ->
      List.concat_map (fun first -> List.map (fun rest -> first :: rest) (orders (List.filter (fun x -> x <> first) list))) list

(* What the 720 orders of six keys give, each put into a search tree: the
   numbers of keys that a search for the last key looks at, the heights, and
   the keys that the six searches look at in all. *)
let six_keys = [ 11; 22; 33; 44; 55; 66 ]

let answers_of_six =
  let trees = List.map (fun keys -> (keys, search_tree keys)) (orders six_keys) in
  let values work = List.sort_uniq compare (List.map work trees) in
  ( values (fun (keys, tree) -> size (visited (List.nth keys 5) tree)),
    values (fun (_, tree) -> height tree),
    values (fun (keys, tree) -> total (List.map (fun key -> size (visited key tree)) keys)) )

(* ---- What each form was asked with ---- *)

let asked : (string * string, unit) Hashtbl.t = Hashtbl.create 4096
let note label what = Hashtbl.replace asked (label, what) ()
let pair a b = Printf.sprintf "%d %d" a b

(* How often each height was the answer of the two forms that draw a height
   first. *)
let drawn : (string * int, int) Hashtbl.t = Hashtbl.create 32

let draw label height =
  Hashtbl.replace drawn (label, height) (1 + Option.value ~default:0 (Hashtbl.find_opt drawn (label, height)))

(* The answers that came up, for the forms whose answers are few. *)
let came_up : (string * int, unit) Hashtbl.t = Hashtbl.create 64

(* Every choice the grammar offers, form by form. The numbers of nodes of
   least_height are seen to apart, below. *)
let offered =
  let alone values = List.map string_of_int values in
  let pairs firsts seconds = List.concat_map (fun a -> List.map (pair a) seconds) firsts in
  let keys_at places values = pairs places values in
  let six = keys_at (range 1 6) (range 10 99) in
  let seven = keys_at [ 1 ] (range 80 98) @ keys_at [ 2; 3 ] (range 50 79) @ keys_at (range 4 7) (range 10 49) in
  let steps = [ "second"; "third"; "fourth"; "fifth"; "sixth" ] in
  [ ("perfect_nodes", alone [ 3; 4; 5; 6; 7; 8; 10 ]);
    ("perfect_leaves", alone (range 3 9));
    ("heap_child", List.concat_map (fun side -> List.map (fun i -> Printf.sprintf "%s %d" side i) (range 2 60)) [ "left child"; "right child" ]);
    ("heap_parent", List.map (fun i -> Printf.sprintf "parent %d" i) (range 2 60));
    ("full_tree_leaves", alone (List.map (fun l -> (2 * l) - 1) (range 4 50)));
    ("full_tree_nodes", alone (range 4 50));
    ("heap_leaves", alone (range 10 120));
    ("lowest_level", alone (range 10 120));
    ("preorder_visit", steps);
    ("inorder_visit", steps);
    ("postorder_visit", steps);
    ("walk_tens", pairs (range 1 6) (range 0 6));
    ("walk_units", pairs (range 0 9) (range 0 9));
    ("search_tree_comparisons", six);
    ("heap_insert", seven @ List.map (fun key -> Printf.sprintf "new %d" key) (range 11 99));
    ("search_tree_parent", six);
    ("search_tree_height", six);
    ("search_tree_total", six);
    ("heap_remove", seven);
    ("balanced_fewest", alone (range 3 9));
    ("balanced_tallest", alone (range 7 231)) ]

(* ---- The answer of each form, found again ---- *)

let complete_text = " keys in a complete binary tree: every level is full except perhaps the lowest, which is filled from the left. "
let height_text = " The height of a tree is the number of edges on the longest path down from its root."

let balanced_text =
  "A binary tree is balanced as AVL trees are: at every node the heights of the two subtrees differ by at most [`1`]."
  ^ height_text ^ " "

let built_text = words "The keys [`" ^ listed 6 ^ words "`] are put one by one, in this order, into an empty binary search tree. "
let heap_text = words "A max-heap is kept in an array, the root first: [`" ^ listed 7 ^ words "`]. "

(* The six keys of a search tree as they are printed, and the tree they
   make. *)
let tree_of_six label keys =
  if size keys <> 6 then failwith "six keys were expected";
  if not (all_different keys) then failwith "the keys are not all different";
  List.iteri (fun i key -> note label (pair (i + 1) key)) keys;
  let tree = search_tree keys in
  if nodes tree <> 6 || inorder tree <> List.sort compare keys then failwith "the tree built is not a search tree of the six keys";
  (* six keys allow a height of 2 at least *)
  if height tree < 2 then failwith "a tree of six keys lower than 2";
  tree

(* The seven keys of a heap as they are printed. *)
let heap_of_seven label keys =
  if size keys <> 7 then failwith "seven keys were expected";
  if not (all_different keys) then failwith "the keys of the heap are not all different";
  List.iteri (fun i key -> note label (pair (i + 1) key)) keys;
  if not (is_heap (complete 7) (Array.of_list (0 :: keys))) then failwith "the printed array is not a heap";
  if List.nth keys 6 >= min (List.nth keys 1) (List.nth keys 2) then
    failwith "the last key is not smaller than both keys of the second level"

(* The right answer of a question and the answers of the mistakes its form
   is open to, in the order of their declarations, all found again from the
   prompt. A mistake whose answer is the right one is not to be listed. *)
let expected (q : Rhema_engine.question) =
  let p = q.Rhema_engine.prompt in
  let k = kind q in
  match k with
  | "perfect_nodes" | "perfect_leaves" -> (
      let asks = if k = "perfect_nodes" then "How many nodes has it?" else "How many of its nodes are leaves?" in
      match numbers_of 1 (words "A binary tree is perfect: every one of its [`" ^ a_number ^ words ("`] levels is full. " ^ asks)) p with
      | [ rows_full ] ->
          note k (string_of_int rows_full);
          let tree = perfect rows_full and one_more = perfect (rows_full + 1) in
          if levels tree <> rows_full then failwith "the tree built has not that many levels";
          if k = "perfect_nodes" then (nodes tree, [ ("one_not_taken", doubled rows_full); ("level_miscounted", nodes one_more) ])
          else (leaves tree, [ ("level_miscounted", leaves one_more); ("internal_counted", with_children tree) ])
      | _ -> failwith "a number was expected")
  | "heap_child" | "heap_parent" -> (
      let relatives = if k = "heap_child" then "\\(left child\\|right child\\)" else "\\(parent\\)" in
      match
        fields 2
          (words "A heap is kept in an array whose first position is [`1`]. Find the position of the "
          ^ relatives ^ words " of the key at position [`" ^ a_number ^ words "`].")
          p
      with
      | [ relative; place ] ->
          let place = int_of_string place in
          note k (Printf.sprintf "%s %d" relative place);
          if place > 500 then failwith "a position out of reach";
          let shape = complete 1100 in
          (* counted from 0, the key at a position is the one after it, and
             the position found is one less too *)
          let from_zero = link shape relative (place + 1) - 1 in
          ( link shape relative place,
            ("zero_based", from_zero) :: (if relative = "parent" then [ ("rounded_up", (place + 1) / 2) ] else []) )
      | _ -> failwith "a word and a number were expected")
  | "full_tree_leaves" -> (
      match
        numbers_of 1
          (words "In a binary tree every node has either two children or none. The tree has [`"
          ^ a_number ^ words "`] nodes. How many of them are leaves?")
          p
      with
      | [ count ] ->
          note k (string_of_int count);
          let trees = grown_trees (true, count) in
          (agreed leaves trees, [ ("internal_counted", agreed with_children trees) ])
      | _ -> failwith "a number was expected")
  | "full_tree_nodes" -> (
      match
        numbers_of 1
          (words "In a binary tree every node has either two children or none. The tree has [`"
          ^ a_number ^ words "`] leaves. How many nodes has it in all?")
          p
      with
      | [ count ] ->
          note k (string_of_int count);
          (agreed nodes (grown_trees (false, count)), [ ("one_not_taken", count + count) ])
      | _ -> failwith "a number was expected")
  | "heap_leaves" -> (
      match numbers_of 1 (words "A heap holds [`" ^ a_number ^ words ("`]" ^ complete_text ^ "How many of its nodes are leaves?")) p with
      | [ count ] ->
          note k (string_of_int count);
          let without_child, with_child, lowest, _ = complete_counts count in
          (without_child, [ ("internal_counted", with_child); ("lowest_level_only", lowest) ])
      | _ -> failwith "a number was expected")
  | "least_height" -> (
      match
        numbers_of 1
          (words "What is the least height that a binary tree with [`" ^ a_number ^ words ("`] nodes can have?" ^ height_text))
          p
      with
      | [ count ] ->
          note k (string_of_int count);
          let least = least_height count in
          (* the complete tree of that many nodes is as low as a tree can be *)
          let _, _, _, of_complete = complete_counts count in
          if of_complete <> least then failwith "the complete tree has not the least height";
          draw k least;
          (* its levels: the last key's way up to the root, the root counted *)
          let shape = complete count in
          (least, [ ("levels_counted", 1 + depth shape count) ])
      | _ -> failwith "a number was expected")
  | "lowest_level" -> (
      match numbers_of 1 (words "A heap holds [`" ^ a_number ^ words ("`]" ^ complete_text ^ "How many keys are on its lowest level?")) p with
      | [ count ] ->
          note k (string_of_int count);
          let _, _, lowest, down = complete_counts count in
          (* the row of the perfect tree at that depth, and the power of 2
             that the levels above are thought to hold *)
          let full_row = leaves (perfect (down + 1)) in
          let left_over = count - doubled down in
          (lowest, ("level_full", full_row) :: (if left_over >= 1 then [ ("power_for_full_levels", left_over) ] else []))
      | _ -> failwith "a number was expected")
  | "preorder_visit" | "inorder_visit" | "postorder_visit" -> (
      let name, walk, other =
        match k with
        | "preorder_visit" -> ("preorder (a node, then its left subtree, then its right subtree)", preorder, postorder)
        | "inorder_visit" -> ("inorder (the left subtree of a node, then the node, then its right subtree)", inorder, preorder)
        | _ -> ("postorder (the left subtree of a node, then its right subtree, then the node)", postorder, preorder)
      in
      match
        fields 10
          (words "In a binary tree the root [`" ^ a_number ^ words "`] has the left child [`" ^ a_number
         ^ words "`] and the right child [`" ^ a_number ^ words "`]. The children of [`" ^ a_number ^ words "`] are [`"
         ^ a_number ^ words "`] on the left and [`" ^ a_number ^ words "`] on the right, and those of [`" ^ a_number
         ^ words "`] are [`" ^ a_number ^ words "`] on the left and [`" ^ a_number
          ^ words ("`] on the right. The tree is walked in " ^ name ^ ". Which key is visited ")
          ^ "\\(second\\|third\\|fourth\\|fifth\\|sixth\\)" ^ words "?")
          p
      with
      | [ root; on_left; on_right; first_parent; a; b; second_parent; c; d; step ] ->
          if first_parent <> on_left || second_parent <> on_right then failwith "the children of the root are not named again as they were";
          let keys = List.map int_of_string [ root; on_left; on_right; a; b; c; d ] in
          if not (all_different keys) then failwith "the keys are not all different";
          if List.sort compare (List.map (fun key -> key / 10) keys) <> range 1 7 then
            failwith "the tens of the keys are not a rearrangement of 1 to 7";
          (* the family the keys are drawn from: the tens go on by one number
             from each position to the next, round 1 to 7, and the units by
             another, round 0 to 9 *)
          let tens = Array.of_list (List.map (fun key -> (key / 10) - 1) keys) and units = Array.of_list (List.map (fun key -> key mod 10) keys) in
          let s = tens.(6) in
          let m = (tens.(0) - s + 7) mod 7 in
          let w = (units.(1) - units.(0) + 10) mod 10 in
          let u = (units.(0) - w + 10) mod 10 in
          Array.iteri
            (fun i _ ->
              if tens.(i) <> (((i + 1) * m) + s) mod 7 || units.(i) <> (u + ((i + 1) * w)) mod 10 then
                failwith "the keys are not of the family the grammar draws from")
            tens;
          note "walk_tens" (pair m s);
          note "walk_units" (pair u w);
          note k step;
          (* who is whose child, as the sentence says *)
          let children =
            match keys with
            | [ root; on_left; on_right; a; b; c; d ] -> (root, [ (root, (on_left, on_right)); (on_left, (a, b)); (on_right, (c, d)) ])
            | _ -> failwith "seven keys were expected"
          in
          let rec build key =
            match List.assoc_opt key (snd children) with Some (l, r) -> Node (build l, key, build r) | None -> leaf key
          in
          let tree = build (fst children) in
          if nodes tree <> 7 || List.sort compare (preorder tree) <> List.sort compare keys then failwith "the tree built has not the seven keys";
          let at keys = List.nth keys (step_of_word step - 1) in
          (at (walk tree), [ ("orders_exchanged", at (other tree)); ("level_order", at (level_order tree)) ])
      | _ -> failwith "nine numbers and a word were expected")
  | "search_tree_comparisons" -> (
      match
        numbers_of 8
          (built_text ^ words "How many keys does a search for [`" ^ a_number ^ words "`] then look at, counting [`" ^ a_number
         ^ words "`] itself?")
          p
      with
      | [ a; b; c; d; e; f; sought; again ] ->
          if sought <> f || again <> f then failwith "the key searched for is not the last key";
          let keys = [ a; b; c; d; e; f ] in
          let tree = tree_of_six k keys in
          (size (visited f tree), [ ("edges_counted", steps_down f tree); ("list_searched", place_in_list f keys) ])
      | _ -> failwith "eight numbers were expected")
  | "heap_insert" -> (
      match
        numbers_of 8
          (heap_text ^ words "The key [`" ^ a_number
         ^ words "`] is added to the heap. At which position of the array, counted from [`1`], does it come to rest?")
          p
      with
      | [ a; b; c; d; e; f; g; key ] ->
          let keys = [ a; b; c; d; e; f; g ] in
          heap_of_seven k keys;
          if List.mem key keys then failwith "the new key is in the heap already";
          note k (Printf.sprintf "new %d" key);
          let after, place = added keys key in
          if not (is_heap (complete 8) after) then failwith "the array is not a heap after the key is added";
          let from_largest = List.sort (fun x y -> compare y x) (key :: keys) in
          ( place,
            [ ("not_sifted", snd (added ~exchanges:0 keys key)); ("one_swap_only", snd (added ~exchanges:1 keys key));
              ("sorted_assumed", place_in_list key from_largest) ] )
      | _ -> failwith "eight numbers were expected")
  | "search_tree_parent" -> (
      match numbers_of 7 (built_text ^ words "Which key is the parent of [`" ^ a_number ^ words "`] in the tree?") p with
      | [ a; b; c; d; e; f; child ] ->
          if child <> f then failwith "the key asked about is not the last key";
          let keys = [ a; b; c; d; e; f ] in
          let tree = tree_of_six k keys in
          let parent = parent_of f tree in
          (* the nearest earlier keys below and above the last key *)
          let below = List.filter (fun key -> key < f) keys and above = List.filter (fun key -> key > f) keys in
          let neighbours = (if below = [] then [] else [ largest below ]) @ if above = [] then [] else [ smallest above ] in
          if not (List.mem parent neighbours) then failwith "the parent is not the nearest earlier key below or above";
          ( parent,
            List.map (fun other -> ("wrong_neighbour", other)) (List.filter (fun key -> key <> parent) neighbours) @ [ ("previous_key", e) ] )
      | _ -> failwith "seven numbers were expected")
  | "search_tree_height" -> (
      match numbers_of 6 (built_text ^ words ("Find the height of the tree." ^ height_text)) p with
      | [ _; _; _; _; _; _ ] as keys ->
          let tree = tree_of_six k keys in
          (height tree, [ ("levels_counted", levels tree); ("balanced_assumed", smallest (heights_with free_sizes 6)) ])
      | _ -> failwith "six numbers were expected")
  | "search_tree_total" -> (
      match
        numbers_of 6
          (built_text
          ^ words
              "Each of the six keys is then searched for once. How many keys do the six searches look at in all, each search \
               counting the key that it finds?")
          p
      with
      | [ _; _; _; _; _; _ ] as keys ->
          let tree = tree_of_six k keys in
          let over_keys work = total (List.map work keys) in
          ( over_keys (fun key -> size (visited key tree)),
            [ ("edges_counted", over_keys (fun key -> steps_down key tree)); ("list_searched", over_keys (fun key -> place_in_list key keys)) ] )
      | _ -> failwith "six numbers were expected")
  | "heap_remove" -> (
      match
        numbers_of 9
          (heap_text ^ words "Its largest key is taken out: the last key, [`" ^ a_number
         ^ words "`], is put at the root and sinks to its place. At which position of the array, counted from [`1`], does [`"
         ^ a_number ^ words "`] come to rest?")
          p
      with
      | [ a; b; c; d; e; f; g; last; again ] ->
          if last <> g || again <> g then failwith "the key that sinks is not the last key";
          let keys = [ a; b; c; d; e; f; g ] in
          heap_of_seven k keys;
          let after, place = removed keys in
          if not (is_heap (complete 6) after) then failwith "the array is not a heap after the largest key is taken out";
          if List.sort compare (List.tl (Array.to_list after)) <> List.sort compare (List.tl keys) then
            failwith "the keys left are not the six others";
          ( place,
            [ ("not_sifted", snd (removed ~exchanges:0 keys)); ("one_swap_only", snd (removed ~exchanges:1 keys));
              ("smaller_child", snd (removed ~smaller:true keys)) ] )
      | _ -> failwith "nine numbers were expected")
  | "balanced_fewest" -> (
      match numbers_of 1 (words (balanced_text ^ "Find the fewest nodes that such a tree of height [`") ^ a_number ^ words "`] can have.") p with
      | [ tall ] ->
          note k (string_of_int tall);
          let fewest = fewest_nodes balanced_sizes tall in
          (* a tree of that height with that many nodes, really built *)
          let tree = balanced_tree tall fewest in
          if height tree <> tall || nodes tree <> fewest then failwith "the tree built is not the one wanted";
          (fewest, [ ("root_forgotten", without_root tall); ("balance_ignored", fewest_nodes free_sizes tall) ])
      | _ -> failwith "a number was expected")
  | "balanced_tallest" -> (
      match
        numbers_of 1 (words (balanced_text ^ "Find the greatest height that such a tree with [`") ^ a_number ^ words "`] nodes can have.") p
      with
      | [ count ] ->
          note k (string_of_int count);
          let tallest = largest (heights_with balanced_sizes count) in
          draw k tallest;
          (* a tree of that height with that many nodes, really built *)
          let tree = balanced_tree tallest count in
          if height tree <> tallest || nodes tree <> count then failwith "the tree built is not the one wanted";
          let free = heights_with free_sizes count in
          (tallest, [ ("levels_counted", levels tree); ("balance_ignored", largest free); ("least_height_given", smallest free) ])
      | _ -> failwith "a number was expected")
  | k -> failwith ("unknown kind " ^ k)

(* ---- The working of this file, tried on examples ---- *)

let trials () =
  let expect name condition = if not condition then fail ("trial: " ^ name) in
  let refused work = match work () with _ -> false | exception Failure _ -> true in
  let every list condition = List.for_all condition list in
  (* trees written by hand *)
  let example = Node (Node (leaf 4, 2, leaf 5), 1, Node (Empty, 3, leaf 7)) in
  expect "a tree counted" (nodes example = 6 && leaves example = 3 && with_children example = 3 && height example = 2 && levels example = 3);
  expect "nothing and one node" (nodes Empty = 0 && height Empty = -1 && levels Empty = 0 && height (leaf 1) = 0 && levels (leaf 1) = 1);
  expect "the walks of a tree"
    (preorder example = [ 1; 2; 4; 5; 3; 7 ]
    && inorder example = [ 4; 2; 5; 1; 3; 7 ]
    && postorder example = [ 4; 5; 2; 7; 3; 1 ]
    && level_order example = [ 1; 2; 3; 4; 5; 7 ]);
  expect "balance" (balanced example && balanced Empty && not (balanced (Node (Node (leaf 1, 2, Empty), 3, Empty))));
  expect "two children or none" (two_or_none (Node (leaf 1, 2, leaf 3)) && (not (two_or_none example)) && two_or_none (leaf 1));
  expect "doubling" (List.map doubled (range 0 5) = [ 1; 2; 4; 8; 16; 32 ]);
  (* perfect trees: every row is twice the row above *)
  List.iter
    (fun rows_full ->
      let tree = perfect rows_full in
      expect (Printf.sprintf "the perfect tree of %d levels" rows_full)
        (List.map size (rows tree) = List.map doubled (range 0 (rows_full - 1))
        && levels tree = rows_full && height tree = rows_full - 1 && balanced tree && two_or_none tree
        && nodes tree = leaves tree + with_children tree))
    (range 0 11);
  expect "a perfect tree out of reach is refused" (refused (fun () -> perfect 13));
  (* trees whose nodes have two children or none: every shape of up to 11
     nodes has one leaf more than it has other nodes, and there is none with
     an even number of nodes *)
  List.iter
    (fun count ->
      let full = List.filter two_or_none (shapes count) in
      expect (Printf.sprintf "the trees of %d nodes with two children or none" count)
        (if count mod 2 = 0 then full = [] else full <> [] && every full (fun tree -> leaves tree = with_children tree + 1)))
    (range 1 11);
  expect "the trees grown differ in shape"
    (size (List.sort_uniq compare (grown_trees (true, 15))) = 4 && agreed nodes (grown_trees (true, 15)) = 15 && agreed leaves (grown_trees (false, 9)) = 9);
  expect "a tree of 8 nodes with two children or none is refused" (refused (fun () -> grown_trees (true, 8)));
  expect "counts that depend on the shape are refused" (refused (fun () -> agreed height (grown_trees (true, 15))));
  (* complete trees and their links *)
  let seven = complete 7 in
  expect "the links of a heap of 7"
    (Array.to_list seven.above = [ 0; 0; 1; 1; 2; 2; 3; 3 ]
    && Array.to_list seven.left = [ 0; 2; 4; 6; 0; 0; 0; 0 ]
    && Array.to_list seven.right = [ 0; 3; 5; 7; 0; 0; 0; 0 ]);
  expect "a heap of 10" (complete_counts 10 = (5, 5, 3, 3) && complete_counts 1 = (1, 0, 1, 0));
  expect "links asked for"
    (link seven "left child" 3 = 6 && link seven "parent" 5 = 2
    && refused (fun () -> link seven "parent" 1)
    && refused (fun () -> link seven "left child" 4)
    && refused (fun () -> link seven "uncle" 4)
    && refused (fun () -> link seven "parent" 8));
  List.iter
    (fun count ->
      let shape = complete count in
      let without_child, with_child, lowest, down = complete_counts count in
      (* the same tree as a tree of nodes: the keys with their children *)
      let rec as_tree key = if key = 0 then Empty else Node (as_tree shape.left.(key), key, as_tree shape.right.(key)) in
      let tree = as_tree 1 in
      expect (Printf.sprintf "the complete tree of %d keys" count)
        (level_order tree = range 1 count && leaves tree = without_child && with_children tree = with_child
        && height tree = down && size (List.nth (rows tree) down) = lowest && least_height count = down
        && List.sort compare (heights_with free_sizes count) = range down (count - 1)))
    (range 1 130);
  expect "the least heights" (List.map least_height [ 1; 2; 3; 4; 7; 8; 15; 16; 511; 512 ] = [ 0; 1; 1; 2; 2; 3; 3; 4; 8; 9 ]);
  (* heaps *)
  let heap = [ 90; 70; 60; 30; 40; 20; 10 ] in
  expect "a heap and an array that is none"
    (is_heap seven (Array.of_list (0 :: heap)) && not (is_heap seven (Array.of_list [ 0; 90; 70; 60; 30; 80; 20; 10 ])));
  expect "keys added to a heap"
    (snd (added heap 25) = 8 && snd (added heap 35) = 4 && snd (added heap 75) = 2 && snd (added heap 95) = 1
    && Array.to_list (fst (added heap 95)) = [ 0; 95; 90; 60; 70; 40; 20; 10; 30 ]
    && snd (added ~exchanges:1 heap 95) = 4
    && snd (added ~exchanges:0 heap 95) = 8);
  expect "the largest key taken from a heap"
    (Array.to_list (fst (removed heap)) = [ 0; 70; 40; 60; 30; 10; 20 ]
    && snd (removed heap) = 5
    && snd (removed ~exchanges:1 heap) = 2
    && snd (removed ~exchanges:0 heap) = 1
    && snd (removed ~smaller:true heap) = 6
    && snd (removed [ 90; 60; 70; 30; 40; 5; 10 ]) = 3
    && snd (removed [ 90; 60; 70; 30; 40; 20; 10 ]) = 6
    && snd (removed ~smaller:true [ 90; 60; 70; 30; 40; 20; 10 ]) = 4);
  expect "a key that stands twice is refused" (refused (fun () -> added heap 40) && refused (fun () -> removed [ 5 ]));
  (* every key of a heap of every size up to 40 is added, then the largest
     taken out again and again: the array stays a heap, and the keys come
     out from the largest down *)
  List.iter
    (fun count ->
      let keys = List.map (fun i -> 1 + (((37 * i) + 11) mod 101)) (range 1 count) in
      let heap = List.fold_left (fun heap key -> List.tl (Array.to_list (fst (added heap key)))) [] keys in
      let rec emptied heap = match heap with [] -> [] | [ only ] -> [ only ] | top :: _ -> top :: emptied (List.tl (Array.to_list (fst (removed heap)))) in
      expect (Printf.sprintf "a heap of %d keys filled and emptied" count)
        (is_heap (complete count) (Array.of_list (0 :: heap)) && emptied heap = List.sort (fun a b -> compare b a) keys))
    (range 1 40);
  (* search trees *)
  let tree = search_tree [ 50; 30; 70; 20; 40; 60 ] in
  expect "a search tree"
    (level_order tree = [ 50; 30; 70; 20; 40; 60 ]
    && visited 40 tree = [ 50; 30; 40 ]
    && steps_down 40 tree = 2 && parent_of 60 tree = 70 && height tree = 2
    && refused (fun () -> visited 45 tree)
    && refused (fun () -> parent_of 50 tree)
    && refused (fun () -> planted 40 tree));
  expect "a search along a list" (place_in_list 7 [ 5; 6; 7 ] = 3 && refused (fun () -> place_in_list 8 [ 5; 6; 7 ]));
  let orders_of_six = orders six_keys in
  expect "the orders of six keys" (size orders_of_six = 720 && all_different orders_of_six);
  expect "the answers of six keys"
    (answers_of_six = (range 2 6, range 2 5, range 14 21));
  (* the promises of the comments: an earlier key is above a later one
     exactly when no key put in before it lies between the two; the parent
     of the last key is the nearest earlier key below it or above it, the one
     of the two that was put in later *)
  expect "the keys above a key, and its parent"
    (every orders_of_six (fun keys ->
         let tree = search_tree keys in
         let at = List.nth keys in
         every (range 0 5) (fun later ->
             every (range 0 (later - 1)) (fun earlier ->
                 let x = at earlier and z = at later in
                 let between = List.exists (fun before -> (at before - x) * (at before - z) < 0) (range 0 (earlier - 1)) in
                 List.mem x (visited z tree) = not between))
         &&
         let last = at 5 in
         let below = List.filter (fun key -> key < last) keys and above = List.filter (fun key -> key > last) keys in
         let neighbours = (if below = [] then [] else [ largest below ]) @ if above = [] then [] else [ smallest above ] in
         let later_of = List.fold_left (fun best key -> if place_in_list key keys > place_in_list best keys then key else best) (List.hd neighbours) neighbours in
         parent_of last tree = later_of));
  (* the tables of the numbers of nodes, against every shape written out *)
  expect "the numbers of shapes" (List.map (fun count -> size (shapes count)) (range 0 11) = [ 1; 1; 2; 5; 14; 42; 132; 429; 1430; 4862; 16796; 58786 ]);
  List.iter
    (fun count ->
      let all = shapes count in
      let heights_of trees = List.sort_uniq compare (List.map height trees) in
      expect (Printf.sprintf "the shapes of %d nodes are trees of %d nodes" count count) (every all (fun tree -> nodes tree = count));
      expect (Printf.sprintf "the heights of the trees of %d nodes" count) (heights_of all = heights_with free_sizes count);
      expect (Printf.sprintf "the heights of the balanced trees of %d nodes" count)
        (heights_of (List.filter balanced all) = heights_with balanced_sizes count))
    (range 1 11);
  expect "the numbers of balanced shapes" (List.map (fun tall -> size (balanced_shapes tall)) (range (-1) 4) = [ 1; 1; 3; 15; 315; 108675 ]);
  List.iter
    (fun tall ->
      let all = balanced_shapes tall in
      expect (Printf.sprintf "the balanced shapes of height %d" tall) (every all (fun tree -> height tree = tall && balanced tree));
      let counts = List.sort_uniq compare (List.map nodes all) in
      expect (Printf.sprintf "the numbers of nodes of the balanced trees of height %d" tall)
        (counts = List.filter (fun count -> balanced_sizes.(tall + 1).(count)) (range 0 reach)))
    (range 0 4);
  (* the promises of the comments: the fewest nodes of a balanced tree, the
     rule that makes them, and the heights that a number of nodes allows *)
  expect "the fewest nodes of the balanced trees"
    (List.map (fewest_nodes balanced_sizes) (range 0 10) = [ 1; 2; 4; 7; 12; 20; 33; 54; 88; 143; 232 ]);
  expect "the fewest nodes, a root and two smallest trees"
    (every (range 2 10) (fun tall ->
         fewest_nodes balanced_sizes tall = fewest_nodes balanced_sizes (tall - 1) + fewest_nodes balanced_sizes (tall - 2) + 1));
  expect "a height out of reach is refused"
    (refused (fun () -> fewest_nodes balanced_sizes 11) && refused (fun () -> heights_with balanced_sizes (reach + 1)));
  expect "the fewest nodes without balance, and without the root"
    (every (range 0 20) (fun tall -> fewest_nodes free_sizes tall = tall + 1)
    && List.map without_root (range 0 9) = [ 1; 2; 3; 5; 8; 13; 21; 34; 55; 89 ]);
  List.iter
    (fun count ->
      let heights = heights_with balanced_sizes count in
      let tallest = largest heights in
      (* the heights of the balanced trees have no gap, from the least
         height of any tree up to the last height whose fewest nodes fit *)
      expect (Printf.sprintf "the heights of the balanced trees of %d nodes, without a gap" count)
        (heights = range (least_height count) tallest
        && fewest_nodes balanced_sizes tallest <= count
        && (tallest = 10 || fewest_nodes balanced_sizes (tallest + 1) > count));
      expect (Printf.sprintf "the heights of the trees of %d nodes" count) (heights_with free_sizes count = range (least_height count) (count - 1));
      let tree = balanced_tree tallest count in
      expect (Printf.sprintf "a tallest balanced tree of %d nodes" count) (nodes tree = count && height tree = tallest && balanced tree))
    (range 1 reach);
  expect "a balanced tree that is not there is refused" (refused (fun () -> balanced_tree 3 6) && refused (fun () -> balanced_tree 2 8));
  (* what WeBWorK tells apart, and why the perfect tree is not asked for its
     nodes with 9 levels nor for its leaves with 10 *)
  expect "a whole answer and itself" (not (told_apart 2000 2000));
  expect "a whole answer and its neighbour" (told_apart 2000 2001 && told_apart 16 15 && told_apart 255 256 && told_apart 1023 1024);
  expect "a whole answer and a neighbour too near" ((not (told_apart 511 512)) && not (told_apart 512 511))

(* A number added to every seed, to try other questions. *)
let seed_offset = 0
let questions_at cost = if cost = 1 then 12000 else if cost = 2 then 28000 else 60000

let () =
  trials ();
  let base = load_file "binary_trees.rhm" in
  let prices =
    [ ("perfect_nodes", 1); ("perfect_leaves", 1); ("heap_child", 1); ("heap_parent", 1); ("full_tree_leaves", 1);
      ("full_tree_nodes", 1); ("heap_leaves", 1); ("least_height", 2); ("lowest_level", 2); ("preorder_visit", 2);
      ("inorder_visit", 2); ("postorder_visit", 2); ("search_tree_comparisons", 2); ("heap_insert", 2);
      ("search_tree_parent", 3); ("search_tree_height", 3); ("search_tree_total", 3); ("heap_remove", 3);
      ("balanced_fewest", 3); ("balanced_tallest", 3) ]
  in
  (* the description of each mistake, word for word, in the order of the
     declarations *)
  let described =
    [ ("one_not_taken", "leaves out the taking away of 1");
      ("level_miscounted", "counts one level too many");
      ("internal_counted", "counts the nodes that have children, not the leaves");
      ("zero_based", "counts the positions from 0, where the array begins at 1");
      ("rounded_up", "rounds the half up");
      ("lowest_level_only", "counts the keys on the lowest level alone");
      ("levels_counted", "counts the levels, where the edges are asked");
      ("level_full", "takes the lowest level to be full");
      ("power_for_full_levels", "takes the full levels to hold a power of 2, without taking 1 away");
      ("orders_exchanged", "walks in another order: postorder for preorder, and preorder for the other two");
      ("level_order", "reads the keys level by level");
      ("edges_counted", "counts the steps down, and not the key that is found");
      ("list_searched", "looks at the keys in the order they were put in, as in a list");
      ("not_sifted", "leaves the key where it was put, without moving it");
      ("one_swap_only", "moves the key one step and stops");
      ("sorted_assumed", "takes the array of the heap to be sorted");
      ("wrong_neighbour", "gives the nearest key on the other side");
      ("previous_key", "gives the key that was put in just before");
      ("balanced_assumed", "takes the tree to be as low as six keys allow");
      ("smaller_child", "exchanges the key with the smaller of the two children");
      ("root_forgotten", "adds the two smaller trees and forgets the root that joins them");
      ("balance_ignored", "gives the answer for a tree that need not be balanced");
      ("least_height_given", "gives the height of the lowest tree with that many nodes") ]
  in
  let declared_at name =
    let rec at place = function [] -> max_int | (other, _) :: rest -> if other = name then place else at (place + 1) rest in
    at 0 described
  in
  let seen = Hashtbl.create 32 and made = Hashtbl.create 64 and counted = Hashtbl.create 32 in
  (* a budget below the lowest or above the highest is refused *)
  List.iter
    (fun cost ->
      match Rhema_check.with_initial base "cost" cost with
      | Error _ -> ()
      | Ok spec ->
          for seed = 0 to 19 do
            Random.init (seed + seed_offset);
            match Rhema_engine.generate spec with
            | exception Rhema_engine.Generation_error _ -> ()
            | q -> fail (Printf.sprintf "budget %d gave a question: %s" cost q.Rhema_engine.prompt)
          done)
    [ -1; 0; 4; 5; 6; 9 ];
  (* the grammar as it is written, with the budget it sets itself, gives a
     question of price 2 *)
  for seed = 0 to 199 do
    Random.init (seed + seed_offset);
    match Rhema_engine.generate base with
    | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "the grammar's own budget, seed %d: %s" seed m)
    | q ->
        if List.assoc_opt (kind q) prices <> Some 2 || Rhema_engine.consumption q.Rhema_engine.tree "cost" <> 2 then
          fail (Printf.sprintf "the grammar's own budget gave %s, not a question of price 2" (kind q))
  done;
  for cost = 1 to 3 do
    let spec = with_initial base "cost" cost in
    for seed = 0 to questions_at cost - 1 do
      Random.init (seed + seed_offset + (100000 * cost));
      match Rhema_engine.generate spec with
      | exception Rhema_engine.Generation_error m -> fail (Printf.sprintf "cost %d seed %d: %s" cost seed m)
      | q -> (
          let k = kind q and p = q.Rhema_engine.prompt in
          Hashtbl.replace seen k ();
          Hashtbl.replace counted k (1 + Option.value ~default:0 (Hashtbl.find_opt counted k));
          if List.assoc_opt k prices <> Some cost then fail (Printf.sprintf "%s at cost %d" k cost);
          if Rhema_engine.consumption q.Rhema_engine.tree "cost" <> cost then fail (k ^ " did not spend its budget");
          if q.Rhema_engine.context <> "Numeric" then fail (Printf.sprintf "%s in context %s" k q.Rhema_engine.context);
          match (whole q.Rhema_engine.answer, q.Rhema_engine.answers) with
          | None, _ | _, ([] | _ :: _ :: _) ->
              fail (Printf.sprintf "%s: one whole number was expected as the answer of %S" k p)
          | Some got, [ only ] -> (
              if whole only <> Some got then fail (Printf.sprintf "%s: the answer is not the one blank's, for %S" k p);
              match expected q with
              | exception e -> fail (Printf.sprintf "%s: %s for %S" k (Printexc.to_string e) p)
              | want, slips ->
                  if got <> want then fail (Printf.sprintf "%s: answer %d, recomputed %d, for %S" k got want p);
                  Hashtbl.replace came_up (k, got) ();
                  (* a mistake whose working leaves the answer as it is
                     concerns no question; the others are listed in the order
                     of their declarations *)
                  let slips =
                    List.sort
                      (fun (a, _) (b, _) -> compare (declared_at a) (declared_at b))
                      (List.filter (fun (_, slip) -> slip <> want) slips)
                  in
                  List.iter
                    (fun (name, slip) ->
                      (* a marker must not take the mistake for the answer *)
                      if not (told_apart want slip) then
                        fail (Printf.sprintf "%s: %s gives %d, too close to the answer %d, for %S" k name slip want p))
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
                      | Some text ->
                          if m.description <> text then fail (Printf.sprintf "%s is described as %S" m.mistake m.description)
                      | None -> fail ("an unknown mistake is listed: " ^ m.mistake));
                      match (m.mistaken_answers, List.assoc_opt m.mistake slips) with
                      | Some [ value ], Some slip -> (
                          match whole value with
                          | Some wrong ->
                              if wrong <> slip then
                                fail (Printf.sprintf "%s: %s gives %d, recomputed %d, for %S" k m.mistake wrong slip p);
                              if wrong = got then fail (Printf.sprintf "%s: %s gives the right answer, for %S" k m.mistake p)
                          | None -> fail (Printf.sprintf "%s: %s does not give a whole number, for %S" k m.mistake p))
                      | _, None -> ()
                      | _, Some _ -> fail (Printf.sprintf "%s: %s does not give one answer, for %S" k m.mistake p))
                    listed))
    done
  done;
  List.iter (fun (k, _) -> if not (Hashtbl.mem seen k) then fail ("never generated: " ^ k)) prices;
  Hashtbl.iter (fun k () -> if not (List.mem_assoc k prices) then fail ("a kind the header does not list: " ^ k)) seen;
  (* each mistake is listed on each of its forms *)
  List.iter
    (fun (mistake, kinds) ->
      List.iter (fun k -> if not (Hashtbl.mem made (mistake, k)) then fail (Printf.sprintf "%s never listed on %s" mistake k)) kinds)
    [ ("one_not_taken", [ "perfect_nodes"; "full_tree_nodes" ]);
      ("level_miscounted", [ "perfect_nodes"; "perfect_leaves" ]);
      ("internal_counted", [ "perfect_leaves"; "full_tree_leaves"; "heap_leaves" ]);
      ("zero_based", [ "heap_child"; "heap_parent" ]);
      ("rounded_up", [ "heap_parent" ]);
      ("lowest_level_only", [ "heap_leaves" ]);
      ("levels_counted", [ "least_height"; "search_tree_height"; "balanced_tallest" ]);
      ("level_full", [ "lowest_level" ]);
      ("power_for_full_levels", [ "lowest_level" ]);
      ("orders_exchanged", [ "preorder_visit"; "inorder_visit"; "postorder_visit" ]);
      ("level_order", [ "preorder_visit"; "inorder_visit"; "postorder_visit" ]);
      ("edges_counted", [ "search_tree_comparisons"; "search_tree_total" ]);
      ("list_searched", [ "search_tree_comparisons"; "search_tree_total" ]);
      ("not_sifted", [ "heap_insert"; "heap_remove" ]);
      ("one_swap_only", [ "heap_insert"; "heap_remove" ]);
      ("sorted_assumed", [ "heap_insert" ]);
      ("wrong_neighbour", [ "search_tree_parent" ]);
      ("previous_key", [ "search_tree_parent" ]);
      ("balanced_assumed", [ "search_tree_height" ]);
      ("smaller_child", [ "heap_remove" ]);
      ("root_forgotten", [ "balanced_fewest" ]);
      ("balance_ignored", [ "balanced_fewest"; "balanced_tallest" ]);
      ("least_height_given", [ "balanced_tallest" ]) ];
  (* the answers that can come up for the search trees and the heaps all
     came up *)
  let looked_at, heights_of_six, looked_at_in_all = answers_of_six in
  List.iter
    (fun (k, answers) ->
      List.iter (fun answer -> if not (Hashtbl.mem came_up (k, answer)) then fail (Printf.sprintf "%s: the answer was never %d" k answer)) answers)
    [ ("search_tree_comparisons", looked_at); ("search_tree_height", heights_of_six); ("search_tree_total", looked_at_in_all);
      ("heap_insert", [ 1; 2; 4; 8 ]); ("heap_remove", [ 2; 3; 4; 5; 6 ]) ];
  (* the heights that are drawn first are drawn evenly: each comes up between
     half and one and a half times as often as its share *)
  List.iter
    (fun (k, heights) ->
      let questions = Option.value ~default:0 (Hashtbl.find_opt counted k) in
      List.iter
        (fun tall ->
          let times = Option.value ~default:0 (Hashtbl.find_opt drawn (k, tall)) in
          if 2 * times * size heights < questions || 2 * times * size heights > 3 * questions then
            fail (Printf.sprintf "%s: the height %d came up %d times in %d questions" k tall times questions))
        heights;
      Hashtbl.iter (fun (label, tall) _ -> if label = k && not (List.mem tall heights) then fail (Printf.sprintf "%s: the height %d came up" k tall)) drawn)
    [ ("least_height", range 2 8); ("balanced_tallest", range 3 9) ];
  (* the numbers of nodes of least_height: every one of the heights 2 to 5,
     more than half of those of each height above, among them one of the
     lowest and one of the highest eighth, and none outside 4 to 511 *)
  List.iter
    (fun tall ->
      let first = doubled tall in
      let came count = Hashtbl.mem asked ("least_height", string_of_int count) in
      let choices = range first ((2 * first) - 1) in
      if tall <= 5 then List.iter (fun count -> if not (came count) then fail (Printf.sprintf "least_height: never asked with %d" count)) choices
      else begin
        if 2 * count_if came choices <= size choices then
          fail (Printf.sprintf "least_height: half of the numbers of nodes of height %d never came up" tall);
        if not (List.exists came (range first (first + (first / 8) - 1))) then
          fail (Printf.sprintf "least_height: the lowest numbers of nodes of height %d never came up" tall);
        if not (List.exists came (range ((2 * first) - (first / 8)) ((2 * first) - 1))) then
          fail (Printf.sprintf "least_height: the highest numbers of nodes of height %d never came up" tall)
      end)
    (range 2 8);
  let offered = ("least_height", List.map string_of_int (range 4 511)) :: offered in
  (* every choice the grammar offers came up, and nothing else *)
  List.iter
    (fun (label, choices) ->
      if label <> "least_height" then
        List.iter (fun what -> if not (Hashtbl.mem asked (label, what)) then fail (label ^ ": never asked with " ^ what)) choices)
    offered;
  let offered_set = Hashtbl.create 8192 in
  List.iter (fun (label, choices) -> List.iter (fun what -> Hashtbl.replace offered_set (label, what) ()) choices) offered;
  Hashtbl.iter
    (fun (label, what) () ->
      if not (List.mem_assoc label offered) then fail ("nothing is known of what is offered for " ^ label)
      else if not (Hashtbl.mem offered_set (label, what)) then fail (label ^ ": asked with " ^ what))
    asked;
  if !failures = 0 then print_endline "Rhema binary_trees tests passed."
  else begin
    prerr_endline (Printf.sprintf "%d binary_trees test(s) failed." !failures);
    exit 1
  end
