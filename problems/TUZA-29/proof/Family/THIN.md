# Thin triangles around one ground vertex

Let F be a nonempty finite family of vertex triples, connected under sharing a side. Write k for its maximum number of side-disjoint triples. Assume that every side occurs at least twice, no pair of sides blocks the maximum packings, and F is critical for its minimum side-cover size τ. Also assume the members meeting any given member in a side, including itself, cannot be covered by two sides. The last condition follows already from the absence of pair blockers, since every maximum packing has to meet that neighborhood.

Let M be any maximum packing and let d(v) be the number of its triples containing v. Call a vertex low when d(v) = 1 and high when d(v) ≥ 2. A member of M with exactly two low vertices will be called thin. In the proof a private replacement of a packed member is any other member sharing a side with it but with no other packed member. Two private replacements of one packed member necessarily share a side, since otherwise they would give an augmentation.

No packed member has three low vertices. Otherwise every member incident to its sides is a private replacement. For two different sides the replacements must then have the same outside tip. Since each side has a replacement, the entire neighborhood lies on four vertices, and two opposite sides cover it.

## Claim

Each high vertex z is incident in M to at least one member that is not thin.

Suppose all the members through z are thin. Write them z xᵢ yᵢ, with Pᵢ = {xᵢ,yᵢ}. These pairs are disjoint and their vertices occur nowhere else in M. Let Wᵢ be all tips w other than z with xᵢ yᵢ w in F. Each Wᵢ is nonempty and each such alternative is a private replacement.

Fix i and x in Pᵢ. There is a member z x u different from z xᵢ yᵢ for which Wᵢ ≠ {u}. Indeed if Wᵢ has size at least two, take any second member on zx. If Wᵢ = {w} and every such member used w, then xw and the side joining z to the other element of Pᵢ would cover the whole neighborhood of z xᵢ yᵢ. By the choice of u there is a w in Wᵢ different from u. The two proposed replacements xᵢ yᵢ w and z x u do not share a side. The latter must therefore meet another packed member. The only possible shared side is zu, so u belongs to a pair Pⱼ with j ≠ i.

Write Pᵢ = {x,y} and Pⱼ = {u,v}. If Wⱼ ≠ {x}, choose any w in Wᵢ other than u and any t in Wⱼ other than x. Replacing the two packed members by xyw, uvt and zxu would augment M unless xyw and uvt share a side. They can share a side only if w = v and t = y. As the choices were arbitrary, Wᵢ is contained in Pⱼ and Wⱼ in Pᵢ.

Draw an arrow from i to j when Wᵢ is contained in Pⱼ. Every index has outdegree at most one. The preceding argument implies that for each x in Pᵢ there is either a reciprocal arrow between i and some j or an incoming arrow from a j with Wⱼ = {x}. Thus every index has indegree at least one, and an index in no reciprocal pair has indegree at least two. Counting arrows forces every index to belong to a reciprocal pair, with no other arrows.

Fix a reciprocal pair i,j. Every member on the side Pᵢ lies on the five vertices of {z} ∪ Pᵢ ∪ Pⱼ. Every member zxu with x in Pᵢ also lies there. In fact, when Wᵢ = {u} this follows immediately, and otherwise the argument above forces an incoming arrow from the index containing u, which can only be j. The same holds with i and j interchanged. Finally a member using one vertex from each of Pᵢ and Pⱼ with a tip outside the five vertices would meet no packed member, since both its pair vertices are low. Thus the members on these five vertices form a whole side-component. Connectivity forces F to be confined to the five vertices, with k = 2.

If some triple abc on the five vertices is missing, forbidding the two sides from a to the remaining two vertices excludes all members using a. The other four vertices support no packing of size two, a pair blocker. If no triple is missing, the family fails cover criticality. Indeed its cover number is four, and even after deleting one triple no three sides suffice. Three sides cover at most nine triples counted with multiplicity, and some two of the sides are incident and double-count their common triple. Four sides suffice by the internal edges of a partition into parts of sizes two and three. This proves the claim.

## Degree-count consequence

Write t,s,u for the numbers of packed members with two, one, zero low vertices, respectively, and h for the number of high vertices. Then
h ≤ 2s + 3u,     2h ≤ t + 2s + 3u.
The first inequality is the claim, and the second counts all high incidences. The number of covered ground vertices is 2t + s + h. Combining the two bounds with weights one fifth and four fifths gives
2t + s + h ≤ (12t + 11s + 9u)/5 ≤ 12k/5.
When a spanning maximum packing exists the bound holds for the whole ground set.
