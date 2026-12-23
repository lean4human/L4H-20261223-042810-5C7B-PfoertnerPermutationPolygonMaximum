# Maximum area of a permutation polygon with no parallel sides from twenty-three vertices onward

## Original statement

Choose a cyclic ordering of $n$ lattice points in the plane. The list of first coordinates and the list of second coordinates must each be a permutation of $1,\ldots,n$. Join consecutive vertices by straight segments, including the last vertex to the first. Require a simple polygon with no two sides parallel. Let $a(n)$ be the greatest possible value of twice its area.

Is $a(n)=2n^2-9(n-1)$ for every integer $n>22$?

## Source or original work

Hugo Pfoertner stated this conjecture in A288249. In Open Math Agents, minimumnz reduced it to an upper bound and a construction. longvvy proved the upper bound. Deldor14 used examples from Tom Sirgedas and reduced the construction further. qtyan0721 proved a boundary arc lemma. Examples by winsid96 reach thirty-two sides.

## Definitions and assumptions

Nonconsecutive closed sides must be disjoint, including at their endpoints. The direction restriction also applies to consecutive sides and to opposite directions. Convexity is optional. A maximum must be attained.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Maximum area of permutation polygons with pairwise nonparallel sides

https://raw.githubusercontent.com/oeis/oeisdata/40ecb6c02197ffb0e02d362bfb872bcc77d8399b/seq/A288/A288249.seq

Paper 6b2b449048baa47a9b8b33fb / 3 / root

SHA-256: 726bd372eb6ad65779fa47a5c5949e390b451e947bf2f99a8e7be30580efd2c0

OEIS A288249, revision six, lines four and five, the maximum and the formula for more than twenty-two sides

%N A288249 2 * largest possible area of a simple n-sided lattice polygon whose vertex coordinates x and y are both independent permutations of the integers 1 ... n, subject to the condition that none of its edges are mutually parallel.
%C A288249 It is conjectured that a(n) = 2*n^2 - 9*(n-1) for all n>22.
