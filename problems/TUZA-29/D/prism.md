# A restriction on the use of unchanged packing supports

This control concerns C/first.md with the maximum hypothesis weakened. All triangles are actual triangles in a finite simple graph. For each integer q≥1 there is a K4-free graph with an indicated packing P of size 10q such that **no exchange removing at most two members increases its size**, and

    ν = 10q+2,   τ = 11q+2,   minimum cover contained in E(P) = 21q.

For q≥5 this restricted price exceeds even 2ν. Thus a bounded packing gap and optimality against all two-owner exchanges do not permit keeping all unused edges. The graph satisfies Tuza. The construction does not refute the proposal for a true maximum.

## Graph and all triangles

Use three distinct vertices x,z,d and include xd,zd. Use q separate copies of the following construction, sharing only x,z,d and those two edges. Within each copy take fifteen distinct new vertices yᵢ,cᵢ,hᵢ with i modulo five. Put all edges of the owners xyᵢcᵢ, zyᵢhᵢ into P. Add dyᵢ,cᵢcᵢ₊₁,hᵢhᵢ₊₁,cᵢhᵢ. The last four sorts and xd,zd are precisely H, the unused edges. Besides the owners the triangles are

* the private triangles xdyᵢ, zdyᵢ
* the cross triangles xcᵢcᵢ₊₁, zhᵢhᵢ₊₁, yᵢcᵢhᵢ.

Indeed at d the neighbors induce just the graph joining x,z to the y vertices. Away from d each yᵢ sees a three-edge path x,cᵢ,hᵢ,z. Removing all y vertices as well leaves the two cycles with rungs and their respective apices. These give exactly the stated triangles. The links just considered are triangle-free before each corresponding removal. The residual two cycles with rungs are also triangle-free and each apex has a cycle link in each copy. This rules out K4.

## Packing

Removing one owner offers at most its one private replacement. Among two removed owners there is at most one cross triangle freed. If one is freed, the private replacements share xd, zd or dyᵢ, according to the cross triangle. They cannot both be added. Thus no exchange on at most two owners increases the cardinality. A three-owner improvement does exist. Remove xy₀c₀, xy₁c₁ and zy₀h₀, and add xc₀c₁, y₀c₀h₀, xdy₁ and zdy₀.

Write spokes for xcᵢ, z hᵢ, yᵢcᵢ and yᵢhᵢ. There are 20q such edges. Each nonprivate triangle uses two, and at most two private triangles can be packed because of xd,zd. Thus ν≤10q+2. For attainment remove the four owners of indices 0,1 in one copy. Insert xc₀c₁, zh₀h₁, y₀c₀h₀, y₁c₁h₁, xdy₀ and zdy₁. These six are disjoint in edges from each other and from all unchanged owners.

## Cover

Per copy, the five cross triangles through x require at least three purchases, since an edge lies in at most two of them. The same holds at z. Each of the five remaining crosses costs one, with these seven groups all on disjoint edge sets. Thus paying cross triangles requires 11q. These edges never pay a private triangle. The private triangles cost at least two globally by two disjoint examples. If H is retained, they require all 10q edges xyᵢ,zyᵢ instead.

To pay both the crosses and every owner choose xcᵢ for i in {0,2,4} and zhᵢ for i in {1,3,4}. Choose yᵢhᵢ for i in {0,2,4} and yᵢcᵢ otherwise. These 11 spokes per copy suffice. Add xd,zd for the unrestricted cover or all the bases xyᵢ,zyᵢ for the restricted cover. This proves the three exact values.

The construction arose by reversing the two-step restriction of C/common-tip.md. Its cross constraints on the chosen spokes are two odd cycles and five independent edges per copy. The true maximum changes the set of unused edges. In particular the newly used xd,zd pay all private triangles. The explicit optimum above is contained in the support of that new maximum.

The companion script prism.py checks q=1 and q=5 by constructing all triangles from the edge sets, checking the packing and covering certificates, recomputing lower cover prices on disjoint components and testing every one- and two-owner removal. Its output is in prism.log. Use Python 3.
