-- SPDX-FileCopyrightText: 2026 MesTTo
-- SPDX-License-Identifier: Apache-2.0

/-
Module: CordialMiners.Foundation.Basic
Layer: Foundation
Purpose: Shared foundations for the PoR-weighted Cordial Miners formalization: the participant
  weight type and the rational-threshold type, used by every later layer. Generic, with no protocol
  rules, no Rholang, no MeTTaIL, and no simulation.
Imports: finite sums, finite sets, list prefixes, natural-number search, relations and gcongr
Trusted boundary: none
Main exports: Weight, Ratio
Open obligations: none
-/
module

public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Finset.Max
public import Mathlib.Data.Finset.Union
public import Mathlib.Data.List.Infix
public import Mathlib.Data.Nat.Find
public import Mathlib.Logic.Relation
public import Mathlib.Tactic.GCongr

@[expose] public section

namespace CordialMiners

/-- A participant weight. Proof-of-Reputation gives each committee member a nonnegative weight, and
    quorum thresholds are weighted sums rather than plain signer counts. -/
abbrev Weight := ℕ

/-- A rational threshold `num / den`, a pair of naturals with a positive denominator. Every threshold
    check compares cross-products, so consensus-critical arithmetic stays in `ℕ` and never touches
    floating point. The blueprint forbids floats for certificate validity. -/
structure Ratio where
  num : ℕ
  den : ℕ
  den_pos : 0 < den

end CordialMiners
