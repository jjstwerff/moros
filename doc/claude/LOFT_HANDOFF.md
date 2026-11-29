# LOFT_HANDOFF.md — Upstream Loft Findings

> Moros is a **consumer** of loft. This document tracks upstream defects surfaced
> while building and testing Moros packages so they can be filed with a minimal
> reproducer on both backends (`--interpret` and `--native`).
>
> Closed findings live in [LOFT_HANDOFF-history.md](LOFT_HANDOFF-history.md).

## Current state

`OPEN: 0`

Every `lib/moros_*` package and renderer example compiles and passes with
`LOFT_DENY_WARNINGS=1` across the interpreter, the C backend (`--native`), and
browser HTML export (`--html`).

## Verification commands

```sh
make lib-test          # interpreter suite across all 5 packages (LOFT_DENY_WARNINGS=1)
make lib-test-native   # C-backend (--native) suite across all 5 packages
make html-check        # browser (--html) swatch thumbnail + 3-D scene build
```

To check GLB export and store lifetimes directly:

```sh
cd lib/moros_render
LOFT_DENY_WARNINGS=1 loft --interpret examples/demo_village.loft /tmp/out.glb
LOFT_DENY_WARNINGS=1 loft --native examples/demo_village.loft /tmp/out_native.glb
```

## Cross-reference

| Topic | Where |
|---|---|
| Closed upstream findings (H1–H6, `#950` `--html` thumbnails) | [LOFT_HANDOFF-history.md](LOFT_HANDOFF-history.md) |
| Moros loft packages | [LOFT_LIBRARIES.md](LOFT_LIBRARIES.md) |
| Shared editor architecture | [EDITOR_SUBSTRATE.md](EDITOR_SUBSTRATE.md) |
