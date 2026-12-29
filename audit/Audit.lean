import Schauder
/-! Fails unless every declaration in the Schauder library uses only the three
standard axioms, and every previously audited theorem is still present. -/
open Lean Elab Command

run_cmd do
  let env ← getEnv
  let ok : List Name := [``propext, ``Classical.choice, ``Quot.sound]
  let mut names : Array Name := #[]
  for (c, ci) in env.constants.map₁.toList do
    -- compiler-generated code constants are not mathematics
    if ((c.toString.splitOn "_cstage").length > 1) || ci.isUnsafe then continue
    unless ci matches .thmInfo _ | .defnInfo _ | .axiomInfo _ | .opaqueInfo _ do continue
    if ci matches .axiomInfo _ then
      if ((c.toString.splitOn "._").length > 1) then continue
    if let some i := env.getModuleIdxFor? c then
      if (env.header.moduleNames[i.toNat]!).getRoot == `Schauder then
        names := names.push c
  let mut st : CollectAxioms.State := {}
  for c in names do
    let before := st.axioms.size
    st := (((CollectAxioms.collect c).run env).run st).2
    if st.axioms.size > before then
      for a in st.axioms.toList.drop before do
        unless ok.contains a do logError m!"disallowed axiom {a} used by {c}"
  logInfo m!"AXIOMS {st.axioms} across {names.size} Schauder constants"
  let txt ← IO.FS.readFile "audit/targets.txt"
  let targets := (txt.splitOn "\n").filter (· ≠ "")
  unless targets.length == 84 do logError m!"expected 84 targets, found {targets.length}"
  let mut missing : Nat := 0
  for t in targets do
    unless env.contains t.toName do
      missing := missing + 1
      logError m!"missing audited theorem {t}"
  logInfo m!"TARGETS {targets.length} MISSING {missing}"

#print axioms Schauder.Public.compact_image_fixed_point

#print axioms schauder_fixed_point
