/-
Copyright 2026 Samuel De Queiroz (Prompt ID)

Portions (the definitions `IsHoneycomb` and `orbit`) are copied from
google-deepmind/formal-conjectures, commit e7cc25ef,
FormalConjectures/Arxiv/0911.2384/HoneycombArrays.lean:
Copyright 2026 The Formal Conjectures Authors.
Licensed under the Apache License, Version 2.0.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib

/-!
# Definitions for honeycomb arrays

The definitions of google-deepmind/formal-conjectures, file
`FormalConjectures/Arxiv/0911.2384/HoneycombArrays.lean`, restated over Mathlib only.
-/

@[expose] public section

namespace HoneycombArrays

/-- A centered honeycomb array of radius $r$: $2r+1$ integer points of the plane $x+y+z=0$,
each coordinate takes every value in $[-r, r]$ exactly once, and no two ordered pairs of distinct
points have the same difference. Copied verbatim from
`FormalConjectures/Arxiv/0911.2384/HoneycombArrays.lean` (google-deepmind/formal-conjectures,
commit `e7cc25ef`), Apache License 2.0. -/
def IsHoneycomb (r : ℕ) (A : Finset (Fin 3 → ℤ)) : Prop :=
  A.card = 2 * r + 1 ∧
    (∀ p ∈ A, p 0 + p 1 + p 2 = 0) ∧
    (∀ i : Fin 3, A.image (fun p => p i) = Finset.Icc (-(r : ℤ)) (r : ℤ)) ∧
    ∀ p ∈ A, ∀ q ∈ A, ∀ u ∈ A, ∀ v ∈ A,
      p ≠ q → u ≠ v → p - q = u - v → p = u ∧ q = v

/-- The images of $A$ under the twelve symmetries fixing the centre of the hexagonal grid:
permutations of the three coordinates, with or without a global sign change. -/
def orbit (A : Finset (Fin 3 → ℤ)) : Set (Finset (Fin 3 → ℤ)) :=
  {B | ∃ σ : Equiv.Perm (Fin 3), ∃ ε : ℤ, (ε = 1 ∨ ε = -1) ∧
    B = A.image (fun p i => ε * p (σ i))}

noncomputable instance (r : ℕ) (A : Finset (Fin 3 → ℤ)) : Decidable (IsHoneycomb r A) := by
  unfold IsHoneycomb
  infer_instance

/-- The identity symmetry fixes every array. -/
theorem mem_orbit (A : Finset (Fin 3 → ℤ)) : A ∈ orbit A := by
  refine ⟨Equiv.refl _, 1, Or.inl rfl, ?_⟩
  simp

end HoneycombArrays
