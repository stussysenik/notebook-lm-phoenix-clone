# Workspace Spec

## ADDED Requirements

### Requirement: notebook management
The system SHALL allow creating and listing notebooks.

#### Scenario: create notebook
- **WHEN** a user submits a valid notebook title
- **THEN** the notebook is persisted and appears in the notebook list

### Requirement: source management
The system SHALL allow adding text sources to a notebook.

#### Scenario: add source
- **WHEN** a user submits source title and content
- **THEN** the source is stored and listed in the workspace

### Requirement: grounded chat
The system SHALL answer chat questions using notebook sources and cite source titles.

#### Scenario: answer with sources
- **WHEN** a user asks a question and matching source content exists
- **THEN** the assistant returns an extractive answer with source citations

#### Scenario: answer without sources
- **WHEN** a user asks a question with no matching sources
- **THEN** the assistant returns a calm fallback asking for relevant sources

### Requirement: studio notes
The system SHALL allow saving notes in a notebook workspace.

#### Scenario: save note
- **WHEN** a user submits note content
- **THEN** the note is persisted and listed in studio notes
