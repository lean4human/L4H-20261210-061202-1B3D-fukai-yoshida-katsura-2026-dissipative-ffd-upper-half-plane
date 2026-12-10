import Mathlib

open scoped BigOperators
open Polynomial

/-- No induced claw with three distinct, mutually nonadjacent leaves. -/
def DissipativeRootTarget.ClawFree {α : Type*} (G : SimpleGraph α) : Prop :=
  ∀ v a b c : α, a ≠ b → a ≠ c → b ≠ c →
    G.Adj v a → G.Adj v b → G.Adj v c →
    ¬ G.Adj a b → ¬ G.Adj a c → ¬ G.Adj b c → False

/-- No induced cycle of even length at least four. -/
def DissipativeRootTarget.EvenHoleFree {α : Type*} (G : SimpleGraph α) : Prop :=
  ∀ m : ℕ, 4 ≤ m → Even m → ∀ f : Fin m → α, Function.Injective f →
    ¬ (∀ i j : Fin m, G.Adj (f i) (f j) ↔
      ((i.val + 1) % m = j.val ∨ (j.val + 1) % m = i.val))

/-- A clique with the closed-neighborhood property on p. 3. -/
def DissipativeRootTarget.Simplicial {α : Type*} [Fintype α] [DecidableEq α]
    (G : SimpleGraph α) [DecidableRel G.Adj] (K : Finset α) : Prop :=
  G.IsClique (K : Set α) ∧
    ∀ j ∈ K, G.IsClique ((insert j (G.neighborFinset j) \ K : Finset α) : Set α)

/-- The independent subsets of the vertex set U. -/
def DissipativeRootTarget.configurations {α : Type*} [DecidableEq α]
    (G : SimpleGraph α) [DecidableRel G.Adj] (U : Finset α) : Finset (Finset α) :=
  U.powerset.filter fun S => G.IsIndepSet (S : Set α)

/-- Eq. (7) for the subgraph induced by U. -/
noncomputable def DissipativeRootTarget.P {α : Type*} [DecidableEq α]
    (G : SimpleGraph α) [DecidableRel G.Adj] (U : Finset α) (b : α → ℝ) : ℝ[X] :=
  ∑ S ∈ DissipativeRootTarget.configurations G U, ∏ j ∈ S, -(C (b j ^ 2)) * X

/-- The plus polynomial of Eq. (16). -/
noncomputable def DissipativeRootTarget.Pplus {α : Type*} [Fintype α] [DecidableEq α]
    (G : SimpleGraph α) [DecidableRel G.Adj] (K : Finset α) (b : α → ℝ) (γ : ℝ) :
    ℂ[X] :=
  ((DissipativeRootTarget.P G Finset.univ b).map Complex.ofRealHom).comp (X ^ 2) +
    C (Complex.I * (γ : ℂ)) * X *
      (((DissipativeRootTarget.P G (Finset.univ \ K) b).map Complex.ofRealHom).comp (X ^ 2))

def wishpool_target_prop : Prop :=
  ∀ n (G : SimpleGraph (Fin n)) [DecidableRel G.Adj]
    (K : Finset (Fin n)) (b : Fin n → ℝ) (γ : ℝ),
    DissipativeRootTarget.ClawFree G → DissipativeRootTarget.EvenHoleFree G →
    DissipativeRootTarget.Simplicial G K → 0 < γ →
    (∀ x : ℂ, ¬ ((DissipativeRootTarget.P G Finset.univ b).aeval x = 0 ∧
      (DissipativeRootTarget.P G (Finset.univ \ K) b).aeval x = 0)) →
    ∀ u : ℂ, (DissipativeRootTarget.Pplus G K b γ).eval u = 0 → 0 < u.im
