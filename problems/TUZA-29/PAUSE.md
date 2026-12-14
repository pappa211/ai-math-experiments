# TUZA-29 interim research report

**Historical stopping point, 14 December 2026.** See the [scope and corrections](SCOPE.md) for later evidence and the [interrupted notes](INTERRUPTED.md) for the unresolved cases.

**Unrestricted Tuza remains open in this work.** No proof or certified counterexample was obtained. The strongest integral advance is a proof for graphs with at most three triangles per edge, including all patterns of four-cliques. The strongest formally checked advance is a simultaneous weighted fractional representation theorem for arbitrary triple families. The last investigation identified a set of compulsory edges for a vertex restoration. The cost of restoring the matched edges remains uncontrolled in the general case.

For a finite simple undirected graph $G$, $\nu(G)$ is the largest number of pairwise edge-disjoint triangles and $\tau(G)$ the fewest graph edges meeting every triangle. The target is $\tau(G)\le 2\nu(G)$. Vertices may be shared. Write $E(P)$ for all edges of a packing, $s(G)=2\nu(G)-\tau(G)$ for slack, and $\mu,\mathrm{vc},\alpha$ for ordinary matching, vertex-cover and independence numbers.

**Evidence convention.** *Formal* means checked declarations with recorded kernel replay. *Reviewed* means an ordinary proof received a separate AI mathematical check. *Conditional* identifies an implication with assumptions still to establish. *Draft* denotes investigator work awaiting independent review. Finite computations have only their stated scope. There was no external peer review or determination of historical priority.

## 1. What changed against TUZA-28

The [earlier baseline](BACKGROUND.md) included the graph inequality through packing number eight, relying in part on an external degree theorem. Its unbounded result allowed removing at most two vertices to leave at most two triangles per edge. At overlap three it also forced simultaneous configurations in a maximum packing. Turning those configurations into a sufficiently cheap cover was open.

### Overlap three · Reviewed

**For every finite simple graph in which each edge occurs in at most three triangles, $\tau\le2\nu$.** The graph may contain arbitrarily many four-cliques. The two-vertex theorem and this theorem are incomparable in their hypotheses. For a graph without a four-clique, the bound of three need hold only on the edges of **one maximum packing**.

The [proof](proof/DensityCritic/all3.md) separates single four-cliques, two four-cliques sharing a face, and five-cliques. Choose a maximum packing of the remaining triangles, then maximize how many internal faces can be appended, then how many clique edges it uses. A packed exterior side used by no other exterior triangle earns half a purchase in a collective [cover estimate](proof/DensityCritic/savings.md), with at most two such marks per triangle and isolated rows handled separately. The remaining choices reduce to paths and cycles. On certain odd cycles, two purchases can be exchanged for a shared edge of two alternative triangles. When exterior contacts block a clique packing, the proof either obtains further savings or records compatible packing changes and counts their actual rank gain. The need to do this simultaneously is the main issue.

The [independent audit](review/AllThree/audit.md) found no gap and identifies the precise versions. At line 62 only empty **single** blocks defer a purchase. The [128 local cases](checks/overlap3-local.log) check block occupancies. The global proof is informal. See also the [exterior proof](proof/RainbowMax/overlap3.md) and [packed-edge extension](review/Overlap3/packed-only.md) with its [audit](review/Packed/audit.md). Above the bound the residual constraints can branch. No argument forces the required packing in a general graph.

### Weighted representatives · Formal and reviewed

Let $\mathcal H$ be any finite family of three-element sets. Its resources are the unordered pairs in its members. Give the pairs nonnegative real costs $w$ and fix **any** minimum-weight pair cover $C$ on those resources. There are masses $x_{cT}\ge0$, zero unless $c\subset T$, such that
$$
 \sum_{T\supset c}x_{cT}=w(c)\quad(c\in C),\qquad
 \sum_{T\supset e}\sum_{c\in C}x_{cT}\le 2w(e)\quad\text{for every pair }e.
$$
In particular, one fractional packing with capacities $w$ places at least $w(D)/2$ mass on members meeting **each** $D\subseteq C$ simultaneously. Take half the total mass assigned to each triple.

The [argument](B/represent/selection.md) prices the other two sides of candidate representatives. At each threshold it replaces some purchases by high-priced unbought pairs. A random cut prevents deleting all three sides of an all-purchased triple. Integrating the optimum-cover inequality and applying convex separation gives the assignment. The Lean proof uses finite sums and coordinate elimination.

[Tuza.Label.weighted_representation](Research/Representative.lean) gives a distribution on full representative maps with the required **expected** loads. [Independent review](review/Selection/review.md) and [clean replay](checks/replay-9467023.log) at revision `946702329cc7e4ab80fb0e755b4e2327b840839c` cover the mathematical and formal evidence. The replay covered 16 local modules and audited 32 transitive axiom reports using only propext, Classical.choice and Quot.sound. It used Lean 4.33.1 and existing pinned Mathlib imports. In the unit case, assigning one representative per purchase in two edge-disjoint packing layers would finish Tuza. Even integral loads at most two allow odd conflict cycles. [The layer implications](Research/Layers.lean) retain their premises.

### Structural reductions · Reviewed, with open conclusions

**Arbitrary triple families.** Use pairs for both conflicts and purchases. Call a family critical if deleting any member lowers its cost. Consider the joint assertion of the inequality and classification of critical equality families into components with disjoint pair supports. The proposed components are all triples through one apex over $2r+1$ leaves, $r\ge1$, or all triples on five points except two meeting in exactly one point.

Here rank is the maximum number of members with disjoint pair supports, and cost is the minimum cardinality of a pair cover. For nonempty $H$ of rank $h=\nu(H)$ set $b(H)=\max\{\tau(J):J\subseteq H,\ \nu(J)<h\}$. The joint assertion is equivalent to
$$
 \tau(H)=2h\ \Longrightarrow\ b(H)\ge2h-2.
$$
The [two-pair argument](B/canonical-lift.md) and [rank reduction](B/rank-neighbor.md) with [remaining cases](proof/FullBorder/full-border.md) lift the allowed smaller components and exclude a classified union one rank below a smallest joint failure. Such a failure would be connected through shared pairs, critical, tight, and have $b=2h-3$. Any two pairs are simultaneously avoidable by some maximum. All sides of any one member are simultaneously in some optimum. For any subfamily of cost $2h-1$, any prescribed parent member can be packed with $h-1$ members of that subfamily. Choices can vary with the prescription.

See the [lifting](review/Canonical/REVIEW.md), [rank](review/Border/REVIEW.md) and [extension](review/Unique/REPORT.md) audits. [Lean](Research/Threshold.lean) verifies implications with explicit structural premises. Exclusion of the remaining case is open. A smallest failure here has equality, whereas an ordinary strict graph minimum has cost $2\nu+1$. One cannot combine their restrictions as if they concerned the same graph.

**Induced forests.** Join graph triangles sharing an edge and let $a(G)$ be the largest order of an induced forest. Its larger bipartition class packs, so $\tau\le a$ suffices. In a smallest edge failure of this stronger inequality together with equality only on triangle components supported by $K_3,K_4,K_5$, one has a single supported component and $\tau=a=t$. For each edge $e$, $(\tau,a)(G-e)=(t-1,t)$. Removing any two distinct edges or any nonempty subset of one star leaves $a>\tau$. The proof joins paths at a center using endpoint matchings and exposed sides of smaller clique components. [Proof](B/graphforest/near.md), [star case](B/graphforest/star.md), [audit](review/GraphForest/audit.md). Such a failure already satisfies Tuza numerically.

**Two other integral results.** In any graph, fix one maximum packing. An alternative is another triangle meeting the packed edges in just one edge, with the opposite vertices nonadjacent. If $b$ owners have none and $r$ have at least two, then [$\tau\le2\nu+b-r$](review/Soft/mixed.md). Two choices let the cover omit the other sides, funding an owner with none. No bound $b\le r$ is known. Separately, let all sides of a packing $X$ belong to one optimum, $F=G-E(X)$, and $\nu G=|X|+\nu F$. If each triangle component of $F$ has rank one, then [$|X|\le s_1+r_2+r_3$](review/Books/singleton.md), where $s_1$ counts singleton components and $r_i$ books of $i$ pages on a common edge. This pays for restoration. The [audit](review/Single/audit.md) checks the exchanges and simultaneous charges to singleton components. General residuals need not have this form.

## 2. Vertex restoration at the pause

**Exact identities and deductions.** Put $S=N_G(x)$, $F=G-x$, $J=F[S]$. Write $F+xU$ for attaching $x$ just to $U\subseteq S$. For all old covers $C$ and all old packings $P$,
$$
 \tau(G)=\min_C (|C|+\mathrm{vc}(J-C)),\qquad
 \nu(G)=\max_P (|P|+\mu(J-E(P))).
$$
Unbought spokes must end in an independent set of the surviving link. Triangles through $x$ correspond exactly to a matching there on the packing side. The choices may be made independently and may sacrifice old optimality. These identities reformulate the problem.

**The new step is to expose compulsory edges.** Let $h=\nu(F)$. Choose a largest matching $M$ in $J$ with $\nu(F-M)=h$. Equivalently, maximize the size of the free matching over all maximum old packings. Write $m=|M|$, $R=F-M$, $U=S\setminus V(M)$, $j=\nu(G)-h-m\ge0$.

* Every edge of $F[U]$ is used by **every maximum packing of $R$**. If one were avoided, add it to $M$. This need not hold for every maximum of $F$. A matching chosen for a fixed arbitrary old packing gives only saturation in that packing.
* For every matching $B\subseteq F[U]$, $h-|B|\le\nu(R-B)\le h-|B|+j$. The lower bound discards at most one packed triangle per edge. The upper appends the triangles of $M\cup B$ through $x$. Thus simultaneous loss is exactly $|B|$ when $j=0$. Individual compulsion alone gives no such additivity.
* In an ordinary strict edge minimum, for **any** maximum old packing $P$, any maximum matching of $J-E(P)$ with unmatched set $U'$, and any old optimum $C$, one has $\mathrm{vc}((J-C)[U'])\ge s(F)+1$. Otherwise buy the matched spokes and cover the remaining link. For the maximizing choice above the lower bound strengthens to $s(F)+2j+1$.

**Exact sufficient obligation.** For one such choice in a hypothetical strict minimum, prove
$$
                         \tau(F+xU)\le 2(h+j).
$$
Buying the $2m$ other spokes then costs at most $2\nu(G)$, a direct contradiction. The point is that the remaining induced link lies entirely on edges forced in a common residual. This permits comparing actual exchanges on the same forced edges. A cover must still hit the old triangles using $M$. The available slack in $R$ can exceed the slack in $F$ by $\tau(F)-\tau(R)$, up to $m$. Paying from that excess and then restoring $M$ spends the same saving twice.

**Drafts.** A sufficient stronger transfer asks for $\tau(F+xU)\le2h$ whenever $M$ is a matching disjoint from $U$, $\nu F=\nu R=h$, and $F[U]$ is compulsory in $R$. Another proposal without the rank hypotheses asks for $\tau(F+xU)\le2(\nu F+\nu(R+xU)-\nu R)$. These remain open. The investigators derived restrictions on a least failure of the latter and a special case of the former when some optimum $C_R$ has $\mathrm{vc}(F[U]-C_R)=h$. Searches through eight old vertices reported no obstruction. These are unreviewed arguments and exploratory computation. See the [midpoint comparison](review/Midpoint/senior.md), [precise transfer](B/transfer/question.md), [draft](proof/PivotPriceTest/transfer.md) and [special case](proof/PivotPriceTest/full.md).

## 3. The three overlapping tight graphs

In an **ordinary edge-minimal strict failure**, $k=\nu G$, one has $\tau G=2k+1$. For any triangle $T=abc$, let $H=G-E(T)$, $m=k-1$. Then $(\nu H,\tau H)=(m,2m)$. Each $G-e$ for $e\in E(T)$ has $(\nu,\tau)=(k,2k)$. Restoring any subset $D$ of the three sides gives $\tau(H+D)=2m+|D|$. These follow from the smaller-graph inequality, restoring deleted edges and appending $T$ to a packing of $H$. These identities were already part of the baseline.

A base is active if it has an exterior triangle whose other two edges escape the chosen cover. One of four outcomes for one $T$ would finish the proof. On the cover side, it would suffice to leave at most two active bases with $2m$ purchases in $H$, or at most one with $2m+1$. On the packing side, it would suffice to append two exterior triangles to a packing of size $m$, or three to one of size $m-1$. Appended triangles need distinct bases, distinct tips and unused legs. [Exact formulas](B/overlap.md).

The [marked reduction](Research/Pair.lean) and [descent](Research/Descent.lean) are formal. It suffices that every tight graph satisfying Tuza on all its edge-subgraphs have a maximum avoiding two specified edges $ax,bx$ when $ab$ is absent. In a smallest failure of this marked assertion of rank $h$, deleting any triangle avoiding the marks leaves rank $h-1$ and cost $2h-3$. The [ordinary reconstruction](A/01_reconstruction.md) compares two maxima by matching their intersections. Reachability in that comparison does not construct a legal simultaneous exchange. No one of the four outcomes was forced. The last independent extension was interrupted with no checked conclusion.

## 4. What the negative results exclude

These are failures of proposed methods. None is a counterexample to Tuza.

| Reviewed construction | Exact limitation |
|---|---|
| [Bounded exchanges](B/local/obstruction.md) and [audit](review/Local/audit.md) | For any fixed radius, minimum edge multiplicity and $\varepsilon>0$, a $K_4$-free graph has a packing of size $p$ admitting no improving sequence of nondecreasing exchanges losing at most that radius per step, yet $\tau>(3-\varepsilon)p$ and $\nu=3p/2$. High girth hides the global exchange. |
| [Paley blow-ups](review/Paley/REPORT.md) | For powers of two $m\ge8$, $\tau=24m^2,\ \nu=(68m^2-8)/3$. If every member of a nonempty packing meets a fixed set of at most $m/8$ vertices, it costs at least $2721/1357$ times its size to cover all triangles sharing its edges. The choices of purchases are unrestricted. |
| [Prescribed neighborhoods](review/PartialPivot/bounded.md) and [audit](review/Bounded/audit.md) | For fixed $b,d,\varepsilon>0$ there is one base graph such that for every $1\le \lvert X\rvert\le b$ an extension preserving those neighborhoods forces a cost drop of at least $(3-\varepsilon)\lvert P\rvert$ on deleting all sides of any packing through $X$. The extension may depend on $X$, can be $K_4$-free and has minimum triangle multiplicity at least $d$. |
| [All vertices](proof/AverageFan/graph.md) and [review](review/FullLink/review.md) | There exists a graph connected through triangles with each edge in at least three triangles such that $\tau(G)>2\lvert M\rvert+\tau(G-x-M)$ at every vertex and every link matching. Deleting the entire vertex can lose too much. |
| [Rank-only test](proof/RimAttack/all-pivots.md) and [sharpening](review/AllPivots/audit.md) | For arbitrarily large vertex-transitive graphs of order $N$ and degree $d=\Theta(N)$, at every vertex the minimum of $\lvert Z\rvert+2\nu(F-Z)+\mathrm{vc}(J-Z)-2\nu G$ over $Z\subseteq E(J)$ is at least $d/2-O(\log^2 N)$. The universal upper bound is $\lfloor d/2\rfloor$. The construction uses [Keevash, Theorem 5.13](https://arxiv.org/pdf/1807.05770#page=18). |
| [Mixed-only packing](proof/MixedLower/chain.md) and [audit](review/Chain/audit.md) | For arbitrary minimum multiplicity there is a graph with a unique optimum $C$, each triangle meeting $C$ in one or three edges. Even a fractional packing restricted to the first kind has size below $\lvert C\rvert/2$. A chain of shared capacities obstructs all such choices. |
| [Representative complex](B/labelhom/proof.md) and [audit](review/LabelHom/audit.md) | For every $\varepsilon>0$ and prescribed minimum multiplicity there are $K_4$-free examples with $\tau>(3-\varepsilon)p$ where at every optimum the complex of subsets representable by a single packing has nonzero reduced homology in degree $p-1$ over every field. Two layers still exist. |
| [Rank loss](proof/JumpControl/README.md) and [independent calculation](review/JumpControl/REVIEW.md) | A critical 66-triple family on ten points has $\nu=13,\tau=20,b=17$. Exhaustive native calculations rule out dropping the equality premise in the numerical reduction. This is a partial triple family. |

## 5. Assessment

**I would not justify another broad campaign on the present evidence alone.** The new integral theorem removes a whole multiplicity regime. The fractional theorem controls every subset of purchases at once. Neither supplies a means to pay for unrestricted simultaneous contacts. The apparent accumulation of structural contradictions weakens once the graph, family, equality and marked minima are kept separate.

The most valuable change would be a transfer argument that converts the compulsory edges in $R$ into a cover of $F+xU$ with the stated budget, including the cost of the matched edges. A second decisive development would be an exchange rule producing one compatible pair of exterior pages in the same tight residual, or its corresponding cover. Either would justify concentrated independent reconstruction. Raising another fixed threshold or finding another obstruction to a prescribed local procedure has much lower expected value. There is no estimate here that a solution is close.
