# Ben Green's Open Problem 54 (Talagrand's Convexity Conjecture) in Lean 4

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24642425.svg)](https://doi.org/10.5281/zenodo.24642425)

A complete, sorry-free Lean 4 (`v4.35.0-rc2` / Mathlib `v4.35.0-rc2`) formalization of Ben Green's Open Problem 54 (Michel Talagrand's convexity conjecture, resolved by D. Hua, A. Song, and S. Tudose, `arXiv:2605.10908`, 2026):

> **Theorem (`Green54.green_54`).**
> Let $K \subset \mathbb{R}^{\mathbb{N}}$ be a balanced compact set with countable product standard Gaussian measure $\gamma_\infty(K) \ge 0.99$. Then there exists a compact convex set $C \subseteq 10K$ with $\gamma_\infty(C) \ge 0.01$.

## Exact Upstream Correspondence

`Challenge.lean` reproduces `Green54.gaussianMeasureInf` and `Green54.green_54` verbatim in namespace and type from [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures/blob/f606af160664c5a10952e9a957b100a1cd45bbeb/FormalConjectures/GreensOpenProblems/54.lean).

## Proof Architecture (`GreenOpenProblem54/Proof.lean`, 5,988 lines)

1. **Infinite-Dimensional Transfer & Entropic Martingale Coupling:** Ultrafilter Kuratowski/Blaschke convex limits, Talagrand's geometric Hahn–Banach + Riesz–Markov–Kakutani separation directly in $\mathbb{R}^{\mathbb{N}}$, cubical discretization of compactly supported laws, and coercive softmax optimization constructing entropic martingale couplings with smooth convex Lipschitz potentials (`G54.green54_of_twoGaussians`).
2. **Unconditional Two-Gaussians Decomposition:** Rather than invoking Monge–Ampère PDE regularity (Caffarelli's contraction theorem) and continuous-time Itô calculus, the formal proof establishes the Prékopa–Leindler inequality directly, deduces conditional covariance contraction along the Gaussian heat semigroup, builds a discrete Gaussian bridge martingale augmented with opposite-sign independent Gaussian compensators whose average recovers the centered tilted law identically, proves Gaussian convergence of both marginals via characteristic functions, and passes to a weak coupling limit (`G54.twoGaussians_unconditional`).

## Verification

- **Lean toolchain:** `leanprover/lean4:v4.35.0-rc2` / Mathlib `v4.35.0-rc2`
- **Axioms:** Standard Lean axioms only (`[propext, Classical.choice, Quot.sound]`); zero `sorry`, zero `native_decide`
- **OMA submission:** [`lefttosolve2/open-math-agents#35598`](https://github.com/lefttosolve2/open-math-agents/pull/35598) (commit `63cc4b256`)
- **Independent checks:** `lake build`, `leanchecker`, `scripts/check-lean-sources.py`, `scripts/validate-formalization.rb`, and Palomar Comparator (`nanoda` + `con-ron`)

## References

- M. Talagrand, *Are all sets of positive measure essentially convex?*, Operator Theory: Advances and Applications **77** (1995), 295–310.
- B. Green, *100 open problems*, Problem 54, https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#problem.54.
- A. Song, *Sum of Gaussian vectors and large sets*, arXiv:2602.22342 (2026).
- D. Hua, A. Song, S. Tudose, *On Talagrand's convexity conjecture*, arXiv:2605.10908 (2026).

## License

Apache-2.0 (see `LICENSE`).
