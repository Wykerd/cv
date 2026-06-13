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

## Continuous rendering

`.github/workflows/render.yml` re-renders the CV on every push that touches the YAML
(and on demand via the Actions tab). Each run uploads the built PDF as a workflow
artifact named **cv-pdf**, downloadable from the run's summary page. This means the
repo's commit history doubles as a full change log of the CV, with a matching built
PDF for every version.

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
├── .gitignore
└── .github/workflows/
    └── render.yml             # auto-render PDF on push
```
