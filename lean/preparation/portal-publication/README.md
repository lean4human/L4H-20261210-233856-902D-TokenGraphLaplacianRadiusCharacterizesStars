# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Song, Dalfó, Fiol and Zhang’s conjecture on the Laplacian spectral radius of token graphs

## Original statement

    Let $G$ be a finite simple graph on $n\ge 4$ vertices. Is it true that
    $$
    \rho(F_k(G))=\rho(G)\quad\text{for every integer }k\text{ with }2\le k\le\left\lfloor n/2\right\rfloor
    $$
    if and only if $G$ is isomorphic to the star $S_n$?

## Source or original work

    Xiaodi Song, Cristina Dalfó, Miquel Àngel Fiol, Shenggui Zhang. The Algebraic Connectivity and Laplacian Spectral Radius of Token Graphs. arXiv:2610.00500v1 (2026). Section 1, Conjecture 1.1, p. 4.

## Definitions and assumptions

    The graph $G$ may be disconnected. The vertices of the $k$-token graph $F_k(G)$ are the $k$-element subsets of $V(G)$. Two of these subsets are adjacent exactly when their symmetric difference consists of the endpoints of an edge of $G$. For a graph $H$, $\rho(H)$ is the largest eigenvalue of its Laplacian $L(H)=D(H)-A(H)$, where $D(H)$ is the diagonal degree matrix and $A(H)$ is the adjacency matrix. The star $S_n=K_{1,n-1}$ has $n$ vertices.
