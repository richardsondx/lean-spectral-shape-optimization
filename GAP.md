# GAP, lean-spectral-shape-optimization

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: The Faber-Krahn result: among domains of a given area, the disk minimizes the first Dirichlet eigenvalue. Source: Faber (1923) and Krahn (1924), for the disk minimizing the first Dirichlet eigenvalue. Status: the scale free value of the disk is recorded in this file as the constant faberKrahnValue, 1817 / 100, and its positivity and size are proved as arithmetic. No domain and no eigenvalue problem is defined in this file, and the minimization result is not proved here.
- G2: The bench shape problem, bench task dirichlet-eigenvalue-shapes: the drum shapes with the lowest k-th Dirichlet eigenvalue, with k in {9, 13, 15, 16, 20} per the recount. Source: open. Status: stated in Lean as a recorded schema form, DirichletShapeStatement, with `ShapeClass` as a parameter, not proved. No minimizing shape for any named k is built here.
- G3: The domain variation link: from the recorded scale free values of this file to domains in the plane, their Dirichlet eigenvalue problems, and the variation of eigenvalues as the domain varies. Source: open in Lean. The recorded class is proved in this file. The domain layer and the eigenvalue layer are not built here. The floor proves a Poincare inequality in closure form for one fixed domain, in lean-geometry-pde, file SobolevEmbeddings.lean; the bench problem varies the domain, so that result does not cover this gap.

## Non-claims

- This library proves recorded algebra in the problem-level class: scale free value positivity, doubling, additivity in the eigenvalue and in the area, and vanishing, eigenvalue at scale positivity, nonnegativity, and values at scales 1 and 2, and the positivity and size of the recorded Faber-Krahn value.
- It states the Dirichlet shape class as a recorded schema form. It does not prove it.
- It does not solve the bench task dirichlet-eigenvalue-shapes.
- It does not build a domain, a Dirichlet eigenvalue problem, or a minimizing shape.
