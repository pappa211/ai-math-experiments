# Addendum, unaudited strengthening to connected families

This is an additional ordinary argument by the reviewer. It has not had independent review. It concerns full fans only.

Work modulo 183 with D = {0,28,42,47,53,62,74,122,140,144,157,173,180,181}. Its 182 nonzero ordered differences are distinct, as checked in the adjacent script. The blocks B_i = i+D cover each pair exactly once. Put the small plane example on each, centered at i. This gives cover cost 183·35 and gap 3 at each vertex before adding connectors.

For each even t from 0 to 180 add the triple C_t = {t−2,t−1,t}. Its three pairs belong to B_t, B_{t+1}, B_{t+2} respectively via the pairs {t−2,t}, {t−2,t−1}, {t−1,t}. Thus these triples connect the blocks in a chain by shared pairs. Inside each block the spoke triples are connected by shared pairs, and each ordinary triple meets a spoke triple in a pair. Each point belongs to at most two connectors.

Fix u. Assign each connector a distinct one of its three blocks avoiding u. For Hall's condition, a run of r consecutive connectors has 2r+1 consecutive block indices. At most r+1 of those blocks contain u, because at most one adjacent pair of indices in u−D exists by uniqueness of difference 1. Indeed r+2 choices in 2r+1 positions force at least two adjacencies. Distinct runs have disjoint block sets. If u belongs to a connector, the assignment is necessarily to its opposite pair's block.

Any prescribed pair of a block belongs to some optimum cover of that block. For a spoke choose a four-cap avoiding the endpoint. For an ordinary pair choose a four-cap containing it, by the elementary construction in the first pass. Hence the assigned blocks absorb all connectors at no cost, giving the same total cover cost as before.

For any matching at u split off the k edges arising from added connectors. The remaining edges give an old matching. Start with optimal old residual covers taken block by block. All assigned blocks still have their full original families since they avoid u. On each assigned block choose an optimum containing its connector pair, thus covering every surviving connector. For each of the k selected connectors discard this chosen pair in its assigned block, since all old members using it are now deleted and surviving connectors have their own separate purchases. This saves k in the residual and earns 2k in the matching term. Therefore the new maximum score increases by at most k ≤ 2 over the old maximum, leaving gap at least one everywhere.

This strengthening still admits the partial fan of the first pass at every u. Apply that fan in one block where u is ordinary. It removes no old members in other blocks and any surviving connectors can only increase the residual cost. The initial cover cost stayed unchanged. The complete pair shadow also precludes this being the full triangle family of a graph.
