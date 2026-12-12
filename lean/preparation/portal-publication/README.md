# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Standard Gaussian limit for every localized quantum Bernoulli noise walk

## Original statement

    For every fixed unit coin vector $\varphi$, prove the conjecture that the position $X_n$ divided by $\sqrt n$ converges in distribution to the standard Gaussian law $\gamma=\mathcal N(0,1)$, as for the classical simple symmetric random walk. Equivalently, let $\delta_a$ be the unit point mass at $a$, and for $n\ge1$ put
    $$
     \mu_n^\varphi=\sum_{x=-n}^{n}\|\Phi_n(x)\|^2\,\delta_{x/\sqrt n}.
    $$
    Prove that every bounded continuous function $f\colon\mathbb R\to\mathbb R$ satisfies
    $$
     \lim_{n\to\infty}\int_{\mathbb R} f(y)\,d\mu_n^\varphi(y)
     =\int_{\mathbb R} f(y)\,d\gamma(y).
    $$

## Source or original work

    Caishi Wang, Ce Wang, Yuling Tang and Suling Ren. Quantum Walk in Terms of Quantum Bernoulli Noise and Quantum Central Limit Theorem for Quantum Bernoulli Noise. Advances in Mathematical Physics, 2018, article 2507265. Section Six, Conclusion Remarks, printed page eight, paragraph beginning “As shown in Theorem Twenty-One”.

## Definitions and assumptions

    Consider the quantum Bernoulli noise walk on the integer line. Its coin space in the paper is the complex Hilbert space $h$ of square-integrable Bernoulli functionals. Write $\Gamma=\{\sigma\subseteq\mathbb N : \sigma\text{ is finite}\}$, where $\mathbb N=\{0,1,2,\ldots\}$. The orthonormal basis $(Z_\sigma)_{\sigma\in\Gamma}$ identifies $h$ isometrically with $H=\ell^2(\Gamma;\mathbb C)$. The position-and-coin state space is $\ell^2(\mathbb Z;H)$.
    
    For each $k\in\mathbb N$, creation adds $k$ to a basis index if it is absent, and annihilation removes $k$ if it is present. Each operator gives zero in the other case. Their sum is the coordinate flip $T_k$, given by $(T_k v)(\sigma)=v(\sigma\mathbin{\triangle}\{k\})$, where $\triangle$ denotes symmetric difference. With $I$ the identity on $H$, set
    $$
     R_k=\tfrac12(T_k+I),\qquad L_k=\tfrac12(T_k-I).
    $$
    
    Fix any $\varphi\in H$ with $\|\varphi\|=1$. Take the initial state localized at the origin, with $\Phi_0(0)=\varphi$ and $\Phi_0(x)=0$ for $x\ne0$. For $n\ge0$ and $x\in\mathbb Z$, evolve by
    $$
     \Phi_{n+1}(x)=R_n\Phi_n(x-1)+L_n\Phi_n(x+1).
    $$
    The position $X_n$ has probabilities $\Pr(X_n=x)=\|\Phi_n(x)\|^2$. The initial coin vector ranges over the entire unit sphere of $H$, including vectors with infinitely many nonzero coefficients.
