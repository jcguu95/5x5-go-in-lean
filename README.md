# Solving 5×5 Go in Lean

Formalizing optimal play in the game of Go, using Lean checkers and reusable
Go semantics. The rules below use area scoring, positional superko and no suicide.

| Board | Komi | Verification status |
|---|---:|---|
| 1×1 | 0 | Complete audit passed |
| 2×2 | 1 | Complete audit passed |
| 3×3 | 9 | Complete audit passed |
| 4×4 | 2 | In progress: complete audit being tested |
| 5×5 | 25 | In progress: all 12,203,146 static leaf witnesses checked; complete audit not yet run |

With the listed komi, the intended optimal-play result is a draw. The completed
1×1–3×3 runs checked both players' bounds, the final unconditional theorem
and its axioms, using `native_decide`. A fully checked 5×5 theorem is not yet claimed.

```lean
theorem draw :
    GameResult
      (rules := Rules.areaPskNoSuicide (komi := 25))
      (state := (State.initial : State 5 5))
      (result := .draw) :=
  SquareBoard.draw
```

```sh
git clone --recurse-submodules https://github.com/jcguu95/5x5-go-in-lean.git
cd 5x5-go-in-lean
# WARNING: generates large certificates; 5×5 requires substantial resources and its full runtime is unmeasured.
lake run audit GoFormal/FiveByFiveDraw.lean GoFormal.FiveByFive.draw
```

For an accepted small example, select `GoFormal/ThreeByThreeDraw.lean`
and `GoFormal.ThreeByThree.draw` instead. All board sizes share the same entry.
The public entrance also has tested partial proof assignments, real Ctrl+C
resume, and two-host assembly of the 1×1 theorem. These are small-board
acceptance tests; full 4×4 remains incomplete.

On Linux x86-64 with warm dependency caches and two proof workers, complete
1×1–3×3 audits using frozen, hash-verified Rust inputs took approximately
**41, 75 and 391 seconds**, with sampled peak aggregate RSS around **0.67 GiB**.
These measurements include all Lean obligations and final theorem checks;
they exclude Rust input generation. Different generated strategies can change
the workload. A cold setup also downloads toolchains and packages.

Append `--plan` or `--status` to inspect resources or saved progress. Ctrl+C
stops the audit; rerun to reuse completed proof batches. Exact-state expansion
checkpoints are saved when a dataset or proof store is configured. Rust search
before export currently restarts after interruption. `--jobs`, `--workers`, `--batch-units`, `--memory-gib`,
`--disk-gib`, `--hours` and `--work-dir` configure the external workspace.
See [dependencies and audit details](formalization/docs/ReproducibleFullAudit.md).

The pinned [`formalization`](formalization) submodule contains all Lean code
and the pinned, untrusted Rust producer. Trees and leaves are generated outside
git. [Measurement evidence](formalization/evidence/incremental-public-entry-v51.json),
[cross-host assembly](formalization/evidence/incremental-crosshost-assembly-v60.json),
and [public interruption/resume](formalization/evidence/incremental-public-interrupt-v59.json)
are included.

External results: [Kharma and Schintke (2026)](https://arxiv.org/abs/2610.29414)
report **5×6 has value 4**, and **6×6 remains unsolved**. Those are not Lean
results of this project.

The pinned implementation also passed clean-checkout 1×1–3×3 regressions of
its storage warnings and final progress reporting.
[Acceptance evidence](formalization/evidence/incremental-fresh-clone-v69.json)
includes the unconditional theorem and its axiom list for each board.
