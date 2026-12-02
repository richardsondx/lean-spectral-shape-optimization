# lean-spectral-shape-optimization

[![Lean](https://github.com/richardsondx/lean-spectral-shape-optimization/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-spectral-shape-optimization/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Dirichlet eigenvalue shape optimization in Lean. The library builds the recorded problem-level layer of the drum shape problem: the scale free value is recorded as lam * A, the eigenvalue at a length scale as lam / s^2, and the recorded Faber-Krahn value of the disk as 1817 / 100. It proves the scale free value is positive at positive data, doubles in the eigenvalue, is additive in the eigenvalue and in the area, and vanishes at eigenvalue 0, the eigenvalue at a scale is positive at positive data with a nonzero scale, nonnegative at nonnegative data, unchanged at scale 1, and equal to the scale free value of lam at 1 / 4 at scale 2, and the recorded Faber-Krahn value is positive and below 20. It states the lowest k-th Dirichlet eigenvalue shape class as a recorded schema form with a named parameter, for the bench values k in {9, 13, 15, 16, 20}. No domain, no eigenvalue problem, and no minimizing shape of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problem at the level of the recorded problem-level class: scale free value algebra and eigenvalue scaling algebra, with the domain and shape layer as a recorded schema form. No shape optimization file exists in Physics in Lean and no shape optimization file exists in Physlib. This pilot builds the missing problem-level layer only. The landed library of this program named as background: lean-geometry-pde holds a Poincare inequality in closure form for one fixed domain, in file SobolevEmbeddings.lean. The bench problem varies the domain, so that result sits at a different layer. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds no shape optimization file. A minimizing shape result needs domains and their eigenvalue problems, and this library records the problem-level layer of that area only. The fixed domain results of this program sit in their own libraries. The layers are separate. |

## Status

Pilot done. Tier 1, 2 Dec 2026, Wave 3 of the bench expansion.

Audit, 2 Dec 2026: the recount makes a borderline call on this bench task. The floor proves a Poincare inequality in closure form for one fixed domain, in lean-geometry-pde, file SobolevEmbeddings.lean. The bench problem varies the domain, and no shape optimization file exists on either side. The recount is in the expansion run workspace, file evidence/mapping-bench-recount-v01.md.

## What Lean has checked

Eleven named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `scaleFreeValue_pos` in [lean/SpectralShapes.lean](lean/SpectralShapes.lean): the scale free value is positive at positive data.
- `scaleFreeValue_double_lam` in [lean/SpectralShapes.lean](lean/SpectralShapes.lean): doubling the eigenvalue doubles the scale free value.
- `scaleFreeValue_add_lam` in [lean/SpectralShapes.lean](lean/SpectralShapes.lean): the scale free value is additive in the eigenvalue.
- `scaleFreeValue_add_A` in [lean/SpectralShapes.lean](lean/SpectralShapes.lean): the scale free value is additive in the area.
- `scaleFreeValue_zero_lam` in [lean/SpectralShapes.lean](lean/SpectralShapes.lean): the scale free value vanishes at eigenvalue 0.
- `eigenvalueAtScale_pos` in [lean/SpectralShapes.lean](lean/SpectralShapes.lean): the eigenvalue at a length scale is positive at positive data with a nonzero scale.
- `eigenvalueAtScale_nonneg` in [lean/SpectralShapes.lean](lean/SpectralShapes.lean): the eigenvalue at a length scale is nonnegative at nonnegative data.
- `eigenvalueAtScale_one` in [lean/SpectralShapes.lean](lean/SpectralShapes.lean): at scale 1 the eigenvalue is unchanged.
- `eigenvalueAtScale_two` in [lean/SpectralShapes.lean](lean/SpectralShapes.lean): at scale 2 the eigenvalue is the scale free value of lam at 1 / 4.
- `faberKrahnValue_pos` in [lean/SpectralShapes.lean](lean/SpectralShapes.lean): the recorded Faber-Krahn value is positive.
- `faberKrahnValue_lt_20` in [lean/SpectralShapes.lean](lean/SpectralShapes.lean): the recorded Faber-Krahn value is below 20.

One statement sits in the same file, stated and not proved:

- `DirichletShapeStatement`: a recorded schema form of the Dirichlet shape class, bench task dirichlet-eigenvalue-shapes. `ShapeClass` is a parameter that marks a value as the scale free k-th Dirichlet eigenvalue value of a domain in the recorded class, for one of the bench values k in {9, 13, 15, 16, 20}. The schema says a value in the recorded class is positive and at or above the recorded Faber-Krahn value.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded scale free value class: positivity, doubling, additivity in the eigenvalue and in the area, and vanishing.
- The recorded eigenvalue scaling class: positivity, nonnegativity, and the values at scales 1 and 2.
- The recorded Faber-Krahn value: positivity and size, as arithmetic on the recorded constant.
- A recorded schema form, in Lean, of the Dirichlet shape class for the bench values of k.

## What this project does not claim

- It does not build a domain or a Dirichlet eigenvalue problem and it does not prove any shape minimizes an eigenvalue. The value computations are arithmetic on recorded formulas.
- It does not prove the Faber-Krahn result. The disk value is a recorded constant.
- It does not rebuild the geometry and PDE library of this program. That library holds the fixed domain layer.

Those items are open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build SpectralShapes
```

Exit 0, no sorry. The check compiles lean/SpectralShapes.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

No shape optimization file exists in Physics in Lean and no shape optimization file exists in Physlib. The floor proves a Poincare inequality in closure form for one fixed domain, in lean-geometry-pde, file SobolevEmbeddings.lean, and the bench problem varies the domain. This project builds the recorded problem-level class and proves its first theorems. The recount is in the expansion run workspace, file evidence/mapping-bench-recount-v01.md.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-spectral-shape-optimization,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-spectral-shape-optimization: Dirichlet eigenvalue shape optimization in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-spectral-shape-optimization}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
