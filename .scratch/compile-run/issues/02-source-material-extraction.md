# Source Material extraction

Type: research
Status: resolved
Blocked by:

## Question

How can an agent read each Source Material format (docx, xlsx, pdf, ipynb, py, md, txt, ppt/pptx, jpeg/png/jpg) as text with page, slide, sheet or cell positions it can cite? Which local tools do this reliably (for example markitdown, pandoc, pdftotext, python-pptx, openpyxl, nbconvert, image reading by the model), and what do they need installed?

## Answer

See [docs/research/source-material-extraction.md](../../../docs/research/source-material-extraction.md).
No single tool covers every format, so use one per format. PDF: `pdftotext` page by page for text, and Claude Code `Read` with `pages` for math pages; this needs poppler-utils, which is missing. docx: pandoc, which turns Word equations into TeX; there are no pages, so cite headings. xlsx: an openpyxl script that keeps `Sheet!A1` addresses. pptx: markitdown, which keeps slide numbers and notes but drops equations. ppt: LibreOffice to PDF. ipynb, py, md, txt and images: Claude Code `Read`.
Locally only `uv`/`uvx`, `jq` and Python 3.12 are present. poppler, pandoc, LibreOffice and the Python document libraries all need installing.
