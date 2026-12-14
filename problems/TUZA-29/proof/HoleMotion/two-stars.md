# Private choices around an unbought edge

Ordinary argument. The [star-forest proposition](../GraphCritic/star.md) already supplies an induced forest when the bought edges of an ordinary graph form disjoint stars. The first observation below strengthens the conclusion and applies to arbitrary families. The second gives an exact local price test around one unbought edge in an ordinary graph. The last example rules out replacing the local uncolored matching by a packing representing all the labels, even up to any fixed additive loss.

## Simultaneous targets for a star forest

Let H be any family of distinct triples with a minimum cover C by pairs. Take any X⊆C that is a disjoint union of stars on points, choosing a center in each star. Restrict to members containing no label of C outside X. Then X remains minimum, since a cheaper cover together with C minus X would cover H more cheaply.

There is a labelled selection of size |X| inducing a **disjoint union of paths** under pair sharing. Moreover the members with only one label in X have a matching as their induced contact graph, counting isolated vertices as allowed.

Order the labels. A member containing two labels of X has a common star center and two leaves. Give the earlier label the later one as an available target. There is no member with three labels. For a member with only one label xy, with center x, leaf y and third point z, give xy the target xz. In all cases remember the realizing member.

For D⊆X the union of its targets has size at least |D|. Indeed buying these targets and retaining X minus D covers the restricted family. In a member whose two labels both belong to D use the target of its earlier label. Thus Hall's theorem gives distinct targets **globally**, even when different stars might have used their common center-to-center pair. Choose the realizing member at each label. Every member has just one possible source label, so no repetition occurs.

The arrows to other labels form disjoint directed chains, by distinct targets and the ordering. Each chain ends in a one-label member, called its terminal. A two-label member shares its two labels only with its chain neighbors, and the other side joins two leaves of that same star. Any selected member using this side would be the same row, since one of its points must be the center of one of its two leaves. Thus only terminal contacts remain to check.

A terminal xyz has label xy, target xz and free pair yz. Its label cannot appear on another terminal, and targets are globally distinct. For two terminals to meet, at least one must meet the other on its free pair. If their free pairs coincide, each has the other’s leaf as its third point. Each such terminal already has its leaf committed to this one label. Neither target can be the free pair of a third terminal, since the leaf in that target already belongs to the other terminal.

In the remaining case a free pair yz equals the other terminal's target. Necessarily z is the other center and y the other third point. The first terminal's target xz joins two centers, hence cannot be a free pair. The other terminal's free pair joins its own leaf and y, two leaves, hence cannot be a target. It cannot be another free pair either, since y is already the leaf of the first terminal. Both terminals therefore have no further terminal contact. This proves that terminal contacts form a matching. Attaching each original chain at its terminal gives the asserted paths.

## Application to one unbought edge

Now H consists of all triangles of an ordinary simple graph, C is minimum and U is its complement in the graph. In particular U is triangle-free. For ab∈U let A be the labels having some private triangle through ab. They are

    ax for x∈X with bx∈U,       by for y∈Y with ay∈U.

Here X,Y consist exactly of those x,y satisfying the displayed label and edge conditions, and they are disjoint. The labels form two disjoint stars. No two of them occur in a triangle whose other edge is in U. For instance two labels ax,ax′ would require xx′∈U, contrary to the unbought spokes at b. A triangle of three labels of A is impossible. Thus restricting to A∪U leaves just private rows. By the preceding argument all of A can be represented with only disjoint adjacent pairs and isolated vertices among the chosen rows. At most one chosen row uses ab, by the global targets.

One consequence for arbitrary labels in C is that the labels with **unique** private triangles already yield a packing, taking those triangles. Two such triangles sharing an unbought edge ab would both be forced to use ab in the selection just obtained for A. Their label sides cannot be shared either.

## Exact uncolored test

Here is an explicit description of the options. Form a bipartite graph D with one part N_U(b) minus {a} and the other N_U(a) minus {b}. These parts are disjoint. Use all U edges between the parts with at least one endpoint in X∪Y. Call X∪Y active and the other points terminals of D. For x on the first side set c_x=bx, and for y on the second set c_y=ay.

The private choices for active v are the seed using ab and c_v, or a direction v→w along an edge of D using the two unbought edges vw and c_w. These are all choices. In a packing representing distinct labels one may therefore choose at most one outgoing direction per active vertex, use each target at most once, and never use opposite directions of the same edge. A seed at v, if used, forbids any incoming direction at v as well as all other seeds.

For S⊆X∪Y let r(S) be the number of tree components of D[S], including its isolated vertices. Let N(S) denote neighbors in D outside S. Consider the uncolored graph of options for labels in S on their two unbought edges. Its matching number is

    |S| − r(S) + |N(S)| + min(1,r(S)).

Indeed each component of D[S] gives its ordinary vertex-edge incidence graph on the vertices c_v and the pairs vw. A tree can match all but one vertex on its c side, by directing edges away from a root. A component containing a cycle can match its whole c side by orienting a cycle and spanning outward. Each outside neighbor w gives a separate star centered at c_w with one leaf vw per active neighbor v in S. Finally the seeds through ab can recover one unmatched root if one exists. These are also upper bounds by the numbers of edges in the trees and the capacities of ab and the other centers.

The option graph is bipartite, with the c vertices on one side and the edge leaves, edge incidences and ab on the other. By König's theorem and the minimum cost under restriction, for all S we must have

    r(S) ≤ |N(S)|+1.

Conversely these inequalities imply that A is minimum in the restricted instance. Any cover omitting S out of A needs |S| unbought edges by the matching formula. This is an exact price test, without a distinct-label guarantee on the matching.

When D has no external terminals there is a near-complete packing of distinct labels. Write n=|X|+|Y|. A maximum subgraph of D with degrees at most two can be found by a flow from a source into X with capacities two, across each edge to Y with capacity one, and to a sink with capacities two. A cut with X∩S on the source side and Y∩S on the sink side has capacity 2(n−|S|)+|E(D[S])|. Since |S|−|E(D[S])|≤r(S)≤n−|S|+1, the minimum cut is at least n−1. Orient each path and cycle of an integral solution consistently. This realizes at least n−1 labels, with no seed needed. The following example shows why the no-terminal condition matters.

## An unbounded gap with terminals

For each integer k≥1 use k separate copies of the following D around the same ab, with distinct new points in each copy. Its active parts are {0,1,2} and {3,4,5}. There is an additional terminal t in the first part and s in the second. The active edges form the path 0–3–1–4 and the edge 2–5. Join t to 3,5 and s to 1,2. Use precisely ab, all spokes c_v including those of the terminals, and all edges of D as U. Buy precisely a0,a1,a2,b3,b4,b5 in each copy. This defines the entire ordinary graph. Its U is bipartite and all its triangles are the options above. In particular A is the whole displayed C.

In each copy r(S)≤|N(S)| even before allowing the seed. To see this on the four-point path, the number of runs of S is at most the number of missing path neighbors plus one. A deficit of one is possible only if S includes both endpoints and at least one of the two internal vertices. Indeed if an endpoint is absent each run has its own preceding missing neighbor, ordering from that endpoint. With both endpoints but no internal vertex there are two distinct missing neighbors. Thus any deficit can use an incident terminal. On the two-point path a deficit occurs only if both vertices are present, in which case either terminal can be used. This allows distinct terminals for the two deficits. Summing over copies proves actual minimality at 6k.

Without a seed, all six labels in a copy cannot be packed. Vertices 0 and 4 would have to point to 3 and 1 respectively. Neither of 3 and 1 can point back or point at an already used target, forcing 3→t and 1→s. Vertices 2 and 5 would then have to point at each other. Since the common ab permits only one seed, at most 5k+1 distinct labels can be packed. Five per copy are attained by 0→3, 4→1, 3→t, 1→s and 2→5. In one copy use instead the seed at 0 and directions 4→1, 1→3, 3→t, 5→2, 2→s. Thus the exact maximum is 5k+1.

An uncolored matching of six per copy is available, for instance 0→3, 1→4, 3→1, 2→5, 5→t, 2→s. It repeats the label at 2. The lower cost proof used every subset of labels, not this single matching. The example concerns representing labels by one packing. A labelled forest exists by the first result, and these graphs are not claimed to be critical.
