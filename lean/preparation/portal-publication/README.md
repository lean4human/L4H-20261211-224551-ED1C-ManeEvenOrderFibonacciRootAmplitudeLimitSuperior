# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mane’s conjecture on the limit superior of root amplitudes for even-order generalized Fibonacci polynomials

## Original statement

    For an integer $k\ge 2$, define the $k$-generalized Fibonacci polynomials by $F_{1,k}(x)=1$, $F_{n,k}(x)=0$ for $-(k-2)\le n\le 0$, and the recurrence
    $$
    F_{n,k}(x)=\sum_{j=1}^{k}x^{k-j}F_{n-j,k}(x)\qquad(n\ge 2).
    $$
    For each positive integer $n$, let $\zeta_{n,k}$ be the maximum of $|z|^k$ over all nonzero complex roots $z$ of $F_{n,k}$. Set $\zeta_{n,k}=0$ if the polynomial has no nonzero complex roots or vanishes identically.
    
    Prove or disprove Mane’s conjecture that for every even integer $k\ge 2$, the limit superior $\limsup_{n\to\infty}\zeta_{n,k}$ is the unique real number $t>1$ satisfying
    $$
    \frac{t}{(t-1)^{k+1}}=\frac{k^k}{(k+1)^{k+1}}.
    $$

## Source or original work

    S. R. Mane. Identically vanishing k-generalized Fibonacci polynomials. Fourth arXiv version, February 2026. Section Six, Conjecture Six dot Five and Equation Six dot Five, printed page twenty. The recurrence and initial values are on printed page two. The root amplitude is defined on printed page nineteen.

## Definitions and assumptions

    The order $k$ ranges over even integers at least two. The limit superior is taken along all positive integer indices $n$.
