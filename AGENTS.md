# The Lab — Agent Instructions

## Repository Identity & Purpose

`lab` is a static sketchbook hosted on GitHub Pages at `/lab/` for quick mechanic sketches, early game prototypes, and non-game proof-of-concept experiments.

**Graduation Rule:** As soon as a sketch grows into a multi-session evolving game or a finished standalone tool, graduate it into its own dedicated repository under the organization so it gets full AI context isolation and its own top-level URL (`/<project-name>/`).

---

## Core Rules

1. **Static-Only & Zero Build Tooling**
   - Pure client-side HTML, CSS, and JavaScript. No `package.json`, `node_modules/`, or bundlers.
   - External libraries may be loaded via CDN (`<script>` / `<link>`).
2. **Theme-Agnostic**
   - Do **not** default to retro-neon or `Orbitron` styling. Keep each experiment clean, lightweight, and suited to the mechanic or utility being tested.
3. **Strict Project Isolation**
   - Every experiment lives in its own top-level folder (`<name>/`) and must be completely self-contained.
   - Never import root `../style.css` or any asset from a sibling folder.
   - Single-file experiments (`index.html` with inline `<style>` and `<script>`) are encouraged for quick sketches and POCs; split into `style.css` + `.js` files if complexity warrants.
4. **Subpath Safety — Relative Paths Only**
   - Served under `/lab/`. Use relative paths (`./`, `../`) for all intra-repo links and assets.
   - **Sole cross-repo exception:** Root `index.html` links back to the parent site hub using `href="/"`.
5. **Origin-Shared `localStorage` Namespacing**
   - All GitHub Pages repos under the organization share one origin. Namespace keys as `lab.<name>.<key>` and wrap calls in `try...catch`.
6. **Co-Located Design Docs (`<name>/docs/`)**
   - Keep prototype design notes or GDDs in `<name>/docs/`. The deployment workflow strips `docs/` and `*.md` files so internal notes are not published to GitHub Pages.
7. **Font Loading Performance**
   - If loading Google Fonts, use HTML `<link>` with `preconnect` hints—never CSS `@import`.
8. **Cache-Busting (`?v=N`)**
   - When modifying an existing local `.css` or `.js` file, bump `?v=<N>` on referencing tags.

---

## Conventions

Each prototype (`<name>/index.html`) must include:
- `<meta charset="UTF-8">` and responsive `<meta name="viewport">`.
- `<title>Name — Lab</title>`.
- A back link to The Lab (`<a href="../">← Back to Lab</a>`).
- A matching card in root `index.html` (and remember to add/update its entry in the main Hub's `projects.json` when publishing).

See [`.agents/workflows/add-prototype.md`](.agents/workflows/add-prototype.md) for the checklist.

---

## Validation

Run before committing or opening a PR:

```sh
python3 scripts/check.py
```
