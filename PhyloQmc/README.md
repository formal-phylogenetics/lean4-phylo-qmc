# What only the papers on Quartet MaxCut and the methods built on it share

The library of this repository: the divide and conquer framework of Quartet MaxCut (Snir, Rao 2010,
Sections 2.2 to 2.5), which two or more papers of the family use and no other paper of their hubs
does. Trees as the sides of their splits, quartet trees, the trees on a subset of the taxa and the
star tree are in the root library `Phylogenetics`.

| Module | Content | Used by |
| --- | --- | --- |
| `Amalgamation/Graph` | The quartet graph: the weights of the bad edges (`badEdge`) and of the good edges (`goodEdge`) for weighted quartet trees, the objective of a cut (`cutObjective`, Snir, Rao 2010, Eq. 1), and the six edges of one quartet tree (`badEdge_goodEdge_single`) | QMC, TREE-QMC |
| `Amalgamation/Cases` | The four cases of a quartet after a split of the taxa (`Satisfied`, `Violated`, `Unaffected`, `Deferred`, `quartet_cases`), the quartets that every tree with the split decides (`discard`), and the one tree on three taxa or fewer (`eq_of_card_le_three`) | QMC, TREE-QMC |
| `Amalgamation/Conquer` | The subproblems with an artificial taxon (`toSide`, `liftSide`), the reading of a quartet tree in a subproblem (`IsLift`, `exists_isLift`), the join of the trees of two subproblems (`conquer`, `conquer_spec`), and the quartets the join displays (`displays_conquer_left`, `displays_conquer_right`) | QMC, TREE-QMC |

The declarations are in the root's namespace `Phylogenetics.Amalgamation`. `Amalgamation/Conquer`
keeps `Phylogenetics.Amalgamation.starTree`, `mem_starTree` and `isUnrootedTree_starTree` as
deprecated aliases of the root's `Phylogenetics.starTree`, `mem_starTree` and
`isUnrootedTree_starTree`.

## References

* S. Snir, S. Rao, *Quartets MaxCut: A Divide and Conquer Quartets Algorithm*, IEEE/ACM Trans.
  Comput. Biol. Bioinform. 7 (2010) 704–718.
* E. Avni, R. Cohen, S. Snir, *Weighted Quartets Phylogenetics*, Syst. Biol. 64 (2015) 233–242.
* Y. Han, E. K. Molloy, *Improving quartet graph construction for scalable and accurate species tree
  estimation from gene trees*, Genome Res. 33 (2023) 1123–1134.
