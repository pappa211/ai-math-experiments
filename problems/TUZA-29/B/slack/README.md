# Critical subfamilies at cost one below equality

This is a diagnostic. For an arbitrary family F of triples select only those connected by shared pairs, with τ=2ν−1≥3, for which deleting any one member lowers τ. The six-point scan is exhaustive, the other two use greedy deletion on random families with the fixed generator seed in the source.

    clang++ -std=c++17 -O3 B/slack/probe.cpp -o scratch/profiles
    scratch/profiles 6
    scratch/profiles 7 250000
    scratch/profiles 8 45000

The logs in checks/profiles6.log through profiles8.log show one example per coarse type. Type fields include the cost t, a common point indicator, the number of points, members and supported pairs and existence flags for a compulsory pair, a two-pair blocker, a pair of multiplicity one, or a member that does not extend to any maximum. Numeric counts for these flags, minimum side multiplicity and the count tf of members whose sides are all in one optimum refer only to the displayed example. The connected counter is restricted to the cost and criticality prefilter. No uniqueness or isomorphism is intended. Every selected example has a pair of multiplicity one. This last observation is not an induction premise.

In a smallest combined failure H with rank h, every critical subfamily of cost 2h−1 has rank h. Its maxima individually avoid every side and realize every prescribed member. Each H member, even one outside that subfamily, meets at least two pairs of some one component of the subfamily. Indeed, otherwise choose maxima independently avoiding each point of contact, and append the H member. The tight components are canonical, so the only possible genuinely external interactions use the unique component of cost one less than twice its own rank. The open problem is to control all those interactions.
