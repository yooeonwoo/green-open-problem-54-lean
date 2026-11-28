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

public import Mathlib.Analysis.LocallyConvex.Basic
public import Mathlib.Probability.Distributions.Gaussian.Real
public import Mathlib.Probability.ProductMeasure

@[expose] public section

/-!
# Ben Green's Open Problem 54 (Talagrand's Convexity Conjecture; Hua–Song–Tudose 2026)

Let $K \subset \mathbb{R}^{\mathbb{N}}$ be a balanced compact set with standard countable product
Gaussian measure $\gamma_\infty(K) \ge 0.99$. Talagrand's convexity problem (posed in 1995 and
recorded as Problem 54 on Ben Green's list of 100 open problems) asks whether the ten-fold sumset
$10K = K + \cdots + K$ contains a compact convex subset $C$ with $\gamma_\infty(C) \ge 0.01$.

The question was answered affirmatively by D. Hua, A. Song, and S. Tudose (`arXiv:2605.10908`,
2026), building on Song's Gaussian decomposition (`arXiv:2602.22342`, 2026) and Talagrand's
Hahn–Banach separation framework. By contrast, the analogous statement for $2K = K + K$ is known
to be false.

This file states `Green54.gaussianMeasureInf` and `Green54.green_54` verbatim in both namespace
and type from `google-deepmind/formal-conjectures` (`FormalConjectures/GreensOpenProblems/54.lean`
at commit `f606af160664c5a10952e9a957b100a1cd45bbeb`).

*References:*
- M. Talagrand, *Are all sets of positive measure essentially convex?*, Operator Theory: Advances
  and Applications **77** (1995), 295–310, https://doi.org/10.1007/978-3-0348-9090-8_26.
- B. Green, *100 open problems*, Problem 54,
  https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#problem.54.
- M. Talagrand, *Some open problems*, §2, https://michel.talagrand.net/Korea15.pdf.
- A. Song, *Sum of Gaussian vectors and large sets*, arXiv:2602.22342 (2026).
- D. Hua, A. Song, S. Tudose, *On Talagrand's convexity conjecture*, arXiv:2605.10908 (2026).
-/

open MeasureTheory ProbabilityTheory
open scoped Pointwise ENNReal

namespace Green54

/-- The infinite-dimensional Gaussian measure γ∞ on ℝ^ℕ,
defined as the countable product of standard Gaussian measures. -/
noncomputable def gaussianMeasureInf : Measure (ℕ → ℝ) :=
  Measure.infinitePi (fun _ : ℕ => gaussianReal 0 1)

/--
Let $K \subset \mathbb{R}^{\mathbb{N}}$ be a balanced compact set (that is, $\lambda K \subseteq K$
whenever $|\lambda| \leq 1$) and suppose that the normalised Gaussian measure
$\gamma_\infty(K) \geq 0.99$. Does the sumset $10K = K + \cdots + K$ ($10$ times) contain a compact
convex set $C$ with $\gamma_\infty(C) \geq 0.01$?

The answer is yes: Hua, Song and Tudose proved that if $\gamma_n(A) > 5/6$ then $3(A + A + A)$
contains a symmetric convex body $C$ with $\gamma_n(C) \geq 1/4$, uniformly in $n$.
-/
theorem green_54 :
    ∀ K : Set (ℕ → ℝ), IsCompact K → Balanced ℝ K → (0.99 : ℝ≥0∞) ≤
    gaussianMeasureInf K → ∃ C : Set (ℕ → ℝ), IsCompact C ∧ Convex ℝ C ∧ C ⊆ (10 : ℕ) • K ∧
    (0.01 : ℝ≥0∞) ≤ gaussianMeasureInf C := by
  sorry

end Green54
