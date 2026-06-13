# Daniël Wykerd — CV

My résumé, written as a [RenderCV](https://rendercv.com) YAML file and rendered to PDF.
Keeping it under version control means every change is tracked, and the PDF is rebuilt
automatically by GitHub Actions on each push.

- **Source of truth:** [`Daniel_Wykerd_CV.yaml`](./Daniel_Wykerd_CV.yaml)
- **Tooling:** RenderCV `2.8`, `engineeringresumes` theme, Typst rendering engine
- **Output:** PDF (plus PNG / HTML / Markdown) generated into `rendercv_output/`

## Prerequisites

- Python 3.10+
- No separate Typst install needed — `rendercv[full]` bundles the renderer.

## Setup

```bash
python -m venv .venv
source .venv/bin/activate        # Windows: .venv\Scripts\activate
pip install -r requirements.txt
```

## Build

```bash
rendercv render Daniel_Wykerd_CV.yaml
```

Outputs land in `rendercv_output/` (git-ignored — it's regenerated from the YAML).

A `Makefile` wraps the common tasks:

```bash
make install   # install dependencies
make render    # build all formats (PDF, PNG, HTML, Markdown)
make pdf       # build the PDF only
make watch     # auto-rebuild whenever the YAML changes
make clean     # remove rendercv_output/
```

## Continuous rendering & publishing

`.github/workflows/render.yml` runs on every push that touches the source (and on demand
via the Actions tab). Each run:

1. Renders the CV with RenderCV.
2. Uploads the PDF as a workflow artifact named **cv-pdf** (downloadable from the run summary).
3. Publishes a landing page (`site/index.html`, which embeds the PDF) plus the PDF itself to
   **GitHub Pages**, giving a stable public link.

So the commit history doubles as a change log, with both a built PDF per version and a
permanent "latest CV" URL.

### One-time setup to enable the public link

GitHub Pages must be switched on once, in the repo:

1. Push this repo to GitHub.
2. Go to **Settings → Pages**.
3. Under **Build and deployment → Source**, choose **GitHub Actions**.

After the next push (or a manual run from the Actions tab), the CV is live at:

- Landing page: `https://wykerd.github.io/<repo-name>/`
- Direct PDF: `https://wykerd.github.io/<repo-name>/Daniel_Wykerd_CV.pdf`

(Pages is free for public repos. The published PDF is renamed to a plain-ASCII filename so
the URL has no encoding issues.)

## Editing notes

A couple of placeholders are intentionally left in the YAML for me to fill:

- **Transcript link** (Stellenbosch entry): currently `[transcript](TRANSCRIPT_URL_HERE)`.
  Replace with the real URL, or delete the `([transcript](...))` portion to leave plain text.
- **`# TODO` comments**: non-rendering reminders marking where a concrete metric would
  strengthen a bullet (e.g. how many teams use the dashboard platform). YAML comments
  starting with `#` never appear in the output, so they're safe to leave until filled.

## Upgrading RenderCV

The version is pinned in `requirements.txt` for reproducible builds. To upgrade, bump it
there and update the `# yaml-language-server: $schema=...` line at the top of the YAML to
the matching version tag, then re-render and check the layout.

## Structure

```
.
├── Daniel_Wykerd_CV.yaml      # the CV (edit this)
├── requirements.txt           # pinned RenderCV dependency
├── Makefile                   # convenience commands
├── README.md
├── CLAUDE.md                  # context + conventions for working with Claude
├── site/
│   └── index.html             # GitHub Pages landing page (embeds the PDF)
├── .gitignore
└── .github/workflows/
    └── render.yml             # render + publish to GitHub Pages on push
```
