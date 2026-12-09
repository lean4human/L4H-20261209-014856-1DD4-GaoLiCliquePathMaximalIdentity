# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gao–Li Conjecture 6.4 on complete maximal identity of Cartesian clique–path products

## Original statement

    For all integers $i,j>1$, let $K_i$ be the complete graph on $i$ vertices and $P_j$ the path on $j$ vertices. Gao and Li conjecture the following classification for their Cartesian product.
    
    $$
    \bigl[K_i\mathbin{\square} P_j\ \text{has the complete maximal identity property}\bigr]
    \quad\Longleftrightarrow\quad i=4\ \text{and}\ j=2.
    $$

## Source or original work

    Yibo Gao and Rupert Li, Compatible recurrent identities of the sandpile group and maximal stable configurations, arXiv:2008.10079v1 (23 August 2020). §6, Conjecture 6.4 (p. 24).

## Definitions and assumptions

    The graph $G=K_i\mathbin{\square}P_j$ is finite, simple, undirected and connected. Its vertices are pairs. Two vertices are adjacent when one coordinate agrees and the other two coordinates are adjacent in their factor graph.
    
    At a sink $s$, the maximal stable configuration assigns $\deg_G(v)-1$ chips to each $v\ne s$. The complete maximal identity property means this configuration is the recurrent identity for every choice of $s$. By §2 and Lemma 3.1 of the paper, the maximal stable configuration is recurrent, and it is the recurrent identity exactly when its reduced Laplacian class is zero. Thus the Lean condition on the left of the equivalence is
    
    $$
    \forall s\in V(G)\ \exists f_s\in\mathbb Z^{V(G)\setminus\{s\}}\quad
    L_sf_s=\bigl(\deg_G(v)-1\bigr)_{v\ne s}.
    $$
    
    Here $L_s$ is obtained by deleting row and column $s$ from the integer Laplacian $D(G)-A(G)$, so the diagonal keeps the degrees in $G$.
