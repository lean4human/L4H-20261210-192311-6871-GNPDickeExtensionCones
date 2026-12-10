# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gulati–Nechita–Park Question 8.20 on Dicke-state extension cones

## Original statement

    For mixtures of Dicke states, is the fully PPT Bose extension cone for the complete graph $\mathcal K_r$ equal to the corresponding $r-1$-leaf star extension cone for every local dimension $n\ge 1$ and every $r\ge 2$? In the notation of Question 8.20, determine whether
    $$
    \mathsf{PPTBExt}_{n}^{(\mathcal K_r)}
    =
    \mathsf{PPTBExt}_{n}^{(r-1)},\qquad r\ge 2.
    $$
    Equivalently, for every coefficient family in the assumptions, does $\rho$ admit a fully PPT star extension exactly when it admits a fully PPT complete-graph extension?

## Source or original work

    Aabhas Gulati, Ion Nechita and Sang-Jun Park, Positive maps and extendibility hierarchies from copositive matrices, arXiv:2509.15201v4, DOI 10.48550/arXiv.2509.15201. Question 8.20 in Section 8 asks about fully PPT Bose extensions of Dicke-state mixtures. See Section 2 for Dicke states, Definition 8.1 for star extensions and Section 8.2 for complete-graph extensions.

## Definitions and assumptions

    Let $n\ge1$ and $r\ge2$ be integers. In the standard basis of $\mathbb C^n$, put $D_{ii}=e_i\otimes e_i$ and $D_{ij}=(e_i\otimes e_j+e_j\otimes e_i)/\sqrt2$ for $i<j$. For any real weights $Y_{ij}\ge0$ indexed by $1\le i\le j\le n$, put
    $$
    \rho=\sum_{1\le i\le j\le n}Y_{ij}|D_{ij}\rangle\langle D_{ij}|.
    $$
    The weights may all be zero. Use unnormalized operators and ordinary unnormalized partial traces. Write $\Pi_k$ for the orthogonal projector onto $\operatorname{Sym}^k(\mathbb C^n)$ and designate register $1$ as the root. A fully PPT extension is positive semidefinite and its partial transpose in the standard tensor basis on every nonempty proper subset of the $r$ registers is positive semidefinite.
    
    A star extension is a fully PPT operator $E$ on $(\mathbb C^n)^{\otimes r}$ such that $(I\otimes\Pi_{r-1})E(I\otimes\Pi_{r-1})=E$ and every root–leaf marginal equals $\rho$. A complete-graph extension is a fully PPT operator $F$ on the same space satisfying $\Pi_r F\Pi_r=F$ and having marginal $\rho$ on every pair of distinct registers.

## Source attribution

Authors: Aabhas Gulati, Ion Nechita, Sang-Jun Park

Location: arXiv:2509.15201v4, Section 8, Question 8.20 (HTML anchor #S8.Thmtheorem20).

Gulati, Nechita and Park posed the Dicke-state question in arXiv:2509.15201v4. The marginal-to-global Bose support argument is credited to Hansenne, Xu, Kraft and Gühne (arXiv:2108.02732v1, p. 4 and Appendix D, Lemma 8, p. 12). TrureTuring’s DickeExtension.result at commit 5f1bb01d92f79c036c93b564d2a7931573620ef4 proves the full Dicke-cone equivalence (lines 689–713).

Previous manuscript commit: `b2590bb3a1a272ba20c4a5e3bbb783bfea23b4b7`

## 中文题面

对任意局部维数 $n\ge1$ 和寄存器数 $r\ge2$，Dicke 态混合物在完全图 $\mathcal K_r$ 上的全 PPT 玻色扩张锥，是否等于有 $r-1$ 个叶节点的星形图所对应的扩张锥？用原文第 8.20 问的记号，所问等式为
$$
\mathsf{PPTBExt}_{n}^{(\mathcal K_r)}
=
\mathsf{PPTBExt}_{n}^{(r-1)},\qquad r\ge 2.
$$
也就是说，对每组满足假设的系数，$\rho$ 存在全 PPT 星形扩张是否等价于它存在全 PPT 完全图扩张？

## 中文假设

设整数 $n\ge1$、$r\ge2$。取 $\mathbb C^n$ 的标准基，令 $D_{ii}=e_i\otimes e_i$，当 $i<j$ 时令 $D_{ij}=(e_i\otimes e_j+e_j\otimes e_i)/\sqrt2$。对任意以 $1\le i\le j\le n$ 为指标的实权重 $Y_{ij}\ge0$，令
$$
\rho=\sum_{1\le i\le j\le n}Y_{ij}|D_{ij}\rangle\langle D_{ij}|.
$$
允许所有权重同时为零。算子与通常的偏迹均采用不归一化的约定。记 $\Pi_k$ 为到 $\operatorname{Sym}^k(\mathbb C^n)$ 的正交投影，指定寄存器 $1$ 为根。全 PPT 扩张本身为半正定，并且对 $r$ 个寄存器的每个非空真子集，在标准张量积基中取部分转置后仍为半正定。

星形扩张是在 $(\mathbb C^n)^{\otimes r}$ 上满足 $(I\otimes\Pi_{r-1})E(I\otimes\Pi_{r-1})=E$ 的全 PPT 算子 $E$，其每个根与叶之间的二体边缘均等于 $\rho$。完全图扩张是同一空间上满足 $\Pi_r F\Pi_r=F$ 的全 PPT 算子 $F$，其任意两个不同寄存器的边缘均等于 $\rho$。

## 中文来源说明

Aabhas Gulati、Ion Nechita 与 Sang-Jun Park，《Positive maps and extendibility hierarchies from copositive matrices》，arXiv:2509.15201v4，DOI 10.48550/arXiv.2509.15201。第 8 节第 8.20 问询问 Dicke 态混合物的全 PPT 玻色扩张。Dicke 态见第 2 节，星形扩张见定义 8.1，完全图扩张见第 8.2 节。

## Mathematical value

On the Dicke cone, the equality makes complete-graph and star extension feasibility equivalent at each common register count. The cited proof uses the same positive operator in both directions and preserves every partial-transpose inequality.

## 中文价值说明

在 Dicke 锥上，该等式说明对每个共同的寄存器数，完全图扩张与星形扩张的可行性等价。所引证明在两个方向均沿用同一个半正定算子，保留每个部分转置不等式。
