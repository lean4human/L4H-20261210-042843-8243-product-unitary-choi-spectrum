# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Choi spectrum of product-unitary-equivariant maps (García-Velo–Ibort, Remark V.2)

## Original statement

    For every pair of positive integers $n_1,n_2$ and all $\lambda_{01},\lambda_{10},\lambda_{11}\in\mathbb C$, define a unital product-unitary-equivariant map $\Phi$ on $M_{n_1}(\mathbb C)\otimes M_{n_2}(\mathbb C)$ by
    
    $$
    D_i(X)=\frac{\operatorname{tr}(X)}{n_i}I_{n_i},\qquad Q_i=\operatorname{id}-D_i,
    $$
    $$
    \Phi=D_1\otimes D_2+\lambda_{01}D_1\otimes Q_2+
    \lambda_{10}Q_1\otimes D_2+\lambda_{11}Q_1\otimes Q_2.
    $$
    
    For the standard matrix units $E_{pq}$ indexed by pairs in $\{1,\ldots,n_1\}\times\{1,\ldots,n_2\}$, use the unnormalized Choi matrix
    
    $$
    C_\Phi=\sum_{p,q}E_{pq}\otimes\Phi(E_{pq}).
    $$
    
    Put $a=n_1^2-1$ and $b=n_2^2-1$. Define
    
    $$
    \begin{aligned}
    e_1&=\frac{1+b\lambda_{01}+a\lambda_{10}+ab\lambda_{11}}{n_1n_2},\\
    e_2&=\frac{1+b\lambda_{01}-\lambda_{10}-b\lambda_{11}}{n_1n_2},\\
    e_3&=\frac{1-\lambda_{01}+a\lambda_{10}-a\lambda_{11}}{n_1n_2},\\
    e_4&=\frac{1-\lambda_{01}-\lambda_{10}+\lambda_{11}}{n_1n_2}.
    \end{aligned}
    $$
    
    Prove the characteristic-polynomial identity
    
    $$
    \operatorname{charpoly}(C_\Phi)(t)
    =(t-e_1)(t-e_2)^a(t-e_3)^b(t-e_4)^{ab}.
    $$
    
    This records the four spectral contributions with algebraic multiplicities $1,a,b,ab$. Coincident values contribute to the same root, and a factor with exponent zero contributes nothing.

## Source or original work

    A. García-Velo and A. Ibort, Schwarz maps with symmetry, arXiv:2601.02282v1 (5 January 2026), DOI 10.48550/arXiv.2601.02282. § V.C, Remark V.2, printed and PDF p. 32, conjectures the formulas in Lemma V.8, Eqs. (38)–(41), p. 29.

## Definitions and assumptions

    Let $n_1,n_2$ be positive integers and $\lambda_{01},\lambda_{10},\lambda_{11}\in\mathbb C$. The paper concerns Hermiticity-preserving maps with real coefficients and tests $n_1,n_2\in\{2,3\}$. The registered formulation allows complex coefficients and includes one-dimensional factors.
