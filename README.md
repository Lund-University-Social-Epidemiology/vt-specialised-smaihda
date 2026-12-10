# Waiting times for specialised care in Sweden: S-MAIHDA of published statistics

Study repository of the article *Beyond the regional average: Waiting times for specialised care in Sweden analysed with Simple-Means MAIHDA of published statistics, a nationwide cross-sectional study* (Öberg J, Perez Vicente R, Midlöv P, Merlo J). The preprint and the article are cited here once they have a DOI.

The repository holds the data extract, the locked specification, the stratum tables, the locked results file, the reports, the analysis log and the Stata validation kit of the analysis `SDB-20261208-vt-specialised`, which was run with [smaihda-hub](https://github.com/Lund-University-Social-Epidemiology/smaihda-hub) v1.6.0. Every number of the article comes from the locked results file through a key.

## The analysis

- **Outcome.** A long wait is a care contact completed after more than 90 days, the limit of the Swedish care guarantee. It is the complement of the published indicator, which reports the share completed within 90 days. The two phases, first visit and treatment, are analysed separately.
- **Strata.** The 21 regions crossed with sex (2) and age group (6). The region is the producing region.
- **Period.** July 2025 to July 2026, by month, pooled.
- **Unit.** The completed care contact, not the person.
- **Main analysis.** Complete case for the masked cells (H1). The sensitivity analyses H2 to H6 handle the masked cells in other ways, and PC adds back the waits over 90 days that the patient chose.

## Contents

Everything lies in `SDB-20261208-vt-specialised_package/`, the package as the hub delivered it, unchanged. `MANIFEST.sha256` in that folder gives the SHA-256 of each of its files (`sha256sum -c MANIFEST.sha256`). The file names begin with the analysis ID, left out below.

| File | What it is |
|---|---|
| `data/Statistikdatabasen_2026-09-17 14_01_28.xlsx` | The extract from Socialstyrelsen's statistical database, as downloaded |
| `data/..._stratum_table_fv.csv`, `..._tr.csv` | The stratum tables built by the hub, one row per region and sociodemographic stratum, first visit (`fv`) and treatment (`tr`) |
| `_spec.yaml`, `_spec.lock.json` | The specification of the analysis, and its lock with the SHA-256 and the commits of the hub and the engine |
| `_results_locked.json` | The locked results: every scalar with its key, unit, interval and source, and the arrays. The only source of the numbers of the article |
| `_results_long.csv`, `_results_overview.xlsx` | The same scalars in a flat table, for reading |
| `_full_report.md`, `_full_report.docx` | The full analysis report, with every table and figure |
| `_keys.csv`, `_figures_keys.csv`, `_report_sheet_keys.csv` | The key behind each number of the full report, the figures and the report sheet |
| `_report_sheet.pdf`, `_report_sheet.html` | The report sheet for decision makers, point estimates only |
| `_data_report.md`, `_data_report.json` | The checks of the build: published totals, masked and missing cells, margins, empty and small strata, series by month, known breaks |
| `_analysis_log.md` | Every step, decision and check of the analysis, with its source |
| `_checks.txt` | The result of the check of the full report against the locked results |
| `_fig*.png` | The figures of the full report |
| `_RE_*`, `_bootstrap_comparison.*` | The comparison with random-effects MAIHDA and of the bootstrap intervals |
| `_stata_kit/` | The kit for an independent check in Stata, with the smaihda command for Stata v1.10.0 and its own licence |
| `_registry_row.md` | The row of the analysis in the registry of the hub |
| `HANDOFF.md` | How to write with the keys, and how to run the analysis again |

## Data

- **Source.** Socialstyrelsen (the National Board of Health and Welfare), statistical database, *Väntetider till specialiserad vård, Status: Genomförd*, https://sdb.socialstyrelsen.se. Statistics published in aggregated form. Extracted on 17 September 2026.
- **Licence of the extract.** CC0 1.0, as Socialstyrelsen states for its statistical databases (https://www.socialstyrelsen.se/statistik-och-data/oppna-data/statistikdatabaser/). The text is in `LICENSES/CC0-1.0.txt`.
- **Codes.** "X" marks a cell masked by Socialstyrelsen for confidentiality, "--" a value missing at the extract.
- **Status.** Socialstyrelsen publishes these statistics as preliminary, updated monthly. A new extract of the same period can differ from this one.
- **Metadata of the register.** The specification names Socialstyrelsen's metadata file of the register, `statistik-register-vantetidsdatabasen-metadata.xlsx`, which lists the variables, definitions and code lists. Its licence is not stated by the publisher, so it is not copied here. It is downloaded from https://socialstyrelsen.se/statistik-och-data/register/vantetidsdatabasen/ ("Metadatafil med Väntetidsdatabasens variabler och datamängder"). The run lists the file and its SHA-256 in the data report, and its content enters no estimate.

## Software

| | Version | Commit | DOI |
|---|---|---|---|
| smaihda-hub | v1.6.0 | `2959ae4ae4ce061d0f7a7c2be8a31481b6879567` | [10.5281/zenodo.25057073](https://doi.org/10.5281/zenodo.25057073) |
| smaihda (engine) | v1.10.0 | `1ec2dc474f74bae9e6f8060f2b075ee85328a6a8` | [10.5281/zenodo.24404839](https://doi.org/10.5281/zenodo.24404839) |

The run used Python 3.13.18 with numpy 2.5.3, and R 4.3.3 with lme4 1.1.35.1 for the random-effects comparison (`_spec.lock.json`, the `meta` block of `_results_locked.json` and `_RE_output.txt`).

## Running the analysis again

From a folder that holds a clone of this repository, on Linux with bash (the hub is tested on Ubuntu 24.04):

```bash
git clone --recurse-submodules --branch v1.6.0 https://github.com/Lund-University-Social-Epidemiology/smaihda-hub
(cd smaihda-hub && bash setup.sh)

P="$PWD/vt-specialised-smaihda/SDB-20261208-vt-specialised_package"
R="$PWD/rerun"
mkdir -p "$R/input" "$R/docs"
cp "$P/SDB-20261208-vt-specialised_spec.yaml" "$R/"
cp "$P/data/Statistikdatabasen_2026-09-17 14_01_28.xlsx" "$R/input/"
# the metadata file of the register, from Socialstyrelsen (see Data above)
curl -L -o "$R/docs/statistik-register-vantetidsdatabasen-metadata.xlsx" \
  https://www.socialstyrelsen.se/siteassets/sharepoint-dokument/dokument-webb/statistik/statistik-register-vantetidsdatabasen-metadata.xlsx

cd smaihda-hub
python3 run_analysis.py run --spec "$R/SDB-20261208-vt-specialised_spec.yaml" --out "$R/out"
python3 -m hub.compare_results "$P/SDB-20261208-vt-specialised_results_locked.json" \
  "$R/out/SDB-20261208-vt-specialised_results_locked.json"
```

The specification names the extract at `input/` and the metadata file at `docs/`, relative to itself, and the run stops unless the SHA-256 of the extract equals that of the specification. `setup.sh` installs what is missing (R and lme4, the pinned Python packages, Chromium for the report sheet) and records the versions in use.

Add `--no-pdf` to `run` to write the report sheet as HTML only, without Chromium. The procedure was checked on 10 December 2026 from this repository, in a fresh clone of smaihda-hub v1.6.0 on Ubuntu 24.04 with Python 3.13.18, R 4.3.3 and lme4 1.1.35.1, the copy of the metadata file used in the analysis, and `--no-pdf`. `hub.compare_results` reported every scalar and every array of the locked results equal.

What a rerun reproduces, as `docs/reproducing.md` of the hub states: every simple-means value, interval limit and array of the locked results repeats exactly with the same inputs and the pinned versions. The values of the glmer fits of the random-effects comparison repeat at the printed precision but can differ in about the seventh significant digit between processors. `hub.compare_results` reports any difference, and the `meta` block differs only in the times of creation and locking.

## Validation

The results were first produced with an analysis package built for this study (v1.9.1, with smaihda v1.9.0, [10.5281/zenodo.24404838](https://doi.org/10.5281/zenodo.24404838)). The hub run reproduced them: every simple-means estimate, interval limit and array was identical, and so were the estimates of the random-effects models. Both run versions of the same engine, so the reproduction is not an independent validation. The main analysis of both phases was validated in Stata on 20 October 2026, outside the AI-assisted workflow: the stratum tables rebuilt from the extract with separately written Stata code were identical, and the smaihda command for Stata gave the same estimates at the printed precision, with interval limits within Monte Carlo error. `_stata_kit/` lets anyone repeat that check on this run.

## AI-assisted workflow

The analysis was run by an AI agent (Claude, Anthropic) through smaihda-hub, under the rules of the hub: the data gate, numbers written only from the locked results file through keys, and an automated check of every number of the reports. The authors specified the design, took every analytical decision and reviewed every output. The analysis log records each step, decision and check with its source.

## Citation

Cite the article, and this repository through its DOI (see `CITATION.cff`). Cite smaihda-hub and the smaihda engine through their own DOIs, and the method through the S-MAIHDA preprint (Merlo J, et al. medRxiv 2026, [10.64898/2026.08.17.26360592](https://doi.org/10.64898/2026.08.17.26360592)).

## Licences

- The extract from Socialstyrelsen (`data/Statistikdatabasen_2026-09-17 14_01_28.xlsx`): CC0 1.0, `LICENSES/CC0-1.0.txt`.
- The smaihda command for Stata in `_stata_kit/` (`smaihda.ado`, `smaihda.sthlp`): CC BY 4.0, by its authors, Merlo et al. (`_stata_kit/LICENSE_smaihda.txt`).
- Everything else, the specification, the stratum tables, the results, the reports, the figures, the logs and this README: CC BY 4.0, `LICENSE`.
