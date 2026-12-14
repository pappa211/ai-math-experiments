# C4 independent assessment after C3

Written after the C3 review and the C4 statement, before reading C/C4-proof.md.

The only new case in the statement is a reciprocal pair A=(c; a,b | d), B=(c; d,e | a) with be a packed spoke. Its owner F has its third vertex t off the K5. By symmetry F=(e; b,t | h) with h=d or h outside the K5, since ba and bc are packed. The pair alone induces a K5, with precisely bd,ad,ae residual. No C3 argument directly disposes of the triangle cbe.

The C3 non-gain exclusion still applies to any common-tip conflict at b or e whose outside center lies off the five vertices. At b the exceptional center e would require the owner F and h=d, and at e the exception would require F centered b. In either case cbe is the triangle in question. One can cover the internal constraints by choosing ca,cd,be. This consumes a spoke of F. Its other spoke et may have external obligations, so the C3 forest argument cannot simply take be for free. If F is itself reciprocal, its local allocation also needs checking.

Alternatively, select both spokes of A, leaving cd,ce exposed. Every internal triangle is covered. A conflict of cd at d with K=(u; d,s | a) would invite the K4 on c,a,b,e, the triangle cdu, the page dsa, and the page bth of F. These four blocks have a plausible promotion when cu is free, but cu may be a further packed spoke. Its owner's page could meet the page of F, for instance when it has base endpoint t with common tip h. The symmetric attempt exposing A has the additional possible overlap on bd when h=d. Thus a proof relying on such an exchange should check the fourth owner's base, the possibility of a further owner, and every shared edge explicitly. If the proposed method selects exactly one spoke per reciprocal partner in some cases, check also that the bound on outgoing paid degree in the unpaired graph still holds.

I have not obtained a counterexample or a complete independent proof. The above identifies what I would challenge. Even if C4 holds, it lacks a general reduction ensuring the block exclusion and the existence of private pages.
