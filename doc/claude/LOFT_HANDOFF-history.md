<!-- size-exempt: a record companion, read by anchor and grep (DOC_QUALITY § Maintainer docs 2) -->

# LOFT_HANDOFF History — Closed Upstream Findings

Historical record of upstream loft findings surfaced by Moros that have been
fixed and re-verified across `--interpret`, `--native`, and `--html`. Current
status lives in [LOFT_HANDOFF.md](LOFT_HANDOFF.md).

---

## H1 — `graphics::sphere()` panics at runtime — FIXED

- **Symptom:** `sphere("s", 1.0, 3, 3)` panicked in `src/database/allocation.rs`
  with a non-deterministic out-of-bounds store index while `--check` passed.
- **Resolution:** Fixed upstream in `loft 2026.7.2`; `sphere` builds
  deterministically with 16 vertices and zero store leaks.

---

## H2 — Three consumer-level GLB export crashes (`demo_village`, `isolated_stair`, `moros_glb`) — FIXED

- **Symptom:** Store-lifetime faults on program exit (`BUG (#306): refused to
  free the stack store (#0)`), `mesh_aabb` crash, and `Write to read-only store`
  on `CONST_STORE` init.
- **Resolution:** Fixed upstream in `loft 2026.7.2` and re-verified on the C
  backend (`2026-12`): all three examples run cleanly on `--interpret` and
  `--native` with zero store leaks under `LOFT_STORES=warn`.

---

## H3 — Misattributed runtime fault location — MOOT

- **Symptom:** The `H1` crash pointed into an uncalled helper in `graphics.loft`
  before reduction.
- **Resolution:** Moot once `H1` was fixed and codegen source-line mapping moved
  onto the C backend.

---

## H4 — Null glTF accessor bounds and unfreed `Hex`/`Vec3` stores on `demo_village` — FIXED

- **Symptom:** Exporting `demo_village.loft` wrote `"min": [null, null, null]`
  into 3 of 32 glTF accessors and reported unfreed `Hex` and `Vec3` stores at
  exit while `--check` emitted zero warnings.
- **Resolution:** Fixed upstream (`glb >= 0.1.8` / `mesh3d >= 0.1.5` + loft
  null-flow and store-lifetime rules). Re-verified on `--interpret` and
  `--native` with `LOFT_DENY_WARNINGS=1` and `LOFT_STORES=warn`: 0 null bounds
  across all exported glTF accessors and 0 unfreed stores.

---

## H5 — Nested `for _ in …` loops running the outer body once — FIXED

- **Symptom:** Two nested `for _ in …` loops in the same function shared one
  counter slot, causing the outer loop to terminate after one iteration.
- **Resolution:** Fixed upstream (`loft#948` / block-scoped anonymous loop
  counters). Nested `for _ in 0..3 { for _ in 0..4 { … } }` evaluates all 12
  iterations on both `--interpret` and `--native`.

---

## H6 — Chaining a struct-returning transform (`stencil_rotate`) onto its own binding — FIXED

- **Symptom:** `rot = st; for i in 0..6 { rot = stencil_rotate(rot, 1); }`
  emptied `rot` on the second iteration.
- **Resolution:** Fixed upstream (self-reassignment store-lifetime rules).
  Guarded in `lib/moros_map/tests/stencil_bridge.loft`
  (`test_chained_stencil_rotate_preserves_contents`) on both `--interpret` and
  `--native`.

---

## Editor-branch upstream issues (`loft#948`, `#949`, `#950`, `#976`, `#1012`, `#1027`, `#1045`) — CLOSED

- All seven upstream blockers tracked during hex-editor dogfooding — including
  `loft#950` (`--html` `RuntimeError: unreachable` on procedural thumbnail
  generation under the retired rustc wasm backend) — are closed in loft
  `2026-12`. Browser `--html` builds compile through `clang --target=wasm32`
  over C shims (`graphics 0.14.5` / `gpu_gl` / `imaging`), verified by
  `make html-check` (`lib/moros_render/examples/swatch_thumbs.loft`).
