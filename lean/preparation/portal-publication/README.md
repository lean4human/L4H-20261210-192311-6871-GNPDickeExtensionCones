# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gulati–Nechita–Park Question 8.20 on Dicke-state extension cones

## Original statement

    For mixtures of Dicke states, is the fully PPT Bose extension cone for the complete graph $\mathcal K_r$ equal to the corresponding $r-1$-leaf star extension cone for every local dimension $n\ge 1$ and every $r\ge 2$? In the notation of Question 8.20, determine whether
    $$
    \mathsf{PPTBExt}_{n}^{(\mathcal K_r)}=\mathsf{PPTBExt}_{n}^{(r-1)}.
    $$
    Equivalently, for every coefficient family in the assumptions, does $\rho$ admit a fully PPT star extension exactly when it admits a fully PPT complete-graph extension?

## Source or original work

    Aabhas Gulati, Ion Nechita and Sang-Jun Park, Positive maps and extendibility hierarchies from copositive matrices, arXiv:2509.15201v4, DOI 10.48550/arXiv.2509.15201. Section 8, Question 8.20, equality of the complete-graph and star fully PPT Bose extension cones for mixtures of Dicke states.

## Definitions and assumptions

    Let $n\ge1$ and $r\ge2$ be integers. In the standard basis of $\mathbb C^n$, put $D_{ii}=e_i\otimes e_i$ and $D_{ij}=(e_i\otimes e_j+e_j\otimes e_i)/\sqrt2$ for $i<j$. For any real weights $Y_{ij}\ge0$ indexed by $1\le i\le j\le n$, put
    $$
    \rho=\sum_{1\le i\le j\le n}Y_{ij}|D_{ij}\rangle\langle D_{ij}|.
    $$
    The weights may all be zero. Use unnormalized operators and ordinary unnormalized partial traces. Write $\Pi_k$ for the orthogonal projector onto $\operatorname{Sym}^k(\mathbb C^n)$ and designate register $1$ as the root. A fully PPT extension is positive semidefinite and its partial transpose in the standard tensor basis on every nonempty proper subset of the $r$ registers is positive semidefinite.
    
    A star extension is a fully PPT operator $E$ on $(\mathbb C^n)^{\otimes r}$ such that $(I\otimes\Pi_{r-1})E(I\otimes\Pi_{r-1})=E$ and every root–leaf marginal equals $\rho$. A complete-graph extension is a fully PPT operator $F$ on the same space satisfying $\Pi_r F\Pi_r=F$ and having marginal $\rho$ on every pair of distinct registers.
