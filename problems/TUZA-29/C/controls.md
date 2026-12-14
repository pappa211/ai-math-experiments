# Initial finite controls

The script testfamily.py takes literal graphs from the TUZA-1–26 archive and enumerates all maximizing block families for the first formulation. For edge set F, it branches on an edge e of a surviving block. It either drops e, or chooses exactly one block through e and removes that block. The objective is the lexicographic pair (number of blocks, number of K4 blocks). The recurrence retains every optimizer. To test each family it tries all opposite pair choices for its K4 blocks, projects remaining triangles onto the support of its K3 blocks, and branches over the edges of a shortest residual constraint, with two deletions allowed per K3 on average. A zero-size projected constraint is a failure.

| Archived test | Maximum pair | Maximizers | Failing maximizers |
|---|---:|---:|---:|
| TUZA-20 C01 | (3,0) | 18 | 0 |
| TUZA-20 C02 | (6,2) | 21 | 0 |
| TUZA-21 switched four-cycle | (4,1) | 8 | 0 |
| TUZA-19 star witness, Appendix B.S of synthesis | (4,1) | 8 | 0 |

For the TUZA-21 Clebsch cone, its triangle-free link makes every triangle a spoke pair and a rim edge. Its perfect matching yields packing size eight and every maximum packing uses all sixteen spokes. There are no K4s. Therefore deleting the spokes works for every maximizing family. This reasoning holds for any cone over a triangle-free graph with perfect matching. The finite tests do not imply the general assertion.
