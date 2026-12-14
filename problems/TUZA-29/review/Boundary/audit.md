# Independent review of the pair theorem and the bounded-slack example

14 December 2026. TUZA-29. I recorded [my initial argument](first.md) before opening either proof. The line references below are to the reviewed versions.

## Pair theorem

**Pass** for [boundary.md](../../proof/ResidualProgress/boundary.md) (SHA-256 4c3e0f54debd4ba2eb7b4122d1a8865eb0e08f3e021a2b8c8069f0dd548ab310). The proof works for k≥2, including the requested k≥3. It uses the universal pair hypothesis, maximum packing, and closure under graph triangles. It needs no smaller-graph bound or minimum-counterexample assumption. This is a conditional sufficient criterion for the cover bound. It does not establish the cover bound for all graphs.

For any strict counterexample with k≥2 the contrapositive guarantees a maximum and a residual pair of cost exactly two. The lower bound two follows from the surviving packing. If P deletes the other k−2 members, then

    f(P) = τ(G) − 2(k−2) − 2 = τ(G) − 2k + 2 ≥ 3.

Equality follows when τ(G)=2k+1, in particular for an edge-minimal counterexample. The proof gives existence in some maximum. Requiring the pair hypothesis in just one maximum would lose the exchange arguments.

### Checks on the structure and exchanges

1. **Lines 5–19.** Any larger residual packing could be joined to the deleted members, so residual rank is exact. The common-edge or four-vertex classification is valid. Three distinct faces of the four-set supply all six graph edges. Two expensive blocks sharing a side share only that side, unused by both. A triangle exterior to both can demand at most one side in each. It cannot demand both opposite sides ab and cd. Thus at least one block can avoid uv as well as its own demand, and the blocks can furnish edge-disjoint faces.
2. **Lines 21–23.** For a third T the above choice forces every exterior triangle to use a side of T. Two edge-disjoint exterior triangles require different sides of T. A block can avoid all demands by omitting the point it shares with T. For both chosen faces to be forced through uv, the points shared with T must be outside uv, say a and c. If both au,av are demanded, the two triangles use ac and az, with tips u,v in some order. Only one can demand a side in the second block, and that side is incident to uv. The argument with the blocks interchanged also works. In the remaining case ab,cd are required. For azb the four disjoint triangles are azb, acu, uvb, vcd. The case czd is symmetric. All edges used belong to the residual.
3. **Lines 25–29.** The exterior family contains T. A common edge gives a two-purchase residual after changing the first face to use uv. Otherwise closure gives K₃ because T contributes at most one point to each old block. If K₃ shares uv, removing a face through uv leaves two books. If it shares ab, removing a face through uv in K₂ leaves a book based at ab and K₃, paid for by ab and its opposite in K₃. For a shared ua, the packed face uva, the face vcd and T are disjoint because T has no side in either old block. Deleting uva leaves at most two books. This last observation also simplifies the text at line 27. The assertion that u is the extra point is needed only under the stated condition that K₂ and K₃ share an edge. If they do not, T could contain u. No gap results. For k=2 the third-owner argument is vacuous and the two-block avoidance argument alone finishes this branch.
4. **Lines 33–45.** After the previous branch is excluded in every maximum, reorienting disjoint blocks preserves all cheap owners as cheap. A new expensive block would need an edge just freed. Outside triangles avoiding all cheap sides allow an augmentation by orienting each block independently. At one cheap owner any two pages can be exposed together because the demands in each block share a point. If the owner's pages lack a common base, the resulting four-clique can be exposed in full, a contradiction. When a rim page misses the leaves of another group member j, j must become expensive upon the switch. Its new apex is a leaf of the switched owner. The indicated page at j was available before, and every formerly available rim page at j survives. This proves uniqueness. A second missed owner would have incompatible unique tips upon switching j from the original packing.
5. **Lines 49–57.** With a common center, outside triangles using multiple cheap sides are contacts between spokes. The cases b≤2 and b≥4 meet the stated budgets. For b=3 the switches from the same initial packing force a directed cycle and uniqueness among available pages. Any two proposed rim pages can coexist because a block contains at most one leaf from each of three groups. A contact avoiding the chosen target at j uses the other leaf of j, so no block sees both that contact's leaf edge and a leg from the page pointing to j. With the third page demand there are at most two demanded edges in a block, which meet. The claimed augmentation is valid.

### Checks on the partitions

* **Lines 61–71.** Pairwise intersections are unique. With no common point, any point is on at most three members. The incidence equations give precisely the listed possibilities. At b=5 a degree-two point would have to occur with another degree-two point on each of its members, excluding t=3. An outside triangle with a vertex outside V is a page, because only one of its edges could be a cheap side. Paying the marks therefore suffices in addition to covering G[V]. On six points two edges fit within two threes. On seven points any three edges fit within groups of three and four, including a matching with a singleton.
* **Lines 73–75.** For b=5 the unused pairs have degrees 4,2,2,2,2,0,0 and form two triangles meeting at the degree-four point. If all those edges exist, a face on such a triple must be in a block and one of its sides can be paid there. The component argument for five marks works. A six-point tree of maximum degree three has an edge between two nonleaves. Trimming a leaf from a five-point component or grouping components of order at most four also gives the required partition. For a five-cycle the one missing or paid edge can always be kept internal while crossing only two marks.
* **Lines 79–83.** Failure of a balanced split entails three marks forming a connected four-point component or a matching. Some mark omits a point shared with another member, giving two vertex-disjoint marked bases. If their exterior pages could coexist, the second page would survive the first switch while its owner acquires an apex in V, which is impossible. Hence one block sees opposite demanded edges. Its edge between the marked bases can be paid in the block. A four-plus-two split keeps that edge and all marks internal in either configuration.
* **Lines 87–99.** The four listed triples are exactly the triples with no cheap side. The last three are edge-disjoint. Each split has an internal defect and every defect occurs internally twice. The prescribed transversal side crosses exactly two splits. If the preferred split fails, one crossing is already accounted for and its defect count is one. Failure in the remaining three would force total defect count at most five, contradicting the lower bound six.

## Bounded-slack example

**Pass** for [long.md](../../proof/ResidualProgress/long.md) (SHA-256 0441f71ff6e863ad339c6120543b1c0ccd5e167c327fcd909e30fd034d591ee6). It refutes a proposed bound on the first maximizing deletion. It satisfies τ=2ν−3.

The listed triangles are exhaustive. Away from v, each attachment from a new center into an original block has only one endpoint there. Through v one can read off the edges induced by its neighbors. The clique and book counts give ν=t+2, attained by the displayed packing. A budget of 2t must consist of opposite pairs, which miss one of the two original pages at each block. The proposed 2t+1 cover works, so τ=2t+1.

For an extendable deletion the rank is t+2−a−b. Undeleted blocks require at least 2(t−a)−b edges because each deleted book page removes a single clique edge and the cliques are edge-disjoint. Hence slack is at most 4−b. The displayed deletion attains four. At equality no book page has been deleted and there is no budget off the undeleted blocks. Each surviving original block would need both adjacent spokes. Therefore at least r deletions are necessary. Restoring one original block gives cost seven by the same argument with r=1. For r≥2, paying more than two edges in any one block exhausts the extra edge and leaves another original block unable to meet both pages. Opposite pairs plus one extra cannot contain a triangle since each book page has two edges outside all blocks.

**Scope clarification for line 9.** The identity between the two objectives is automatic on extendable packings. The linked deficit note maximizes f over all packings. The stronger conclusion in this example has a direct proof. For any deletion of a faces and b pages, including a nonextendable deletion, the same clique lower bound gives

    f(P) ≤ (2t+1) − 2(a+b) − (2(t−a)−b) = 1−b.

Equality at one forces b=0 and every undeleted block to use exactly two purchases with none elsewhere. The same two-page obstruction forces deletion at every original block. Thus the unrestricted maximum is also one and its first attainment is at size r. If the sufficient criterion involving another residual of rank at least p is used, that residual should likewise be understood as extendable for the restricted slack comparison.

## Independent finite checks

[checks.js](checks.js) is self-contained. Its checks corroborate the arguments and are not hypotheses of either result.

* For 5,208 labeled choices of T and two edge-disjoint pages at T beside the overlapping blocks, a packing of four exists using edges forced by these triangles and the blocks alone.
* Of 26,174 simple mark graphs on seven points with at most five edges and maximum degree three, precisely 252 require two crossings. They are the five-cycles with two isolated points. For each such graph every possible prescribed edge can be kept internal with only two crossings.
* All 7,584 combinations of a defect set meeting the four listed triples and prescribed spokes and transversal edge admit the budget-eight cover by a leaf split.
* The graph construction in long.md gives the following exact results by enumerating triangles from edges, packing deletions in increasing order, and solving the residual packing and cover recurrences.

| r | All packings | ν | τ | Restricted maximum slack | First size | Unrestricted max f | First size | Triangle in some optimum |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 610 | 5 | 7 | 4 | 1 | 1 | 1 | Yes |
| 2 | 4,950 | 6 | 9 | 4 | 2 | 1 | 2 | No |
| 3 | 36,500 | 7 | 11 | 4 | 3 | 1 | 3 | No |
