# Honeycomb arrays: the radius bound $r \le 41$

Lean 4 (v4.35.0, Mathlib v4.35.0) proof that every honeycomb array has radius at most 41,
that there are finitely many honeycomb arrays up to symmetry, and that there are at least twelve.
The conjecture of Blackburn, Panoui, Paterson and Stinson ([arXiv:0911.2384](https://arxiv.org/abs/0911.2384),
Conjecture 1: exactly twelve arrays) remains open.

- `Challenge.lean`: the definitions (copied from google-deepmind/formal-conjectures) and the
  three advertised statements.
- `Solution.lean`: the same statements, proved.
- `HoneycombArrays/`: the proof development (`Defs.lean`, `Reduction.lean`). `Reduction.lean` also proves
  the classification of the radii 0 to 3 and a reduction of the conjecture to the radii 4 to 41.
- `comparator.json`, `formalization.yaml`: Palomar metadata.

Build: `lake exe cache get`, then `lake build` (`HoneycombArrays.Reduction` takes about 270 s).
The proofs were produced with substantial assistance from AI models under the author's supervision.
See `formalization.yaml` for the scope, prior work and limitations. Apache License 2.0.
