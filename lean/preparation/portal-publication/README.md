# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can tightness and spectral interlacing rule out a thirty-vertex six-regular abelian Cayley host of the Desargues graph?

## Original statement

    Do the tightness conditions of Lemma 6.1 together with Cauchy interlacing exclude the order $30$, degree $6$ candidate for an induced abelian Cayley host of the Desargues graph? More precisely, can any host $X$ as above satisfy both of the following?
    
    1. There is a set $W\subseteq\Gamma$ of size $10$ that is independent in $X$, and every vertex outside $W$ has exactly $3$ neighbors in $W$. For the adjacency matrix $A_X$ this is equivalent to
    $$
    A_X\left(\mathbf 1_W-\tfrac13\mathbf 1\right)
    =-3\left(\mathbf 1_W-\tfrac13\mathbf 1\right).
    $$
    Thus Lemma 6.1 requires an eigenvalue $-3$ given by a nontrivial character sum and places the centered indicator in its eigenspace.
    2. With adjacency eigenvalues $\lambda_0\geq\cdots\geq\lambda_{19}$ of $D$ and $\mu_0\geq\cdots\geq\mu_{29}$ of $X$, both counted with multiplicity, one has
    $$
    \mu_{i+10}\leq\lambda_i\leq\mu_i\qquad(0\leq i<20).
    $$
    
    Give a structural contradiction from these conditions or exhibit a host and a set that satisfy both. The Lean target asserts that the two conditions cannot hold simultaneously. Theorem 5.1 uses checked SAT exclusions to establish $\eta(D)=32$, and the computer-free Theorem 6.6 gives $\eta(D)\geq30$. The classification in Theorem 6.4 requires a host of odd order.

## Source or original work

    Rigobert Fokam Souop and Laurent Bitjoka, Degree deficiency, rigidity and a spectral obstruction for induced embeddings into abelian Cayley graphs, arXiv 2611.38617 version one, 2026. Section Eight, Problem Two, the question about excluding the tight order-thirty, degree-six candidate for the Desargues graph by Lemma Six dot One, possibly with interlacing. See Remark Six dot Seven.

## Definitions and assumptions

    Let $D$ be the Desargues graph. Its vertices are the two-element and three-element subsets of $\{1,2,3,4,5\}$, with adjacency given by containment of a two-element set in a three-element set. It has $20$ vertices, each of degree $3$. In decreasing order its adjacency eigenvalues consist of $3,2,1,-1,-2,-3$ with respective multiplicities $1,4,5,5,4,1$.
    
    Let $\Gamma$ be a finite abelian group of order $30$, written additively, and let $S\subseteq\Gamma\setminus\{0\}$ be an inverse-closed generating set of size $6$. In $X=\operatorname{Cay}(\Gamma,S)$, distinct $x,y$ are adjacent exactly when $x-y\in S$. Any induced copy of $D$ would lie in one component of $X$. A proper subgroup of a group of order $30$ has size at most $15$, so the host of an induced copy must be connected. The candidate is tight since $(30-20)\cdot6=20(6-3)$.
