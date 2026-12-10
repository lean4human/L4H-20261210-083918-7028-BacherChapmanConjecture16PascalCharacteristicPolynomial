# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bacher–Chapman Conjecture 1.6 on characteristic polynomials of symmetric Pascal matrices

## Original statement

    Let $P_n=(\binom{i+j}{i})_{0\le i,j<n}$ be the symmetric Pascal matrix and let $\chi_n(t)=\det(tI_n-P_n)$. Is it true that for every integer $k\ge0$ there exists a monic polynomial $c_k(t)\in\mathbb Z[t]$ of degree $4k$ satisfying $c_k(t)=t^{4k}c_k(t^{-1})$ and the following property?
    
    For every prime $p$ and every power $q=p^e$ with $e\ge1$ and $2k\le q$, the same $c_k$ satisfies
    $$
    \overline{\chi}_{q+k}(t)=
    (t^2+t+1)^{(q-\epsilon(q))/3-k}
    (t-1)^{(q+2\epsilon(q))/3-k}\overline{c}_k(t)
    \quad\text{in }\mathbb F_p(t).
    $$
    Here $\epsilon(q)$ is the unique element of $\{-1,0,1\}$ congruent to $q$ modulo $3$, and the bars denote coefficient reduction modulo $p$.

## Source or original work

    Roland Bacher and Robin Chapman, Symmetric Pascal matrices modulo p, arXiv:math/0212144v2 (31 January 2003). §1, Conjecture 1.6, printed p. 4.

## Definitions and assumptions

    The exponents in the displayed identity are integers and may be negative. The equality uses the rational function field $\mathbb F_p(t)$, with polynomials embedded by the usual inclusion. The reciprocal identity for $c_k$ is the equality with its coefficient reversal in degree $4k$.
