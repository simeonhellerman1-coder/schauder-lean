import Schauder
open Lean Elab Command
run_cmd do
  let env ← getEnv
  let targets ← IO.FS.readFile "audit/targets.txt"
  let mut count := 0
  for line in targets.splitOn "\n" do
    let s := line.trimAscii.toString
    unless s.isEmpty do
      let n := s.toName
      unless env.contains n do
        throwError "Missing target: {n}"
      let axs := Lean.collectAxioms env n
      for a in axs do
        unless a == `propext || a == `Classical.choice || a == `Quot.sound do
          throwError "Unexpected axiom {a} in {n}"
      count := count + 1
  logInfo m!"TARGETS {count} MISSING 0"
#print axioms Schauder.Public.compact_image_fixed_point
#print axioms schauder_fixed_point
