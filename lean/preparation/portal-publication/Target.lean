import Mathlib

noncomputable def tightCayleyAdjacency (A : Type) [AddCommGroup A] [DecidableEq A]
    (S : Finset A) : Matrix A A ℝ :=
  fun x y => if x - y ∈ S then 1 else 0

-- The eigenvalues of the Desargues graph in decreasing order, indexed from zero.
noncomputable def desarguesEigenvalue (i : ℕ) : ℝ :=
  if i = 0 then 3
  else if i < 5 then 2
  else if i < 10 then 1
  else if i < 15 then -1
  else if i < 19 then -2
  else -3

def wishpool_target_prop : Prop :=
  ∀ (A : Type) [AddCommGroup A] [Fintype A] [DecidableEq A] (S : Finset A),
    Fintype.card A = 30 →
    S.card = 6 →
    0 ∉ S →
    (∀ s : A, s ∈ S ↔ -s ∈ S) →
    AddSubgroup.closure (↑S : Set A) = ⊤ →
    ¬ ∃ (W : Finset A) (μ : ℕ → ℝ),
      W.card = 10 ∧
      (∀ x : A, (W.filter fun w => x - w ∈ S).card = (if x ∈ W then 0 else 3)) ∧
      (∀ i j : ℕ, i ≤ j → j < 30 → μ j ≤ μ i) ∧
      (tightCayleyAdjacency A S).charpoly =
        (Finset.univ.prod fun j : Fin 30 => Polynomial.X - Polynomial.C (μ j.val)) ∧
      (∀ i : ℕ, i < 20 → μ (i + 10) ≤ desarguesEigenvalue i ∧
        desarguesEigenvalue i ≤ μ i)
