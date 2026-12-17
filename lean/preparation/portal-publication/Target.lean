import Mathlib

/-
Copyright 2026 The Formal Conjectures Authors.
Licensed under the Apache License, Version 2.0.
https://www.apache.org/licenses/LICENSE-2.0

The board, game recursion, and clique score are adapted from Formal Conjectures,
FormalConjectures/ErdosProblems/778.lean at commit 9bc65daced6ad17f08f3fada894af359ce75c38b.
The definitions are packaged as a standalone Mathlib target.
-/

/-- The uncoloured initial board, consisting of the unordered edges of the complete graph. -/
abbrev erdos778Board (n : ℕ) : Finset (Sym2 (Fin n)) :=
  (⊤ : SimpleGraph (Fin n)).edgeFinset

/-- Alice can force her terminal winning condition. The remaining turn budget starts at
the number of edges. Each legal turn with a positive quota uses at least one edge. -/
def erdos778AliceCanForce (n aliceQuota bobQuota : ℕ)
    (aliceWins : Finset (Sym2 (Fin n)) → Finset (Sym2 (Fin n)) → Prop) :
    ℕ → Bool → Finset (Sym2 (Fin n)) → Finset (Sym2 (Fin n)) → Prop
  | 0, _, red, blue => aliceWins red blue
  | turns + 1, aliceToMove, red, blue =>
    let free := erdos778Board n \ (red ∪ blue)
    if free = ∅ then aliceWins red blue
    else if aliceToMove then
      ∃ move ⊆ free, move.card = min aliceQuota free.card ∧
        erdos778AliceCanForce n aliceQuota bobQuota aliceWins turns false (red ∪ move) blue
    else
      ∀ move ⊆ free, move.card = min bobQuota free.card →
        erdos778AliceCanForce n aliceQuota bobQuota aliceWins turns true red (blue ∪ move)

/-- The clique number on the full vertex set with the given colour's edges. -/
def erdos778CliqueNumber {n : ℕ} (edges : Finset (Sym2 (Fin n))) : ℕ :=
  (SimpleGraph.fromEdgeSet (edges : Set (Sym2 (Fin n)))).cliqueNum

/-- This finite game has complementary terminal payoffs, so Bob can force a win precisely
when Alice cannot force hers. The first move is Alice's and both colour classes start empty. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, n > 3 →
    ¬ erdos778AliceCanForce n 1 2
      (fun red blue => erdos778CliqueNumber blue ≤ erdos778CliqueNumber red)
      (erdos778Board n).card true ∅ ∅
