# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bob’s winning strategy in Erdős’s biased clique-building game

## Original statement

    Does Bob have a winning strategy for every integer $n>3$ in the following game? When all the edges have been coloured, let $G_R$ and $G_B$ be the graphs on all $n$ vertices whose edges are red and blue, respectively. Let $\omega(G)$ be the number of vertices in a largest clique of $G$. Bob wins exactly when $\omega(G_B)>\omega(G_R)$. Alice wins when her largest clique is at least as large as Bob’s, including a tie.

## Source or original work

    Paul Erdős, recorded by Richard K. Guy (1983) and indexed by Thomas F. Bloom as Erdős Problems 778, the clique-building question with two edges per Bob turn.

## Definitions and assumptions

    Start with all edges of the complete graph $K_n$ uncoloured. Alice moves first and the players alternate turns. On each turn Alice must colour exactly one uncoloured edge red. Bob must colour exactly two distinct uncoloured edges blue whenever at least two remain. If exactly one edge is uncoloured at the start of Bob’s turn, he must colour that edge blue. The game ends as soon as no uncoloured edge remains.
