# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bhargava’s face-magic hypercube module in positive even characteristic

## Original statement

    Let $R$ be a unital ring of positive even characteristic. For each integer $n\ge 0$, index the vertices of the $n$-dimensional hypercube of order two by subsets $S\subseteq\{1,\ldots,n\}$. An array $A=(a_S)$ with entries in $R$ is face-magic if there is a common face sum $C\in R$ such that
    \[
    a_S+a_{S\cup\{i\}}+a_{S\cup\{j\}}+a_{S\cup\{i,j\}}=C
    \]
    for every $S$ and distinct $i,j\in\{1,\ldots,n\}\setminus S$. Let $U_n(R)$ be the left $R$-module of these arrays under entrywise operations.
    
    Determine the structure of $U_n(R)$. Establish the following isomorphisms of left $R$-modules for every such ring:
    \[
    U_0(R)\cong R,\qquad U_1(R)\cong R\times R,\qquad
    U_n(R)\cong R\times R^n\times R\quad(n\ge 2).
    \]

## Source or original work

    Manjul Bhargava, The existence and uniqueness of magic-faced hypercubes, and applications to Khajuraho most-perfect magic squares, cubes, and hypercubes, arXiv:2609.26762v1 (2026). §6.2, printed p. 29, first bullet in the closing list of questions (“What is the structure of the R-module … when the characteristic is even and positive?”). The face-sum condition is equation (4) on p. 12.

## Definitions and assumptions

    Let $R$ be a unital ring whose characteristic $c$ is a positive even integer. The array entries may be arbitrary elements of $R$, with repetitions allowed.
