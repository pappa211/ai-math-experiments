# Initial independent mechanism, 2026-12-14

Let E be the edge set, V the rational vector space with basis b_e for e in E, and T the triangles. Put a variable t_A on each triangle A. Choose a subfamily S of triangles, set D equal to the span of signed boundary vectors of S (orient G arbitrarily), and use q:V→V/D. Define the skew tensor

    B(S) = sum_{A in S} t_A q(b_e) wedge q(b_f)

with e,f any two edges of A. Each selected triangle has its three columns dependent in V/D. Its three columns thus lie in the indicated plane. The wedge of any two of these bivectors sharing an edge is zero because every column is nonzero by the incidence map to vertex space. Consequently rk B(S) / 2 ≤ ν(G) by Pfaffian expansion with independent indeterminates. Disjoint families achieve equality, so this construction interpolates between packings and coarser linear representations.

Choose S maximizing rank then inclusion, U the image of B(S) in V/D, and W=q^{-1}U in V, all over rational functions in the t's. For any triangle A, dim W∩V_A ≥ 1, where V_A is the span of its three edge basis vectors. Otherwise adjoining the boundary vector to D does not change the previous rank and the new plane raises it by two. W thus meets all triangles and its pivot columns form a cover, but dim W=rk B+dim D.

Decisive unproved claim (linear thinning). For SOME rank-maximizing S (preferably inclusion maximal), there is a complement C to D inside W meeting V_A nontrivially for every triangle A. Then every pivot basis of C hits every triangle, proving τ≤dim C=rk B≤2ν. Explicitly this asks for a simultaneous splitting of q|W. On singly intersected triangles the sole relation line must be lifted unchanged, giving forced linear equations before any remaining rank conditions are imposed. First obstruction to test is whether the span of forced lines intersects D nontrivially. Test maximality exchanges in S and possible freedom to allow signed or nonuniform circuit coefficients.

The interest is that the rank is governed by packing while extendibility of the coisotropic image is governed by ordinary linear constraints. This is a sufficient claim only, stronger than known. No earlier campaign results have been consulted.
