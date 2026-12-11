# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the far edge of a lollipop maximize the edge derivative of Kemeny’s constant?

## Original statement

    For a graph $G$ of order $n$, write $A_G$ for its adjacency matrix and $E_{ab}$ for the matrix unit in row $a$ and column $b$. Set
    $$A(t)=A_G+t(E_{ab}+E_{ba}),\qquad D(t)=\operatorname{diag}\Bigl(\sum_j A(t)_{ij}\Bigr),\qquad L(t)=I-D(t)^{-1/2}A(t)D(t)^{-1/2}.$$
    The edge derivative of Kemeny’s constant in direction $\{a,b\}$ is
    $$\partial_{\{a,b\}}K(G)=\left.\frac{d}{dt}\sum_{\lambda\in\operatorname{Spec}(L(t)),\ \lambda\ne0}\frac{1}{\lambda}\right|_{t=0},$$
    where the eigenvalues in the sum are counted with multiplicity.
    
    For positive integers $r,s$ with $r+s=n$, let $L_{r,s}$ be the lollipop consisting of a clique on vertices $1,\ldots,r$ and a path on vertices $r+1,\ldots,n$, joined by the bridge $\{r,r+1\}$. The far edge is $\{n-1,n\}$ under this labeling. If the path has a single vertex, this label denotes the bridge.
    
    The conjecture asserts both of the following.
    
    1. For each integer $n\ge 2$, some choice of $r,s$ as above satisfies
    $$\partial_{\{a,b\}}K(G)\le \partial_{\{n-1,n\}}K(L_{r,s})$$
    for every connected simple graph $G$ of order $n$ and every pair of distinct vertices $a,b$ of $G$. Thus the right-hand side attains the maximum $M_n$ of the signed derivative over these graphs and pairs.
    2. The maximum satisfies $M_n=O(n)$. In other words, there are constants $C>0$ and $N\in\mathbb N$ such that $|M_n|\le Cn$ for every integer $n\ge\max\{2,N\}$.

## Source or original work

    Connor Albright and coauthors, On the Edge Derivative of the Normalized Laplacian with Applications to Kemeny’s Constant, 2023 arXiv revision. Conjecture Three Point Four in Section Three Point Two, printed page eighteen.

## Definitions and assumptions

    The underlying graph is finite, connected, simple, undirected and unweighted, of order $n\ge 2$. The vertices $a$ and $b$ are distinct. The perturbation applies both to an existing edge and to a nonedge, with initial weight one and zero respectively.
