# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Tepeh’s Problem 14 on 1-limited domination in Cartesian products

## Original statement

    For every pair of finite simple connected graphs $G$ and $H$, does the following equality hold?
    
    $$
    \gamma_1^{\mathrm{L}}(G\square H)=\min\{\gamma_1^{\mathrm{L}}(G)n(H),\,\gamma_1^{\mathrm{L}}(H)n(G)\}.
    $$

## Source or original work

    Aleksandra Tepeh, On k-limited domination: complexity and Cartesian products, arXiv:2606.22428v2 (1 October 2026). §5 (Conclusion), Problem 14, printed and PDF p. 14. The graph conventions and definitions are in §2, p. 3.

## Definitions and assumptions

    For a finite simple graph $X$, write $n(X)=|V(X)|$. A set $D\subseteq V(X)$ is 1-limited dominating if every vertex of $V(X)\setminus D$ has a neighbor in $D$ and every $u\in D$ has at most one neighbor in $V(X)\setminus D$. The number $\gamma_1^{\mathrm{L}}(X)$ is the minimum of $|D|$ over all such sets. The Cartesian product $G\square H$ has vertex set $V(G)\times V(H)$. Two vertices are adjacent when they agree in one coordinate and their other coordinates are adjacent in the corresponding factor.
