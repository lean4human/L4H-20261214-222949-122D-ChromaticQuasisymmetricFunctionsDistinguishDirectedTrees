# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The chromatic quasisymmetric function distinguishes directed trees

## Original statement

    Let $G$ and $H$ be arbitrary finite nonempty undirected simple trees, and let $D$ and $E$ be arbitrary orientations of $G$ and $H$, respectively. Prove that if $X_D(\mathbf{x},t)=X_E(\mathbf{x},t)$, then there is a bijection $f\colon V(G)\to V(H)$ such that, for all $u,v\in V(G)$, the arc $u\to v$ belongs to $D$ if and only if $f(u)\to f(v)$ belongs to $E$.

## Source or original work

    Jean-Christophe Aval, Karimatou Djenabou, and Peter R. W. McNamara. Quasisymmetric functions distinguishing trees. Algebraic Combinatorics, volume 6, issue 3, 2023, pages 595–614. Conjecture One dot One in Section One, journal page 596.

## Definitions and assumptions

    An orientation assigns exactly one direction to each undirected edge. A proper coloring of an orientation $D$ is a map $c\colon V(G)\to\mathbb{Z}_{>0}$ whose values at the two ends of every edge of $G$ are distinct. Write $\operatorname{asc}_D(c)$ for the number of arcs $u\to v$ of $D$ with $c(u)<c(v)$. The chromatic quasisymmetric function is
    $$
    X_D(\mathbf{x},t)=\sum_{c}t^{\operatorname{asc}_D(c)}\prod_{v\in V(G)}x_{c(v)},
    $$
    where the sum is over all proper colorings. Use the same definition for $E$. Equality means equality of the coefficient of $t^k\prod_{i\ge 1}x_i^{m_i}$ for every $k\in\mathbb{N}$ and every finitely supported sequence $m=(m_i)_{i\ge 1}$ of nonnegative integers.
