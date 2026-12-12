import Mathlib

/-- Each edge is represented once, with its smaller vertex first. -/
abbrev wishpoolPlanarEdge {n : ℕ} (G : SimpleGraph (Fin n)) :=
  {e : Fin n × Fin n // e.1 < e.2 ∧ G.Adj e.1 e.2}

/-- A planar drawing consists of distinct vertex points and embedded edge arcs. -/
def wishpoolIsPlanar {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∃ (point : Fin n → ℝ × ℝ)
    (arc : wishpoolPlanarEdge G → unitInterval → ℝ × ℝ),
    Function.Injective point ∧
    (∀ e, Continuous (arc e) ∧ Function.Injective (arc e) ∧
      arc e 0 = point e.val.1 ∧ arc e 1 = point e.val.2) ∧
    (∀ e t v, arc e t = point v → v = e.val.1 ∨ v = e.val.2) ∧
    (∀ e f, e ≠ f → ∀ t s, arc e t = arc f s →
      ∃ v, (v = e.val.1 ∨ v = e.val.2) ∧
        (v = f.val.1 ∨ v = f.val.2) ∧ arc e t = point v)

noncomputable def wishpoolCNMatrix {n : ℕ} (G : SimpleGraph (Fin n)) :
    Matrix (Fin n) (Fin n) ℝ := by
  classical
  exact fun i j => if i = j then 0 else
    ((Finset.univ.filter (fun k => k ≠ i ∧ k ≠ j ∧ G.Adj i k ∧ G.Adj j k)).card : ℝ)

private theorem wishpoolCNMatrixIsHermitian {n : ℕ} (G : SimpleGraph (Fin n)) :
    (wishpoolCNMatrix G).IsHermitian := by
  classical
  apply Matrix.IsHermitian.ext
  intro i j
  simp [wishpoolCNMatrix, eq_comm, and_comm, and_left_comm]

noncomputable def wishpoolCNEnergy {n : ℕ} (G : SimpleGraph (Fin n)) : ℝ :=
  Finset.univ.sum fun i => |(wishpoolCNMatrixIsHermitian G).eigenvalues i|

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)), wishpoolIsPlanar G →
    wishpoolCNEnergy G ≤ wishpoolCNEnergy (⊤ : SimpleGraph (Fin n))
