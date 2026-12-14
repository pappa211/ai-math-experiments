import Lean.CoreM
import Lean.Util.FoldConsts

/-! Verification utility running separately from proof compilation.
Read local declarations after the replay stage and report both root
closures, including the actual direct local edges in types and values. -/
open Lean

def traceOne (env : Environment) (root target other : Name) : IO NameSet := do
  let some (.thmInfo info) := env.toKernelEnv.find? root
    | throw (IO.userError s!"expected a theorem at {root}")
  unless info.type.isConstOf target && info.levelParams.length == 1 do
    throw (IO.userError s!"target type mismatch at {root}")
  let mut todo := [root]
  let mut seen : NameSet := {}
  let mut axioms : NameSet := {}
  while !todo.isEmpty do
    let n := todo.head!
    todo := todo.tail!
    if seen.contains n then continue
    seen := seen.insert n
    let some ci := env.toKernelEnv.find? n | throw (IO.userError s!"missing constant {n}")
    if let .axiomInfo _ := ci then
      unless [`propext,`Classical.choice,`Quot.sound].contains n do
        throw (IO.userError s!"unapproved dependency {n}")
      axioms := axioms.insert n
    for m in ci.getUsedConstantsAsSet do
      unless seen.contains m do todo := m :: todo
  for n in [other, `Tuza.Overlap.AllocationConstruction, `Tuza.Overlap.theoremA_of_allocation,
      `Tuza.Overlap.PlanA, `sorryAx] do
    if seen.contains n then throw (IO.userError s!"unexpected dependency {n}")
  IO.println s!"ROOT {root} exact target {target} closure {seen.toList.length} axioms {axioms.toList}"
  return seen

unsafe def main (args : List String) : IO Unit := do
  initSearchPath (← findSysroot)
  let ms := args.map String.toName
  let mut source : Std.HashMap Name Name := {}
  for m in ms do
    let parts ← readModuleDataParts #[← findOLean m]
    if h : parts.size = 0 then throw (IO.userError "empty module") else
    for ci in parts[0].1.constants do
      if source.contains ci.name then throw (IO.userError s!"repeated local name {ci.name}")
      source := source.insert ci.name m
  let imports : Array Import := ms.toArray.map fun m => { module := m }
  Lean.withImportModules imports {} fun env => do
    let a ← traceOne env `Tuza.Overlap.theoremA `Tuza.Overlap.TheoremA `Tuza.Overlap.theoremB
    let b ← traceOne env `Tuza.Overlap.theoremB `Tuza.Overlap.TheoremB `Tuza.Overlap.theoremA
    for (n,m) in source.toList do
      let some ci := env.toKernelEnv.find? n | throw (IO.userError s!"unresolved {n}")
      let reach := (if a.contains n then "A" else "") ++ (if b.contains n then "B" else "")
      let deps := ci.getUsedConstantsAsSet.toList.filter fun name => source.contains name
      let row := [toString m,toString n,if reach.isEmpty then "-" else reach] ++ deps.map toString
      IO.println ("NODE\t" ++ String.intercalate "\t" row)
    IO.println s!"PASS root traces for {source.size} local declarations"
