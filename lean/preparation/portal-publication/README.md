# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s OEIS A391810 Formula (5) on alternating Laurent row sums and Jacobsthal numbers

## Original statement

    For each integer $n\ge 1$, define the signed coefficient $T(n,k)$ for $k\ge 0$ by
    $$
    S_n(x)=\sum_{j\in\mathbb Z} x^j(1-x^j)^{n+j},
    \qquad T(n,k)=[x^{-k}]S_n(x).
    $$
    Expand formally at $x=0$ in $\mathbb Q((x))$ and sum coefficientwise. Negative integer powers are taken using inverses in that field. Let $B_n=\left\lfloor\frac{n+1}{2}\right\rfloor^2$, and let $J_n=\mathrm{A001045}(n)$ be the Jacobsthal numbers with $J_0=0$, $J_1=1$ and $J_{n+2}=J_{n+1}+2J_n$. Their ordinary generating function is $x/((1+x)(1-2x))$. For a rational $q$, set $\operatorname{round}(q)=\left\lfloor q+\frac12\right\rfloor$, so half-integers round toward positive infinity.
    
    Do both equalities in the following chain hold for every $n\ge 1$?
    $$
    \sum_{k=0}^{B_n}-(-1)^k T(n,k)=2\operatorname{round}\!\left(\frac{2^n}{3}\right)=2J_n.
    $$

## Source or original work

    Paul D. Hanna posed Formula (5) in OEIS A391810. Revision 39 records it as a conjecture and gives the bilateral Laurent definition in NAME and Formula (1). Haobo Ma and Wenlin Zhang later gave a written proof of both equalities in Theorem 1 of their version 4 note. TrureTuring’s full_formula_five supplies a Lean proof of the same formula.

## Definitions and assumptions

    The row index is a positive integer. The outer index $j$ runs over $\mathbb Z$. The signed coefficients in the finite sum run from $k=0$ through $k=B_n$, including both endpoints. Evaluate $2^n/3$ exactly in $\mathbb Q$.
