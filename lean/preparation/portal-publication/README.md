# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is every stochastic qutrit channel unital?

## Original statement

    Let $\Phi\colon M_3(\mathbb C)\to M_3(\mathbb C)$ be a completely positive, trace-preserving complex-linear map. Suppose that $J(\Phi)v=\lambda v$ for some real $0<\lambda\le 1$, where $J(\Phi)$ is the normalized Choi state and $v=\operatorname{col}(I_3)$. Must $\Phi(I_3)=I_3$ hold for every such $\Phi$?

## Source or original work

    Matthew A. Graydon, Joshua Skanes-Norman, and Joel J. Wallman, Designing Stochastic Channels, arXiv:2201.07156v1 (2022). Section II, p. 2 (printed and PDF), final paragraph after Eq. (17). Equations (2) and (11) on the same page define the normalized Choi state and the stochastic condition.

## Definitions and assumptions

    Complete positivity means that $\Phi\otimes\mathrm{id}_{M_n(\mathbb C)}$ preserves positive semidefiniteness for every finite auxiliary matrix algebra. Trace preservation means $\operatorname{Tr}(\Phi(X))=\operatorname{Tr}(X)$ for all $X\in M_3(\mathbb C)$. Here $I_3$ is the identity matrix and $\operatorname{col}$ stacks matrix columns, so $v=\sum_{i=0}^{2}e_i\otimes e_i$ in the standard basis. The normalization is
    $$J(\Phi)=\tfrac{1}{3}(\Phi\otimes\mathrm{id}_{M_3(\mathbb C)})(vv^\dagger).$$
