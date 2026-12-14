# Two pieces and shared resources

Let P,Q be disjoint sets of triples, H their union, S their common pair shadow. For A ⊆ S write P−A for deletion of rows hit by A, f_P(A)=|A|+τ(P−A)−τP and δ_P(A)=2ν(P−A)−τ(P−A). Then

    2νH−τH = max_A [f_P(A)+δ_P(A)+f_Q(S∖A)+δ_Q(S∖A)]
            − min_B [|S∖B|+f_P(B)+f_Q(B)].

In fact the left optimization equals 2νH+|S|−τP−τQ, because allocating each shared resource exclusively to one packing gives the full rank on maximizing. The right equals τH+|S|−τP−τQ, because each shared resource used in an optimum cover may be bought first, leaving two problems with no shared resource needed in their respective covers. All comparisons are reversible by assembling the two solutions.

For each family P, f_P(A) equals min_C (|C|−τP+|A∖C|) over pair covers C of P. Hence the second term equals min_{C,D} (|C|+|D|−τP−τQ+|S∖(C∩D)|), with C,D covers of P,Q. Dropping the two δ terms from the first gives the analogous max partition before min_{C,D}, where for each partition the cost is |C|+|D|−τP−τQ+|A∖C|+|(S∖A)∖D|. Reversing max and min recovers the second term. Accordingly the desired inequality tests whether the piece deficits can pay the cost of reversing those optimizations. This identity alone doesn't bound that cost.
