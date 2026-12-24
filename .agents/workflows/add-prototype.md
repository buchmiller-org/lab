---
description: How to add a new sketch, prototype, or POC to The Lab
---

# Add a New Lab Prototype or Sketch

## Steps

1. **Scaffold** — Run `./scripts/new-prototype.sh <name>` (or copy `.templates/prototype/` or `.templates/tool/` to `<name>/`, or create a single-file `<name>/index.html`).
2. **Keep it isolated & theme-agnostic** — Use relative paths (`./style.css`, `./main.js`), include `<title>`, `<meta name="viewport">`, and `<a href="../">← Back to Lab</a>`. Do not import `../style.css` or sibling folders.
3. **Namespace persistence** — Use `lab.<name>.<key>` wrapped in `try...catch` if storing state in `localStorage`.
4. **Co-locate notes (optional)** — Put design notes in `<name>/docs/` (automatically excluded from Pages deploy).
5. **Register card** — Add a card to root `index.html` with the appropriate badge (`Sketch`, `Prototype`, or `POC`) and category (`Game` or `Tool`).
6. **Validate** — Preview with `./scripts/serve.sh` and run `python3 scripts/check.py`.
