AI Log 

Dear reader, I’ve kept track of all questions I asked LLMs for my thesis, and put them all in this document. While I did not use AI for any conceptual stuff, I have used LLMs for the following questions. All prompts were based on the distinction that my supervisor made between good and bad use of AI.

Statistics
Since I took statistics a few years ago, I entered the material our statistics courses in an LLM to study as if it was an exam. I didn’t put in anything specific, but pretended for mysefl that I have an exam, This is helping me revise the knowledge that I already had, and is not summarsing  so that I understand all the concepts used. Below are all the prompts I’ve used:
These are the course materials for the statistics 1 and II, make a summary that I can study as if I have a test, especially focus on logistic regression: :https://poweleiden.github.io/statistiek1/ https://poweleiden.github.io/statistiek2/

Make a detailed test of the same material, with 100 multiple choice questions.

Focus the questions more on code

Debugging
I only wanted to use google for debugging my R, but since google now also returns AI-overviews, that did came to use sometimes when debugging, I always clicked on the website itself from which it got the results, so I did not actually use the answer of the generative AI. However, since the reply google that google suggests the website to us are ofcourse was partially based on AI, 

VS-code
 I was new to quarto and VS-code so a lot of questions went about that, I think I asked more questions on VS-code and quarto than all other things combined. However, I just couldn’t get the R-code to work in VS-code, so after the results kinda failed in VS code I went back to word. Since this is about an external program that not actually mattered (and eveuntually, I didn’t even use it), I’ve had not incldued it in this statement, but if necessaey I can provide them. 



 Formatting
These are the questions I’ve asked about formatting such as: “I can’t seem to edit add line to already formatted title page Word” or “I want to turn the page in Word but not for the whole document”. But, the same as VS-code, since this is not conceptually relevant I didn’t include them all. Jus to be fully transparant, I did include the following two format prompts since they resulted in actual output that I put into my thesis. These are just automations of tasks within word and do not encapture anything remotely:

“Help me transform this table into horizontal, how do I do that? Do not change anything of this table, only make it horizontal” (the robustness table documents, returned output that I used in my thesis).
“These is my R-markdown document, please do not edit anything, only remove all the comments so that I can paste it into my thesis” (I have checked compared to the original, that is also included in this mail). 

# AI log
THis is just the tests you've suggested, I really didn't like that it was in VS-code because I don't want to depend too much on it.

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
