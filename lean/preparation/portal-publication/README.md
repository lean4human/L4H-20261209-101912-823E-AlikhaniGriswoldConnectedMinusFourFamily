# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Alikhani and Griswold’s question on infinitely many connected graphs with domination root −4

## Original statement

    Are there infinitely many pairwise nonisomorphic finite simple undirected connected graphs $G$ with $D(G,-4)=0$? Equivalently, does every $N\in\mathbb{N}$ admit a graph of this kind with more than $N$ vertices?

## Source or original work

    Saeid Alikhani and Max Griswold, On the Integer Domination Root Conjecture, arXiv:2608.00109v1 (2026). §4, item 3, printed and PDF p. 5. Section 1 on p. 1 gives the graph convention and defines the domination polynomial.

## Definitions and assumptions

    For $S\subseteq V(G)$ to dominate $G$, every vertex outside $S$ must have a neighbor in $S$. The ordinary domination polynomial is
    $$
    D(G,x)=\sum_{\substack{S\subseteq V(G)\\S\text{ dominates }G}} x^{|S|}.
    $$
    Connectedness is required of $G$. All dominating subsets contribute, each with weight $x^{|S|}$.
