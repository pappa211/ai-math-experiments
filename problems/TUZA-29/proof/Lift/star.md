# Simultaneous star profile in the ordinary parent

Write G for an edge-minimal strict Tuza counterexample, k=ν(G), x any vertex, J=G[N(x)], Y=G−x. For a matching I of graph edges in J let C be any minimum triangle edge cover of Y−I, let q=|I|, and let v(H) denote ordinary vertex cover number. Define
       
    d_I = 2(k−q) − τ(Y−I).

For every such matching one has

    ν_matching(J−V(I)) ≤ d_I ≤ v(J−I−C)−q−1.

On the right C removes only the rim edges it contains. Indeed for any matching F extending I disjointly, the proper graph Y−(I∪F) has packing number at most k−q−|F| by appending the corresponding x triangles. Restore F by purchase to get the left inequality. Conversely purchase C, all of I, and spokes to a vertex cover of J−I−C. This hits every G triangle and costs at least 2k+1, giving the right inequality.

Call I exact if ν(Y−I)=k−q, equivalently if some maximum of G has exactly I as the rims of its x triangles. Exact matchings form an upset under extension. Indeed the rank decreases by at most |F| when deleting F and the reverse bound follows as above. In particular every edge in J−V(I) is compulsory in every maximum of Y−I, and simultaneous deletion of any matching among them loses the entire matching size. This stronger statement needs exactness. The displayed inequalities do not.

If v(J−I)=q+1 then d_I=0, Y−I is tight, I is maximal and every optimum C preserves the vertex cover number of J−I after deletion of C. More generally, for any rim set B disjoint from I for which v(J−I−B)=q+1−|B|, the graph Y−I−B is also tight of the same rank. Indeed buying I, B, and spokes to an optimum of J−I−B costs 2q+1. The rank cap and heredity force equality on the remainder. In particular every edge in B is ineligible in any minimum cover of Y−I. If such an edge e=uv is still triangle-bearing in Y−I, each of its pages supplies an incident blocking pair uy,vy in the tight graph Y−I−B when the page legs avoid B. Otherwise appending that page to an avoiding maximum would enlarge a packing in Y−I. This last implication neither forces a page to survive nor produces a contradiction to the open incident-edge assertion.

The profile is a repackaging of the usual hereditary deletion and matching-cover bounds. It does not address links far from the weak König–Egerváry threshold.
