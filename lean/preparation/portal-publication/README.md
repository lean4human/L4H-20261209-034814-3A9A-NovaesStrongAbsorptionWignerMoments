# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Novaes’s strong-absorption Wigner time-delay moments (Eq. 55)

## Original statement

    Let $Q(\gamma)$ be the absorbing time-delay matrix for a perfectly coupled chaotic cavity with $M$ channels and broken time-reversal symmetry, in dwell-time units. Write $\gamma=\tau_d/\tau_a$ for the absorption strength. For every pair of positive integers $M,n$, prove or disprove the expansion as $\gamma\to+\infty$.
    
    $$
    M^{-n}\,\mathbb{E}_\gamma[(\operatorname{Tr}Q(\gamma))^n]
    =\frac{1}{\gamma^n}-\frac{n}{\gamma^{n+1}}
    +\frac{n\bigl[(n+1)M^2+(n-1)\bigr]}{2M^2\gamma^{n+2}}
    +O(\gamma^{-n-3}).
    $$
    
    The left-hand side is $\mathbb{E}_\gamma[\tau_W^n]$ with $\tau_W=\operatorname{Tr}Q/M$. Equation (54) concerns the separate observable $M^{-1}\mathbb{E}_\gamma[\operatorname{Tr}(Q^n)]$.

## Source or original work

    Marcel Novaes, Time delay statistics for chaotic cavities with absorption, arXiv:2305.18235v1 (25 May 2023), §5, p. 7, Eq. (55). The author conjectures this expansion for every positive integer order.

## Definitions and assumptions

    Use the finite-channel unitary random-matrix law ($\beta=2$) for uniform absorption and perfect coupling. In dwell-time units $\tau_d=1$, Novaes defines $Q=(I_M-R)/\gamma$, where $R$ is the reflection matrix at the absorption-shifted energy. The proper delay times are its eigenvalues $q_i=(\gamma+x_i)^{-1}$. In Grabsch's joint law, $x_i\ge 0$ are shifted inverse delay rates and $0\le y_j\le\gamma$ are auxiliary variables. Their density with respect to Lebesgue measure is proportional to
    
    $$
    e^{-M(\sum_i x_i+\sum_j y_j)}\Delta(x)^2\Delta(y)^2
    \prod_{i,j=1}^{M}(\gamma+x_i-y_j).
    $$
    
    Here $\Delta(x)=\prod_{i<j}(x_j-x_i)$, with the same convention for $y$. The density is zero outside the stated domain and is normalized to total mass one. The expectation $\mathbb{E}_\gamma$ uses this law. The remainder means that for each fixed $M,n$ there are constants $C$ and $\gamma_0>0$ bounding the absolute error by $C/\gamma^{n+3}$ for every $\gamma\ge\gamma_0$.
