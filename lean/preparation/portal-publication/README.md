# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The exact three-coherence threshold for the Ramsey moment ratio R₃

## Original statement

    Table I gives $179/96$ as an analytic upper bound and $1.77$ as a numerical estimate for the Ramsey moment-ratio threshold that certifies four-level coherence. What is the exact maximum of $R_3$ over all finite systems with a commensurate spectrum, all rank-one projective measurement vectors, and all states admitting a mixture of pure states supported on at most three eigenbasis vectors?
    
    After normalizing the energy scale, write the energies as $n_j\in\mathbb{Z}$. Let $\chi$ be the measurement vector, $\psi^{(\ell)}$ the pure components, and $w_\ell$ their weights. The interference signal and its moments are
    
    $$
    \begin{aligned}
    p(t)&=\sum_{\ell=1}^{L}w_\ell\left|\sum_{j=1}^{d}\overline{\chi_j}\,e^{-i n_j t}\psi^{(\ell)}_j\right|^2,\\
    M_q(p)&=\frac{1}{2\pi}\int_0^{2\pi} p(t)^q\,dt,\qquad
    R_3(p)=\frac{M_3(p)}{M_1(p)^2}.
    \end{aligned}
    $$
    
    Among these signals with $M_1(p)>0$, prove that $R_3(p)$ attains its maximum at the value $N(\alpha)/D(\alpha)$ for some real $\alpha$ with $6169/5000<\alpha<12339/10000$ and $P(\alpha)=0$, where
    
    $$
    \begin{aligned}
    N(r)&=r^6+30r^4+90r^2+20,\\
    D(r)&=(r+2)^2(r^2+2)^2,\\
    P(r)&=r^7-13r^6+6r^5-60r^4+30r^3-30r^2+140r-20.
    \end{aligned}
    $$

## Source or original work

    Benjamin Dive, Nikolaos Koukoulekidis, Stefanos Mousafeiris, and Florian Mintert. Characterisation of multi-level quantum coherence without ideal measurements. Physical Review Research 2, 013220 (2020). DOI 10.1103/PhysRevResearch.2.013220. arXiv:1901.08599v3. §II, Table I, row k = 3 (printed and PDF p. 3). Section II, Eqs. (1)–(3) (p. 2), defines the spectrum, moments and ratio. Section III, Table II (p. 4), reports the numerical value. Appendix C (pp. 10–12) gives the analytic upper bound.

## Definitions and assumptions

    The dimension $d$ and the number $L$ of mixture components range over positive integers. The labels $n_j$ may repeat. The vectors $\chi,\psi^{(\ell)}\in\mathbb{C}^d$ have norm one, and each $\psi^{(\ell)}$ has at most three nonzero coordinates in the chosen energy eigenbasis. The real weights satisfy $w_\ell\ge0$ and $\sum_\ell w_\ell=1$. The ratio is taken for $M_1(p)>0$.
