-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.AnalyticClosure.BinomialPoweredRatioMaximum

open Finset D5.S3.AnalyticClosure
open D5.S3.AnalyticClosure.BinomialMaximumLocalization
open D5.S3.AnalyticClosure.BinomialPoweredRatioLocalization
open scoped BigOperators

theorem wishpool_solution : wishpool_target_prop := by
  intro a ha l hl
  classical
  have ratio_eq (m r : ℕ) : GlasbyPaseman.poweredRatio a l m r =
      BinomialPoweredRatioLocalization.poweredRatio a l m r := by
    unfold GlasbyPaseman.poweredRatio BinomialPoweredRatioLocalization.poweredRatio
    first
    | rfl
    | have scale_ne : (1 + a) ^ (r * l) ≠ 0 := (pow_pos (by positivity) _).ne'
      have denominator_pos : 0 < ∑ i ∈ range (r + 1), ((r.choose i : ℝ) * a ^ i) ^ l := by
        apply sum_pos'
        · intro i _
          positivity
        · exact ⟨0, by simp, by simp [Nat.choose_zero_right]⟩
      simp (config := { failIfUnchanged := false }) only [prefixValue, Real.rpow_natCast] <;>
        field_simp [scale_ne, denominator_pos.ne'] <;> ring
  have maximum_eq (m : ℕ) : GlasbyPaseman.maximumValue a l m =
      BinomialPoweredRatioMaximum.maximumValue a l m := by
    unfold GlasbyPaseman.maximumValue BinomialPoweredRatioMaximum.maximumValue
    apply le_antisymm
    · apply max'_le
      intro y hy
      obtain ⟨r, hr, rfl⟩ := mem_image.mp hy
      rw [ratio_eq m r]
      apply le_max'
      exact mem_image.mpr ⟨r, hr, rfl⟩
    · apply max'_le
      intro y hy
      obtain ⟨r, hr, rfl⟩ := mem_image.mp hy
      rw [← ratio_eq m r]
      apply le_max'
      exact mem_image.mpr ⟨r, hr, rfl⟩
  rw [show GlasbyPaseman.maximumValue a l = BinomialPoweredRatioMaximum.maximumValue a l from
    funext maximum_eq]
  exact BinomialPoweredRatioMaximum.maximum_asymptotic a ha l hl
