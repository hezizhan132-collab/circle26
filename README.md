# Bounds for the sum of 26 disk radii in a square

Mr.He, PhD Candidate, Department of Chemistry, Fudan University. The manuscript describes the assistance provided by OpenAI Codex.

The objective is the sum of the radii of 26 positive-radius disks with disjoint interiors in the unit square. The manuscript and its reproducibility package establish a feasible lower bound above 2.63598308491760778318 and an upper bound of 40536309/15200000. Subsequent computational supplements give an upper bound of 2.6667 and study the exact 78-contact class. Global optimality in that class is open.

## Lean verification

Use the pinned Lean 4.8.0 toolchain and run this command at the repository root.

    lean -j1 -M 2800 Circle26.lean

Lean checks the rational witness and finite arithmetic statements, including the manuscript's 276-entry table. The geometric reduction to the table and the later 78-contact exclusions have separate proofs and Python verifiers.

## Reproducing the computational results

Start with the PDF in paper/ and the README inside certificates/Circle26-repro-v2.zip for the manuscript. Each subsequent archive should be extracted to a separate directory. The fixed-contact-optimum archive treats the specified contact graph. For the latest 78-contact results, extract Circle26-78-corner-closure.zip and run python verify.py inside it using ordinary Python 3.9 or later with assertions enabled. This replays the incremental checks on 8,471 input branches. The preceding geometric and catalogue certificates are included in certificates/.

The latest scan excludes 6,277 additional branches, leaving 2,194 open. The bound remains 2.6667. The manuscript, finite Lean certificate and subsequent computational results refer to these distinct stages.
