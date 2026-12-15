# Changelog

## 0.1.0

The divide and conquer framework of Quartet MaxCut, from lean4-phylogenetics 0.8.0, whose 0.9.0
deletes it. The declarations keep their names (`Phylogenetics.Amalgamation.*`) and statements, so that
a repository that used them changes only its imports and requires this library.

| Module of lean4-phylogenetics 0.8.0 | Module here |
| --- | --- |
| `Phylogenetics.Tree.Amalgamation.Graph` | `PhyloQmc.Amalgamation.Graph` |
| `Phylogenetics.Tree.Amalgamation.Cases` | `PhyloQmc.Amalgamation.Cases` |
| `Phylogenetics.Tree.Amalgamation.Conquer` | `PhyloQmc.Amalgamation.Conquer` |

The star tree stays in lean4-phylogenetics, as `Phylogenetics.starTree`, `Phylogenetics.mem_starTree`
and `Phylogenetics.isUnrootedTree_starTree` (`Phylogenetics.Tree.Star`). `PhyloQmc.Amalgamation.Conquer`
keeps `Phylogenetics.Amalgamation.starTree`, `mem_starTree` and `isUnrootedTree_starTree` as
deprecated aliases of them.

Requires lean4-phylogenetics 0.9.0 (`20f36114cc17a2e4a40c12185693c7ceef19c1ce`) and Mathlib
`v4.37.0-rc1`.
