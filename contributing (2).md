# Contributing to Wuanyx UI Library

Thanks for contributing to **Wuanyx UI Library**! To keep startup fast and memory usage leak-free, please follow the guidelines below when submitting Pull Requests.

## Required Performance Guardrails (`[OPT:AI-NOTE]`)

1. Keep `ui._connections` as a hash set `{ [RBXScriptConnection] = true }` — **never** use linear `table.remove` scans.
2. Keep `_themeObjects` and `_themeBuckets` as **weak-key tables** (`__mode = "k"`) so Instances are never held strongly.
3. Do not bind `UserInputService.InputChanged` / `InputEnded` globally per control; attach them lazily only while dragging.
4. Never use `Instance:Clone()` + `ClearAllChildren()` inside click or hover animations.
5. Never destroy and recreate all Dropdown options on every search keystroke.
6. Keep `self._main.Visible = false` whenever collapsed so hidden UI stops GPU draw calls.
7. Coalesce `Section:Resize()` and `Page:Resize()` with dirty flags (1 layout pass per frame).
8. Preserve lazy tabs (`_lazyBuilder`) and `_pendingConfig` so hubs stay responsive on load.

## Pre-PR Checklist

- Verify balanced delimiters `()`, `{}`, `[]` and block pairs (`function`/`if`/`for`/`do` ... `end`).
- Test opening/closing the UI, switching tabs, dragging sliders, and opening dropdowns in both regular and `virtualized = true` sections.
- Update `README.md` and `CHANGELOG.md` when adding or changing public APIs.

## Reporting Issues

When opening an Issue, please include:
- Library version (`UI.Version`)
- Minimal reproduction snippet
- Output from `UI:GetErrors()` and console logs (if applicable)
