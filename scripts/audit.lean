import Solution

/-!
Axiom audit for CI. Prints the axioms of the three advertised theorems and fails if any of them
depends on an axiom other than `propext`, `Classical.choice` and `Quot.sound`
(in particular on `sorryAx`).
-/

open Lean in
run_cmd do
  let allowed : List Name := [``propext, ``Classical.choice, ``Quot.sound]
  let targets : List Name :=
    [``HoneycombArrays.radius_le_41, ``HoneycombArrays.finite_orbits, ``HoneycombArrays.twelve_le_orbits]
  for t in targets do
    let axs ← Lean.collectAxioms t
    logInfo m!"{t} depends on axioms: {axs.toList}"
    for a in axs do
      unless allowed.contains a do
        throwError "{t} depends on unexpected axiom {a}"
  logInfo "axiom audit passed"
