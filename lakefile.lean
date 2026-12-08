import Lake
open Lake DSL System

package «go5x5-lean» where
  version := v!"0.1.0"

/-- Thin showcase: all actual proof and audit code comes from the fixed gitlink. -/
script audit args do
  let implementation := (← getRootPackage).dir / "formalization"
  unless ← (implementation / "lakefile.lean").pathExists do
    IO.eprintln "Initialize the implementation with git submodule update --init --recursive."
    return 2
  let child ← IO.Process.spawn {
    cmd := (← IO.appPath).toString, args := #["run", "audit"] ++ args.toArray,
    cwd := some implementation, stdout := .inherit, stderr := .inherit }
  return ← child.wait
