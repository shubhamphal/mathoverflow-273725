# A Strong Difference of Skew-Adjoint and Positive Self-Adjoint Operators Failing Maximal Dissipativity (MathOverflow 273725)

Unconditional, universe-polymorphic Lean 4 negative resolution of
[MathOverflow question 273725](https://mathoverflow.net/questions/273725) (*"Contraction semigroup
on Hilbert space"*, posed by André Henriques on July 5, 2017; edited February 3, 2020), together
with a standalone AMS LaTeX paper.

## Main Results

Let $\mathcal{H}$ be a complex Hilbert space (`H : Type u`), let $A$ be a densely defined
skew-adjoint operator ($A^* = -A$), let $P$ be a densely defined positive self-adjoint operator
($P^* = P$ and $\mathrm{Re}\langle x, P x\rangle \ge 0$), and assume that
$D = \mathcal{D}(A) \cap \mathcal{D}(P)$ is a common dense core for both $A$ and $P$
($\overline{A|_D} = A$ and $\overline{P|_D} = P$). On $\mathcal{H}_2 = \ell^2(\mathbb{N}, \mathbb{C})$
(lifted unitarily to every universe `Type u`), define staggered $2 \times 2$ block operators $P$
(rank-one positive semidefinite Hermitian blocks on $\{2k, 2k + 1\}$) and $A$ ($0$ on $\{0\}$ and
skew-Hermitian blocks on $\{2k + 1, 2k + 2\}$) with integer parameters $a_k = 4^{k+1} - 3$,
$d_k = 4^{k+1} - 2$, and $b_k = 2(4^{k+1} - 1)$, and set $v_{2k} = 2^{-k}$,
$v_{2k+1} = i\,2^{-k}$. We establish:

1. **`Mathoverflow273725.mathoverflow_273725`** and
   **`Mathoverflow273725.exists_unbounded_strong_sum_not_max_dissipative`**: Both $A$ and $P$ are
   genuinely unbounded, $D$ contains all finitely supported sequences and is a common dense core
   for $A$ and $P$, and the strong sum $T = \overline{(A - P)|_D}$ is closable and dissipative, yet
   $(\mathrm{ran}(I - T))^\perp = \mathbb{C} v$ is one-dimensional (with $\|v\|^2 = 8/3$) and
   $\mu I - T$ fails to be surjective for every $\mu \in \mathbb{C}$ with $\mathrm{Re}\,\mu > 0$.
   Consequently $T$ is not maximally dissipative and does not generate a strongly continuous
   contraction semigroup, answering MathOverflow 273725 in the negative.
2. **`Mathoverflow273725.strong_sum_max_dissipative_of_rel_bounded`**: As a classical positive
   companion addressing the post's second question (after Lumer–Phillips, Gustafson, and Kato), if
   either $\|P x\| \le a\|A x\| + b\|x\|$ on $D$ or $\|A x\| \le a\|P x\| + b\|x\|$ on $D$ with
   $0 \le a < 1$ and $b \ge 0$, then $T = \overline{(A - P)|_D}$ is dissipative and $\mu I - T$ is
   surjective for every $\mu \in \mathbb{C}$ with $\mathrm{Re}\,\mu > 0$.

All three exported theorems are universe-polymorphic in `Type u`, use strictly standard axioms
`[propext, Classical.choice, Quot.sound]` (zero `sorry`, zero custom axioms, zero `decide` tactic
or `native_decide`, zero `maxHeartbeats` overrides), and require only two fine-grained Mathlib
imports (`Mathlib.Analysis.InnerProductSpace.LinearPMap` and
`Mathlib.Analysis.InnerProductSpace.l2Space`).

## Repository Layout

- `Challenge.lean` — concise human-auditable statement module (79 lines).
- `Solution.lean` — re-exports `Mathoverflow273725` for mechanical verification by `lake comparator`.
- `Mathoverflow273725.lean` — complete self-contained Lean 4 formalization (2,170 lines).
- `paper/mathoverflow_273725.tex`, `paper/mathoverflow_273725.pdf` — standalone 9-page AMS LaTeX paper and compiled PDF.
- `comparator.json` — `lake comparator` verification specification (3 exported theorems).
- `formalization.yaml` — structured provenance, source alignment, and AI-assistance metadata.
- `LICENSE` — Apache License 2.0.

## Verification

```bash
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
lake exe cache get
lake build
./scripts/verify-comparator.sh
```
