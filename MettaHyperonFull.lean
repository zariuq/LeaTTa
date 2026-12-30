-- SPDX-FileCopyrightText: 2026 MesTTo
-- SPDX-License-Identifier: Apache-2.0

/-
Module: MettaHyperonFull
Layer: Library root
Purpose: The root of the MeTTa / OpenCog Hyperon formalization in Lean 4. It aggregates the faithful
  core: the object-language foundation under `Core`, the text-to-atoms parser under `Runtime`, the
  minimal MeTTa interpreter (the assembly language of MeTTa) under `Minimal.Interpreter`, and the
  standard library written in MeTTa over those instructions under `Minimal.Stdlib`. The stdlib is
  the validated artifact: it agrees with Hyperon's own oracle test_stdlib.metta. The `Operational.*`
  specification library has its own `lean_lib` target and is not imported here. Earlier exploratory
  models live under archive/ and are not built.
Imports: the MettaHyperonFull.Core, MettaHyperonFull.Runtime, and MettaHyperonFull.Minimal modules
Trusted boundary: none
Main exports: (aggregator; re-exports the library)
Open obligations: none
-/

-- Faithful foundation: the object language the assembly is built on.
module

public import MettaHyperonFull.Core.Atom
public import MettaHyperonFull.Core.Pretty
public import MettaHyperonFull.Core.Result
public import MettaHyperonFull.Core.Bindings
public import MettaHyperonFull.Core.Substitution
public import MettaHyperonFull.Core.Alpha
public import MettaHyperonFull.Core.FreeVars
public import MettaHyperonFull.Core.Unification
public import MettaHyperonFull.Core.Matching
public import MettaHyperonFull.Core.Space
public import MettaHyperonFull.Core.QueryBackend
public import MettaHyperonFull.Core.MorkCodec
public import MettaHyperonFull.Core.MorkCompactCodec
public import MettaHyperonFull.Core.MorkEncodedSpace
public import MettaHyperonFull.Core.MorkNamespace
public import MettaHyperonFull.Core.MorkDecodedBindings
public import MettaHyperonFull.Core.MorkPrepared
public import MettaHyperonFull.Core.MorkSharded
public import MettaHyperonFull.Core.MorkNamedSpaces
public import MettaHyperonFull.Core.MorkGroundedFilter
public import MettaHyperonFull.Core.MorkGroundedRegistry
public import MettaHyperonFull.Core.MorkMM2
public import MettaHyperonFull.Core.MorkMM2Lowering
public import MettaHyperonFull.Core.MorkMM2Resources
public import MettaHyperonFull.Core.Types
public import MettaHyperonFull.Core.Grounding
public import MettaHyperonFull.Core.HostLaws
public import MettaHyperonFull.Core.Builtins

-- Parser: text to atoms.
public import MettaHyperonFull.Runtime.Parser

-- The faithful core: minimal MeTTa interpreter (assembly) plus the stdlib written over it.
public import MettaHyperonFull.Minimal.Interpreter
public import MettaHyperonFull.Minimal.Stdlib
public import MettaHyperonFull.Minimal.Observation

@[expose] public section

-- `Operational.*` is its own verified `lean_lib «Operational»` target; see the header above.
