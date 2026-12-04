# The two-vertex cover calculation for the maximal building set

[Script](../macaulay2/two-vertex-cover.m2) · [Run instructions](../README.md#reproduce-the-calculations)

The proof for $U_{5,10}$ uses the following local claim. Let $R\subseteq[10]$ have at least four elements. Suppose a degree-one class restricts to a square-zero class on every four-set in $R$, over a field of characteristic different from two. Write $a_P$ for its pair coefficients. If some $a_P$ on $R$ is nonzero, the graph defined below has a vertex cover of size at most two. This is the only computer-assisted step in the Gröbner-basis obstruction.

## The graph and the four local models

For each triple or four-set $X$, write $s_X$ for the sum of the simplicial coefficients on subsets of $X$. For $F=P\sqcup\{i,j\}$ with $|P|=2$, put

$$
w_{F,P}=a_P+s_F-s_{P\cup\{i\}}-s_{P\cup\{j\}}.
$$

The four-flat equations in the paper give

$$
s_X^2=\sum_{P\subset X,\ |P|=2}a_P^2\quad(|X|=3,4),\qquad a_P w_{F,P}=0.
$$

Let $B$ be the graph on $R$ whose edges are pairs $P$ with $w_{F,P}=0$ on **every** four-set $F$ containing $P$ in $R$. In particular, $a_P\ne0$ implies $P\in B$.

A graph with no vertex cover of size two contains $K_4$, $C_5$, $K_3\sqcup K_2$, or $3K_2$ as a subgraph (not necessarily induced). In the bipartite case this follows from König's matching theorem. An odd cycle of length at least seven contains $3K_2$. If there is a triangle and an edge disjoint from it, there is a $K_3\sqcup K_2$. Otherwise, each triangle vertex must have an outside neighbor, since the other two vertices do not cover the graph. One, two or three distinct choices of neighbors give $K_4$, $K_3\sqcup K_2$, or $3K_2$, respectively.

## What the script verifies

Fix one of these four graphs $H$. On its vertex set, enumerate the **nonempty support** $S$ of the pair coefficients. A support means exactly the set on which $a_P\ne0$; it need not be contained in $E(H)$.

- Set coefficients outside $S$ to zero and normalize the first coefficient in $S$ to one by homogeneity. A triple meeting no supported pair has sum zero by the triple equation.
- For each four-set $F$, every pair in $S\cup E(H)$ contained in $F$ forces $w_{F,P}=0$. Equate the resulting expressions for $s_F$ and impose its square equation. If there are no such pairs, no equation has to be retained: all pair coefficients on $F$ vanish, and $s_F=0$ is possible.
- Work over $\mathbb Z$, adding the equation $2t\prod_{P\in S}a_P=1$. If $1$ belongs to the resulting ideal, this support is impossible over **every** field in which $2$ is nonzero. The argument does not infer a result over $\mathbb Z$ from a computation over $\mathbb Q$.
- First test supports restricted to individual four-sets, then test every surviving support on $V(H)$. A nonzero restriction can be normalized independently. The [output table](../README.md#expected-output) gives the sizes before and after this pruning. All remaining ideals contain $1$.

## From $V(H)$ back to $R$

The calculation shows that all pair coefficients within $V(H)$ vanish. For $P\in E(H)$ and distinct $i,j$ outside $P$, substitute $w_{P\cup\{i,j\},P}=0$ in the square equation and use the two triple equations. This gives

$$
a_{\{i,j\}}^2=2(s_{P\cup\{i\}}-a_P)(s_{P\cup\{j\}}-a_P).
$$

For $i\in V(H)$ choose an edge $P$ of $H$ avoiding $i$. Then $a_P=s_{P\cup\{i\}}=0$, so $a_{\{i,j\}}=0$ for $j\notin V(H)$. Now take $i,j$ both outside $H$ and apply the same identity with any edge $P$ of $H$. The triple equations and the vanishing just proved again give $a_{\{i,j\}}=0$. Thus the existence of $H$ would force all pair coefficients on $R$ to vanish, proving the claim.
