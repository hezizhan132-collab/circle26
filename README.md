# Maximizing the sum of the radii of twenty-six disks in a square

**Mr.He** · PhD candidate, Department of Chemistry, Fudan University  
Research preprint · 14 December 2026 · Lean 4.8.0

[Read the paper](Circle26.pdf) · [Theorem statements and axiom reports](THEOREMS.txt) · [中文复核指南](VERIFICATION.zh-CN.md)

**[Download the complete Lean proof](https://github.com/hezizhan132-collab/circle26/releases/download/v1.0.0/Circle26-Lean.zip)** (156 MiB) · [Release v1.0.0](https://github.com/hezizhan132-collab/circle26/releases/tag/v1.0.0) · [LaTeX source and numerical checks](Circle26-paper-and-checks.zip)

## Result

Place 26 disks in the unit square, with disjoint interiors. Both the centers and the radii can vary. The preprint gives a computer-assisted proof that the known packing specified by Table 6 maximizes the sum of the radii. Equality holds precisely up to relabeling and the eight symmetries of the square.

The optimum lies strictly between the following rational endpoints.

```text
2.635983084917607783186569 < M₂₆ < 2.635983084917607783186570
```

The maximizing packing is an isolated real root of 78 contact equations. There are 58 contacts between disks and 20 contacts with the boundary. The exact comparison applies to all feasible packings, including competitors with different contacts. The decimal interval describes the precision of the printed value. The difference between the supremum and the score of the exact root is zero.

![The 26 disks in the unit square and the corresponding contact graph](packing26.png)

*Figure 1 from the preprint. The dashed segment from 20 to 23 marks an additional contact in a related rectangular packing. Those two disks are separated in the square.*

## Proof outline

The argument selects a maximizer of full contact rank and allows the shape of the rectangle to vary at fixed perimeter. A continuation argument leads to a 79-contact rectangle that retains the selected square contacts. Power-cell estimates and a verified finite classification reduce the problem to 20 parent graphs. Keeping all 79 contacts or omitting one gives 1,600 return tests. Two tests yield the same reference orbit. A further extremal argument excludes other orbits of maximizers.

## Inspect the Lean statements

| Entry point | What to look for |
|---|---|
| [Circle26Audited.lean](Circle26Audited.lean) | `Disk26.current_optimal`, `Disk26.unit_square` and `Disk26.gap_zero` |
| [EuclideanUnique.lean](EuclideanUnique.lean) | `Disk26.euclidean_unique` states the optimization problem and all cases of equality using real coordinates and distances. |
| [Circle26Results.lean](Circle26Results.lean) | `Disk26.combined` includes the later stability and path results. |

These files are direct copies of the entry points in the verification package. [The source archive](Circle26-Lean-source.zip) contains the Lean text and code for preparing the inputs. For a full build use **Circle26-Lean.zip** from Releases, which includes the compressed inputs, logs and instructions. GitHub's automatically generated source archives contain the repository files only.

## Reproduce the verification

The SHA-256 digest of `Circle26-Lean.zip` is

```text
8447a0417d2c8ddeb746863d2b283fb8a4f9db7fffe0d63bfc27418f9ff64908
```

Extract the archive into an empty directory. In that directory, run the following quick consistency checks with Python 3.10 or later.

```sh
sha256sum -c SHA256SUMS
python3 -B audit_release.py
python3 -B audit_release_tests.py
```

To compile the complete formal proof, use the pinned Lean 4.8.0 and mathlib v4.8.0 environment on Linux with a C11 compiler. Start from the extracted archive.

```sh
lake update
lake exe cache get
lake env python3 -B check.py --native --jobs 1
lake env python3 -B extend.py --jobs 1
lake env python3 -B sensitivity.py
lake env python3 -B bridge.py
lake env python3 -B results.py
```

The first build establishes global optimality. The second adds uniqueness. The last three verify the sharper error estimates, the double-ended path and the combined results. See the archive's README for parallel builds, empty-environment replays and the independent numerical checks.

## Earlier bounds

[Version 0.1.0](https://github.com/hezizhan132-collab/circle26/releases/tag/v0.1.0) records the initial bounds and partial verification. The original `paper/`, `certificates/`, `Circle26.lean` and `lean-verification-archived.txt` remain in this repository for reference. The earlier scripts and the upper bound 2.6667 describe that stage. Use the v1.0.0 release asset in a separate directory for the current proof.

## Trust and review status

The unconditional global theorem uses 526 closed Boolean decisions through Lean's `native_decide`. Its axiom report includes `Lean.ofReduceBool`, so the compiler and runtime are part of the trusted computation. With those equalities as explicit premises, `Disk26.BooleanAudit.combined_from_checks` uses only `propext`, `Classical.choice` and `Quot.sound`. The conditional proof of optimality was also replayed from an empty kernel environment. That replay checks the deduction from the premises.

The starting packing is credited to the [published table maintained by Eckard Specht](https://www.packomania.com/csqv/csqv.html). OpenAI Codex assisted with the mathematical arguments, implementation, formalization and writing. This preprint is offered for independent review.
