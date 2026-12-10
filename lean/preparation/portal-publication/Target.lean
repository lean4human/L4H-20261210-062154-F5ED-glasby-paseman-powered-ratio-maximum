import Mathlib

open Filter Real Finset
open scoped BigOperators Topology

noncomputable def GlasbyPaseman.poweredRatio (a : ℝ) (l m r : ℕ) : ℝ :=
  (∑ i ∈ range (r + 1), ((m.choose i : ℝ) * a ^ i) ^ l) /
    ∑ i ∈ range (r + 1), ((r.choose i : ℝ) * a ^ i) ^ l

noncomputable def GlasbyPaseman.maximumValue (a : ℝ) (l m : ℕ) : ℝ := by
  classical
  exact ((range (m + 1)).image (GlasbyPaseman.poweredRatio a l m)).max'
    ((show (range (m + 1)).Nonempty from ⟨0, by simp⟩).image _)

def wishpool_target_prop : Prop :=
  ∀ (a : ℝ), 0 < a → ∀ (l : ℕ), 0 < l →
    Tendsto (fun m : ℕ => GlasbyPaseman.maximumValue a l m /
      (sqrt (l : ℝ) / sqrt (2 * π * m) *
        (sqrt (1 + 2 * a) * (1 + a) * a ^ (((l : ℝ) - 2) / 2) /
          ((1 + a) ^ l - 1)) *
        ((1 + 2 * a) / (1 + a)) ^ (((m : ℝ) + 1 / 2) * (l : ℝ))))
      atTop (𝓝 1)
