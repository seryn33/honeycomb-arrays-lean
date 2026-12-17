/-
Copyright 2026 Samuel De Queiroz (Prompt ID)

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

public import HoneycombArrays.Reduction

/-!
# Proved statements

Comparator checks that these declarations have exactly the statements of `Challenge.lean`.
-/

public section

namespace HoneycombArrays

/-- **Radius bound.** Every honeycomb array has radius at most $41$ (at most $83$ dots).
The previously published bound is $r \le 643$. -/
theorem radius_le_41 {r : ℕ} {A : Finset (Fin 3 → ℤ)} (h : IsHoneycomb r A) : r ≤ 41 := by
  exact FC3Honey.tight_bound h

/-- There are finitely many honeycomb arrays up to symmetry. -/
theorem finite_orbits : (orbit '' {A | ∃ r : ℕ, IsHoneycomb r A}).Finite := by
  exact FC3Honey.finite_family

/-- There are at least twelve honeycomb arrays up to symmetry. -/
theorem twelve_le_orbits : 12 ≤ (orbit '' {A | ∃ r : ℕ, IsHoneycomb r A}).ncard := by
  exact FC3Honey.lower_bound

end HoneycombArrays
