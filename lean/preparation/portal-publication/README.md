# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna's OEIS A352700 Catalan power-series and coefficient congruences

## Original statement

    Prove all six numbered congruences conjectured in OEIS A352700.
    
    (1) $A(x)^3\equiv A(x^3)\pmod{3}$.
    
    (2) $A(x)\equiv C(x)+x^2C(x)^3\equiv (2-x)C(x)-1\pmod{3}$.
    
    (3) $A(x)\equiv C(x)\pmod{2}$.
    
    (4) For every $n\ge0$,
    $$a(n)\equiv\frac{\binom{2n+1}{n}}{2n+1}+\frac{3\binom{2n-1}{n-2}}{2n-1}\pmod{3}.$$
    
    (5) For every $n\ge1$, $a(n)\equiv2C_n-C_{n-1}\pmod{3}$.
    
    (6) For every $n\ge0$, $a(n)\equiv C_n\pmod{2}$.

## Source or original work

    Paul D. Hanna, OEIS A352700 (29 March 2022). A352700, revision #7 (31 March 2022) as identified by the archive, COMMENTS, Conjectures (1)–(6). NAME and OFFSET define the sequence, EXAMPLE and PARI PROG specify coefficients and the low-degree convention in (4).

## Definitions and assumptions

    Let $C_n=\frac{1}{n+1}\binom{2n}{n}$ be the $n$th Catalan number and $C(x)=\sum_{n\ge0}C_nx^n\in\mathbb{Z}[[x]]$. Thus $C(0)=1$ and $C(x)=1+xC(x)^2$. Define the integral formal power series
    $$A(x)=\sum_{m\ge0}\frac{\binom{(m+1)(2m+1)}{m}}{2m+1}\,\frac{x^m}{C(x)^{m(2m+1)+1}},\qquad a(n)=[x^n]A(x).$$
    The weights in this sum are exact integer quotients. Since $C(0)=1$, its inverse exists in $\mathbb{Z}[[x]]$, and only $0\le m\le n$ contribute to $a(n)$. Series congruences are coefficientwise. In (4) the entire term with $\binom{2n-1}{n-2}$ is defined to be zero for $n<2$, as in the coefficient expansion in the OEIS EXAMPLE, and for $n\ge2$ the quotient is exact.
