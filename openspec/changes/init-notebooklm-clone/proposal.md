# Proposal: init-notebooklm-clone

## Why
The workspace is empty. The user requested a NotebookLM-inspired app in Phoenix using constrained-todo design rules, Scandinavian design restraint, OpenSpec, and obra/superpowers workflow.

## What Changes
- Scaffold Phoenix LiveView + SQLite application.
- Add constrained-todo-inspired token system and calm Scandinavian layout.
- Implement notebook workspace MVP: create/select notebook, add text sources, chat with grounded local retrieval, capture studio notes.
- Add OpenSpec artifacts and project guidance.

## Non-goals
- Real LLM/provider integration, embeddings, or external API keys.
- Audio overview/video generation, collaboration, auth, cloud sync.
- Pixel-perfect Google NotebookLM clone.

## Risks
- No external LLM means answers are extractive; UI must label this clearly.
- SQLite single-node local scope only.

## Verification
- `mix precommit` passes.
- Visual verification via Playwright screenshot of home and workspace.
- Manual smoke: create notebook, add source, ask question, save note.
