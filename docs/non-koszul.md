# A non-Koszul Chow ring on the six-cycle

[Script](../macaulay2/non-koszul.m2) · [Run instructions](../README.md#reproduce-the-calculations)

Let $E=[6]$ and let $M=U_{5,6}$, the cycle matroid of the six-cycle. The building set consists of the atoms and the nine flats

$$
12,\quad 34,\quad 56,\quad 123,\quad 124,\quad 345,\quad 1234,\quad 3456,\quad E.
$$

A string of digits denotes a subset. Its closure is itself if it has size at most four, and is $E$ otherwise.

1. **Building set and completeness.** The family contains the atoms and the top, hence all irreducibles, and the script checks that intersecting members have join in the family. For each member, the closures of all its increasing prefixes belong to the family. This certifies completeness for the natural order.
2. **Flagness.** A minimal nonface of size at least three must be an antichain of pairwise nested vertices. The script checks that each such triple has join outside the family and that no such four-element antichain exists. This also excludes larger ones.
3. **The ring.** In the Gaiffi–Feichtner–Yuzvinsky presentation, eliminate an atom variable $x_i$ by substituting the negative sum of the variables indexed by nonatoms containing $i$. Flagness allows all remaining relations to be obtained from nonnested pairs.
4. **The computation.** The script computes the first three steps of the minimal graded free resolution of the residue field over this Chow ring $A_{\mathbb Q}$. In homological degree three there is exactly one generator of internal degree four. Koszulity would require all generators at this step to have degree three.

## Why the conclusion holds over every field

The integral Gaiffi–Feichtner–Yuzvinsky basis makes each graded piece of the integral Chow ring free over $\mathbb Z$. In internal degree four, the reduced bar complex is therefore a complex of finite free abelian groups. Its base change to a field $k$ computes $\operatorname{Tor}^{A_k}_*(k,k)_4$. In homological degree three its homology dimension is the size of the chain group minus the ranks of the two adjacent differentials. Reduction modulo a prime cannot increase either rank; extension of fields preserves rank. Thus

$$
\dim_k \operatorname{Tor}^{A_k}_3(k,k)_4
\ \geq\ \dim_{\mathbb Q}\operatorname{Tor}^{A_{\mathbb Q}}_3(\mathbb Q,\mathbb Q)_4=1.
$$

This proves non-Koszulity in every characteristic without assuming that all graded Betti numbers are independent of the field.
