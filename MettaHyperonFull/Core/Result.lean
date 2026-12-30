-- SPDX-FileCopyrightText: 2026 MesTTo
-- SPDX-License-Identifier: Apache-2.0

/-
Module: MettaHyperonFull.Core.Result
Layer: Core
Purpose: The four evaluation outcomes from the Hyperon specification: an ordinary value, `Empty` (prune
  the branch), `NotReducible` (no rule applied), or an `Error`. Also reifies an outcome back into the
  atom that represents it. The nondeterministic result list and binding pairing are handled in later
  modules.
Imports: MettaHyperonFull.Core.Atom
Trusted boundary: none
Main exports: EvalStatus, EvalStatus.toAtom
Open obligations: none
-/
module

meta import MeTTailCore.Tools.ReprMatchers
public import MettaHyperonFull.Core.Atom

@[expose] public section

namespace Metta

/-- The four evaluation outcomes from the Hyperon spec: an ordinary value, `Empty` (prune branch),
    `NotReducible` (no rule applied), or an `Error`. The nondeterministic result list and binding
    pairing are handled in later modules. -/
inductive EvalStatus where
  | value : Atom → EvalStatus
  | empty : EvalStatus
  | notReducible : Atom → EvalStatus
  | error : Atom → String → EvalStatus
derive_exposed_repr _root_.Metta.EvalStatus
deriving instance BEq, Inhabited for _root_.Metta.EvalStatus

/-- Reify an `EvalStatus` back into the atom that represents it: a value as itself, `empty` as the
    `Empty` symbol, `notReducible` as its atom, and `error` as `(Error a "msg")`. -/
def EvalStatus.toAtom : EvalStatus → Atom
  | EvalStatus.value a => a
  | EvalStatus.empty => Atom.empty
  | EvalStatus.notReducible a => a
  | EvalStatus.error a msg => Atom.expr [Atom.sym "Error", a, Atom.gnd (Ground.str msg)]

end Metta
