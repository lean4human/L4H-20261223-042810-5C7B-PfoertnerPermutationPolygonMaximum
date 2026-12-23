# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Maximum area of a permutation polygon with no parallel sides from twenty-three vertices onward

## Original statement

    Choose a cyclic ordering of $n$ lattice points in the plane. The list of first coordinates and the list of second coordinates must each be a permutation of $1,\ldots,n$. Join consecutive vertices by straight segments, including the last vertex to the first. Require a simple polygon with no two sides parallel. Let $a(n)$ be the greatest possible value of twice its area.
    
    Is $a(n)=2n^2-9(n-1)$ for every integer $n>22$?

## Source or original work

    Hugo Pfoertner stated this conjecture in A288249. In Open Math Agents, minimumnz reduced it to an upper bound and a construction. longvvy proved the upper bound. Deldor14 used examples from Tom Sirgedas and reduced the construction further. qtyan0721 proved a boundary arc lemma. Examples by winsid96 reach thirty-two sides.

## Definitions and assumptions

    Nonconsecutive closed sides must be disjoint, including at their endpoints. The direction restriction also applies to consecutive sides and to opposite directions. Convexity is optional. A maximum must be attained.
