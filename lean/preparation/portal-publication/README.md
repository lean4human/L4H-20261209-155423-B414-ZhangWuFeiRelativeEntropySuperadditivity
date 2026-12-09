# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zhang–Wu–Fei Conjecture (4.2) on weak superadditivity of quantum relative entropy

## Original statement

    Let \(H_A\) and \(H_B\) be finite-dimensional complex Hilbert spaces. For every density matrix \(\rho_{AB}\) and every full-rank density matrix \(\sigma_{AB}\) on \(H_A\otimes H_B\), do there exist unitaries \(U_{AB}\) on \(H_A\otimes H_B\), \(U_A\) on \(H_A\) and \(U_B\) on \(H_B\) such that
    \[
     S(U_{AB}\rho_{AB}U_{AB}^{\dagger}\Vert\sigma_{AB})
     \ge S(U_A\rho_A U_A^{\dagger}\Vert\sigma_A)
        + S(U_B\rho_B U_B^{\dagger}\Vert\sigma_B)?
    \]

## Source or original work

    Lin Zhang, Junde Wu and Shao-Ming Fei, Comment on “Convergence of macrostates under reproducible processes” [Phys. Lett. A 374: 3715–3717 (2010)], arXiv:1210.4720v4, 30 May 2013. DOI 10.1016/j.physleta.2013.05.047. §4, printed and PDF p. 6, conjecture (4.2), beginning “Based on the above result, we propose the following conjecture”. The full-rank assumption follows (4.2).

## Definitions and assumptions

    A density matrix is positive semidefinite and has trace one. For each \(\tau=\rho,\sigma\), the reduced states are \(\tau_A=\operatorname{Tr}_B\tau_{AB}\) and \(\tau_B=\operatorname{Tr}_A\tau_{AB}\). Full rank makes \(\sigma_{AB}\) and both of its reduced states positive definite. For such a reference \(\omega\), \(S(\tau\Vert\omega)=\operatorname{Tr}[\tau(\log\tau-\log\omega)]\), using natural logarithms and the convention \(0\log 0=0\). The three unitaries can be chosen independently for each pair of states.
