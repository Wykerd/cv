# CLAUDE.md

Guidance for Claude / Claude Code when working in this repository.

## What this repo is

Daniël Wykerd's CV, authored as a [RenderCV](https://rendercv.com) YAML file and rendered
to PDF. `Daniel_Wykerd_CV.yaml` is the single source of truth — everything else is built
from it.

- **Theme:** `engineeringresumes`
- **Renderer:** Typst (bundled via `rendercv[full]`, pinned to `2.8` in `requirements.txt`)
- **Output:** generated into `rendercv_output/`, which is git-ignored and regenerated

## Commands

```bash
make install   # pip install -r requirements.txt
make render    # build all formats into rendercv_output/
make pdf       # build the PDF only
make watch     # auto-rebuild on every save
make clean     # remove rendercv_output/
```

Direct equivalent: `rendercv render Daniel_Wykerd_CV.yaml`.

## How to work in here

- **Only edit `Daniel_Wykerd_CV.yaml`.** Never hand-edit files in `rendercv_output/` — they
  are generated and will be overwritten.
- **Always re-render and inspect after a change.** Run `make pdf` and check the result before
  treating an edit as done. In particular, watch for the CV spilling onto an unintended extra
  page after adding content.
- **Keep the schema pinned and consistent.** The `# yaml-language-server: $schema=...` line at
  the top of the YAML must match the RenderCV version in `requirements.txt`. If upgrading,
  bump both, re-render, and verify the layout.
- **Dates** use `YYYY-MM`, or `present` for the current role.

## CV content conventions — read before editing bullets

These are deliberate and matter more than making the CV sound impressive:

- **Never fabricate metrics, numbers, employers, dates, or achievements.** If a number would
  strengthen a bullet but the real value isn't known, leave a `# TODO` comment instead of
  inventing one. (`#` comments never render, so they're safe to keep in the file.)
- **Honesty over impressiveness.** Every claim must be defensible in an interview. Scope
  contributions accurately — name the component actually owned, not the whole product.
- **Verb tense:** present tense *only* for the current role (fibertime); past tense for all
  ended roles.
- **Lead each bullet with a strong action verb, and prefer outcomes over responsibilities.**
- **Positioning:** this CV targets software-engineering roles. Order bullets to surface
  software-relevant work first — e.g. the Hatch electrical-engineering role leads with its
  Python / Visual Basic automation work, with instrumentation (COMOS, P&IDs) last.

## Open items / placeholders

- **Transcript link** (Stellenbosch entry): currently `TRANSCRIPT_URL_HERE` — real URL still
  needed, or remove the link to leave plain text.
- **`# TODO` metric markers**: highest priority is fibertime dashboard adoption (how many
  teams / users rely on the platform).

## Background facts (so they don't need re-deriving)

- **fibertime** is a growth-phase South African fiber-internet startup (Stellenbosch).
  Daniël joined a newly-formed internal tools team. The BI dashboard platform was an
  inherited proof-of-concept; he rebuilt its core. The dashboard **engine is custom** and
  composes dashboards from multiple pluggable data sources — currently mostly PostgreSQL,
  with **ClickHouse added by Daniël** as an additional source; the architecture is intended
  to support arbitrary sources in future. He is **part of a larger team**, not the sole owner
  of the platform — frame contributions accordingly.
- **Education:** BEng Electrical & Electronic Engineering, Stellenbosch (*cum laude*);
  MSc Computer Science in progress at Georgia Tech (OMSCS).

## Structure

```
.
├── Daniel_Wykerd_CV.yaml          # the CV — edit this
├── requirements.txt               # pinned RenderCV dependency
├── Makefile                       # convenience commands
├── README.md                      # human-facing setup + usage
├── CLAUDE.md                      # this file
├── site/index.html                # GitHub Pages landing page (embeds the PDF)
├── .gitignore
└── .github/workflows/render.yml   # render + publish to GitHub Pages on push
```

## References

- RenderCV docs: https://docs.rendercv.com
