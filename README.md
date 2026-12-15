# Quartet MaxCut and the methods built on it, in Lean

[![CI](https://github.com/formal-phylogenetics/lean4-phylo-qmc/actions/workflows/ci.yml/badge.svg)](https://github.com/formal-phylogenetics/lean4-phylo-qmc/actions/workflows/ci.yml)

The Lean library `PhyloQmc`: what the papers on Quartet MaxCut (Snir, Rao 2010) and the methods built
on it share, and the other papers of their hubs do not. These methods build a tree from quartet trees
by divide and conquer: they split the taxa by a cut of the quartet graph, solve each side as a
subproblem in which one artificial taxon stands for the other side, and join the two trees.

This repository is a library of the collection rooted at
[lean4-phylogenetics](https://github.com/formal-phylogenetics/lean4-phylogenetics), under three hubs,
whose catalogs list the papers of this family:
[lean4-phylo-combinatorics](https://github.com/formal-phylogenetics/lean4-phylo-combinatorics), in its
family
[Quartet amalgamation and optimization](https://github.com/formal-phylogenetics/lean4-phylo-combinatorics#3-quartet-amalgamation-and-optimization)
(QMC, weighted QMC),
[lean4-phylo-species-tree](https://github.com/formal-phylogenetics/lean4-phylo-species-tree), in its
family
[Quartet inference](https://github.com/formal-phylogenetics/lean4-phylo-species-tree#1-quartet-inference)
(TREE-QMC, weighted TREE-QMC), and
[lean4-phylo-network](https://github.com/formal-phylogenetics/lean4-phylo-network), in its family
[Tree of blobs](https://github.com/formal-phylogenetics/lean4-phylo-network#5-tree-of-blobs)
(TOB-QMC). Each paper has a repository of its own, which requires this library once it uses it:
[lean4-qmc](https://github.com/formal-phylogenetics/lean4-qmc) and
[lean4-tree-qmc](https://github.com/formal-phylogenetics/lean4-tree-qmc) do. The library has the
quartet graph of good and bad edges and the objective of a cut, the four cases of a quartet after a
split of the taxa, the subproblems with an artificial taxon, the reading of a quartet in a
subproblem, and the join of two trees; its [README](PhyloQmc/README.md) lists the modules and the
papers that use each. Trees, quartets and the star tree with which QMC starts are in the root library
`Phylogenetics`.

The collection's
[conventions](https://github.com/formal-phylogenetics/lean4-phylogenetics/blob/main/docs/CONVENTIONS.md) and
[workflow](https://github.com/formal-phylogenetics/lean4-phylogenetics/blob/main/docs/WORKFLOW.md)
are in the root. Each paper is formalized with the
[formalize-math-paper](https://github.com/vltanh/formalize-math-paper) skill: its results are proved
by the paper's own arguments, and an audit reports its errors and gaps.

## Building

```sh
lake exe cache get
lake build
lake build Phylogenetics
lake env lean scripts/Audit.lean
```

Lean and Mathlib `v4.37.0-rc1`. [`lakefile.toml`](lakefile.toml) requires lean4-phylogenetics at the
commit of the train and, of the libraries of the hubs above this one, only those that its code
imports, so that a paper of one hub that uses it requires no library of the other hubs.
The audit, [`scripts/Audit.lean`](scripts/Audit.lean), checks that every declaration of this library
and of the library it requires uses only Lean's standard axioms; `python3 scripts/gen_audit.py`
writes its `import all` lines. CI builds the library, runs the audit and checks the Markdown tables.
[`CHANGELOG.md`](CHANGELOG.md) lists the versions.

## Credits

- Maintainer: The-Anh Vu-Le, who chose the papers and decided the libraries' boundaries and the
  layout.
- Formalization: Claude Opus 5.5 (`claude-opus-5-5`, Anthropic), in Claude Code. Each paper's
  repository credits its own.
- Review: no person has reviewed the proofs; Lean's kernel checks them.

## License

Apache-2.0: [LICENSE](LICENSE).
