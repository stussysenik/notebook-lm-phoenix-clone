# AGENTS.md
> Project deltas from `~/Desktop/opencode-setup/AGENTS.md` and `~/Desktop/claude-md/CLAUDE.md`. This file wins on conflict.

## Project
NotebookLM-inspired Phoenix LiveView app in `/data/notebook-lm-phoenix-clone`.

## Commands
- Setup: `mix setup`
- Run: `mix phx.server`
- Verify: `mix precommit` (compile warnings-as-errors, deps.unlock --unused, format, test)

## Design
- Follow `stussysenik/constrained-todo` tokens/rules: 4pt grid, ink-on-paper neutrals, hairlines, no shadows, semantic color roles, 44pt targets, calm lowercase copy.
- Apply Scandinavian design skill: clarity, restraint, functional hierarchy, warm-neutral restraint, no decorative chrome.
- Use Phoenix LiveView + Tailwind v4; no daisyUI component classes in app UI.

## Workflow
- OpenSpec artifacts live in `openspec/`; update change docs with behavior changes.
- Keep `JOURNAL.md` append-only; add dated entry before closing a build turn.
- No git commit unless explicitly requested.
