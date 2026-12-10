# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A sharp Weyl–Bloch one-norm entanglement criterion for two qutrits

## Original statement

    Prove that the entrywise Weyl–Bloch $\ell^1$-norm satisfies $\lVert\beta(\rho)\rVert_1\le 25$ for every separable two-qutrit state $\rho$, and that some separable two-qutrit state attains $25$. Also show that there exists a unit vector $\psi\in\mathbb{C}^3\otimes\mathbb{C}^3$ with $\lVert\beta(\lvert\psi\rangle\langle\psi\rvert)\rVert_1>25$.

## Source or original work

    Tobias C. Sutter, Christopher Popp and Beatrix C. Hiesmayr, Group-Theoretic Perspective on the PPT and Realignment Criteria in the Magic Simplex for Bipartite Qutrits. arXiv:2508.18393v2 (24 March 2026). Journal version in Phys. Rev. A 113, 032440 (2026), DOI 10.1103/z7jn-4try. arXiv:2508.18393v2, §VI, printed and PDF p. 10, paragraph beginning “Going forward, it is furthermore an open problem”. The sentence beginning “A quick numerical optimization for d = 3” reports the numerical observation about the separable bound.

## Definitions and assumptions

    A density matrix is positive semidefinite with trace one. The local Hilbert spaces are both $\mathbb{C}^3$. A two-qutrit state $\rho$ is separable if and only if it is a finite convex combination $\rho=\sum_t p_t\,\sigma_t\otimes\tau_t$ of products of local density matrices, with $p_t\ge 0$ and $\sum_t p_t=1$. Use the computational basis indexed by $\mathbb{Z}/3\mathbb{Z}$, so $r+l$ is taken modulo $3$. The Weyl operators and the full Bloch coefficients are given by the following formulas.
    
    $$
    W_{k,l}=\sum_{r=0}^{2}\omega^{rk}\lvert r\rangle\langle r+l\rvert,\qquad
    \omega=\exp(2\pi\mathrm{i}/3).
    $$
    
    $$
    \beta_{ij,kl}(\rho)=\operatorname{Tr}\!\left[\rho\,(W_{i,j}\otimes W_{k,l})^\dagger\right],
    \qquad
    \lVert\beta(\rho)\rVert_1=\sum_{i,j,k,l=0}^{2}|\beta_{ij,kl}(\rho)|.
    $$
    
    The sum includes the identity coefficient $\beta_{00,00}(\rho)=1$.
