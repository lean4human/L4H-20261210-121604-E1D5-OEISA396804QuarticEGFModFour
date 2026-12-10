# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    OEIS A396804 conjecture on exponential generating coefficients modulo four

## Original statement

    Prove that the defining equation has a unique zero-constant solution $A(x)\in\mathbb{Q}[[x]]$ and that for every integer $n\ge 1$ the factorial-normalized coefficient $a(n)=n![x^n]A(x)$ is a nonnegative integer satisfying $a(n)\equiv n\pmod 4$. Equivalently, the residues of $a(1),a(2),\ldots$ modulo $4$ repeat the block $1,2,3,0$.

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A396804 (2026). OEIS A396804, COMMENTS, third conjecture: “Conjecture: a(n) == [1,2,3,0] repeating (mod 4) for n >= 1.” OFFSET gives the starting index 1, and FORMULA (1.b) and its introductory sentence specify the exponential generating function and compositional iteration.

## Definitions and assumptions

    Work in the ring $\mathbb{Q}[[x]]$ of formal power series. Write $A^{\circ 0}(x)=x$ and $A^{\circ(k+1)}(x)=A(A^{\circ k}(x))$. The sequence in OEIS A396804 has exponential generating function $A(x)=\sum_{n\ge 1}a(n)x^n/n!$, specified by $A(0)=0$ and $A(x)=x\exp(A^{\circ 4}(x))$.
