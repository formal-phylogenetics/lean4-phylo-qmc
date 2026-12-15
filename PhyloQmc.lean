module

public import PhyloQmc.Amalgamation.Cases
public import PhyloQmc.Amalgamation.Conquer
public import PhyloQmc.Amalgamation.Graph

/-! # What the papers on Quartet MaxCut and the methods built on it share

The divide and conquer framework of Quartet MaxCut (Snir, Rao 2010), which QMC, weighted QMC,
TREE-QMC and the methods built on them share and the other papers of their hubs do not:

* `PhyloQmc.Amalgamation.Graph`: the quartet graph of good and bad edges, and the objective of a
  cut;
* `PhyloQmc.Amalgamation.Cases`: the four cases of a quartet after a split of the taxa, and the
  quartets that the divide step decides;
* `PhyloQmc.Amalgamation.Conquer`: the subproblems with an artificial taxon, the reading of a quartet
  in a subproblem, and the join of the trees of two subproblems.

Every module of this library is under `PhyloQmc/`, and imports only Mathlib and `Phylogenetics`
(and, when its code needs them, the libraries of the hubs above it: lean4-phylo-combinatorics,
lean4-phylo-species-tree and lean4-phylo-network). Its declarations are in the root's namespace
`Phylogenetics.Amalgamation`. -/
