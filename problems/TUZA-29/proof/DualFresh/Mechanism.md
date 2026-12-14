# Pre-investigation mechanism, 2026-12-14

Let P be a largest triangle packing and U the untouched edges. Mark a packed edge private when it closes a 2-edge path in U. Two private edges in one T force the K4 star case with all three private, by a direct one-for-two augmentation.

For each T prepay one edge f(T), taking the unique private edge where it exists. In the K4 star case prepay a packed edge ab and the U-spoke xc opposite this edge, leaving a wedge ca,cb free. This pays two edges. Other cases leave the same form of free wedge ca,cb, paying one. Write F for all free wedge edges and U' for the U edges retained. Every remaining triangle uses at least two F edges. Construct the graph D on F with adjacency if the two vertices make a triangle with U'. Also forbid triples forming a triangle in F.

Decisive claim to attack. There exists P and f for which D has a stable set avoiding the forbidden triples of size at least |P| + (# K4 star cases). Equivalently after isolating all star wedges by choices, the others have a stable set of half size avoiding the triples. Do not require choosing exactly one per wedge. The proof goal is to trace odd and dense obstructions in D by simultaneous alternative private triangle augmentations of P.

End check. Such a stable set S has S union U' triangle-free. Its complement has size at most 3|P| + (# star cases) - |S| <= 2|P|. The isolation variant is only a sufficient condition if triples involving star wedges are also controlled. No earlier work inspected when recording this.
