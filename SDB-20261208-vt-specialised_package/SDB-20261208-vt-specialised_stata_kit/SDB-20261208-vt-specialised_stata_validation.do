* ==================================================================
* SDB-20261208-vt-specialised: Simple-Means MAIHDA in Stata, an independent check
* ==================================================================
* Written by hub/stata_kit.py (smaihda-hub 1.6.0, commit 2959ae4ae4ce061d0f7a7c2be8a31481b6879567)
* from SDB-20261208-vt-specialised_results_locked.json. Run it in Stata from this folder and compare the log
* with the expected values below. Report back as README.md says.
*
* The analysis runs with the smaihda command v1.10.0, unchanged, from the
* stratum tables of the analysis, one row per region-by-sociodemographic
* stratum with the number of individuals (n) and of cases (cases). The command
* reads the table with the option n(). Rows with n = 0 are dropped before the
* call, as the Python engine skips them.
*
* Requires: smaihda.ado and smaihda.sthlp of this folder. -which smaihda- must
* report version 1.10.0.
* ==================================================================

capture log close
clear all
set more off
log using "SDB-20261208-vt-specialised_stata_validation.log", replace text
which smaihda

* Expected values. The point estimates are those of the Python and R
* programs. The interval limits agree with theirs within Monte Carlo
* error only (different random number generators). The limits below are
* those of the Python program.
*
*   fv: First visit (prevalence 16.48%, N = 2,665,119, cases = 439,191)
*     VPC/ICC_A+SD, crude                7.82%  (7.75 to 7.88)
*     VPC/ICC_A+SD std, corrected        5.21%  (5.14 to 5.29)
*     VPC_A std, corrected               4.79%  (4.72 to 4.87)
*     CCI, std, corrected               91.86%  (91.43 to 92.30)
*     AUC (A-SD strata)                 71.15%  (71.07 to 71.23)
*     AUC (region level)                70.18%  (70.10 to 70.25)
*     AUC* (A-SD strata, size-std)      65.56%  (65.45 to 65.68)
*     AUC* (region level, size-std)     65.01%  (64.90 to 65.13)
*     coAUC*EAR (region level)          64.80%  (64.69 to 64.92)
*     CCI / G / CMI (%)                 91.9 / 1.4 / 6.7
*
*   tr: Treatment (prevalence 13.75%, N = 924,126, cases = 127,091)
*     VPC/ICC_A+SD, crude               14.17%  (14.03 to 14.31)
*     VPC/ICC_A+SD std, corrected        7.62%  (7.34 to 7.91)
*     VPC_A std, corrected               5.68%  (5.38 to 6.00)
*     CCI, std, corrected               74.46%  (70.86 to 77.64)
*     AUC (A-SD strata)                 79.29%  (79.17 to 79.40)
*     AUC (region level)                77.87%  (77.76 to 77.98)
*     AUC* (A-SD strata, size-std)      67.96%  (67.64 to 68.28)
*     AUC* (region level, size-std)     67.53%  (67.31 to 67.76)
*     coAUC*EAR (region level)          65.15%  (64.76 to 65.55)
*     CCI / G / CMI (%)                 74.5 / 0.8 / 24.7
*

import delimited using "SDB-20261208-vt-specialised_stratum_table_fv.csv", clear encoding(utf8)
count
drop if n == 0
quietly tab area
display "areas (regions) = " r(r)
quietly tab strata_sociodem_id
display "SD strata = " r(r)
tabstat n cases, statistics(sum) format(%12.0fc)
smaihda cases if outcome == "fv", area(area) ///
    sdstratum(strata_sociodem_id) n(n) minn(10) bootstrap(2000) seed(2026)

import delimited using "SDB-20261208-vt-specialised_stratum_table_tr.csv", clear encoding(utf8)
count
drop if n == 0
quietly tab area
display "areas (regions) = " r(r)
quietly tab strata_sociodem_id
display "SD strata = " r(r)
tabstat n cases, statistics(sum) format(%12.0fc)
smaihda cases if outcome == "tr", area(area) ///
    sdstratum(strata_sociodem_id) n(n) minn(10) bootstrap(2000) seed(2026)

* ------------------------------------------------------------------
* Optional: comparison with random-effects MAIHDA (melogit). Uncomment.
* ------------------------------------------------------------------
* import delimited using "SDB-20261208-vt-specialised_stratum_table_fv.csv", clear encoding(utf8)
* drop if n == 0
* smaihda cases if outcome == "fv", area(area) ///
*     sdstratum(strata_sociodem_id) n(n) minn(10) bootstrap(2000) seed(2026) compare

log close
