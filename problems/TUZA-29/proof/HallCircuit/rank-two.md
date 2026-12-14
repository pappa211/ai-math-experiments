# A two-path refinement for a chosen set of open sides

Mathematical note. No unrestricted proof is claimed.

Continue with a strict edge-minimal failure G, maximum packing P of size k and packed sides B. A free edge lies outside B. For this note G is assumed K₄-free. Choose a root owner R. Designate two open sides in R and one in each other owner, and call their set N. The other packed sides I=B∖N are the sides to buy. No minimum cover has to be chosen in advance.

Suppose that every triangle outside P touching N has just one open side and at most two packed sides. Such a triangle with just one packed side will be called a terminal. A triangle with two packed sides is a transition, directed from its open side to the owner of its other side.

Use the following directed network. Split R into two starts, one per open side. Use one vertex for each other owner, indexed by its sole open side. Keep transitions as arrows, discarding transitions directed into R. At each open side put an outgoing arrow to a separate terminal vertex for each terminal on that side. An arm is a simple directed path from a start to such a terminal vertex. Two arms are disjoint if they have no vertex in common, so in particular they use distinct starts.

**Additional condition.** In any two disjoint arms, no free side of any transition used on those arms occurs in another triangle used on those arms. Possible collisions of the terminals with each other are allowed. Only transitions used on the paths are tested. For example, this condition follows if the free sides of transitions are all different and none is used by a terminal.

### Consequences

* Two disjoint arms exist. Every reachable open side supports at most one terminal.
* The reachable terminals split into precisely two nonempty classes. Two terminals can end disjoint arms exactly when they lie in different classes.
* Either one class is a singleton, or the four reachable terminals are the four faces through the hub of a four-wheel. In the first case every other terminal meets the singleton on one of its two free sides, and both sides are used. In the wheel case the rim sides are the four open contacts and the spokes are free. The classes alternate around the rim.
* Let D consist of R and all reachable owners. The actual residual G−E(D) has packing number k−|D| and cover number 2(k−|D|). All the sides of I on D, together with two free edges, extend to a minimum cover. If D=P this cover has exactly two purchases outside the packing.

### Proof

The single-vertex separator test is useful even without the additional condition. Suppose there are no two disjoint arms. By the two-unit vertex version of max-flow min-cut either there is no terminal reachable or a single vertex v meets every arm. To see the formulation directly, give each vertex capacity one by splitting it, link a source to the two starts, add arcs from the terminal vertices to a sink, and give all other arcs capacity three. A cut of capacity at most one uses at most one split arc.

Delete v if necessary. Let D₀ consist of R and the remaining reachable owners. Buy the 2|D₀|−1 sides of I there. If v is an owner, buy all its three sides too. If v is a start, buy its open side. If v is a terminal, buy one side of that terminal. These purchases cover all triangles on the affected owners. Indeed a potentially missed triangle at an open side would have to exit the reachable set by an arrow avoiding the separator, or be a terminal reachable after deletion. An arrow discarded because it enters R is already paid by a side of I. The payment is at most twice the number of affected owners, contrary to strict minimality as explained in [the two-forest note](two-forests.md). The same reasoning without a separator shows that the reachable terminals cannot all use one common free edge.

On the reachable terminal vertices put two distinct vertices in the same class when they cannot end disjoint arms. This defines equivalence classes. In fact, a pair is related precisely when some vertex belongs to every path to either member, by the same separator test with just those two destinations. If v witnesses this for A,B and w for B,C, both v and w occur on any fixed path to B. Suppose v comes first. Every path to w passes through v, else append the suffix of the fixed path from w to B and erase loops to avoid v. So v works for A,C too. The opposite order is symmetric, and coincidence is immediate. At least two classes exist by the first paragraph.

Any two disjoint arms use d+1 triangles while meeting d owners, counting R just once. Their packed contacts are distinct. The two starts use different open sides of R, and an internal owner on a path uses a bought incoming and an open outgoing side. There are no hidden packed contacts. Thus if the terminal triangles have no common free edge, the additional condition gives an enlargement by replacing these d owners. It follows that terminals in different classes share a free edge.

Three distinct triangles meeting one another pairwise on edges either have a common edge or span a K₄. Indeed if two of them are xyz and xyw, a third one meeting them both off xy must use zw and either x or y. This rules out two terminals through the same open side. They would be in the same class, and a terminal from another class meets each of them in a free edge. It also rules out three or more classes. One triangle from each of three classes would have a common free edge, and every further terminal would share that edge by comparison to a pair from other classes. A common free edge was already excluded.

Call the two classes A and B′. If A is a singleton, the other class meets its two free sides and uses both by absence of a common free edge. If each class has at least two members then no two members within a class share a free edge. For if two did, the whole opposite class would use that edge by the K₄ argument, and another application with two of the opposite class would force all terminals to use it. Thus every terminal can meet at most two members of the opposite class. Both classes have size two.

The four free edges of these four terminals occur cyclically, consecutive ones adjacent, closing alternately by a member of A and B′. These four distinct free edges either form a star or form a four-cycle in the free graph. Indeed this graph is triangle-free by packing maximality. If any three consecutive free edges are at one vertex, the fourth must also be there to avoid a free triangle. Otherwise they make a closed four-edge trail, hence a four-cycle. In the latter case closing two consecutive free-edge pairs produces both diagonals and a K₄, impossible. In the star case the four closing open sides are the rim of the asserted wheel. A rim diagonal is excluded by the four-clique condition.

Finally, two free sides suffice for the reachable terminals, using the singleton's free sides or opposite spokes of the wheel. Buy them and all 2|D|−1 sides of I on D. These cover every triangle touching D by closure of reachability. The residual packing rank is k−|D| by appending D in one direction and using the rest of P in the other. A residual cover of cost below 2(k−|D|) would contradict τ(G)=2k+1, and the upper bound is by induction. The union with any optimum residual cover is therefore optimal.

### Limits

Neither the contact condition on N nor the additional restriction on free edges of transitions has been derived in general. In particular a triangle on open sides of two owners cannot simply be treated as a transition with an occupied arrival and a different departure available. Also a repeated free edge in separated transitions can invalidate the exchange even when the two terminal triangles are disjoint. The terminal patterns in this note are necessary under the hypotheses, with no claim that a strict failure realizing them exists.
