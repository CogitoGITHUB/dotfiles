---
name: presentations
description: Build polished slide decks and presentation-ready reports from a topic, project, or session results. Use when the user asks for slides, a deck, a presentation, a pitch, or a structured visual report. Produces self-contained HTML decks that print to PDF; PPTX only when explicitly asked.
---

# Presentations

Turn a topic or finished work into a clean, self-contained presentation.

## Default output: one self-contained HTML file

Create a single `.html` file containing the whole deck — no build step, no external assets, no network needed when viewing.

- 16:9 stage (a 1280×720 design area that scales to the viewport).
- Embedded `<style>` only (~40–100 lines). Dark title/closing slides, light content slides, one accent color, large type, generous spacing.
- Keyboard navigation (←/→) plus prev/next buttons and a slide counter via a small inline script.
- Speaker notes as HTML comments after each slide's content.
- One idea per slide; max ~6 bullets; short lines; no walls of text.
- Code blocks / simple two-column layouts only when they serve the content.

Typical structure: title → context → one slide per key point → results/demo → next steps → closing. 8–15 slides.

## Workflow

1. If topic or audience is unclear, make one sensible assumption, state it on a slide, and continue — do not stall.
2. Draft the outline (slide titles, one line each) when interactive; proceed when the user says go.
3. Write the deck to `presentations/<slug>/index.html` unless the user gives a path.
4. Tell the user: open the file in a browser; export PDF via the browser print dialog ("Save as PDF").

## Other formats

- **Markdown outline** — when the user wants structure, not slides.
- **Structured report** — a single Markdown or HTML document instead of slides, when the material is not presentational.
- **PPTX** — only when explicitly requested. Try a small Node script with `npx -y pptxgenjs`; if that fails, deliver the HTML deck and say why.
- Never depend on CDNs at build or view time — embed everything.

## Quality bar

- No placeholder text ("TBD", "Lorem ipsum") in a delivered deck.
- Consistent typography, spacing, and alignment across every slide.
- Numbers and claims come only from provided material; mark unknowns as open questions.
