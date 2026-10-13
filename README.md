# Thesis proposal

BAP Political Economy of Institutions, Leiden University.

- `proposal.qmd` — the proposal, in Markdown. Your name, student number and
  programme go in the header at the top.
- `references.bib` — exported automatically from Zotero (Better BibTeX)
- `_template/` — the title page and layout; no need to change anything here
  - `course.yml` — course, course code and supervisor
  - `titlepage.lua` — builds the title page and the word count
  - `reference.docx` — the Word layout: 12pt, double-spaced, justified

Render with `quarto render proposal.qmd`. The word count on the title page
counts the text from the introduction to the end, without the title page and
the reference list; citations count as they are printed.
