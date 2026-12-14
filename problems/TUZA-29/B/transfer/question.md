# Preserving old rank and removing matched spokes

TUZA-29 ordinary mathematical targets, December 14. No proof of the open target is claimed.

Let F be a finite simple old graph, h=ν(F), S any set of old vertices, x new, J=F[S]. For a matching M of J put R=F−M and U=S−V(M). Write F+xU for adjoining x with neighborhood U.

Choose M of largest cardinality among matchings that can be avoided by some maximum of F, with the empty matching available. Then ν(R)=h and **every edge of F[U] is compulsory in R**, meaning each belongs to the support of every maximum R packing. Otherwise append this edge to M.

Write m=|M|, k=ν(F+xS), j=k−h−m≥0. Appending x to the matching M outside an R packing gives this last inequality. We have

    ν(R+xU)≤h+j,         ν(R−B)≤h−|B|+j

for every matching B in F[U], by appending M, or M and B, through x. The latter rank is also ≥h−|B|. In particular for j=0 all these losses are exact.

**Sufficient transfer.** If τ(F+xU)≤2(h+j) for one such M, buying the other 2m spokes proves Tuza. This permits changing the old cover arbitrarily, and allows the full increase over h+m in packing the whole graph. In a strict edge-minimum we must therefore have τ(F+xU)≥2(h+j)+1 for every such choice. For any optimum C of F this requires vc(F[U]−C) ≥ 2h−τ(F)+2j+1. The price mismatch between R and F is τ(F)−τ(R), which can be as large as m.

**Proposed stronger transfer.** Consider F,M,U with M a matching of F, U disjoint from its endpoints, ν(F−M)=ν(F)=h, and every edge of F[U] compulsory in R=F−M. Must τ(F+xU)≤2h? There is no global maximality of M here. It would suffice even to prove the weaker bound with h replaced by ν(R+xU). For the latter variant the difficult case is positive gain on bringing back M in the presence of x, even though M does not increase rank before adjoining x. Neither variant is known. The sufficient transfer and stronger transfer are distinct.

## An important quantifier

If instead M is inclusion-minimal among exact matchings with m+ν(F−M)=k, there need not be equality ν(F)=ν(F−M). In that setting put h'=ν(R). Each f in M has ν(R+f)=h' since a rank gain would allow dropping f. This individual condition cannot replace the simultaneous one in the stronger transfer.

For instance take R to be a triangle abc with three pendants bA,cB,aC, and M={aA,bB,cC}. Each single addition gives one more triangle sharing a side of abc, without raising rank. All three together pack the three new pages and need three purchases against h'=1. With S the six vertices, adding x gives k=4. Packing M through x alongside abc attains four, and the six old vertices have odd degree in the fifteen-edge graph so at most twelve edges can be packed. Every nonempty subset L of M gives ν(R+L)=|L|, so M is indeed inclusion-minimal exact. The example from the TightPivot investigation does not refute either target with the simultaneous rank premise.

## A rank constraint on the missing edges

If ν(F)=ν(R)=h, let T be any collection of edge-disjoint old triangles each using a member of M. They use distinct such members and avoid all edges in F[U]. Let D consist of their other two sides each. Then

    ν(R−D) ≤ h−|T|,     ν(R−D−B) ≤ h−max(|T|, |B|−j)

by appending T in F, or by the inequality for matching B above. The first inequality need not be an equality since D has two sides per triangle. Thus no assumed additivity of the two losses is valid. An induction allowing 2(h−|T|) purchases outside D can afford all the legs D exactly, but it must still account for all other pages and the active obligations.
