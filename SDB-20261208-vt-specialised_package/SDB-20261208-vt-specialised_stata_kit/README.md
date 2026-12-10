# Validation guide: independent check in Stata (SDB-20261208-vt-specialised)

This kit is for an independent validation of the analysis SDB-20261208-vt-specialised in Stata. It has two parts: (A) the S-MAIHDA
estimates computed from the stratum tables, and (B) the handling of the source file. Written by `hub/stata_kit.py`
(smaihda-hub 1.6.0) from `SDB-20261208-vt-specialised_results_locked.json`.

## Files

| What | File |
|---|---|
| Stratum tables, one row per region by sociodemographic stratum, with `n` and `cases` | `SDB-20261208-vt-specialised_stratum_table_<alias>.csv` |
| Do-file of the analysis, with the expected values in its header | `SDB-20261208-vt-specialised_stata_validation.do` |
| Do-file of the rebuild from the source file | `SDB-20261208-vt-specialised_rebuild_check.do`  |
| smaihda v1.10.0 | `smaihda.ado`, `smaihda.sthlp` (licence in `LICENSE_smaihda.txt`) |
| Every result of the Python and R analysis, flat (key, value, lo, hi) | `SDB-20261208-vt-specialised_results_long.csv` in the package |

## A. The estimates

1. Run `SDB-20261208-vt-specialised_stata_validation.do` from this folder. It reads each stratum table with `import delimited`, drops the
   rows with `n == 0`, and calls `smaihda` with `minn()`, `bootstrap()` and `seed()` of the analysis for each outcome.
2. `which smaihda` must report version 1.10.0. Use the copy in this folder.
3. Compare the log with the expected values in the header of the do-file and with `SDB-20261208-vt-specialised_results_long.csv`. Point
   estimates should agree with the Python and R values to rounding. Bootstrap interval limits should agree within
   Monte Carlo error only, since Stata and Python use different random number generators.
4. Optional: the `compare` option at the end of the do-file runs the random-effects comparison.

## B. The source file

Run `SDB-20261208-vt-specialised_rebuild_check.do` with the source file `Statistikdatabasen_2026-09-17 14_01_28.xlsx` in this
folder. It applies the rules of the build (source profile `socialstyrelsen_sdb`) and compares the result with
the stratum tables, stratum by stratum. The build must reproduce these totals:

| Outcome | Strata with n > 0 | n | cases |
|---|---|---|---|
| fv: First visit | 252 | 2,665,119 | 439,191 |
| tr: Treatment | 250 | 924,126 | 127,091 |

## What to report back

The Stata logs, any estimate that differs from the expected values beyond rounding, and any stratum where the
rebuilt `n` or `cases` differs from the stratum tables.
