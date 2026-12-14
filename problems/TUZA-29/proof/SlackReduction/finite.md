# Exploratory check of two simultaneous blocked wedges

Ordinary computation with trusted native code. No independent verification. The proposed general statement is open.

In a smallest combined failure H of rank h choose any supported ab and two distinct tips c,d. In F=H−ab, no h-packing can avoid both ac and bc because abc could be appended, and likewise for ad,bd. Yet τ(F)=2h−1, ν(F)=h and no subfamily of rank below h can cost 2h−2 or more. The same requirements hold after shrinking F to a critical core preserving this cost. Thus it would suffice to show that a family F with these two packing prohibitions and rank h either costs at most 2h−2 or contains such a subfamily.

The independent-of-classification checker two_tips.cpp found no exceptions through eight points for h in {2,3,4}. The vertices a,b,c,d are numbered 0,1,2,3. Additional isolated vertices have no effect. Start with all triples lacking 01, include or exclude the first remaining triple, and on inclusion remove each potential addition that would make an (h+1)-packing or an h-packing avoiding one of the two wedges. The cost test branches on the three sides of the first member. When the union of allowed triples costs at most 2h−2 it gives an upper bound for all completions. When required triples already cost at least 2h−1, search inside them for a subfamily of rank below h with cost at least 2h−2. Every such restriction must omit at least one member of a displayed h-packing if there is one. A successful search excludes all completions. The rank and cost tests use no structural premises.

From the campaign root after sourcing the environment, replay with

    clang++ -std=c++17 -O3 -Wall -Wextra proof/SlackReduction/two_tips.cpp -o proof/SlackReduction/two_tips
    proof/SlackReduction/two_tips 8 2
    proof/SlackReduction/two_tips 8 3
    proof/SlackReduction/two_tips 8 4

Observed output

    n=8 h=2 nodes=4539 border_checks=452 exception=0
    n=8 h=3 nodes=632287 border_checks=7214 exception=0
    n=8 h=4 nodes=32531427 border_checks=0 exception=0

In particular at h=4 even the two packing prohibitions and rank bound suffice here to imply the low total cost. The combined reduction through rank four also uses the spanning bound of review/Spanning/review.md. The computations do not bound rank in the general question. The files tips.cpp, no_class.cpp and loose.cpp are earlier diagnostics, superseded for this check.
