# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Existence of the Quenched Lyapunov Limit for Catalan-Averaged Octonion Products (Smith 7.1)

## Original statement

    For every Borel probability law $\mu$ on the unit sphere $S^7$ in the real octonions, does there exist a finite real number $\lambda(\mu)$, depending only on $\mu$, such that the decay rates defined below converge to it along all positive integers $N$ for almost every path?
    
    $$
    \lim_{N\to\infty} L_N(x)=\lambda(\mu)
    \qquad (\mathbf P_\mu\text{-a.s.}).
    $$

## Source or original work

    Terence R. Smith poses the existence question in Open Problem 7.1. Under the hypotheses of Theorem 5.3, equation (33) gives an almost-sure liminf lower bound. Table 3 gives numerical evidence for the limit. Its finite-length Fano means are conditioned on nonzero averages. [Open Problem 7.1](https://arxiv.org/html/2611.38059v1#S7.Thmtheorem1)

## Definitions and assumptions

    On the infinite path space with product law $\mathbf P_\mu=\mu^{\otimes\mathbb N_{>0}}$, the coordinates of $x=(x_1,x_2,\ldots)$ are independent unit octonions of common law $\mu$. The sample of length $N$ is the first $N$ coordinates of that same path.
    
    Use the Euclidean norm in the orthonormal basis $e_0=1,e_1,\ldots,e_7$. Each imaginary basis element squares to $-1$. For the oriented Fano lines $(1,2,4),(2,3,5),(3,4,6),(4,5,7),(5,6,1),(6,7,2),(7,1,3)$ and their cyclic rotations, $e_i e_j=e_k$ for the indicated triple $(i,j,k)$. Reversing the order of distinct imaginary basis factors changes the sign. Extend the multiplication by real bilinearity.
    
    For $N\geq 1$, let $\mathcal B_N$ be the set of rooted, ordered full binary trees with $N$ leaves. Place the factors at the leaves from left to right. At each internal node multiply the two subtree values in left-to-right order. Give every tree equal weight.
    
    $$
    C_{N-1}=\frac{1}{N}\binom{2N-2}{N-1},\qquad
    \mathcal A_N(x_1,\ldots,x_N)=\frac{1}{C_{N-1}}
      \sum_{T\in\mathcal B_N}\operatorname{prod}_T(x_1,\ldots,x_N).
    $$
    
    For a zero average, use the continuous extension $\log 0=-\infty$ in the extended reals. The rate then has value $+\infty$. Convergence is in the extended-real topology with a finite limit. Open Problem 7.1 leaves the zero-value convention and the limit codomain implicit. The finite real limit is the reading suggested by the exponents in Section 6.
    
    $$
    L_N(x)=
    \begin{cases}
    -\dfrac{1}{N}\log\|\mathcal A_N(x_1,\ldots,x_N)\|_2,
        & \|\mathcal A_N(x_1,\ldots,x_N)\|_2>0, \\
    +\infty, & \mathcal A_N(x_1,\ldots,x_N)=0.
    \end{cases}
    $$
