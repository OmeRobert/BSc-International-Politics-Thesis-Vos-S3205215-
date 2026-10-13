--[[
Title page for the BAP thesis proposal.

Builds a separate first page from the header of proposal.qmd and
_template/course.yml, in Word (styles from _template/reference.docx) and in
PDF (LaTeX). Labels follow `lang`: English by default, Dutch with `lang: nl`.

Header fields it reads:
  title, subtitle          the title block
  author, student-number   the student
  programme                e.g. BSc Politicologie
  date                     the submission date
  course, course-code,
  supervisor               from _template/course.yml
  document-type            optional; defaults to "Thesis proposal"
  word-count: false        optional; leaves the word count off

The word count follows the thesis rule in the BAP handbook: everything from
the introduction to the end of the text counts; the title page and the
reference list do not. Citations count as the words they print as, the way
Word counts them: Quarto only resolves citations after this filter has run,
so the count is taken on a copy of the text that has been through citeproc.

Other formats (HTML) keep Quarto's own title block.
]]

local LABELS = {
  en = {
    university = "Leiden University",
    unit = "Faculty of Social and Behavioural Sciences \u{00B7} Institute of Political Science",
    doctype = "Thesis proposal",
    name = "Name", student_number = "Student number", programme = "Programme",
    course = "Course", supervisor = "Supervisor", date = "Date", words = "Word count",
    thousands = ",",
  },
  nl = {
    university = "Universiteit Leiden",
    unit = "Faculteit der Sociale Wetenschappen \u{00B7} Instituut Politieke Wetenschap",
    doctype = "Scriptievoorstel",
    name = "Naam", student_number = "Studentnummer", programme = "Opleiding",
    course = "Vak", supervisor = "Begeleider", date = "Datum", words = "Aantal woorden",
    thousands = ".",
  },
}

local stringify = pandoc.utils.stringify

-- A metadata value as inlines, keeping any markup (an italic word in a title).
local function inlines(v)
  if v == nil then return nil end
  local t = pandoc.utils.type(v)
  if t == "Inlines" then return v end
  if t == "Blocks" then return pandoc.utils.blocks_to_inlines(v) end
  if t == "List" then return inlines(v[1]) end
  if t == "table" and v.name then return inlines(v.name.literal or v.name) end
  local s = stringify(v)
  if s == "" then return nil end
  return pandoc.Inlines(s)
end

local function present(v)
  local i = inlines(v)
  return i ~= nil and stringify(i) ~= ""
end

-- Word-style count: the text read in order, split on white space, with
-- footnotes added; the body is read up to the reference list.
local inlines_text, blocks_text

inlines_text = function(ils, notes)
  local out = {}
  for _, il in ipairs(ils) do
    local t = il.t
    if t == "Str" or t == "Code" or t == "Math" then
      out[#out + 1] = il.text
    elseif t == "Space" or t == "SoftBreak" or t == "LineBreak" then
      out[#out + 1] = " "
    elseif t == "Note" then
      notes[#notes + 1] = il.content
    elseif t == "Quoted" then
      out[#out + 1] = '"' .. inlines_text(il.content, notes) .. '"'
    elseif t ~= "Image" and t ~= "RawInline" and il.content then
      -- Emph, Strong, Span, Link, Cite (its printed text), SmallCaps, ...
      out[#out + 1] = inlines_text(il.content, notes)
    end
  end
  return table.concat(out)
end

blocks_text = function(bs, notes)
  local out = {}
  local function add(s) out[#out + 1] = s end
  for _, b in ipairs(bs) do
    local t = b.t
    if t == "Para" or t == "Plain" or t == "Header" then
      add(inlines_text(b.content, notes))
    elseif t == "LineBlock" then
      for _, line in ipairs(b.content) do add(inlines_text(line, notes)) end
    elseif t == "BulletList" or t == "OrderedList" then
      for _, item in ipairs(b.content) do add(blocks_text(item, notes)) end
    elseif t == "DefinitionList" then
      for _, it in ipairs(b.content) do
        add(inlines_text(it[1], notes))
        for _, def in ipairs(it[2]) do add(blocks_text(def, notes)) end
      end
    elseif t == "Div" or t == "BlockQuote" then
      add(blocks_text(b.content, notes))
    elseif t == "Figure" or t == "Table" then
      add(blocks_text(b.caption.long, notes))
      if t == "Figure" then
        add(blocks_text(b.content, notes))
      else
        pandoc.walk_block(b, {
          Plain = function(p) add(inlines_text(p.content, notes)) end,
          Para = function(p) add(inlines_text(p.content, notes)) end,
        })
      end
    elseif t == "CodeBlock" then
      add(b.text)
    end
  end
  return table.concat(out, "\n")
end

local function count_words(blocks)
  local body = {}
  for i, b in ipairs(blocks) do
    if b.t == "Div" and b.identifier == "refs" then break end
    -- the heading directly above the reference list is not text either
    local nxt = blocks[i + 1]
    if not (b.t == "Header" and nxt and nxt.t == "Div" and nxt.identifier == "refs") then
      body[#body + 1] = b
    end
  end
  local notes = {}
  local n = 0
  for _ in blocks_text(body, notes):gmatch("%S+") do n = n + 1 end
  local i = 1
  while i <= #notes do   -- a footnote can hold a footnote; the list grows
    for _ in blocks_text(notes[i], notes):gmatch("%S+") do n = n + 1 end
    i = i + 1
  end
  return n
end

-- An ISO date (what `date: today` gives) written out: 29 September 2026.
-- Anything else the student typed is kept as it is.
local MONTHS = {
  en = { "January", "February", "March", "April", "May", "June", "July",
         "August", "September", "October", "November", "December" },
  nl = { "januari", "februari", "maart", "april", "mei", "juni", "juli",
         "augustus", "september", "oktober", "november", "december" },
}
local function format_date(v, lang)
  if v == nil then return nil end
  local s = stringify(v)
  local y, m, d = s:match("^(%d%d%d%d)%-(%d%d)%-(%d%d)")
  if not y then return v end
  local names = MONTHS[lang] or MONTHS.en
  return pandoc.Inlines(tostring(tonumber(d)) .. " " .. names[tonumber(m)] .. " " .. y)
end

local function group_thousands(n, sep)
  local s = tostring(n)
  local out = s:reverse():gsub("(%d%d%d)", "%1" .. sep):reverse()
  return (out:gsub("^%" .. sep, ""))
end

-- one styled paragraph for Word
local function styled(style, content)
  return pandoc.Div({ pandoc.Para(content) }, { ["custom-style"] = style })
end

-- A page break that leaves nothing behind on the next page: the paragraph
-- holding it is 1pt tall, so its empty remainder is invisible.
local DOCX_PAGEBREAK = pandoc.RawBlock("openxml",
  '<w:p><w:pPr><w:spacing w:before="0" w:after="0" w:line="20" w:lineRule="exact"/></w:pPr>'
  .. '<w:r><w:br w:type="page"/></w:r></w:p>')

local function docx_titlepage(f, L)
  local blocks = {
    styled("Title Page University", pandoc.Inlines(L.university)),
    styled("Title Page Unit", pandoc.Inlines(L.unit)),
    styled("Title Page Type", f.doctype),
    styled("Title Page Title", f.title),
  }
  if f.subtitle then table.insert(blocks, styled("Title Page Subtitle", f.subtitle)) end
  for i, row in ipairs(f.rows) do
    local line = pandoc.Inlines({ pandoc.Span(row[1], { ["custom-style"] = "Title Page Label" }), pandoc.Str("\t") })
    line:extend(row[2])
    table.insert(blocks, styled(i == 1 and "Title Page Details First" or "Title Page Details", line))
  end
  table.insert(blocks, DOCX_PAGEBREAK)
  return blocks
end

local function latex(inl)
  return (pandoc.write(pandoc.Pandoc({ pandoc.Plain(inl) }), "latex"):gsub("%s+$", ""))
end

local function latex_titlepage(f, L)
  local rows = {}
  for _, row in ipairs(f.rows) do
    table.insert(rows, "\\textcolor{tpgrey}{" .. latex(row[1]) .. "} & " .. latex(row[2]) .. " \\\\[0.35em]")
  end
  local tex = table.concat({
    "\\begin{titlepage}",
    "\\ifdefined\\setstretch\\setstretch{1}\\fi",
    "\\raggedright",
    "{\\small\\bfseries\\color{tpnavy}\\MakeUppercase{" .. latex(pandoc.Inlines(L.university)) .. "}\\par}",
    "\\vspace{0.2em}",
    "{\\small\\color{tpgrey}" .. latex(pandoc.Inlines(L.unit)) .. "\\par}",
    "\\vspace*{0.2\\textheight}",
    "{\\small\\color{tpnavy}\\MakeUppercase{" .. latex(f.doctype) .. "}\\par}",
    "\\vspace{0.6em}",
    "{\\LARGE\\bfseries\\color{tpnavy}" .. latex(f.title) .. "\\par}",
    f.subtitle and ("\\vspace{0.6em}{\\large\\color{tpgrey}" .. latex(f.subtitle) .. "\\par}") or "",
    "\\vfill",
    "\\begin{tabular}{@{}>{\\raggedright\\arraybackslash}p{0.27\\textwidth}>{\\raggedright\\arraybackslash}p{0.69\\textwidth}@{}}",
    table.concat(rows, "\n"),
    "\\end{tabular}",
    "\\end{titlepage}",
  }, "\n")
  return { pandoc.RawBlock("latex", tex) }
end

function Pandoc(doc)
  local is_docx, is_latex = FORMAT:match("docx") ~= nil, FORMAT:match("latex") ~= nil
  if not (is_docx or is_latex) then return nil end

  local meta = doc.meta
  local lang = stringify(meta.lang or "en"):sub(1, 2):lower()
  local L = LABELS[lang] or LABELS.en

  local f = {
    title = inlines(meta.title) or pandoc.Inlines("Untitled"),
    subtitle = present(meta.subtitle) and inlines(meta.subtitle) or nil,
    doctype = present(meta["document-type"]) and inlines(meta["document-type"]) or pandoc.Inlines(L.doctype),
    rows = {},
  }
  local function row(label, value)
    if present(value) then table.insert(f.rows, { pandoc.Inlines(label), inlines(value) }) end
  end
  row(L.name, meta.author)
  row(L.student_number, meta["student-number"])
  row(L.programme, meta.programme)
  if present(meta.course) then
    local course = inlines(meta.course):clone()
    if present(meta["course-code"]) then
      course:extend({ pandoc.Space(), pandoc.Str("(" .. stringify(meta["course-code"]) .. ")") })
    end
    row(L.course, course)
  end
  row(L.supervisor, meta.supervisor)
  row(L.date, format_date(meta.date, lang))
  if meta["word-count"] == nil or meta["word-count"] == true then
    local ok, cited = pcall(pandoc.utils.citeproc, doc:clone())
    local counted = ok and cited.blocks or doc.blocks
    row(L.words, pandoc.Inlines(group_thousands(count_words(counted), L.thousands)))
  end

  local page = is_docx and docx_titlepage(f, L) or latex_titlepage(f, L)
  if is_latex then
    local hi = meta["header-includes"] or pandoc.MetaList({})
    if pandoc.utils.type(hi) ~= "List" then hi = pandoc.MetaList({ hi }) end
    hi:insert(pandoc.MetaBlocks({ pandoc.RawBlock("latex",
      "\\usepackage{xcolor}\\usepackage{array}"
      .. "\\definecolor{tpnavy}{HTML}{001158}\\definecolor{tpgrey}{HTML}{4B5563}"
      -- headings in the body face and navy, as in the Word version
      .. "\\ifdefined\\addtokomafont\\addtokomafont{disposition}{\\rmfamily\\color{tpnavy}}\\fi") }))
    meta["header-includes"] = hi
  end

  -- The title page replaces the standard title block, so the writer must not
  -- print that as well.
  for _, k in ipairs({ "title", "subtitle", "author", "authors", "by-author", "date" }) do
    meta[k] = nil
  end

  local blocks = pandoc.Blocks(page)
  blocks:extend(doc.blocks)
  return pandoc.Pandoc(blocks, meta)
end
