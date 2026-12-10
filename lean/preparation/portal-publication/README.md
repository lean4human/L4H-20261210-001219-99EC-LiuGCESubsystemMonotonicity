# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Subsystem monotonicity of generalized concentratable entanglement (Liu et al., Conjecture 6.1)

## Original statement

    Determine whether, for every $n$-qubit pure state $|\psi\rangle$, every real $K>1$, and every pair of nonempty subsystems $s'\subseteq s\subseteq S$, one has
    
    $$\mathcal{C}^{(K)}_\psi(s')\le \mathcal{C}^{(K)}_\psi(s).$$

## Source or original work

    Xiaoyu Liu, Johannes Knörzer, Zherui Jerry Wang and Jordi Tura. Generalized Concentratable Entanglement via Parallelized Permutation Tests. arXiv:2406.18517v1 (26 June 2024). p. 4, Properties of GCE, Conjecture 6, item (1). Definition 1 and Eq. (1) are on p. 1. Appendix B.2(b), p. 22, Eq. (B19) gives the one-qubit extension form.

## Definitions and assumptions

    Let $S=\{1,\ldots,n\}$ label the qubits of an arbitrary normalized pure state $|\psi\rangle\in(\mathbb{C}^2)^{\otimes n}$, and let $K>1$ be real. For $\alpha\subseteq S$, let $\rho_\alpha$ be the reduction of $|\psi\rangle\!\langle\psi|$ obtained by tracing out $S\setminus\alpha$. The power $\rho_\alpha^K$ is defined spectrally. Use $\operatorname{Tr}(\rho_\varnothing^K)=1$. For a nonempty subsystem $s\subseteq S$, define
    
    $$\mathcal{C}^{(K)}_{\psi}(s)=\frac{1}{K-1}\left(1-\frac{1}{2^{|s|}}\sum_{\alpha\subseteq s}\operatorname{Tr}(\rho_\alpha^K)\right).$$
    
    The same formula extends the definition to $s=\varnothing$ with $\mathcal{C}^{(K)}_\psi(\varnothing)=0$. This allows the empty subsystem in the Lean formulation because $\mathcal{C}^{(K)}_\psi(s)\ge 0$ for every subsystem.
