# A three-unit jump for a family of triples

Let ν count the maximum number of triples that are pairwise disjoint in their pairs, and let τ be the minimum number of pairs hitting the triples. On the points 0 through 9, take H to be the union of the orbits of

    012  014  017  019  024  025  036  049

under the cycle (0 1 2 3 4 5 6 7 8) fixing 9. There are 66 triples. The orbit of 036 has length three and the others have length nine.

**Claim.** ν(H) = 13 and τ(H) = 20. Every subfamily J of H with ν(J) ≤ 12 satisfies τ(J) ≤ 17.

Thus the proposed general principle that one can lower the packing number by one at cost at most two fails. H has slack six in τ ≤ 2ν. This example leaves open the question with the hypothesis τ(H) = 2ν(H), as well as the original graph conjecture.

## Finite proof

In a packing, every point is incident to an even number of used pairs, at most eight. There are at most forty used pairs, hence at most thirteen triples. The certificate includes a packing attaining that bound. The internal pairs of a partition into two sets of five give a cover of size twenty. The checker excludes a cover of size nineteen by branching on the three sides of one uncovered triple. It prunes a branch if the sum of the largest remaining pair degrees up to the budget is too small to cover the remaining triples.

The [certificate](10725.cert) begins with the lexicographically ordered triples of H, then two counts. It supplies 3,183 packings as lists of thirteen zero-based indices into this ordering. It also supplies 288,362 sets of at most seventeen pairs as decimal integers with bits indexed from zero by lexicographic pairs. The [standalone checker](rotate.cpp) verifies that each listed packing has no pair repeated and checks the size of each supplied set of pairs. For such a set S let C(S) be the triples of H missed by S. A subfamily J disjoint from C(S) has cost at most seventeen.

By rotating J we may assume that its omission pattern on the nine translates of 014 is minimal among cyclic shifts of the pattern. Relabeling preserves both parameters. The checker confirms that the cycle acts on H and examines all 512 patterns, keeping the 60 minimal ones.

For each retained pattern, the checker branches on undecided triples, always trying both inclusion and omission. Write I for the triples already included and O for the triples already omitted. A leaf is accepted only by one of two direct checks.

* A supplied packing P lies in I. Then ν(J) ≥ 13 for all completions.
* For a supplied set S, the entire set C(S) lies in O. Then τ(J) ≤ 17 for all completions.

The choice of branching variable and the lists used to find witnesses affect running time. No assertion that either witness list is exhaustive is needed. A failure to find a witness for a maximal branch fails verification. Each split reduces the number of undecided triples by one. Induction and the symmetry step prove the claim.

## Replay

From this directory, run the following. The checker needs C++17 with unsigned 128-bit integers.

    mkdir -p trial
    c++ -O3 -std=c++17 rotate.cpp -o trial/check
    ./trial/check <10725.cert

The checker is sufficient for the proof. The optional [generator](orbit.cpp) uses the exploratory code in B/critical/drop.cpp. To regenerate outside the proof files while retaining the original certificate, run from this directory.

    mkdir -p trial
    c++ -O3 -std=c++17 orbit.cpp -o trial/generate
    (cd trial && ./generate 4 014 <../sample.txt && cmp 10725.cert ../10725.cert)

The initial unrestricted search stopped at its 180-second time limit without a conclusion. The separate search using cyclic symmetry completed.

## Earlier candidate

The 73-triple family in B/critical/ten.cert does admit the proposed rank drop. The separate [Python check](check_subfamily.py) gives a 57-triple subfamily with ν = 12 and τ = 18 and verifies the larger parameters ν = 13 and τ = 20. To exclude thirteen triples, it uses the fact that the six unused pairs in such a packing have ten odd degrees. One degree must be three and the others one, so all leaves consist of a claw and a matching on the other six points. For each such leave the script exhausts exact decompositions of the remaining pairs by branching on an uncovered pair.

    python3 check_subfamily.py

## Sharpness and criticality

The maximum cost at rank at most twelve is **exactly seventeen**. Keep every triple avoiding 9 and every triple containing 9 together with at least one of 0 and 1. This leaves 55 triples. A packing uses at most two triples through 9 since each must consume 09 or 19. Thirteen triples in total would require at least one through 9. With one, the other twelve consume all 36 pairs on the first nine points. With two, the other eleven leave just three pairs there, of even degree everywhere. These form a triangle and cannot include both disjoint base pairs needed by the two triples through 9. Thus the rank is at most twelve. A packing of size twelve is

    027 038 049 056 128 136 147 159 246 357 458 678

The ancillary [check](sharp.py) verifies this witness, excludes cost sixteen by branching on uncovered triples and produces a cover of size seventeen. It checks the eight generating triples against the certificate and supplies a cost-nineteen cover after deletion of each generator. By symmetry every deletion lowers the cost to nineteen. In addition any two prescribed pairs are avoided by some maximum packing. Indeed removing all triples using either pair leaves cost at least eighteen, hence rank thirteen by the claim. Every prescribed triple also has all three of its pairs in a common optimal cover by choosing the five-plus-five partition suitably.

    python3 sharp.py
