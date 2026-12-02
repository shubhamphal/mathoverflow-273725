module

public import Mathlib.Analysis.InnerProductSpace.LinearPMap

@[expose] public section

namespace Mathoverflow273725

universe u

/-- Classical relative-bound sufficiency criterion (after Lumer--Phillips, Gustafson, and Kato)
for maximal dissipativity of the strong sum `(A - P).closure`. -/
theorem strong_sum_max_dissipative_of_rel_bounded
    (H : Type u) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (A P : H →ₗ.[ℂ] H)
    (hAd : Dense (A.domain : Set H)) (hPd : Dense (P.domain : Set H))
    (hA : A.adjoint = -A) (hP : P.adjoint = P)
    (hPpos : ∀ x : P.domain, 0 ≤ RCLike.re (inner ℂ (x : H) (P x)))
    (hDd : Dense ((A.domain ⊓ P.domain : Submodule ℂ H) : Set H))
    (hAc : (A.domRestrict (A.domain ⊓ P.domain)).closure = A)
    (hPc : (P.domRestrict (A.domain ⊓ P.domain)).closure = P)
    (hrel :
      (∃ a b : ℝ, 0 ≤ a ∧ a < 1 ∧ 0 ≤ b ∧
        ∀ x : (A.domain ⊓ P.domain : Submodule ℂ H),
          ‖P ⟨(x : H), x.2.2⟩‖ ≤ a * ‖A ⟨(x : H), x.2.1⟩‖ + b * ‖(x : H)‖) ∨
      (∃ a b : ℝ, 0 ≤ a ∧ a < 1 ∧ 0 ≤ b ∧
        ∀ x : (A.domain ⊓ P.domain : Submodule ℂ H),
          ‖A ⟨(x : H), x.2.1⟩‖ ≤ a * ‖P ⟨(x : H), x.2.2⟩‖ + b * ‖(x : H)‖)) :
    (∀ x : (A - P).closure.domain, RCLike.re (inner ℂ (x : H) ((A - P).closure x)) ≤ 0) ∧
      ∀ μ : ℂ, 0 < μ.re →
        ∀ y : H, ∃ x : (A - P).closure.domain, μ • (x : H) - (A - P).closure x = y := by
  sorry

/-- Explicit unbounded skew-adjoint `A` and unbounded positive self-adjoint `P` with common
dense core `D = A.domain ⊓ P.domain` whose strong sum `(A - P).closure` has one-dimensional
deficiency space and fails surjectivity of `μ • I - T` for every `μ : ℂ` with `0 < μ.re`. -/
theorem exists_unbounded_strong_sum_not_max_dissipative :
    ∃ (H : Type u) (instN : NormedAddCommGroup H)
      (instI : @InnerProductSpace ℂ H _ instN.toSeminormedAddCommGroup)
      (instC : @CompleteSpace H instN.toUniformSpace),
      letI : NormedAddCommGroup H := instN
      letI : InnerProductSpace ℂ H := instI
      haveI : CompleteSpace H := instC
      ∃ A P : H →ₗ.[ℂ] H,
        Dense (A.domain : Set H) ∧ Dense (P.domain : Set H) ∧
        (¬ ∃ C : ℝ, ∀ x : A.domain, ‖A x‖ ≤ C * ‖(x : H)‖) ∧
        (¬ ∃ C : ℝ, ∀ x : P.domain, ‖P x‖ ≤ C * ‖(x : H)‖) ∧
        A.adjoint = -A ∧ P.adjoint = P ∧
        (∀ x : P.domain, 0 ≤ RCLike.re (inner ℂ (x : H) (P x))) ∧
        Dense ((A.domain ⊓ P.domain : Submodule ℂ H) : Set H) ∧
        (A.domRestrict (A.domain ⊓ P.domain)).closure = A ∧
        (P.domRestrict (A.domain ⊓ P.domain)).closure = P ∧
        (A - P).IsClosable ∧
        (∀ x : (A - P).closure.domain, RCLike.re (inner ℂ (x : H) ((A - P).closure x)) ≤ 0) ∧
        (∃ v : H, v ≠ 0 ∧ ‖v‖ ^ 2 = 8 / 3 ∧
          ∀ w : H,
            (∀ x : (A - P).closure.domain,
              inner ℂ w ((x : H) - (A - P).closure x) = 0) ↔ ∃ c : ℂ, w = c • v) ∧
        (∀ μ : ℂ, 0 < μ.re →
          ¬ ∀ y : H, ∃ x : (A - P).closure.domain, μ • (x : H) - (A - P).closure x = y) := by
  sorry

/-- Negative resolution of MathOverflow 273725 (Andre Henriques, July 5, 2017). -/
theorem mathoverflow_273725 :
    ¬ ∀ (H : Type u) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
      (A P : H →ₗ.[ℂ] H),
      Dense (A.domain : Set H) → Dense (P.domain : Set H) →
      A.adjoint = -A → P.adjoint = P →
      (∀ x : P.domain, 0 ≤ RCLike.re (inner ℂ (x : H) (P x))) →
      Dense ((A.domain ⊓ P.domain : Submodule ℂ H) : Set H) →
      (A.domRestrict (A.domain ⊓ P.domain)).closure = A →
      (P.domRestrict (A.domain ⊓ P.domain)).closure = P →
      (∀ x : (A - P).closure.domain, RCLike.re (inner ℂ (x : H) ((A - P).closure x)) ≤ 0) ∧
        ∀ y : H, ∃ x : (A - P).closure.domain, (x : H) - (A - P).closure x = y := by
  sorry

end Mathoverflow273725

end
