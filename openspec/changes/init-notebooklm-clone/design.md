# Design: init-notebooklm-clone

## Architecture
- Phoenix LiveView app, SQLite via Ecto.
- Contexts: `Notebooklm.Workspace` owns notebooks/sources/notes/messages.
- `Notebooklm.GroundedChat` provides deterministic extractive answers with source citations.
- LiveViews: `NotebookLive.Index` (notebook list), `NotebookLive.Show` (3-panel workspace).

## UI
- Constrained-todo tokens mapped to CSS vars in `assets/css/app.css`.
- Hairline 1px borders, no shadows, 4pt spacing, 44px controls, neutral ink/paper.
- Scandinavian composition: clear chaptering, dominant content, quiet chrome, no decorative gradients.

## Data
- notebooks: id, title, timestamps.
- sources: notebook_id, title, kind, content, timestamps.
- notes: notebook_id, content, timestamps.
- messages: notebook_id, role, content, citations (json/embedded), timestamps.

## Verification
- ExUnit tests for workspace rules and grounded chat.
- LiveView tests for core flows.
- Playwright screenshots for visual proof.
