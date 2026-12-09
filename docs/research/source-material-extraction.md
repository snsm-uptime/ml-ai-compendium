# Source Material extraction

Research for [ticket 02](../../.scratch/compile-run/issues/02-source-material-extraction.md), checked 2026-12-08.

**Question:** how can Claude Code, running on Linux/WSL2, read each Source Material format as text and keep the page, slide, sheet or cell position it needs for footnotes? The Source Material is in Spanish and has a lot of math.

## Summary

- **Almost nothing is installed.** The machine (Ubuntu 24.04.1 on WSL2) has `python3` 3.12.3 with no document libraries, plus `uv`/`uvx`, `jq` and `node`. It does **not** have poppler (`pdftotext`, `pdftoppm`), pandoc, LibreOffice, markitdown, python-pptx, openpyxl, nbconvert or tesseract. See [Installed locally?](#installed-locally).
- **Install poppler-utils first.** Without it, Claude Code's own PDF reading breaks on any PDF longer than 10 pages: page-range reads need `pdftoppm` and fail with `pdftoppm is not installed` ([Claude Code tools reference, Read](https://code.claude.com/docs/en/tools-reference)).
- **For math, rely on the model seeing the page.** Text extractors do well with Spanish prose. On math they range from good (OMML in Word turned into LaTeX) to poor (PDF text layers). Use the model's page or image view to transcribe any math-heavy page, slide or image into LaTeX.
- **No single tool covers everything.** markitdown is the broadest, but it drops PDF page boundaries, notebook outputs and xlsx cell addresses ([source review below](#microsoft-markitdown)). Pick a tool per format.

## Recommended tool per format

| Format | Recommended | Citable position | Fallback / complement | What is lost |
|---|---|---|---|---|
| **pdf** | `pdftotext -layout -f N -l N file.pdf -` per page for text. Claude Code `Read` with `pages: "N-M"` (at most 20 pages per call) for math, figures and tables | Page number (poppler inserts a form feed `\f` between pages; `-f`/`-l` choose pages) | `pdftoppm -png -r 150 -f N -l N` then read the PNG | pdftotext: math layout (fractions, sub/superscripts, matrices), images, table structure. Model reading: nothing structural, but transcription errors are possible on dense formulas |
| **docx** | `pandoc -f docx -t markdown --extract-media=DIR file.docx` | No pages exist in a docx (pages are only computed when the file is laid out). Cite heading or section and paragraph | `markitdown file.docx` (also turns OMML into `$…$`/`$$…$$`) | Page numbers, layout, comments. Equations stored as images (old Equation Editor 3.0 / MathType OLE) come out as images, not TeX |
| **xlsx** | Small openpyxl script: for each sheet and cell, print `Sheet!A1 = value` and the formula (load once with `data_only=False` for formulas and once with `data_only=True` for cached values) | Sheet name plus A1 cell address | `markitdown` (sheet → `## Sheet` heading plus table) or pandoc ≥ 3.8.3 `-f xlsx` | markitdown and pandoc: cell addresses. markitdown: formulas (only what pandas returns) and charts. openpyxl: charts and images (cell data only) |
| **pptx** | `markitdown file.pptx` (writes `<!-- Slide number: N -->`, the title as `#`, text, tables, charts as tables, and `### Notes:` for speaker notes) | Slide number | pandoc ≥ 3.14 `-f pptx` (reads speaker notes and equations, charts as tables). To see a slide, export it to PDF (LibreOffice) and `Read` that page | markitdown: OMML equations (the converter has no math handling), images (only alt text or name), SmartArt and layout |
| **ppt** (legacy binary) | `soffice --headless --convert-to pdf --outdir OUT file.ppt`, then handle it as a PDF (page N = slide N). For notes, also run `--convert-to pptx` and then markitdown | Slide number (= PDF page) | Converting to pptx and then markitdown gives text and notes | Whatever LibreOffice's import misrenders (embedded OLE equations, unusual fonts) |
| **ipynb** | Claude Code `Read` (returns all cells with outputs, including visualizations; 256 KB limit) plus `jq '.cells[N]'` to cite or slice | Cell index (0- or 1-based, chosen once) | `jupyter nbconvert --to markdown` (writes images to `*_files/`) | markitdown drops all outputs and cell numbers. `Read` fails on notebooks over 256 KB (slice them with `jq`) |
| **py, md, txt** | Claude Code `Read` (line numbers built in) | Line number (or heading for md) | Nothing else needed | Nothing. Watch for non-UTF-8 encodings (Latin-1 Spanish files) |
| **jpeg/png/jpg** | Claude Code `Read` (vision): transcribe into Markdown with LaTeX | File name (plus region if needed) | Crop large images first (Read downscales big images) | Exact fidelity on small handwriting or dense formulas. tesseract is not a good choice for math |

## Per tool findings

### Claude Code `Read` (the model's own reading)

From the [tools reference](https://code.claude.com/docs/en/tools-reference):

- **PDFs:** "Claude reads short `.pdf` files whole. For PDFs longer than 10 pages, it reads in ranges with a `pages` parameter, such as `"1-5"`, up to 20 pages at a time. Page-range reads render pages with `pdftoppm` from poppler-utils … Without it, a page-range read fails with `pdftoppm is not installed`."
- **Images:** PNG, JPEG, GIF and WebP come back "as visual content". Large images are resized and recompressed, so crop them to keep fine detail.
- **Notebooks:** `.ipynb` "return all cells with their outputs, including code, markdown, and visualizations". A notebook over 256 KB (or over the token limit) returns an error, and the tool refuses files over 100 MB.
- **Text:** one call returns at most 25,000 tokens and refuses a whole file over 256 KB. Larger files are read in pages with `offset`/`limit`.

How the model sees a PDF ([Claude PDF support](https://platform.claude.com/docs/en/build-with-claude/pdf-support)):

- "The system converts each page of the document into an image" and "extracts the text from each page and provides it alongside that page's image", so charts, diagrams and rendered math can be read.
- Limits: 600 pages per request (100 when the context window is under 1M tokens). Each page costs about 1,500–3,000 text tokens plus up to 1,568 image tokens.
- Vision limitations apply.

For Spanish math notes, this is the most faithful way to read formulas. It is also the most expensive per page, so use it for math-heavy pages and use `pdftotext` for prose.

### poppler-utils (`pdftotext`, `pdftoppm`, `pdfinfo`, `pdfimages`)

- `pdftotext -f`/`-l` choose the first and last page, and `-layout` keeps the physical layout.
- By default pages are separated by form feed characters: `-nopgbrk` says "Don't insert page breaks (form feed characters) between pages". Splitting on `\f` therefore gives page numbers for free ([pdftotext(1)](https://manpages.debian.org/bookworm/poppler-utils/pdftotext.1.en.html)).
- What it loses: math typeset by LaTeX or Word comes out as loose glyphs with sub/superscripts flattened, and images are lost.
- Scanned PDFs have no text layer, so pdftotext returns nothing for them and only the model's page view works.
- The upstream release is 26.12.0 ([poppler.freedesktop.org](https://poppler.freedesktop.org/)). Ubuntu 24.04 apt offers 24.02.0, which is fine.

### Microsoft markitdown

Supports PDF, PowerPoint, Word, Excel, images, HTML, CSV/JSON/XML, ZIP and EPub. It needs Python 3.10–3.14. Install with `pip install 'markitdown[all]'` or with per-format extras such as `[pdf, docx, pptx, xlsx]` ([README](https://github.com/microsoft/markitdown)). The README says it "may not be the best option for high-fidelity document conversions for human consumption".

How each converter behaves, from the converter source:

- **pptx** ([`_pptx_converter.py`](https://github.com/microsoft/markitdown/blob/main/packages/markitdown/src/markitdown/converters/_pptx_converter.py)):
  - Each slide starts with `<!-- Slide number: N -->`.
  - The title becomes `# `, tables become Markdown, and charts become a `### Chart` table.
  - Pictures become `![alt](name.jpg)`, where alt is an LLM caption if configured, otherwise `descr`, otherwise the shape name.
  - Non-empty notes are added as `### Notes:`.
  - There is no OMML (equation) handling.
- **pdf** ([`_pdf_converter.py`](https://github.com/microsoft/markitdown/blob/main/packages/markitdown/src/markitdown/converters/_pdf_converter.py)): uses pdfplumber per page with a pdfminer fallback. It adds **no page markers or separators**, so pages cannot be cited from its output.
- **docx** ([`_docx_converter.py`](https://github.com/microsoft/markitdown/blob/main/packages/markitdown/src/markitdown/converters/_docx_converter.py) and [`pre_process.py`](https://github.com/microsoft/markitdown/blob/main/packages/markitdown/src/markitdown/converter_utils/docx/pre_process.py)):
  - Before mammoth runs, OMML `oMathPara` becomes `$$…$$` and `oMath` becomes `$…$`.
  - The LaTeX comes from `oMath2Latex`.
- **xlsx** ([`_xlsx_converter.py`](https://github.com/microsoft/markitdown/blob/main/packages/markitdown/src/markitdown/converters/_xlsx_converter.py)):
  - Reads `pd.read_excel(..., sheet_name=None, engine="openpyxl")` and writes a `## {sheet}` heading plus an HTML→Markdown table for each sheet.
  - It keeps **no cell addresses or row numbers** (`index=False`).
  - It passes no formula options, so you get only what pandas returns.
- **ipynb** ([`_ipynb_converter.py`](https://github.com/microsoft/markitdown/blob/main/packages/markitdown/src/markitdown/converters/_ipynb_converter.py)): turns markdown cells into text and code cells into ```` ```python ```` fences. It **drops outputs** and cell numbers.
- **Images:** gives EXIF metadata, plus an LLM caption only if an `llm_client` is configured. Without one there is no OCR (the `markitdown-ocr` plugin also needs an LLM client).

### pandoc

- Input formats include `docx`, `pptx`, `xlsx` and `ipynb`, but **not pdf** ([MANUAL](https://pandoc.org/MANUAL.html)). `--extract-media=DIR` saves embedded images.
- **docx math:** the reader imports `Text.TeXMath (writeTeX)`. Inline OMML becomes `math` and display OMML (`OMathPara`) becomes `displayMath` ([Readers/Docx.hs](https://github.com/jgm/pandoc/blob/main/src/Text/Pandoc/Readers/Docx.hs)). texmath reads OMML and writes TeX ([texmath](https://github.com/jgm/texmath)). This is the most mature OMML→LaTeX path.
- **pptx/xlsx readers** were added in pandoc 3.8.3 (announced Dec 2025; [pandoc-announce](https://groups.google.com/g/pandoc-announce/c/XuC4UT1Vjbo), [3.8 changelog](https://hackage.haskell.org/package/pandoc-3.8/changelog)). In xlsx, each worksheet becomes a section with a table.
- **pandoc 3.14** (2026-11-10; [releases](https://pandoc.org/releases.html)) improved both readers:
  - pptx: speaker notes go into a `notes` div, equations are read, and charts are read as tables. Hidden slides are marked and formatting is kept.
  - xlsx: merged cells, dates and number formats, and charts as tables.
- **Version catch:** Ubuntu 24.04 apt offers **pandoc 3.1.3**, which has no pptx/xlsx reader. For those formats use the release binary from GitHub (≥ 3.14).

### openpyxl (xlsx with cell addresses)

`load_workbook(filename, read_only=False, keep_vba=False, data_only=False, keep_links=True, rich_text=False)`. `data_only` "controls whether cells with formulae have either the formula (default) or the value stored" by Excel's last calculation ([API](https://openpyxl.readthedocs.io/en/stable/api/openpyxl.reader.excel.html)).

This is the only option here that gives `Sheet!B7` citations, and those are what footnotes need. A dozen-line script can be run without a permanent install: `uv run --with openpyxl python script.py` (or the apt package `python3-openpyxl` 3.1.2).

### python-pptx

Notes are read with `slide.has_notes_slide` and `slide.notes_slide.notes_text_frame.text` ([docs](https://python-pptx.readthedocs.io/en/latest/user/notes.html)). Use it directly only if markitdown's output needs extending. markitdown is already built on it.

### LibreOffice (legacy .ppt, and rendering slides)

- Syntax: `soffice --convert-to EXT[:FILTER] [--outdir DIR] file` ([conversion filters](https://help.libreoffice.org/latest/en-US/text/shared/guide/convertfilters.html)). The pptx filter is "Impress MS PowerPoint 2007 XML".
- Passing `--headless` explicitly is safe.
- A running GUI instance can block conversion, so use a separate profile: `-env:UserInstallation=file:///tmp/lo-profile`.
- Converting `.ppt` to PDF keeps slide = page and renders equations visibly for the model.
- apt candidate: `libreoffice-impress` 24.2.7.

### nbconvert

`jupyter nbconvert --to markdown nb.ipynb` writes images as PNG files in a `<name>_files` folder, and `--to script` writes a .py file ([usage](https://nbconvert.readthedocs.io/en/latest/usage.html)). It is not needed if `Read` + `jq` are enough.

### uvx (running Python tools without installing them)

`uvx` "invokes a tool without installing it", in "temporary, isolated environments". Extras work with `uvx --from 'markitdown[pptx,docx,xlsx]' markitdown file` ([uv tools guide](https://docs.astral.sh/uv/guides/tools/)). `uv` is installed, so markitdown and openpyxl are available without a pip install. Packages are downloaded into uv's cache on first use.

## Installed locally?

Checked with `command -v` and `python3 -c 'import …'` on 2026-12-08 (Ubuntu 24.04.1, WSL2, Python 3.12.3). Nothing was installed.

| Tool | Installed? | How to get it (not done) |
|---|---|---|
| Claude Code `Read` (text, images, ipynb, short PDFs) | Yes (built in) | — |
| `pdftoppm` (needed by `Read` for PDFs > 10 pages) | **No** | `sudo apt install poppler-utils` (24.02.0) |
| `pdftotext`, `pdfinfo`, `pdfimages` | No | same package |
| pandoc | No | apt has 3.1.3 (docx only). Use the GitHub release ≥ 3.14 for pptx/xlsx |
| LibreOffice `soffice` | No (not on the Windows side at the default path either) | `sudo apt install libreoffice-impress` (24.2.7) |
| markitdown | No | `uvx --from 'markitdown[all]' markitdown` (uv present) |
| python-pptx, openpyxl, pandas | No | `uv run --with openpyxl …` / `python3-openpyxl` |
| nbformat / nbconvert / jupyter | No | `uvx --from nbconvert jupyter-nbconvert` |
| tesseract | No | not recommended for math |
| `uv` / `uvx` | Yes (0.13.2) | — |
| `jq` | Yes | — |
| `pip`, `pipx`, `unzip`, `java` | No | — |

## Open points

- **pptx equations:** markitdown has no OMML handling, so math typed as native PowerPoint equations probably disappears or comes out garbled. Try one real Course deck before choosing between markitdown, pandoc 3.14 and "export to PDF and read pages".
- **Large Source Material:** at 20 pages per `Read` call and about 3k–4.5k tokens per PDF page, a 200-page PDF will not fit in one session. This feeds the map's "too large for one session" open point.
