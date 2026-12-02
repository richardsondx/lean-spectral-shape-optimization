import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-spectral-shape-optimization, Tier 1 pilot

This library builds the recorded problem-level layer
of the Dirichlet eigenvalue shape problem. It records
the scale free value of an eigenvalue and an area,
the eigenvalue at a length scale, and the recorded
Faber-Krahn value of the disk. It states the lowest
k-th Dirichlet eigenvalue shape class as a recorded
schema form in the same file.

The proved layer is elementary real algebra. In two
dimensions the product of a Dirichlet eigenvalue with
the domain area is scale free, and the scale free
value is recorded as lam * A. This file proves its
positivity at positive data, its doubling in lam, its
additivity in lam, its additivity in A, and its
vanishing at lam = 0. An eigenvalue moves under a
length scaling by s as lam / s^2, and that value is
recorded as eigenvalueAtScale. This file proves its
positivity at positive data with s nonzero, its
nonnegativity at nonnegative data, its value lam at
s = 1, and its value at s = 2 as the scale free value
of lam at 1 / 4. The recorded Faber-Krahn value of
the disk for the first eigenvalue is 1817 / 100, from
the first zero of the Bessel function J0, about
2.4048, squared, about 5.783, times pi, about 18.17.
This file proves the recorded value is positive and
below 20. Those results are arithmetic on the
recorded formulas. They are not proofs about domains
or eigenvalues.

The stated layer is the shape layer. The class of
drum shapes with the lowest k-th Dirichlet
eigenvalue (bench task dirichlet-eigenvalue-shapes)
is stated as a recorded schema form with a named
parameter. It is labelled a recorded schema form in
its docstring. No domain, no eigenvalue problem, and
no minimizing shape of that layer is proved here.
That layer is the GAP step.

The recount of the expansion run makes a borderline
call on this bench task. The floor proves a Poincare
inequality in closure form for one fixed domain, in
lean-geometry-pde, file SobolevEmbeddings.lean. The
bench problem varies the domain. No shape
optimization file exists in Physics in Lean and no
shape optimization file exists in Physlib. This
library records the problem level layer of that area
only. The recount is in the expansion run workspace,
file evidence/mapping-bench-recount-v01.md.

The OpenRSI problem class this library records: drum
shapes with the lowest k-th Dirichlet eigenvalue,
bench task dirichlet-eigenvalue-shapes, with k in
{9, 13, 15, 16, 20} per the recount.

This file proves the first theorems of the recorded
problem-level class. It states recorded schema forms
of the shape class. It does not prove them. GAP.md
names each gap.
-/

namespace SpectralShapes

/-- The recorded scale free value: lam * A. In two
dimensions the product of a Dirichlet eigenvalue with
the domain area is scale free. -/
noncomputable def scaleFreeValue (lam A : ℝ) : ℝ :=
  lam * A

/-- The recorded eigenvalue at a length scale:
lam / s^2, how an eigenvalue moves when lengths scale
by s. -/
noncomputable def eigenvalueAtScale (lam s : ℝ) : ℝ :=
  lam / s ^ 2

/-- The recorded Faber-Krahn value: the scale free
value of the disk for the first Dirichlet eigenvalue,
recorded as 1817 / 100. The first zero of J0 is about
2.4048, its square is about 5.783, and that square
times pi is about 18.17. A recorded constant of the
class, not a computed eigenvalue. -/
noncomputable def faberKrahnValue : ℝ := 1817 / 100

/-- A recorded schema form of the Dirichlet shape
class, bench task dirichlet-eigenvalue-shapes.
`ShapeClass` is a parameter: `ShapeClass v` marks
the value v as the scale free k-th Dirichlet
eigenvalue value of a domain in the recorded class,
for one of the bench values k in {9, 13, 15, 16, 20}.
The schema says a value in the recorded class is
positive and at or above the recorded Faber-Krahn
value, the recorded lower bound for the first
eigenvalue. The domain itself, its eigenvalue
problem, and the minimizing shape for the named k,
are not built here. That layer is the GAP step. This
file does not prove this statement. -/
def DirichletShapeStatement (ShapeClass : ℝ → Prop) :
    Prop :=
  ∃ v : ℝ, ShapeClass v ∧ 0 < v ∧ faberKrahnValue ≤ v

/-- The scale free value is positive at positive
data. The positivity of lam and of A are hypotheses
of the theorem. -/
theorem scaleFreeValue_pos {lam A : ℝ} (hlam : 0 < lam)
    (hA : 0 < A) : 0 < scaleFreeValue lam A :=
  mul_pos hlam hA

/-- Doubling the eigenvalue doubles the scale free
value. -/
theorem scaleFreeValue_double_lam (lam A : ℝ) :
    scaleFreeValue (2 * lam) A
      = 2 * scaleFreeValue lam A := by
  unfold scaleFreeValue
  ring

/-- The scale free value is additive in the
eigenvalue: the value at a sum of two eigenvalues is
the sum of the two values. -/
theorem scaleFreeValue_add_lam (l1 l2 A : ℝ) :
    scaleFreeValue (l1 + l2) A
      = scaleFreeValue l1 A + scaleFreeValue l2 A := by
  unfold scaleFreeValue
  ring

/-- The scale free value is additive in the area: the
value at a sum of two areas is the sum of the two
values. -/
theorem scaleFreeValue_add_A (lam A1 A2 : ℝ) :
    scaleFreeValue lam (A1 + A2)
      = scaleFreeValue lam A1 + scaleFreeValue lam A2 := by
  unfold scaleFreeValue
  ring

/-- The scale free value vanishes at eigenvalue 0. -/
theorem scaleFreeValue_zero_lam (A : ℝ) :
    scaleFreeValue 0 A = 0 := by
  unfold scaleFreeValue
  ring

/-- The eigenvalue at a length scale is positive at
positive data with a nonzero scale. The positivity of
lam and the hypothesis s ≠ 0 are hypotheses of the
theorem. -/
theorem eigenvalueAtScale_pos {lam s : ℝ}
    (hlam : 0 < lam) (hs : s ≠ 0) :
    0 < eigenvalueAtScale lam s := by
  unfold eigenvalueAtScale
  apply div_pos hlam
  positivity

/-- The eigenvalue at a length scale is nonnegative
at nonnegative data. -/
theorem eigenvalueAtScale_nonneg {lam s : ℝ}
    (hlam : 0 ≤ lam) : 0 ≤ eigenvalueAtScale lam s := by
  unfold eigenvalueAtScale
  positivity

/-- At scale 1 the eigenvalue is unchanged. -/
theorem eigenvalueAtScale_one (lam : ℝ) :
    eigenvalueAtScale lam 1 = lam := by
  unfold eigenvalueAtScale
  ring

/-- At scale 2 the eigenvalue is the scale free value
of lam at 1 / 4, since lam / 2^2 = lam * (1 / 4). -/
theorem eigenvalueAtScale_two (lam : ℝ) :
    eigenvalueAtScale lam 2
      = scaleFreeValue lam (1 / 4) := by
  unfold eigenvalueAtScale scaleFreeValue
  ring

/-- The recorded Faber-Krahn value is positive. -/
theorem faberKrahnValue_pos : 0 < faberKrahnValue := by
  unfold faberKrahnValue
  norm_num

/-- The recorded Faber-Krahn value is below 20. -/
theorem faberKrahnValue_lt_20 :
    faberKrahnValue < 20 := by
  unfold faberKrahnValue
  norm_num

end SpectralShapes

#print axioms SpectralShapes.scaleFreeValue_pos
#print axioms SpectralShapes.scaleFreeValue_double_lam
#print axioms SpectralShapes.scaleFreeValue_add_lam
#print axioms SpectralShapes.scaleFreeValue_add_A
#print axioms SpectralShapes.scaleFreeValue_zero_lam
#print axioms SpectralShapes.eigenvalueAtScale_pos
#print axioms SpectralShapes.eigenvalueAtScale_nonneg
#print axioms SpectralShapes.eigenvalueAtScale_one
#print axioms SpectralShapes.eigenvalueAtScale_two
#print axioms SpectralShapes.faberKrahnValue_pos
#print axioms SpectralShapes.faberKrahnValue_lt_20
