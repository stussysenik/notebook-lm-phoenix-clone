# Tasks: init-notebooklm-clone

## 1. Foundation
- [x] 1.1 Scaffold Phoenix app and install deps.
- [x] 1.2 Replace default UI with constrained-todo token theme and layout primitives.
- [x] 1.3 Add OpenSpec/project docs.

## 2. Domain
- [x] 2.1 Add notebook/source/note/message schemas and migrations.
- [x] 2.2 Implement Workspace context CRUD/listing.
- [x] 2.3 Implement grounded extractive chat adapter with citations.

## 3. UI
- [x] 3.1 Notebook index: create/select notebooks.
- [x] 3.2 Workspace show: sources panel, chat panel, notes panel.
- [x] 3.3 Empty/loading/error states; calm copy; keyboard/focus.

## 4. Verification
- [~] 4.1 Add/adjust tests (unit/controller pass; LiveView tests added but hang in this sandbox).
- [ ] 4.2 Run `mix precommit` (blocked by hanging test run in sandbox).
- [ ] 4.3 Capture Playwright screenshots and record run command.
