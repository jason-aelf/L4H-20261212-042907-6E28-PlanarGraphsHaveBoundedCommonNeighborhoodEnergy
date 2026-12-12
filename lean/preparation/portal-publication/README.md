# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nath et al.’s Conjecture 1 on common neighborhood energy of planar graphs

## Original statement

    For vertices $u$ and $v$, let $N_G(u)$ and $N_G(v)$ be their sets of neighbors. The real symmetric common neighborhood matrix of the graph is defined by
    
    $$\operatorname{CN}(G)_{uv}=\begin{cases}0,&u=v,\\ |N_G(u)\cap N_G(v)|,&u\ne v.\end{cases}$$
    
    Let $\lambda_1,\ldots,\lambda_n$ be its eigenvalues counted with algebraic multiplicity. The common neighborhood energy is
    
    $$E_{\mathrm{CN}}(G)=\sum_{i=1}^{n}|\lambda_i|.$$
    
    Let $K_n$ be the complete graph on the same number of vertices. Does every finite simple planar graph satisfy
    
    $$E_{\mathrm{CN}}(G)\le E_{\mathrm{CN}}(K_n).$$
    
    The complete graph benchmark is
    
    $$E_{\mathrm{CN}}(K_n)=2(n-1)(n-2)\qquad(n\ge 1).$$
    
    For the empty graph, $E_{\mathrm{CN}}(K_0)=0$.

## Source or original work

    Rajat Kanti Nath, Walaa Nabil Taha Fasfous, Kinkar Chandra Das and Yilun Shang. Common Neighborhood Energy of Commuting Graphs of Finite Groups. Symmetry 13(9), article 1651, 2021. DOI 10.3390/sym13091651. Section 4, page 11 of 12, Conjecture 1, planar graph case.

## Definitions and assumptions

    Let $G=(V,E)$ be any finite simple undirected graph with $n=|V|$. Assume that $G$ is planar, so it has a drawing in $\mathbb{R}^2$ with distinct vertex points and simple edge arcs that meet vertices only at their endpoints and meet other edges only at shared endpoints.

## Source attribution

Authors: Rajat Kanti Nath, Walaa Nabil Taha Fasfous, Kinkar Chandra Das, Yilun Shang

Location: Section 4, page 11 of 12, Conjecture 1, planar graph case

Alwardi, Soner and Gutman introduced common neighborhood energy and gave the complete graph formula, recalled in Lemma 1. Nath, Fasfous, Das and Shang proved the planar commuting graph case for finite nonabelian groups in Theorem 15 and posed the general planar graph case in Conjecture 1.

Previous manuscript commit: `11788f66a7b2ba5ff9924077e930e192534d2b12`

## 中文题面

对顶点 $u$ 和 $v$，以 $N_G(u)$ 和 $N_G(v)$ 表示它们各自的邻点集。图的共同邻域矩阵为以下实对称矩阵。

$$\operatorname{CN}(G)_{uv}=\begin{cases}0,&u=v,\\ |N_G(u)\cap N_G(v)|,&u\ne v.\end{cases}$$

设 $\lambda_1,\ldots,\lambda_n$ 是该矩阵按代数重数列出的特征值。共同邻域能量定义为

$$E_{\mathrm{CN}}(G)=\sum_{i=1}^{n}|\lambda_i|.$$

记 $K_n$ 为与 $G$ 顶点数相同的完全图。是否每个有限简单平面图都满足下列不等式？

$$E_{\mathrm{CN}}(G)\le E_{\mathrm{CN}}(K_n).$$

完全图的共同邻域能量为

$$E_{\mathrm{CN}}(K_n)=2(n-1)(n-2)\qquad(n\ge 1).$$

空图满足 $E_{\mathrm{CN}}(K_0)=0$。
