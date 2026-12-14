# Reaching a prescribed pair and several price levels

Ordinary deductions. These are conditional results. In particular all uses of a canonical residual are explicit and the unrestricted weighted conjecture remains open.

Let F be a finite family of triples, with q=τ(F), and suppose every proper subfamily satisfies the packing inequality and every proper tight subfamily is a union of allowed blocks. This includes the setting of a smallest combined obstruction H, and its own proper subfamilies. A weaker input suffices in the first lemma.

## Reaching one prescribed pair

For any supported pair c, a packing of at least ceil(q/2) members uses c. Only the inequality and tight-case classification for residuals R(T) with T containing c are needed.

Indeed choose any T containing c. Unless appending T to a maximum of R(T) achieves the bound, q is odd and
\[
   2ν(R(T))=τ(R(T))=q-3.
\]
This follows by buying all pairs of T for the lower bound and using the residual inequality for the upper bound. Some page S other than T uses c since otherwise the other two pairs of T and an R(T) optimum cover F. Apply the local claim of nonextendable.md to S. Two appended pages, including S, reach ceil(q/2).

More generally, given a prescribed packing P and one pair c supported by the members avoiding P, we can reach a packing containing P and using c of size at least ceil((q−|P|)/2). The residual cost is at least q−3|P|. Apply the first lemma there.

## Prices

Fix any minimum pair cover C. For a packing the price collected is the sum, over its members, of the largest price of a C pair in that member. Different members necessarily use distinct pairs. Let all labels have baseline price b≥0, with additional premiums a_1≥a_2≥...≥a_s>0 on s distinct labels. We claim a packing collects at least half the total price in any of the following cases.

- s≤3.
- s=4 and q even.
- s=4 and the members meeting at least one of the four premium labels admit a packing of size three.

For any subset D of C, the members meeting D have cost |D| by replacement in C. When q≥3, among the members meeting any three labels including the first there is a pair-disjoint pair T,S with T using the first. Indeed if there is only one member T through the first label and it meets every member of the three-label family, the other sides of T cover that family, impossible. Any member besides T does not use the first label. If there are at least two members uvx,uvy through the first label uv, every member meeting both uses uv or xy. So they cannot both meet the whole three-label family of cost three.

For s=0 the result follows by reaching any supported pair, or directly when F is empty. For s≤2 reaching the highest-priced label with ceil(q/2) members suffices.

For s≥3 choose T,S as above from the three highest labels. The second member S uses a label d of premium at least a_3. Prescribe T and reach d in the residual. This gives at least ceil((q−1)/2) members and premium at least a_1+a_3. For q even this proves the claim since a_1+a_3≥a_2+a_4, taking a missing fourth premium as zero.

For q odd and s=3, average that packing with a packing of size at least ceil(q/2) using the first label. The average size is at least q/2 and average premium at least a_1+a_3/2, sufficient. One of the packings therefore achieves the required total.

For q odd and s=4 with a three-member premium packing, prescribe two of those members and reach a premium label of the third in the residual. This gives size at least ceil((q−2)/2) and premium at least a_2+a_3+a_4. Again average with a packing of size at least ceil(q/2) using the first label. This proves the last case.

## Scope

The conclusion concerns a common baseline with up to the indicated number of higher prices. No bound on the total number of labels was used. With four premium labels in odd order, failure of the last test would leave a premium family of cost four and rank at most two, necessarily canonical under the stated input. Arbitrary prices need a further argument.
