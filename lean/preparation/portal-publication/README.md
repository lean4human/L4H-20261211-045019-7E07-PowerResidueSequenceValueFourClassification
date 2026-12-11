# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Indices with value four in OEIS A374911

## Original statement

    Let $a\colon\mathbb{N}\to\mathbb{N}$ be the sequence in OEIS A374911 with $a(0)=1$ and
    
    $$a(n)=a(2^n\bmod n)+a(3^n\bmod n)\qquad(n\ge 1).$$
    
    Are $3$ and $9$ exactly the indices at which the sequence takes the value $4$? That is, does the classification
    
    $$\forall n\in\mathbb{N},\qquad a(n)=4\iff (n=3\lor n=9)$$
    
    hold?

## Source or original work

    Bryle Morga, The On-Line Encyclopedia of Integer Sequences, entry A374911, 2024. See the final question in the comments section.

## Definitions and assumptions

    Here $\mathbb{N}=\{0,1,2,\ldots\}$. For each positive index $n$, $x\bmod n$ is the least nonnegative remainder of $x$ upon division by $n$.
