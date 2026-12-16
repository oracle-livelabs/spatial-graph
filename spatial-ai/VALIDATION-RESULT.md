# LiveLabs Workshop Validation – spatial-ai

Generated on 2026-12-16T16:27:53.767375+00:00

## Structure Check
- ⚠️ The script flagged four structure issues. None applies to this repository's layout (checked manually):
  - "workshops/spatial-ai-ev missing manifest.json / index.html": `spatial-ai-ev` is the workshop folder; its variant `sandbox/` contains both `manifest.json` and `index.html`.
  - "ev missing ev.md" and "ev missing images/": `ev/` is a group folder; each lab inside it (`import-notebooks`, `load-data`, `prepare-data`, `create-predictive-models`, `cleanup`) has its own same-named `.md` file and `images/` folder.
- ✅ Only a `sandbox` variant exists (no `tenancy` or `freetier`). That is fine if the workshop is meant to run in LiveLabs reservations only.

## Manifest Review
### workshops/spatial-ai-ev/sandbox/manifest.json
- ✅ Manifest structure looks good.

## Markdown File Ratings
### ev/cleanup/cleanup.md
- ✅ LiveLabs formatting checks passed.
- ✍️ Lanham score: 4/5
  - 4 sentence(s) exceed 20 words; tighten wording.

### ev/create-predictive-models/create-predictive-models.md
- ✅ LiveLabs formatting checks passed.
- ✍️ Lanham score: 4/5
  - 3 sentence(s) exceed 20 words; tighten wording.

### ev/import-notebooks/import-notebooks.md
- ✅ LiveLabs formatting checks passed.
- ✍️ Lanham score: 2/5
  - 5 sentence(s) exceed 20 words; tighten wording.
  - Passive voice detected in 3 instance(s).
  - Heavy nominalization usage; prefer vivid verbs.

### ev/load-data/load-data.md
- ✅ LiveLabs formatting checks passed.
- ✍️ Lanham score: 3/5
  - 4 sentence(s) exceed 20 words; tighten wording.
  - Passive voice detected in 1 instance(s).

### ev/prepare-data/prepare-data.md
- ✅ LiveLabs formatting checks passed.
- ✍️ Lanham score: 4/5
  - 3 sentence(s) exceed 20 words; tighten wording.

### workshops/spatial-ai-ev/introduction/introduction.md
- ✅ LiveLabs formatting checks passed.
- ✍️ Lanham score: 3/5
  - 6 sentence(s) exceed 20 words; tighten wording.
  - Heavy nominalization usage; prefer vivid verbs.

## Reviewer Findings (manual checks)

### Fixed (December 16, 2026)
1. ✅ **Estimated time label** - All five labs now use `Estimated Time:`.
2. ✅ **Image indentation inside tasks** - All 15 task images in Labs 2-5 are indented four spaces.
3. ✅ **Manifest descriptions** - Labs 1-5 have real descriptions; "Get started" now reads "Log in to the Oracle Cloud".
4. ✅ **Copy buttons** - The three code blocks in `import-notebooks.md` now use `<copy>` tags.
5. ✅ **Alt text** - Lab 2 Task 3 image now reads "Lab 2 Task 3"; the notebook images in Labs 2-5 read "Open the Lab N notebook".
6. ✅ **Introduction** - "electric vehicle (EV) adoption"; prerequisite now names the LiveLabs reservation; "Last Updated By/Date" set to Karin Patenge, December 2026.
7. ✅ **Lab 4 title** - H1 now "Create predictive models", matching the manifest and notebook name.

### Security and housekeeping
8. ✅ **Unused images** - Fixed: the 45 unused images were deleted, including `load-data/images/lab2-task2.png` and `lab2-task2-v3.png`, which exposed the PAR. All 48 image references still resolve. The two files remain in the git history.
9. ✅ **PAR in screenshots** - No remaining screenshot shows the PAR. In `load-data/images/lab2-task2-new.png` it is covered by an opaque black bar (pixel-verified, nothing of the URL left). The notebook code itself is unchanged, because it needs the PAR to load the data.

### Links
- ✅ All referenced images exist (48 references).
- ✅ Verified Oracle docs pages: Spatial AI overview, OML4Py Release 2, Spatial AI API (saipy), Access Spatial Data, Preprocess Spatial Data, Oracle Spatial Based Analysis, Apply Spatial Regression.
- ✅ GitHub download `oml-notebooks.zip`: HTTP 200, byte-identical to the local archive (commit 3e2ebfc). Shapely (PyPI): HTTP 200.
- ✅ All remaining links (OML4Py, OML Notebooks, Autonomous AI Database, Spatial AI, numpy, pandas, geopandas, scikit-learn, matplotlib) updated where needed and checked by the author on December 16, 2026.

### Content items in the notebooks
- ✅ Lab 2 Task 3 text and code comment now name the actual tables `ZIPCODE_EV_DEMOGRAPHICS` and `CA_ZIPCODES`.
- ✅ Lab 3 explains the Moran's I p-value correctly (p = 0.001: a pattern this strong is very unlikely to be random).
- ✅ Lab 4 explains the p-value as significance of the residuals' spatial pattern, says an MI-error closer to 0 is better, and describes `lambda` as the spatial error coefficient, not an independent variable.
- ✅ Saved Markdown outputs updated to match; `oml-notebooks.zip` rebuilt.

