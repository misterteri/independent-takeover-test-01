# hello-world-script — Design

**One sentence:** add a trivial `hello.sh` script plus a test that checks
its exact output, as the first-ever end-to-end dry run of the
`independent-takeover` pipeline itself.

## Binding context (goals.md, standing_priorities)

This run's stated priority is the pipeline mechanics working correctly —
every phase completing, the ledger written correctly, the PR actually
opening — over anything about the code. The code should be as simple as
possible. This spec is scoped accordingly: minimal by design, not by
omission.

## What gets built

- `hello.sh` — a shell script at the repo root. Prints exactly
  `Hello, independent-takeover!` to stdout, nothing else, exit 0.
- `test_hello.sh` — a shell script at the repo root. Runs `hello.sh`,
  captures its stdout, and asserts it is byte-identical to
  `Hello, independent-takeover!`. Exits 0 if it matches, exits 1 with a
  clear message to stderr if it does not.

## Out of scope

- Anything beyond the exact greeting string.
- Packaging, CI wiring, or anything beyond the two files themselves.
- Cross-platform shell compatibility beyond bash (repo has no stated
  platform requirement, and `verify_cmd` itself is `bash test_hello.sh`).
