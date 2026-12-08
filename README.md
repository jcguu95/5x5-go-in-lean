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
The complete 1×1–3×3 audits took **69.0, 41.7 and 68.1 seconds**, with sampled
peak aggregate RSS **4.03, 3.95 and 4.09 GiB**, on Linux x86-64 with existing
caches and four threads. A cold setup downloads additional toolchains and packages.

Append `--plan` or `--status` to inspect resources or saved progress. Ctrl+C
stops the audit; rerun to reuse completed stages. `--jobs`, `--memory-gib`,
`--disk-gib`, `--hours` and `--work-dir` configure the external workspace.
See [dependencies and audit details](formalization/docs/ReproducibleFullAudit.md).

The pinned [`formalization`](formalization) submodule contains all Lean code
and the pinned, untrusted Rust producer. Trees and leaves are generated outside
git. [Measurement evidence](formalization/evidence/small-board-audits.json) is included.

External results: [Kharma and Schintke (2026)](https://arxiv.org/abs/2610.29414)
report **5×6 has value 4**, and **6×6 remains unsolved**. Those are not Lean
results of this project.
