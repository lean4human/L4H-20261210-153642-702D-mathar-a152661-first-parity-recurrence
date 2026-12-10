# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mathar's first recurrence for same-parity initial entries of permutations (OEIS A152661)

## Original statement

    For each integer $n\ge 2$, let $a(n)$ be the number of permutations $(p_1,\ldots,p_n)$ of $\{1,\ldots,n\}$ for which $p_1\equiv p_2\pmod 2$.
    
    Does Mathar's first recurrence for OEIS A152661 hold for every integer $n\ge 4$?
    
    $$(3-n)a(n)+2(n-2)a(n-1)+(n-1)(n-2)(n-3)a(n-2)=0.$$

## Source or original work

    R. J. Mathar, The On-Line Encyclopedia of Integer Sequences, A152661, FORMULA, first line beginning “Conjecture”, dated 20 April 2015. The entry was created by Emeric Deutsch on 12 December 2008. See NAME and OFFSET for the permutation count and its domain (archived revision 23).

## Definitions and assumptions

    The sequence starts at $n=2$ (OFFSET 2,2). The recurrence is interpreted in $\mathbb{Z}$, and $n\ge 4$ ensures that all three indices lie in the source domain. Each permutation is counted once. In Lean, a bijection of $\operatorname{Fin}(n)$ represents a permutation of $\{1,\ldots,n\}$ by adding one to each value; the count is extended by zero below index two.
