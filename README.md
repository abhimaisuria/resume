# Resume as Code

![Resume CI/CD](https://github.com/abhimaisuria/resume/actions/workflows/resume.yml/badge.svg)

My resume is written in LaTeX and built, tested and deployed by a GitHub Actions pipeline.

**Live:** `https://abhimaisuria.github.io/resume/` · **PDF:** `https://abhimaisuria.github.io/resume/resume.pdf`

## Pipeline

```
push / PR ──► Lint (ChkTeX + no duplicate sections) ──► Build (latexmk) ──► Checks ──► Artifact
                                                     │  • 1 page max
                                                     │  • text extractable (ATS)
                                                     ▼
                          main branch ──► Deploy to GitHub Pages
                          tag v*      ──► GitHub Release with PDF
```

| Event | What runs |
|---|---|
| Pull request to `main` | Lint + build + checks. The PDF is downloadable from the run's artifacts so you can review it before merging. |
| Push to `main` | All of the above, then deploy to GitHub Pages. |
| Push a tag `v*` (e.g. `v1.2.0`) | All of the above, then a GitHub Release with `resume.pdf` attached. |

## Files

- `resume.tex` – resume source
- `.github/workflows/resume.yml` – the pipeline
- `site-src/index.html` – landing page that embeds the PDF
- `scripts/check_duplicates.sh` – custom quality gate: fails if a section, job or project appears twice

## One-time setup

1. Create an empty public repo on GitHub named `resume`.
2. Push this folder:
   ```
   git remote add origin https://github.com/abhimaisuria/resume.git
   git push -u origin main
   ```
3. In the repo: **Settings → Pages → Build and deployment → Source: GitHub Actions**.
4. Re-run the workflow (Actions tab → Resume CI/CD → Run workflow) if the first deploy ran before step 3.

## Day-to-day

```
git checkout -b update-experience
# edit resume.tex
git commit -am "Add internship at X"
git push -u origin update-experience   # open a PR, check the PDF artifact, merge
```

Cut a versioned release:

```
git tag v1.0.0
git push origin v1.0.0
```

Optional: **Settings → Branches → Add rule for `main` → Require status checks (Lint LaTeX, Build PDF)** so a broken resume can't be merged.
