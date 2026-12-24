/--
Show that alternating sums of sublists over all sublists
only depend on L[0] for a list L
-/

-- Constructing all sublists
def subs {α : Type} : List α → List (List α)
  | [] => [[]]
  | x :: xs => subs xs ++ (subs xs).map (x :: ·)

-- Alternating sums over lists
def altSum : List Int → Int
  | [] => 0
  | x :: xs => x - altSum xs

-- Lemma from mathlib
theorem add_add_add_comm (a b c d : Int) : a + b + (c + d) = a + c + (b + d) := by
  simp only [Int.add_left_comm, Int.add_assoc]

-- len(subsets) = 2^|xs|
theorem subs_length {α : Type} (xs : List α) :
    (subs xs).length = 2 ^ xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [subs]
    rw [List.length_append, List.length_map]
    rw [ih]
    rw [List.length_cons]
    rw [Nat.pow_succ, Nat.mul_two]


-- Helper lemma: pairwise cancellation of alternating sums
theorem altSum_pair (x : Int) (L : List (List Int)) :
    (L.map altSum).sum +
    ((L.map (x :: ·)).map altSum).sum =
    x * (L.length : Int) := by
  induction L with
  | nil =>
    simp
  | cons y ys ih =>
    simp only [List.map_cons, List.sum_cons, altSum,
               List.length_cons, Int.natCast_add, Int.natCast_one]
    rw [add_add_add_comm, ih, Int.mul_add, Int.mul_one]
    omega

-- Challenges

-- The sum of alternating sums of x ∷ xs only depends on x
theorem altSum_subs (x : Int) (xs : List Int) :
    ((subs (x :: xs)).map altSum).sum = x * 2 ^ xs.length := by
  rw [subs, List.map_append, List.sum_append]
  rw [altSum_pair, subs_length]
  simp
