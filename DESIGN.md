# DESIGN

## Source
- Visual/interaction constraints adapted from `stussysenik/constrained-todo` (`docs/design-system.md`, `packages/design/src/tokens.ts`, `packages/design/src/theme.ts`).
- Composition/writing constraints from `scandinavian-design` skill.

## Tokens
- Spacing: 4pt grid, 2pt half-step `[0,2,4,8,12,16,24,32,48,64,96]`.
- Type: micro 11, caption 12, label 13, body 15, title 17, heading 22, statement 26, numeral 40 (app-adapted).
- Radii: 0,2,4,8,12; controls mostly 4/8. No pill-heavy chrome.
- Motion: 120/200/320ms, calm easing; respect reduced motion.
- Layout: reading/content max 1120 workspace, 560 text measure, 44px min control, 1px hairlines.

## Color roles
- Light: canvas #fcfcfc, surface #ffffff, inverse #1c1c1c, text #1c1c1c, muted #646464, subtle #8d8d8d, border #d9d9d9, strong #bbbbbb, accent #1c1c1c.
- Dark: canvas #000000, surface #111111, inverse #f2f2f2, text #f2f2f2, muted #b4b4b4, subtle #8f8f8f, border #363636, strong #4d4d4d, accent #f2f2f2.
- No gradients, no shadows, no decorative color. Color/state conveyed by text, border, inversion.

## NotebookLM mapping
- Three-column workspace: Sources / Chat / Studio notes. Hairline separators, one surface.
- Notebook cards: flat, bordered, high-contrast title, muted metadata.
- Chat: grounded responses cite source chips; empty/loading/error states explicit.
- All copy calm, sentence case/lowercase where appropriate, no exclamation marks.
