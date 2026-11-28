/-
Copyright 2026 The Formal Conjectures Authors.
Modifications Copyright 2026 Eonwoo Yoo.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import GreenOpenProblem54

@[expose] public section

/-!
# Proved Solution

Supplies a complete, sorry-free Lean 4 proof of `Green54.green_54` matching `Challenge.lean`
verbatim and using only the three standard Lean axioms (`propext`, `Quot.sound`,
`Classical.choice`).
-/

open MeasureTheory ProbabilityTheory
open scoped Pointwise ENNReal

namespace Green54

theorem green_54 :
    ∀ K : Set (ℕ → ℝ), IsCompact K → Balanced ℝ K → (0.99 : ℝ≥0∞) ≤
    gaussianMeasureInf K → ∃ C : Set (ℕ → ℝ), IsCompact C ∧ Convex ℝ C ∧ C ⊆ (10 : ℕ) • K ∧
    (0.01 : ℝ≥0∞) ≤ gaussianMeasureInf C :=
  GreenOpenProblem54.green_54_proved

end Green54
