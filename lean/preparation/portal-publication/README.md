# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Attainable spectral angles of common-anchor directed cycles with exact support

## Original statement

    Classify the spectral angles attainable by real matrices of exact support on a directed cycle with returns to a common anchor. Set $q_j=N-\ell_j$, $s_j=\sin(q_j\theta)$ and $c_j=\cos(q_j\theta)$ for $1\le j\le m$, and let $S=\sin(N\theta)$ and $C=\cos(N\theta)$.
    
    For every graph described below, every angle $\theta$ in the given range and every prescribed positive radius $r$, prove that there is a real matrix $A$ of exact support with $r e^{\mathrm{i}\theta}\in\sigma(A)$ if and only if one of the following holds.
    
    1. Every $s_j$ is zero and $S=0$.
    2. Some $s_j$ is nonzero and both of the following exclusions hold.
       - It is impossible to have $S=0$ and exactly one nonzero $s_j$.
       - There is no $\kappa\in\mathbb{R}$ for which $c_j=\kappa s_j$ for every $j$ and $C=\kappa S$.

## Source or original work

    Jonas Michel, Fearghal O’Donncha and Biswajit Basu, Spectral-Angle Realizability in Topology-Constrained Matrix Families, arXiv:2612.12926v1 (8 December 2026), DOI 10.48550/arXiv.2612.12926. §6, final outlook paragraph on exact support. The graph family and angle convention are in §4.2 and §2.1.

## Definitions and assumptions

    Let $N\ge 2$ be an integer. The graph consists of the cycle $1\to2\to\cdots\to N\to1$ and the distinct added arcs $\ell_j\to1$ for $1\le j\le m$, with $1\le\ell_1<\cdots<\ell_m<N$ when $m>0$. The case $m=0$ is allowed, and $\ell_j=1$ gives a loop at vertex $1$.
    
    An arc $u\to v$ corresponds to the entry $A_{vu}$. Exact support means $A_{vu}\ne0$ if and only if the arc is in the graph. Every prescribed weight is a nonzero real number of either sign and every other entry is zero. Write $\sigma(A)$ for the complex spectrum of $A$. The angle satisfies $0<\theta<\pi$ and is measured in radians. The radius satisfies $r>0$, and $A$ may depend on the graph, $\theta$ and $r$.
