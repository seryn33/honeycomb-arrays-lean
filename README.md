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
- `.github/workflows/ci.yml`, `scripts/axiom-audit.lean.in`: continuous integration (source and metadata checks,
  build and axiom audit of the three advertised theorems and of the main auxiliary results,
  including `FC3Honey.early_classification` and `FC3Honey.reduction`).

Build: `lake exe cache get`, then `lake build` (`HoneycombArrays.Reduction` takes about 270 s).
Axiom audit: `lake env lean --stdin < scripts/axiom-audit.lean.in`.
Source and metadata checks: `python3 scripts/check-lean-sources.py` and
`ruby scripts/validate-formalization.rb`. The CI does not run the comparator; run
`scripts/verify-comparator.sh` to check that `Solution.lean` proves exactly the statements of
`Challenge.lean`.

## Prior work and the 2012 thesis of A. Panoui

The previously published bound is $r \le 643$. It comes from Blackburn, Etzion, Martin and
Paterson ([arXiv:0811.3832](https://arxiv.org/abs/0811.3832), Corollary 12), whose numerical
computations exclude honeycomb arrays with $m \ge 1289$ dots, i.e. $r \ge 644$ since $m = 2r+1$.
Blackburn, Panoui, Paterson and Stinson state the same bound explicitly: "shows that $r \le 643$"
(arXiv:0911.2384, Section 4).

The PhD thesis of Anastasia Panoui, *Wide-Sense Fingerprinting Codes and Honeycomb Arrays*,
Royal Holloway, University of London, February 2012 (supervisor: Simon Blackburn), is publicly
available in the Royal Holloway repository:
<https://repository.royalholloway.ac.uk/file/0069d024-bc20-0d25-c1ab-ce87655766f0/8/2012panouiaphd.pdf>.
Chapter 7, "Honeycomb Arrays", pp. 109-135, is the relevant chapter. The thesis, which an earlier
version of `formalization.yaml` noted could not be accessed, has now been consulted in full.

- Definition 7.1.3 (p. 113) defines a honeycomb array of radius $r$ as a configuration of
  $n = 2r+1$ dots on the hexagonal grid with (a) every dot at distance at most $r$ from a fixed
  hexagon (the centre), (b) exactly one dot in each column and each diagonal in both directions,
  and (c) distinct vector differences between all pairs of dots. This is the centred form used
  here.
- Page 119 (Section 7.3.1) states: "In [11] Blackburn, Etzion, Martin and Paterson prove that the
  values of the radius $r$ for which there exist honeycomb arrays, are finite. In particular, the
  authors show that honeycomb arrays do not exist for $r \ge 664$." This corresponds to
  $r \le 663$, whereas the papers cited above give $r \le 643$. The thesis contains no stronger
  upper bound.
- Pages 125-127 (Section 7.3.2) present "the complete list of known honeycomb arrays up to
  radius $r = 14$", completing the enumeration up to $r = 14$ from the Costas array database
  (Table 7.2(b) gives $h(r) = 0$ for $r = 2, 5, 6, 8, 9, 11, 12, 14$). The summary of the thesis
  states: "all honeycomb arrays with $r \le 14$ are determined".
- For $r = 22$, one equivalence class is known, and the thesis notes (p. 131): "As it is not known
  yet whether the list of Costas arrays of order $n = 45$ is complete, there might be more
  honeycomb arrays of this size."
- The further searches reported on pp. 134-135 are restricted: an exhaustive search "for
  honeycomb arrays of radius $r = 31$ and less, having this type of symmetry" (p. 134), a search
  "up to radius $r = 98$ using Costas arrays that have been constructed using algebraic methods"
  and searches "for arrays of radius $r \le 325$, using the Costas arrays listed in Golomb and
  Taylor" (p. 135). They do not classify all arrays at those radii.

Combined with the bound $r \le 41$ proved here, the radii that remain to be classified are
$15 \le r \le 41$, that is 27 values of the radius, including $r = 22$, where a class is known but
exhaustiveness is not established.

The proofs were produced by an AI agent under the author's supervision and are checked by the Lean kernel. The additional verification was run by a separate AI assistant; there has been no independent human mathematical review of the proof.
See `formalization.yaml` for the scope, prior work and limitations. Apache License 2.0.
