* SDB-20261208-vt-specialised: rebuild of the stratum tables from the source file, compared stratum by stratum.
* Written by hub/stata_kit.py, after the rebuild check in Stata of the waiting-time study.
* Put the source file in this folder (or change the local source), and run from this folder.

capture log close
clear all
set more off
log using "SDB-20261208-vt-specialised_rebuild_check.log", replace text

local source "Statistikdatabasen_2026-09-17 14_01_28.xlsx"
import excel using "`source'", cellrange(A5) allstring clear
rename (A B C D) (region kon alder fas)
drop if kon == ""                      // the footer and empty rows

local i = 0
foreach x of varlist E-BQ {
    local ++i
    local m = ceil(`i'/5)
    local k = mod(`i'-1, 5) + 1          // 1 Antal med väntetid inom 90 dagar, 2 Antal med väntetid över 90 dagar, 3 Antal med väntetid inom 180 dagar, 4 Totalt antal, 5 Antal där patienten valt att vänta längre
    rename `x' x`k'_`m'
}
reshape long x1_ x2_ x3_ x4_ x5_, i(region kon alder fas) j(period)
keep if inlist(period, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13)   // the periods of the spec, by position in the source

drop if region == "Alla regioner" | kon == "Alla kön" | alder == "Alla åldrar"   // the published margins
replace region = ustrregexra(region, "[–—]", "-")
replace kon = ustrregexra(kon, "[–—]", "-")
replace alder = ustrregexra(alder, "[–—]", "-")
replace fas = ustrregexra(fas, "[–—]", "-")
tab region
tab kon
tab alder
tab fas

gen n     = real(x4_)                 // Totalt antal
gen cases = real(x2_) if !missing(n)   // Antal med väntetid över 90 dagar
assert real(x1_) + real(x2_) == real(x4_) if !missing(n)   // Antal med väntetid inom 90 dagar + Antal med väntetid över 90 dagar = Totalt antal

gen area = .
replace area = 1   if region == "Stockholm"
replace area = 3   if region == "Uppsala"
replace area = 4   if region == "Södermanland"
replace area = 5   if region == "Östergötland"
replace area = 6   if region == "Jönköping"
replace area = 7   if region == "Kronoberg"
replace area = 8   if region == "Kalmar"
replace area = 9   if region == "Gotland"
replace area = 10  if region == "Blekinge"
replace area = 12  if region == "Skåne"
replace area = 13  if region == "Halland"
replace area = 14  if region == "Västra Götaland"
replace area = 17  if region == "Värmland"
replace area = 18  if region == "Örebro"
replace area = 19  if region == "Västmanland"
replace area = 20  if region == "Dalarna"
replace area = 21  if region == "Gävleborg"
replace area = 22  if region == "Västernorrland"
replace area = 23  if region == "Jämtland Härjedalen"
replace area = 24  if region == "Västerbotten"
replace area = 25  if region == "Norrbotten"
gen sex_i = .
replace sex_i = 0 if kon == "Män"
replace sex_i = 1 if kon == "Kvinnor"
gen age6_i = .
replace age6_i = 0 if alder == "0-17"
replace age6_i = 1 if alder == "18-34"
replace age6_i = 2 if alder == "35-49"
replace age6_i = 3 if alder == "50-64"
replace age6_i = 4 if alder == "65-79"
replace age6_i = 5 if alder == "80+"
gen strata_sociodem_id = 1 + sex_i*6 + age6_i
assert !missing(area) & !missing(strata_sociodem_id)

* outcome fv: First visit
preserve
    keep if fas == "Första besök"
    collapse (sum) n_mine = n cases_mine = cases, by(area strata_sociodem_id)
    tempfile mine
    save `mine'
    import delimited using "SDB-20261208-vt-specialised_stratum_table_fv.csv", clear encoding(utf8)
    merge 1:1 area strata_sociodem_id using `mine'
    tab _merge                       // every row must be 3 (matched)
    count if n != n_mine | cases != cases_mine
    list area strata_sociodem_id n n_mine cases cases_mine if n != n_mine | cases != cases_mine
    tabstat n_mine cases_mine, stat(sum) format(%12.0fc)
restore

* outcome tr: Treatment
preserve
    keep if fas == "Behandling"
    collapse (sum) n_mine = n cases_mine = cases, by(area strata_sociodem_id)
    tempfile mine
    save `mine'
    import delimited using "SDB-20261208-vt-specialised_stratum_table_tr.csv", clear encoding(utf8)
    merge 1:1 area strata_sociodem_id using `mine'
    tab _merge                       // every row must be 3 (matched)
    count if n != n_mine | cases != cases_mine
    list area strata_sociodem_id n n_mine cases cases_mine if n != n_mine | cases != cases_mine
    tabstat n_mine cases_mine, stat(sum) format(%12.0fc)
restore

log close
