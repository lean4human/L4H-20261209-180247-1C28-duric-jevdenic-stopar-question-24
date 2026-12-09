# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Đurić–Jevđenić–Stopar Question 2.4 on zero-divisor graph compression for finite unital rings

## Original statement

    Does every quotient digraph functor $T$ with the prescribed adjacency and morphism rules have the following property? For every finite unital ring $A$ and all $a,b\in A$ with $a\approx_A b$, there exist units $u,v\in A^\times$ satisfying
    
    $$
    a=bu\qquad\text{and}\qquad a=vb.
    $$

## Source or original work

    Alen Đurić, Sara Jevđenić, and Nik Stopar, Compressed Zero-Divisor Graphs of Noncommutative Rings, arXiv:1810.02776v1 (5 October 2018), DOI 10.48550/arXiv.1810.02776. Question 2.4 is on p. 5 and refers to Proposition 2.3 on p. 4.

## Definitions and assumptions

    For each finite unital ring $R$, choose an equivalence relation $\approx_R$ on all its elements and write $[x]_R$ for the class of $x$. Suppose the family induces a functor $T$ from the category of finite unital rings and unital ring homomorphisms to directed graphs. The vertices of $T(R)$ are the classes of $\approx_R$. For every ordered pair $x,y\in R$, there is an edge $[x]_R\to[y]_R$ exactly when $xy=0$, including when the two classes coincide. Each unital ring homomorphism $f\colon R\to S$ acts on vertices by $[x]_R\mapsto[f(x)]_S$.
