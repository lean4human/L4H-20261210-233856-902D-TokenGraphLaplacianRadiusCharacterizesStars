import Mathlib.Combinatorics.SimpleGraph.LapMatrix
import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Combinatorics.SimpleGraph.Star
import Mathlib.Data.Set.PowersetCard

open Matrix Finset

/-- Two k-subsets differ by moving one token along an edge. -/
def songTokenGraph {V : Type*} [DecidableEq V] (G : SimpleGraph V) (k : ℕ) :
    SimpleGraph (Set.powersetCard V k) where
  Adj s t := ∃ u v, s.val \ t.val = {u} ∧ t.val \ s.val = {v} ∧ G.Adj u v
  symm := ⟨by
    rintro s t ⟨u, v, hu, hv, h⟩
    exact ⟨v, u, hv, hu, h.symm⟩⟩
  loopless := ⟨by
    rintro s ⟨u, v, hu, hv, h⟩
    simp at hu⟩

instance songTokenGraphDecidableAdj {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (k : ℕ) :
    DecidableRel (songTokenGraph G k).Adj := by
  unfold songTokenGraph
  infer_instance

/-- The largest real eigenvalue of the Laplacian D - A; zero for the empty carrier. -/
noncomputable def songLaplacianRadius {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : ℝ := by
  classical
  exact if h : (Finset.univ : Finset V).Nonempty then
    Finset.univ.sup' h (G.isHermitian_lapMatrix ℝ).eigenvalues else 0

/-- The literal all-graphs statement of Conjecture 1.1. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (hn : 4 ≤ n), ∀ (G : SimpleGraph (Fin n)) [DecidableRel G.Adj],
    (∀ (k : ℕ), 2 ≤ k → k ≤ n / 2 → songLaplacianRadius (songTokenGraph G k) = songLaplacianRadius G) ↔
      Nonempty (G ≃g SimpleGraph.starGraph (⟨0, by omega⟩ : Fin n))
