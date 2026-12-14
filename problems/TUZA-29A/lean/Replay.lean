import Lean.CoreM
import Lean.Replay

/-! Private verification utility only. The replay API is the one used by
LeanChecker (K. Morrison, S. Ullrich, Apache-2.0). This driver reconstructs
all listed local modules in one kernel environment containing only external
imports. It rejects new axioms and skipped declarations. -/
open Lean

def allowedAxioms : List Name := [`propext, `Quot.sound, `Classical.choice]

def checkClosure (env : Environment) (roots : List Name) : IO Unit := do
  let mut todo := roots
  let mut seen : NameSet := {}
  let mut axioms : NameSet := {}
  while !todo.isEmpty do
    let n := todo.head!
    todo := todo.tail!
    if seen.contains n then continue
    seen := seen.insert n
    let some ci := env.toKernelEnv.find? n | throw (IO.userError s!"unresolved {n}")
    if let .axiomInfo _ := ci then
      unless allowedAxioms.contains n do throw (IO.userError s!"unexpected axiom {n}")
      axioms := axioms.insert n
    for m in ci.getUsedConstantsAsSet do
      unless seen.contains m do todo := m :: todo
  IO.println s!"Checked closure of {roots.length} local constants over {seen.toList.length} constants"
  IO.println s!"Transitive axiom union: {axioms.toList}"

unsafe def main (args : List String) : IO Unit := do
  initSearchPath (← findSysroot)
  let ms := args.map String.toName
  if ms.isEmpty then throw (IO.userError "need local modules")
  let mut external : Array Import := #[]
  let mut decls : Std.HashMap Name ConstantInfo := {}
  for m in ms do
    let file ← findOLean m
    let parts ← readModuleDataParts #[file]
    if h : parts.size = 0 then throw (IO.userError s!"no data for {m}") else
    let part := parts[0].1
    if part.isModule then throw (IO.userError s!"expected ordinary, single-part file {m}")
    for dep in part.imports do
      unless ms.contains dep.module do
        unless external.any (fun i => i.module == dep.module) do external := external.push dep
    for ci in part.constants do
      if ci.isUnsafe || ci.isPartial then throw (IO.userError s!"skipped declaration {ci.name}")
      if let .axiomInfo _ := ci then throw (IO.userError s!"local axiom {ci.name}")
      if decls.contains ci.name then throw (IO.userError s!"duplicate declaration {ci.name}")
      decls := decls.insert ci.name ci
    IO.println s!"Read {m}: {part.constants.size} constants"
  IO.println s!"External imports only: {external.map (·.module)}"
  let (_, s) ← importModulesCore external |>.run
  let base ← finalizeImport s external {} 0 false false (isModule := true)
  for n in decls.keys do
    if (base.toKernelEnv.find? n).isSome then throw (IO.userError s!"already present {n}")
  let checked ← base.replay decls
  IO.println s!"Kernel accepted {decls.size} local constants"
  checkClosure checked decls.keys
  IO.println "PASS combined replay and dependency audit"
