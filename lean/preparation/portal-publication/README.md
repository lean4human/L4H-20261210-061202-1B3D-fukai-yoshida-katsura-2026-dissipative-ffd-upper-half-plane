# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fukai–Yoshida–Katsura upper half-plane question for dissipative independence polynomials

## Original statement

    Let $G$ be a finite simple graph with real vertex couplings $b_j$. For $U\subseteq V(G)$, define the weighted independence polynomial of the induced subgraph by
    $$
    P_{G[U]}(x)=\sum_{\substack{S\subseteq U\\S\text{ independent in }G}}(-x)^{|S|}\prod_{j\in S}b_j^2 .
    $$
    Write $P_G=P_{G[V(G)]}$ and $G\setminus K_s=G[V(G)\setminus K_s]$. For a simplicial clique $K_s$ and a dissipation rate $\gamma>0$, put
    $$
    \widetilde P_G^+(u)=P_G(u^2)+i\gamma u\,P_{G\setminus K_s}(u^2).
    $$
    Suppose $G$ is claw-free and even-hole-free and the two polynomials $P_G$ and $P_{G\setminus K_s}$ have no common complex zero. Must every $u\in\mathbb C$ satisfying $\widetilde P_G^+(u)=0$ lie in the open upper half-plane $\operatorname{Im}u>0$?

## Source or original work

    Kohei Fukai, Hironobu Yoshida and Hosho Katsura, Dissipative free fermions in disguise, arXiv:2603.22163v1 (23 March 2026). DOI 10.48550/arXiv.2603.22163. Printed and PDF p. 4, the paragraph after Eq. (17) beginning “Both”, with the plus polynomial in Eq. (16). Eq. (7) and the simplicial-clique condition are on p. 3. The exclusion of common roots follows Eq. (26) on p. 7.

## Definitions and assumptions

    The graph can have any finite vertex set. Claw-free means that there is no induced $K_{1,3}$. An even hole is an induced cycle of even length at least four. Simpliciality means $K_s$ is a clique and $N_G[j]\setminus K_s$ is a clique for every $j\in K_s$, with $N_G[j]$ the closed neighborhood. The real couplings, clique and positive rate are arbitrary subject to the stated hypotheses. The common-zero exclusion ranges over all $x\in\mathbb C$.
