import Mathlib

def wishpool_target_prop : Prop :=
  let edgeKemeny : (n : ℕ) → Matrix (Fin n) (Fin n) ℝ → Fin n → Fin n → ℝ → ℝ :=
    fun n A a b t =>
      let Aweighted := A + t • (Matrix.single a b 1 + Matrix.single b a 1)
      let degree : Fin n → ℝ := fun i => Finset.univ.sum (fun j => Aweighted i j)
      let laplacian : Matrix (Fin n) (Fin n) ℝ :=
        1 - Matrix.of (fun i j =>
          Aweighted i j / (Real.sqrt (degree i) * Real.sqrt (degree j)))
      ((laplacian.charpoly.roots.filter (fun x => x ≠ 0)).map (fun x => x⁻¹)).sum
  let lollipopAdj : (n : ℕ) → ℕ → Matrix (Fin n) (Fin n) ℝ :=
    fun n r => Matrix.of (fun i j =>
      if (i ≠ j ∧ i.val < r ∧ j.val < r) ∨
         (r ≤ max i.val j.val ∧ (i.val + 1 = j.val ∨ j.val + 1 = i.val))
      then 1 else 0)
  let lollipopMaximum : (n : ℕ) → 2 ≤ n → ℝ → Prop :=
    fun n hn M =>
      (∃ r s : ℕ, 1 ≤ r ∧ 1 ≤ s ∧ r + s = n ∧
        HasDerivAt (edgeKemeny n (lollipopAdj n r)
          ⟨n - 2, by omega⟩ ⟨n - 1, by omega⟩) M 0) ∧
      (∀ (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (a b : Fin n),
        G.Connected → a ≠ b →
        ∃ d : ℝ, HasDerivAt (edgeKemeny n (G.adjMatrix ℝ) a b) d 0 ∧ d ≤ M)
  (∀ (n : ℕ) (hn : 2 ≤ n), ∃ M : ℝ, lollipopMaximum n hn M) ∧
  (∃ (C : ℝ) (N : ℕ), 0 < C ∧
    ∀ (n : ℕ) (hn : 2 ≤ n), N ≤ n →
      ∃ M : ℝ, lollipopMaximum n hn M ∧ |M| ≤ C * (n : ℝ))
