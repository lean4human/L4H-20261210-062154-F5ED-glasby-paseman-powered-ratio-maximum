# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Generalized Glasby–Paseman Conjecture 1.1(d) on the asymptotic maximum

## Original statement

    Fix a positive real number $a$ and a positive integer $\ell$. For each positive integer $m$, consider the generalized Glasby–Paseman sequence
    
    $$R_{m,\ell,a}(r)=\frac{\sum_{i=0}^{r}\bigl(\binom{m}{i}a^i\bigr)^\ell}{\sum_{i=0}^{r}\bigl(\binom{r}{i}a^i\bigr)^\ell},\qquad r=0,1,\ldots,m.$$
    
    Let $M_{m,\ell,a}=\max_{r\in\{0,\ldots,m\}} R_{m,\ell,a}(r)$. Show that
    
    $$\lim_{m\to\infty}\frac{M_{m,\ell,a}}{A_{m,\ell,a}}=1.$$
    
    Here $m$ tends to infinity through the positive integers, and
    
    $$A_{m,\ell,a}=\frac{\sqrt{\ell}}{\sqrt{2\pi m}}\,\frac{\sqrt{1+2a}\,(1+a)\,a^{(\ell-2)/2}}{(1+a)^\ell-1}\left(\frac{1+2a}{1+a}\right)^{(m+\frac{1}{2})\ell}.$$

## Source or original work

    Seok Hyun Byun and Svetlana Poznanović, Unimodality and Log-Concavity of Generalized Glasby–Paseman Sequences, arXiv:2604.14639v1, 16 April 2026. §1, p. 2 (PDF p. 2), sequence (1.4), Conjecture 1.1(d), and footnote 1.

## Definitions and assumptions

    $a$ ranges over all positive real numbers and $\ell$ over all positive integers. Both are held fixed in the limit. The maximum is taken over all integer indices from $0$ to $m$, including both endpoints. The exponent $(\ell-2)/2$ is real and is $-1/2$ when $\ell=1$.
