import Mathlib

/-!
Terence R. Smith, arXiv:2611.38059v1, Open Problem 7.1, existence clause.
The coordinate product and tree construction follow the Lean4Human source
for Smith 7.3 and the corresponding TrureTuring formalization (Apache-2.0).
-/

open scoped BigOperators Topology
open BinaryTree Filter MeasureTheory Metric

abbrev SmithQuenched.Octonion := EuclideanSpace ℝ (Fin 8)
abbrev SmithQuenched.UnitOctonion := sphere (0 : SmithQuenched.Octonion) 1

/-- The positive cyclic orientations in Smith's equation (4). -/
def SmithQuenched.fanoLines : List (Fin 8 × Fin 8 × Fin 8) :=
  [(1, 2, 4), (2, 3, 5), (3, 4, 6), (4, 5, 7), (5, 6, 1), (6, 7, 2), (7, 1, 3)]

def SmithQuenched.positiveTriples : List (Fin 8 × Fin 8 × Fin 8) :=
  SmithQuenched.fanoLines.flatMap fun (i, j, k) => [(i, j, k), (j, k, i), (k, i, j)]

/-- The bilinear extension of the signed basis multiplication in equations (3) and (4). -/
noncomputable def SmithQuenched.mul (a b : SmithQuenched.Octonion) :
    SmithQuenched.Octonion :=
  WithLp.toLp 2 fun k =>
    if k = 0 then
      a 0 * b 0 - ∑ i : Fin 7, a i.succ * b i.succ
    else
      a 0 * b k + a k * b 0 +
        (SmithQuenched.positiveTriples.map fun (i, j, l) =>
          if l = k then a i * b j - a j * b i else 0).sum

/-- Each internal node multiplies the results from the two consecutive blocks in order. -/
noncomputable def SmithQuenched.treeProduct :
    (t : BinaryTree Unit) → (Fin t.numLeaves → SmithQuenched.Octonion) → SmithQuenched.Octonion
  | .nil, xs => xs ⟨0, by decide⟩
  | .node _ l r, xs =>
    SmithQuenched.mul
      (SmithQuenched.treeProduct l (fun i => xs (Fin.castAdd r.numLeaves i)))
      (SmithQuenched.treeProduct r (fun i => xs (Fin.natAdd l.numLeaves i)))

theorem SmithQuenched.mem_trees_iff_leaves (n : ℕ) (t : BinaryTree Unit) :
    t ∈ treesOfNumNodesEq n ↔ t.numLeaves = n + 1 := by
  rw [mem_treesOfNumNodesEq, numLeaves_eq_numNodes_succ]
  omega

/-- The Catalan average at length `n + 1`. Each tree has weight `1 / C_n`. -/
noncomputable def SmithQuenched.average (n : ℕ) (xs : Fin (n + 1) → SmithQuenched.Octonion) :
    SmithQuenched.Octonion :=
  (catalan n : ℝ)⁻¹ •
    ∑ t ∈ (treesOfNumNodesEq n).attach,
      SmithQuenched.treeProduct t.val
        (fun i => xs (Fin.cast ((SmithQuenched.mem_trees_iff_leaves n t.val).mp t.property) i))

/-- The iid law on infinite paths, with common Borel probability law `μ`. -/
noncomputable def SmithQuenched.pathLaw (μ : Measure SmithQuenched.UnitOctonion)
    [IsProbabilityMeasure μ] : Measure (ℕ → SmithQuenched.UnitOctonion) :=
  Measure.infinitePi (fun _ : ℕ => μ)

/-- The extended-real decay rate of the prefix of length `n + 1`. -/
noncomputable def SmithQuenched.rate
    (x : ℕ → SmithQuenched.UnitOctonion) (n : ℕ) : EReal :=
  let radius := ‖SmithQuenched.average n (fun i => (x i.val).val)‖
  if radius = 0 then ⊤ else ((-Real.log radius / ↑(n + 1) : ℝ) : EReal)

def wishpool_target_prop : Prop :=
  ∀ (μ : Measure SmithQuenched.UnitOctonion) [IsProbabilityMeasure μ],
    ∃ rateLimit : ℝ, ∀ᵐ x ∂SmithQuenched.pathLaw μ,
      Tendsto (SmithQuenched.rate x) atTop (𝓝 (rateLimit : EReal))
