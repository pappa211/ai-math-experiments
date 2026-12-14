# Independent review of the bounded-center obstruction

I recorded [the initial tests](preproof.md) before opening [the proposed proof](../PartialPivot/bounded.md) or its dependencies. Verdict on the version with coefficient 217/100, 14 December 2026 — **valid**. I found no substantive gap. The very same construction yields 21/8, and for any fixed bound on the number of prescribed vertices it approaches the sharp coefficient 3. Proofs of both improvements follow the audit.

## Quantifiers and scope

For each prime q ≥ 401 one graph F works for every nonempty X of size at most floor(q/100). Each vertex of F is in a triangle. For a fixed X there is a single G_X for every allowed nonempty packing, with all the advertised additional properties. A packing meeting X triangle by triangle is determined inside F because X gains no neighbors and F is induced. All subsets of X are therefore covered by the same extension for X. The auxiliary choice of exposed edges can depend on the packing. The extension is chosen for the entire finite list of deletion sets at once.

This rules out a guarantee that some choice of boundedly many vertices in arbitrary partial data always admits a passing packing through those vertices in every extension. Even choosing the packing after seeing the extension does not restore that guarantee. It does not address whether a choice of vertices after seeing the *entire* graph can always pass. Nor does it impose the structural hypotheses of a hypothetical minimal Tuza counterexample. The padded examples themselves satisfy Tuza. The phrase “arbitrary additional induced data as in the graph F here” is best read as knowing all of this particular F. Only one obstructive F is asserted per q.

## Detailed checks

- **Geometry, lines 17–31.** Each norm-one direction has exactly two norm-one representatives. The determinant obstruction excludes a four-clique. The character calculation for a binary form counts norm-one vectors with either sign, and scaling handles every nonzero right side. In dimension three the lower and upper bounds are (q−2)(q−1) and (q−2)(q+1)+4q ≤ q²+3q, since at most two exceptional slices cost at most 2q each. Dividing by two gives vertex degree bounds. The binary count on the complement of each edge gives d=(q−1)/2 common neighbors. In particular every vertex and edge is supported. The full projective orthogonality matrix has diagonal entries on isotropic points when needed, and T²=q Id+J. The restricted points have no loops. Centering indicators gives the stated upper estimate and also its lower counterpart.
- **Exposure, lines 35–55.** The three packing types use respectively two, two and zero spokes. When z and l are exterior and zl is packed, each such l consumes a different packed spoke from z to X. For each w outside the span, the three independent orthogonality constraints leave one projective direction. These counts give degree at least d−3h. A second frozen center on zl belongs to span(v,z) and is perpendicular to z, hence equals v. For a putative triangle zlu in H, the center of lu belongs to span(v,z) and has nonzero v coefficient, forcing u perpendicular to v and giving a forbidden four-clique. Therefore D=B∖H covers F−X and contains the packed exterior edges. With S removed, any exposed unpaid rim in a one-center triangle forces the original center and a missing spoke. All remaining triangles with at least two centers have a surviving internal edge.
- **Restoration, lines 59–80.** For p_v>0 a cover of size at most 3p_v/5 leaves at least 2p_v/5 uncovered vertices of P_v, with all their exposed neighbors in the cover. Dividing the incidence bound by q times their number gives an upper bound at most .3(1+3/q)+√(1.5/q)<.37. The lower bound is at least .47−1/(2q) ≥ .46875. The case p_v=0 is automatic. A purchased exterior edge of H is charged at only one center. Each unbought internal edge forces at least d−h pages, each purchased spoke serving at most h such pages. Thus U ≤ hY/(d−h) ≤ Y/40. The additional cost is |E_X|−U+Y+Z ≥ |E_X|+(39/40)(Y+Z). Subtracting the residual upper bound and adding the packed exterior cost yields 2.17(r+s)+3t. This covers in particular r=s=0 and the singleton eligibility checks.
- **Simultaneity.** In [the exact formula](../../proof/PartialPivot/core.md) the exhibited D is an admissible witness for each S. The maximizing D_i used for the actual construction may differ from those witnesses. If the same S arises from different decompositions, every witness still bounds the same maximum from below. The construction attaches paths only to exterior edges and disjoint marks. No triangle outside F can use an edge incident with X. The replacement costs and residual estimates therefore apply with the indicated quantifiers.
- **Connectedness, lines 84–86.** Applying the centered indicator estimate to one smallest component of a disconnected link gives average degree at most (q+3)/4+√q < d. In dimension four the analogous row intersection has q+1 points and the squared multiplier off constants is q². The slice bound (q−2)(q²+3q)+4q² ≤ q³+5q² gives a smallest-component average at most (q²+5q)/4+q < (q−2)(q−1)/2. Thus F and all links are connected, which connects all edges via successive triangles and hence all triangles by shared edges. At least one vertex survives deleting X, with a nonempty link of minimum degree at least d−h there. Hence F−X has a triangle and every group has a labelled mark. There are multiple distinct singleton deletion sets. All unlabelled marks therefore connect to a labelled mark of another group, and every path of consecutive triples connects its two marks. A clique using a fresh path vertex lies inside that path square, of clique number three.
- **Padding, line 88.** In each tripartite attachment with sizes m,m,m+1, omit the old endpoint in the largest part and pack m² triangles by cyclic addition on the balanced remainder. These triangles use only fresh edges, even when the shared edge survives. Thus every cover pays at least m² per attachment independently of old purchases and deletions. The m² small-to-small edges attain that bound. All attachment edges have at least m pages. Each attachment connects to existing triangles at its old edge, and changing one vertex at a time connects its own triangles. Gluing along an edge preserves exclusion of four-cliques. If a≥1 attachments are used and m² exceeds the number of old edges, τ ≤ am²+m² ≤ 2am² ≤ 2ν. No attachment changes a frozen neighborhood.

## Uniform improvement to 21/8

Write N=q²+q+1. Suppose a cover C of H_v has size at most 5p_v/6, with p_v>0. Then I=P_v∖C is nonempty, independent in H_v, and |C|≤5|I|. Each z in I has at most 2h neighbors in I in the full link. Indeed, none can survive the selection from z, and the first discard rule never applies inside I. The other two rules discard at most h each. Centering the indicator of I gives

    (q+1)|I|/N − √q ≤ 2e_link(I)/|I| ≤ 2h.

Consequently |I|/N ≤ (√q+2h)/(q+1) ≤ .07, so |C|/N ≤ .35. Using the same incidence estimate between I and C now gives

    .46875 ≤ (d−3h)/q ≤ (1+1/q)|C|/N + √(5/q) < .463,

a contradiction. Therefore vc(H_v) ≥ 5p_v/6. The restoration cost bound gives a decrease at least

    [1+(39/40)(5/3)](r+s)+3t = (21/8)(r+s)+3t ≥ (21/8)|P|.

## Sharp asymptotic for prescribed bounded sets

For every fixed positive integer b and every ε>0, for **every sufficiently large prime q**, the same F works for all nonempty X of size at most b. For each such X the same single extension G_X satisfies all the properties above and has decrease at least (3−ε)|P| for every allowed packing P.

In fact set δ=min(ε,1)/4 and take

    q ≥ max{401, 100b, (16+24b)/δ, 64/δ³}.

If |C|≤(1−δ)p_v with p_v>0, the original disjoint-set estimate gives

    d−3h ≤ (1−δ)(q+3)/2 + √(q/δ).

But δq/2 > 2+3b+√(q/δ), since each of the two terms 2+3b and √(q/δ) is at most δq/8. This contradicts the preceding inequality. Thus vc(H_v) ≥ (1−δ)p_v. Also U ≤ [h/(d−h)]Y ≤ (3b/q)Y ≤ δY. The same count now yields

    τ(G_X)−τ(G_X−S) ≥ [1+2(1−δ)²](r+s)+3t ≥ (3−ε)|P|.

The coefficient 3 is a universal upper bound since buying all 3|P| deleted edges extends any residual cover. This is sharpness of the limiting constant under the stated order of quantifiers.
