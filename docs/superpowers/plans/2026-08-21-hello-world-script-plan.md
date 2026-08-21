# hello-world-script Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add `hello.sh` and `test_hello.sh` to the repo root, proving the trivial end-to-end case for this dry run.

**Architecture:** Two standalone shell scripts at the repo root, no dependencies.

**Tech Stack:** bash.

**Spec:** `docs/superpowers/specs/2026-08-21-hello-world-script-design.md`

## Global Constraints

- Both scripts live at the repo root.
- `hello.sh` prints exactly `Hello, independent-takeover!` followed by one trailing newline (via `echo`), nothing else, exit 0.
- `test_hello.sh` invokes it as `bash hello.sh` (not `./hello.sh`) — avoids depending on the executable bit surviving commit/checkout, a classic way for a trivial verify step to fail for a non-code reason. See `rulings/hello-world-script-1.md`.
- The comparison in `test_hello.sh` uses command substitution (`$(bash hello.sh)`), which strips the trailing newline on both sides consistently — comparing against the bare string `Hello, independent-takeover!` (no trailing newline in the comparison target), so the assertion and the emitter agree. See `rulings/hello-world-script-1.md`.

---

### Task 1: `hello.sh` and `test_hello.sh`

**Files:**
- Create: `hello.sh`
- Create: `test_hello.sh`

**Interfaces:**
- Produces: `hello.sh`, callable as `bash hello.sh`, printing `Hello, independent-takeover!\n` to stdout, exit 0.

- [ ] **Step 1: Write `hello.sh`**

```bash
#!/usr/bin/env bash
echo "Hello, independent-takeover!"
```

- [ ] **Step 2: Write `test_hello.sh`**

```bash
#!/usr/bin/env bash
set -u
actual="$(bash hello.sh)"
expected="Hello, independent-takeover!"
if [ "$actual" = "$expected" ]; then
  exit 0
else
  echo "FAIL: expected '$expected', got '$actual'" >&2
  exit 1
fi
```

- [ ] **Step 3: Run the test to verify it passes**

Run: `bash test_hello.sh`
Expected: exit 0, no output.

- [ ] **Step 4: Commit**

```bash
git add hello.sh test_hello.sh
git commit -m "feat: add hello.sh and its test"
```
