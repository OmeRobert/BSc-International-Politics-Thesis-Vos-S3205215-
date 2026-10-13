# AI log

## 2026-10-13

- **Tool:** Claude Code (Claude Opus 5.5)
- **What I asked:** What are the rules of this project?
- **What the AI did:** Read `AGENTS.md` and `README.md` and summarised the rules. Created this log file. No other files changed.
- **I kept / changed:**

## 2026-10-13

- **Tool:** Claude Code (Claude Opus 5.5)
- **What I asked:** Convert `Notes/Review_Essay_Arno_Vos_S3205215.pdf` to Markdown with Quarto, changing nothing else.
- **What the AI did:** Checked whether Quarto can do this. It can't: Quarto's Pandoc (1.10.18) can't read PDF files. Asked how to proceed instead of guessing. No files changed apart from this log.
- **I kept / changed:**

## 2026-10-13

- **Tool:** Claude Code (Claude Opus 5.5)
- **What I asked:** Convert `Notes/Review_Essay_Arno_Vos_S3205215.docx` to Markdown with Quarto, changing nothing else.
- **What the AI did:** Ran `quarto pandoc Notes/Review_Essay_Arno_Vos_S3205215.docx -f docx -t markdown -o Notes/Review_Essay_Arno_Vos_S3205215.md`. This created the new file `Notes/Review_Essay_Arno_Vos_S3205215.md`. Did not edit the output and changed no other files.
- **I kept / changed:**

## 2026-10-13

- **Tool:** Claude Code (Claude Opus 5.5)
- **What I asked:** Read the review essay (`Notes/Review_Essay_Arno_Vos_S3205215.md`). Find every passage where I name a gap, a disagreement between studies, or a finding nobody has explained. Quote each one and say what is unresolved. No research questions, no rewriting.
- **What the AI did:** Read the essay and listed 15 passages in chat, grouped as unexplained findings, disagreements between studies, and gaps or unexamined assumptions. Each has a quote and what is unresolved. The essay was not edited and no other files changed.
- **I kept / changed:**

## 2026-10-13

- **Tool:** Claude Code (Claude Opus 5.5)
- **What I asked:** Add a nicely formatted table for weeks 9 to 16 under "Time line" in `proposal.qmd`, with what I will do each week. The thesis is due Friday 18 December. Ask before editing.
- **What the AI did:** Showed the planned table and asked first. I chose the version with placeholders. Added a captioned table (`#tbl-timeline`) under `### Time line` with course weeks 9–16 and their dates, counted back from Friday 18 December. Every week has a "…" placeholder except week 16 ("Final checks; submit thesis Friday 18 December"). Nothing else in `proposal.qmd` changed. Did not render.
- **I kept / changed:**
