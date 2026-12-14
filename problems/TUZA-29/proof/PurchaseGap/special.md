# A balanced projection with one exceptional odd component

Use a graph of the ordinary type in [parity.md](parity.md), with each designated pair retained whenever both endpoints are retained. Isolated labels for auxiliary use may be included. For one odd component B allow **only one usable helper on its cycle**, the closing spoke of one specified cycle edge. Assume this helper h belongs to a different, ordinary odd component G. All ordinary odd components have every cycle-edge helper available. We will still obtain marginal probability one half at every vertex.

Besides the three incidence conditions of parity.md, we use two properties of the ordinary projected graph. On each given cycle the helper destinations belong to different components, since their base endpoints are distinct. And the directed component graph of helpers has no directed triangle. Indeed an arrow from a group of base endpoint x to one of base endpoint y uses a packed spoke with center y and base endpoint x. A directed triangle between components would yield a forbidden directed triangle of packed spokes on those three base endpoints. Here arrows from B use only the one chosen support.

## Assigning B

Initially choose the random bipartition classes and breaks of parity.md independently in all components except B. In B remove the specified edge. In the resulting tree its endpoints have the same color. Select this color class when h is unselected, and the opposite class otherwise. At the end update B by the same rule using the final value of h. Thus each vertex of B is simply a copy or complement of the choice at h, and every requirement in B is met.

In ordinary odd components propose and thin flips as in parity.md. For a support in B, the safety test now rejects the proposal if the root of h in G is proposed for a flip. This suffices since the value of any vertex of B cannot change otherwise. The initial availability of any vertex still lies between 2/5 and 3/5. In a fixed break in an ordinary component C the two potential supports have independent availabilities, also independent of C's break. If one is in B, its initial randomness really comes from G. Neither C nor the other destination can then be G, by the no-return and distance-two no-arrow conditions. Thus every proposed option still has probability at most 12/25 conditional on its own break.

## A bound accounting for one possible correlation

Fix C's break and one option at it. Write D for the component providing its support's initial randomness, using G instead of B when appropriate. Define E in the same way for the competing support. These are distinct and different from C. Write p,q for their two availability probabilities. Our option is proposed with probability p(1−q/2).

If the support is in a bipartite component, no proposal there threatens it. Otherwise let l be the length in D. The support may be a complement of an ordinary tree label when it comes through B. In all cases either availability requires its root to be initially unselected, in which case it is safe and p≥2/5, or it requires the root selected and p=(l+1)/(2l). In the safe case the proposal succeeds with probability at least 7/25.

In the latter case only the two breaks at this root in D can threaten the support. The proposal at either such break, conditional on that break, still has probability at most 12/25 after fixing C's break. Indeed D does not read C's initial randomness. If the actual support component is D itself, a dependency back to C would be a return arrow or a three-cycle through B. If the actual support is in B, D=G and any reading of C by G would make C→B→G→C. Also G cannot read B by the no-return condition.

For at least one of the two breaks at this root, its proposal event is independent of the competitor's initial availability in E. The four candidate supports at the two breaks lie in distinct components, since they correspond to four distinct cycle edges. When neither of C's actual support destinations is B, the distance-two no-arrow condition excludes a direct reading of E by D, and at most one of the four supports can read E through B. When the competitor's actual destination is B, D cannot read B directly, and at most one of the four can read E=G directly. When our actual destination is B, D=G cannot read B and at most one support can read E directly. These cover all cases.

For the break independent of the competitor we can include the factor 1−q/2 in the joint probability of a threatening proposal and our own proposal. At the other break discard this factor. The probability of a successful proposal for our option is at least

    [p − 12/(25l)] (1−q/2) − 12/(25l)
    ≥ [1/2 + 1/(50l)] (7/10) − 12/(25l)
    ≥ 0.2568 > 1/4.

Each particular root is an endpoint of two possible breaks, so its probability of a successful proposal exceeds 1/(2l_C), with l_C its own cycle length. Thin independently to exactly this last probability. As in parity.md the marginals in all ordinary components are one half. Updating B preserves the covers and gives one half there as well. Every combination of independent initial choices has positive probability of no actual flips, since every thinning probability is strictly less than one.
